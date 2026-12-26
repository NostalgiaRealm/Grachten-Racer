// The sound of the game. Every source of the engine is a voice (port/platform/host.h); here it
// becomes a WebAudio node while it plays. The race music streams from its own file.
export const BUS_EFFECTS = 0;
export const BUS_MUSIC = 1;
export const BUS_MOVIE = 2;

const HEADROOM = 0.5;
const KNEE = 0.8;

/** What is louder than the knee is pressed together, so that many boats at once don't crackle. */
function limiterCurve() {
  const curve = new Float32Array(4097);
  const range = 4; // of the input: the shaper only knows -1 to 1, so the gain before it divides
  for (let i = 0; i < curve.length; i++) {
    const x = (i / (curve.length - 1) * 2 - 1) * range;
    const size = Math.abs(x);
    curve[i] = Math.sign(x) * (size <= KNEE ? size : KNEE + (1 - KNEE) * Math.tanh((size - KNEE) / (1 - KNEE)));
  }
  return { curve, range };
}

/** The samples of a PCM .wav file. null when it is something else. */
export function readWav(data) {
  const view = new DataView(data.buffer, data.byteOffset, data.byteLength);
  if (data.length < 12 || view.getUint32(0) !== 0x52494646 || view.getUint32(8) !== 0x57415645) return null;
  let format = null;
  for (let at = 12; at + 8 <= data.length;) {
    const id = view.getUint32(at);
    const size = Math.min(view.getUint32(at + 4, true), data.length - at - 8);
    if (id === 0x666d7420) {
      format = { tag: view.getUint16(at + 8, true), channels: view.getUint16(at + 10, true), rate: view.getUint32(at + 12, true), bits: view.getUint16(at + 22, true) };
    } else if (id === 0x64617461) {
      if (!format || format.tag !== 1 || (format.bits !== 8 && format.bits !== 16)) return null;
      const { channels, rate, bits } = format;
      const length = Math.floor(size / (channels * bits / 8));
      const parts = Array.from({ length: channels }, () => new Float32Array(length));
      let p = at + 8;
      for (let i = 0; i < length; i++) {
        for (let c = 0; c < channels; c++) {
          parts[c][i] = bits === 16 ? view.getInt16(p, true) / 32768 : (view.getUint8(p) - 128) / 128;
          p += bits / 8;
        }
      }
      return { rate, length, channels: parts };
    }
    at += 8 + size + (size & 1);
  }
  return null;
}

export class Audio {
  /** files: gives the .wav files; musicUrl(track): the address of a track, or null. */
  constructor(files, musicUrl) {
    this.files = files;
    this.musicUrl = musicUrl;
    this.voices = new Map();
    this.next = 1;
    this.buffers = new Map(); // by file name, while a voice has it
    this.volumes = [1, 1, 1];
    this.master = 1;
    this.muted = false;
    this.paused = false;
    this.music = null;
    const Context = globalThis.AudioContext || globalThis.webkitAudioContext;
    this.context = Context ? new Context({ latencyHint: 'interactive' }) : null;
    if (this.context) this.connect();
  }

  connect() {
    const c = this.context;
    const { curve, range } = limiterCurve();
    this.limiter = c.createWaveShaper();
    this.limiter.curve = curve;
    this.input = c.createGain();
    this.input.gain.value = HEADROOM / range;
    this.output = c.createGain();
    this.input.connect(this.limiter).connect(this.output).connect(c.destination);
    this.buses = this.volumes.map((v) => {
      const bus = c.createGain();
      bus.gain.value = v;
      bus.connect(this.input);
      return bus;
    });
  }

  /** Browsers start the sound only after the player did something. */
  unlock() {
    if (this.context && !this.paused && this.context.state !== 'running') this.context.resume().catch(() => {});
    if (this.music && this.music.wanted && !this.paused && this.music.element.paused) this.playElement();
  }

  setMaster(volume, muted) {
    this.master = volume;
    this.muted = muted;
    if (this.output) this.output.gain.value = muted ? 0 : volume;
    this.updateMusicVolume();
  }

  setVolume(bus, volume) {
    this.volumes[bus] = volume;
    if (this.buses) this.buses[bus].gain.value = volume;
    this.updateMusicVolume();
  }

  pause(on) {
    this.paused = on;
    if (this.context) (on ? this.context.suspend() : this.context.resume()).catch(() => {});
    if (this.music) {
      if (on) this.music.element.pause();
      else if (this.music.wanted) this.playElement();
    }
  }

  create() {
    const id = this.next++;
    this.voices.set(id, { buffer: null, name: null, bus: BUS_EFFECTS, node: null, loop: false, pitch: 1, left: 1, right: 1, at: 0, since: 0 });
    return id;
  }

  destroy(id) {
    this.stop(id);
    const voice = this.voices.get(id);
    this.voices.delete(id);
    if (voice && voice.name && ![...this.voices.values()].some((v) => v.name === voice.name)) this.buffers.delete(voice.name);
  }

  makeBuffer(wav) {
    // Without a context there is still a length, so that the game hears when a sound is over.
    if (!this.context) return { duration: wav.length / wav.rate, length: wav.length, sampleRate: wav.rate };
    const buffer = this.context.createBuffer(wav.channels.length, Math.max(1, wav.length), wav.rate);
    wav.channels.forEach((samples, i) => buffer.copyToChannel(samples, i));
    return buffer;
  }

