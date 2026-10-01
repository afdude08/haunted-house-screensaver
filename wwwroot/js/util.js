// util.js - shared math helpers and the global HH namespace.
(function () {
  'use strict';
  const HH = (window.HH = window.HH || {});

  // The scene is authored on a fixed 4K "design" canvas; everything is scaled from it.
  HH.W = 3840;
  HH.H = 2160;
  HH.TAU = Math.PI * 2;

  HH.clamp = (v, a, b) => (v < a ? a : v > b ? b : v);
  HH.lerp = (a, b, t) => a + (b - a) * t;
  HH.smooth = (t) => t * t * (3 - 2 * t);

  // Deterministic PRNG (mulberry32) so the static scenery looks the same every run.
  HH.rng = (seed) => {
    let a = seed >>> 0;
    return function () {
      a |= 0; a = (a + 0x6D2B79F5) | 0;
      let t = Math.imul(a ^ (a >>> 15), 1 | a);
      t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  };
  HH.range = (r, a, b) => a + (b - a) * r();

  HH.makeCanvas = (w, h) => {
    const c = document.createElement('canvas');
    c.width = Math.max(1, Math.round(w));
    c.height = Math.max(1, Math.round(h));
    return c;
  };
})();
