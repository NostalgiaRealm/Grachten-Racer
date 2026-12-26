// Makes the textures and sounds of the game smaller before gzip, without loss. The
// build encodes them (tools/build-assets.mjs) and the page decodes one when the game reads it.
// The encoded data is as long as the original.

/** The sizes of the levels of a texture: each half of the one before, to 1 by 1. */
function* levels(width, height) {
  let [w, h] = [width, height];
  for (;;) {
    yield [w, h];
    if (w === 1 && h === 1) return;
    w = Math.max(1, w >> 1);
    h = Math.max(1, h >> 1);
  }
}

/** What a level would be as the mean of four pixels of the one above it. */
function predict(above, aw, ah, w, h, channel, out) {
  const right = aw > 1 ? 4 : 0;
  const down = ah > 1 ? aw * 4 : 0;
  for (let y = 0, i = 0; y < h; y++) {
    let p = (ah > 1 ? y * 2 : y) * aw * 4 + channel;
    const step = aw > 1 ? 8 : 4;
    for (let x = 0; x < w; x++, i++, p += step) out[i] = (above[p] + above[p + right] + above[p + down] + above[p + right + down]) >> 2;
  }
}

/** Pixels of 4 bytes, with all levels. Red and blue as the difference with green, per colour. */
export function encodeTexture(data, width, height) {
  const out = new Uint8Array(data.length);
  let at = 0;
  let above = null;
  let [aw, ah] = [0, 0];
  for (const [w, h] of levels(width, height)) {
    const n = w * h;
    const level = data.subarray(at, at + n * 4);
    const guess = new Uint8Array(n);
    for (let c = 0; c < 4; c++) {
      const to = at + c * n;
      if (above) {
        predict(above, aw, ah, w, h, c, guess);
        for (let i = 0; i < n; i++) out[to + i] = level[i * 4 + c] - guess[i];
        continue;
      }
      const plane = new Uint8Array(n);
      for (let i = 0; i < n; i++) plane[i] = level[i * 4 + c] - (c === 0 || c === 2 ? level[i * 4 + 1] : 0);
      for (let y = 0, i = 0; y < h; y++) {
        for (let x = 0; x < w; x++, i++) {
          const left = x ? plane[i - 1] : y ? plane[i - w] : 0;
          const up = y ? plane[i - w] : left;
          out[to + i] = plane[i] - ((left + up) >> 1);
        }
      }
    }
    above = level;
    [aw, ah] = [w, h];
    at += n * 4;
  }
  return out;
}

export function decodeTexture(data, width, height) {
  const out = new Uint8Array(data.length);
  let at = 0;
  let above = null;
  let [aw, ah] = [0, 0];
  const plane = new Uint8Array(width * height);
  for (const [w, h] of levels(width, height)) {
    const n = w * h;
    const level = out.subarray(at, at + n * 4);
    if (above) {
      for (let c = 0; c < 4; c++) {
        const from = at + c * n;
        predict(above, aw, ah, w, h, c, plane);
        for (let i = 0, p = c; i < n; i++, p += 4) level[p] = data[from + i] + plane[i];
      }
    } else {
      for (const c of [1, 0, 2, 3]) {
        const from = at + c * n;
        const green = c === 0 || c === 2;
        for (let y = 0, i = 0; y < h; y++) {
          let left = y ? plane[i - w] : 0;
          for (let x = 0; x < w; x++, i++) {
            const up = y ? plane[i - w] : left;
            left = (data[from + i] + ((left + up) >> 1)) & 255;
            plane[i] = left;
            level[i * 4 + c] = green ? left + level[i * 4 + 1] : left;
          }
        }
      }
    }
    above = level;
    [aw, ah] = [w, h];
    at += n * 4;
  }
  return out;
}

/** 16-bit sound from byte `start` on: how much each sample bends away from the line of the two before it. */
export function encodeSound(data, start, channels) {
  const out = new Uint8Array(data);
  const n = (data.length - start) >> 1;
  const view = new DataView(data.buffer, data.byteOffset, data.length);
  const s = (i) => (i < 0 ? 0 : view.getInt16(start + i * 2, true));
  for (let i = 0; i < n; i++) {
    const bend = ((s(i) - 2 * s(i - channels) + s(i - 2 * channels)) << 16) >> 16;
    const v = (bend << 1) ^ (bend >> 15);
    out[start + i] = v;
    out[start + n + i] = v >> 8;
  }
  return out;
}

export function decodeSound(data, start, channels) {
  const out = new Uint8Array(data);
  const n = (data.length - start) >> 1;
  const samples = new Int16Array(n);
  for (let i = 0; i < n; i++) {
    const v = data[start + i] | (data[start + n + i] << 8);
    const bend = (v >>> 1) ^ -(v & 1);
    samples[i] = bend + 2 * (i >= channels ? samples[i - channels] : 0) - (i >= 2 * channels ? samples[i - 2 * channels] : 0);
    out[start + i * 2] = samples[i];
    out[start + i * 2 + 1] = samples[i] >> 8;
  }
  return out;
}

/** coding: undefined, ['t', width, height] or ['s', start, channels]. */
export function decode(data, coding) {
  if (!coding) return data;
  const [kind, a, b] = coding;
  return kind === 't' ? decodeTexture(data, a, b) : decodeSound(data, a, b);
}
