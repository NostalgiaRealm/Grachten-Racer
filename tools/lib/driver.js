// Drives the player's boat in the checks, with the keys of the game. Part of the page.
// Returns the keys to hold now: { up, down, left, right, use }.
export function drive(engine, memory, time) {
  const look = (metres) => JSON.parse(engine.module.UTF8ToString(engine.gr_route(metres)));
  const boat = look(14);
  if (!boat) return {};
  const far = look(32);
  const further = look(20 + boat.speed * 1.6);
  const keys = { up: true };
  // Stuck against something: back for a moment.
  if (boat.speed < 1.5) memory.stuck ??= time; else memory.stuck = null;
  if (memory.stuck !== null && time - memory.stuck > 2500) { memory.back = time + 1800; memory.stuck = null; }
  if (time < (memory.back || 0)) return { down: true, left: boat.turn > 0, right: boat.turn <= 0 };
  const turn = boat.turn;
  if (turn > 0.06) keys.right = true;
  if (turn < -0.06) keys.left = true;
  // A bend: slower the sharper it is.
  const bend = Math.max(Math.abs(far.turn), Math.abs(further.turn));
  const [a, b, c] = memory.speeds || [14, 20, 99];
  const most = bend > 1.1 ? a : bend > 0.7 ? b : bend > 0.4 ? c : 99;
  if (boat.speed > most) { keys.up = false; keys.down = boat.speed > most + 5; }
  if (boat.pickup >= 0) {
    memory.held ??= time;
    // A straight for the turbo; anything after a while.
    if (bend < 0.12 && Math.abs(look(130).turn) < 0.2 && time - memory.held > 700) { keys.use = true; memory.used = (memory.used || 0) + 1; memory.held = time; }
  } else memory.held = undefined;
  return keys;
}
