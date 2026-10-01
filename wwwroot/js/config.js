// config.js - every tunable in one place. Add ?debug (windowed FPS) or ?preview (tiny) to the URL.
(function () {
  'use strict';
  const HH = window.HH;
  const q = new URLSearchParams(location.search);
  // Values come from the native Configure dialog as URL parameters (see Settings.cs); defaults apply in a plain browser.
  const num = (k, d, lo, hi) => { const v = parseInt(q.get(k), 10); return isNaN(v) ? d : Math.min(hi, Math.max(lo, v)); };
  const flag = (k, d) => num(k, d ? 1 : 0, 0, 1) === 1;
  const fog = num('fog', 100, 0, 100);
  HH.config = {
    scene: q.get('scene') === 'vector' ? 'vector' : 'classic',   // 'classic' = remastered original, 'vector' = enhanced vector house
    glow: !q.has('noglow'),
    zoom: num('zoom', 100, 50, 200) / 100,     // classic scene: >100 = closer (virtual screen smaller)
    debug: q.has('debug'),
    preview: q.has('preview'),
    maxPixelWidth: q.has('preview') ? 640 : num('res', 3840, 640, 3840), // cap the backing store (4K is the ceiling)
    speed: num('speed', 100, 25, 200) / 100,                              // global animation speed multiplier

    // --- Bats ---
    batFlocks: num('bf', 3, 0, 8),       // groups that fly together
    batFlockSize: [5, 8],                // min/max bats per flock
    batLoners: num('bl', 6, 0, 30),      // individual bats
    batBurst: flag('burst', true),       // bats erupting from the centre dormer
    belfryBurstEvery: [22, 40],          // seconds between bursts

    // --- Witches ---
    witches: num('w', 4, 0, 8),
    witchSpeed: [70, 150],               // design px / second (slow drift)

    // --- Ambience ---
    fogBack: Math.round((9 * fog) / 100),
    fogFront: Math.round((7 * fog) / 100),
    twinkleStars: num('stars', 80, 0, 300),
    clouds: num('clouds', 3, 0, 8),
    owl: flag('owl', true),
    cat: flag('cat', true),
    skeleton: flag('skel', true),
    moonTravel: flag('moon', true),     // the moon drifts across the sky over ~25 minutes
    lightning: flag('lit', true),       // occasional lightning + thunder
    volume: num('vol', 50, 0, 100) / 100, // 0 = silent       // front door creeps open with a skeleton behind it
    pumpkins: flag('pump', true),
    flicker: flag('flick', true),
    moon: { x: 3050, y: 520, radius: 380 },
  };
})();