  load(id, name) {
    let buffer = this.buffers.get(name);
    if (!buffer) {
      const data = this.files.readFile(name);
      const wav = data && readWav(data);
      if (!wav) return false;
      buffer = this.makeBuffer(wav);
      this.buffers.set(name, buffer);
    }
    Object.assign(this.voices.get(id), { buffer, name });
    return true;
  }

  copy(id, from) {
    const { buffer, name } = this.voices.get(from);
    Object.assign(this.voices.get(id), { buffer, name });
  }

  samples(id, data, rate) {
    const length = data.length / 2;
    const channels = [new Float32Array(length), new Float32Array(length)];
    for (let i = 0; i < length; i++) {
      channels[0][i] = data[i * 2];
      channels[1][i] = data[i * 2 + 1];
    }
    this.voices.get(id).buffer = this.makeBuffer({ rate, length, channels });
  }

  setBus(id, bus) {
    this.voices.get(id).bus = bus;
  }

  now() {
    return this.context ? this.context.currentTime : performance.now() / 1000;
  }

  /** Where it is in the sound, in seconds. */
  time(id) {
    const voice = this.voices.get(id);
    if (!voice.node) return voice.at;
    const at = voice.at + (this.now() - voice.since) * voice.pitch;
    return voice.loop ? at % voice.buffer.duration : Math.min(at, voice.buffer.duration);
  }

  play(id, loop) {
    const voice = this.voices.get(id);
    if (!voice.buffer || (this.playing(id) && voice.loop === loop)) return;
    const at = this.time(id);
    this.drop(voice);
    voice.at = at >= voice.buffer.duration ? 0 : at;
    voice.loop = loop;
    voice.since = this.now();
    if (!this.context) {
      voice.node = {};
      return;
    }
    const c = this.context;
    const source = c.createBufferSource();
    source.buffer = voice.buffer;
    source.loop = loop;
    source.playbackRate.value = voice.pitch;
    const left = c.createGain();
    const right = c.createGain();
    left.gain.value = voice.left;
    right.gain.value = voice.right;
    const merger = c.createChannelMerger(2);
    if (voice.buffer.numberOfChannels > 1) {
      const splitter = c.createChannelSplitter(2);
      source.connect(splitter);
      splitter.connect(left, 0);
      splitter.connect(right, 1);
      voice.splitter = splitter;
    } else {
      source.connect(left);
      source.connect(right);
    }
    left.connect(merger, 0, 0);
    right.connect(merger, 0, 1);
    merger.connect(this.buses[voice.bus]);
    source.start(0, voice.at);
    Object.assign(voice, { node: source, leftGain: left, rightGain: right, merger });
  }

  drop(voice) {
    if (voice.node && this.context) {
      try {
        voice.node.stop();
      } catch { /* it had ended */ }
      voice.node.disconnect();
      voice.merger.disconnect();
    }
    voice.node = null;
  }

  stop(id) {
    const voice = this.voices.get(id);
    if (!voice || !voice.node) return;
    const at = this.time(id);
    this.drop(voice);
    voice.at = at >= voice.buffer.duration ? 0 : at;
  }

  playing(id) {
    const voice = this.voices.get(id);
    if (!voice.node) return false;
    if (voice.loop || this.time(id) < voice.buffer.duration) return true;
    this.drop(voice);
    voice.at = 0;
    return false;
  }

  seek(id, seconds) {
    const voice = this.voices.get(id);
    const { loop } = voice;
    const again = this.playing(id);
    this.drop(voice);
    voice.at = voice.buffer ? Math.min(seconds, voice.buffer.duration) : 0;
    if (again) this.play(id, loop);
  }

  set(id, pitch, left, right) {
    const voice = this.voices.get(id);
    if (voice.node) {
      voice.at = this.time(id);
      voice.since = this.now();
    }
    Object.assign(voice, { pitch, left, right });
    if (voice.node && this.context) {
      const now = this.context.currentTime;
      // Over a few milliseconds: a jump would click.
      voice.node.playbackRate.setTargetAtTime(pitch, now, 0.01);
      voice.leftGain.gain.setTargetAtTime(left, now, 0.01);
      voice.rightGain.gain.setTargetAtTime(right, now, 0.01);
    }
  }

  // The music of the races: one track at a time, as from the CD.
  musicLoad(track) {
    this.musicStop();
    const url = this.musicUrl(track);
    if (!url) return false;
    // One element for all tracks: Safari lets it go on with the next one, a new one waits for a touch.
    const element = this.element ||= document.createElement('audio');
    element.preload = 'auto';
    this.music = { element, wanted: false, track, failed: false };
    const mine = this.music;
    element.onerror = () => { mine.failed = true; };
    element.src = url;
    this.updateMusicVolume();
    return true;
  }

  updateMusicVolume() {
    if (this.music) this.music.element.volume = this.muted ? 0 : Math.min(1, this.volumes[BUS_MUSIC] * this.master * HEADROOM);
  }

  playElement() {
    this.music.element.play().catch(() => {}); // without a gesture; unlock tries again
  }

  musicPlay() {
    if (!this.music) return;
    this.music.wanted = true;
    if (!this.paused) this.playElement();
  }

  musicStop() {
    if (!this.music) return;
    const { element } = this.music;
    this.music = null;
    element.onerror = null;
    element.pause();
    element.removeAttribute('src');
    element.load();
  }

  musicPlaying() {
    return Boolean(this.music && this.music.wanted && !this.music.element.ended && !this.music.failed);
  }
}
