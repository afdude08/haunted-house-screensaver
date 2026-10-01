// audio.js - the creak, owl hoot, moonrise and star chime are the ORIGINAL Plus! 95 sounds (classic/snd/1..4.wav, played
// one at a time like the original engine); wind ambience, the door thud and thunder are synthesised with Web Audio.
// Volume 0 (Settings) disables audio entirely.
(function () {
  'use strict';
  const HH = window.HH;
  const A = (HH.audio = {});
  let ctx = null, master = null, noiseBuf = null, cur = null, theme = null;
  const clips = {};
  const rnd = (a, b) => a + Math.random() * (b - a);

  A.init = function () {
    const vol = HH.config.volume;
    if (vol <= 0 || HH.config.preview) return;
    try {
      const AC = window.AudioContext || window.webkitAudioContext;
      ctx = new AC();
      master = ctx.createGain(); master.gain.value = vol; master.connect(ctx.destination);
      noiseBuf = ctx.createBuffer(1, ctx.sampleRate * 2, ctx.sampleRate);
      const d = noiseBuf.getChannelData(0); for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1;
      if (ctx.state === 'suspended') ctx.resume().catch(() => {});
      wind();
      [1, 2, 3, 4].forEach((n) => fetch('classic/snd/' + n + '.wav').then((r) => r.arrayBuffer()).then((b) => ctx.decodeAudioData(b)).then((buf) => { clips[n] = buf; }).catch(() => {}));
    } catch (e) { ctx = null; }
  };

  const noise = (loop) => { const s = ctx.createBufferSource(); s.buffer = noiseBuf; s.loop = loop; return s; };
  const env = (param, t0, pts) => { param.setValueAtTime(pts[0][1], t0 + pts[0][0]); for (let i = 1; i < pts.length; i++) param.linearRampToValueAtTime(pts[i][1], t0 + pts[i][0]); };

  /** Low, slowly swelling wind that never fully stops. */
  function wind() {
    const n = noise(true), lp = ctx.createBiquadFilter(), bp = ctx.createBiquadFilter(), g = ctx.createGain();
    lp.type = 'lowpass'; lp.frequency.value = 420; bp.type = 'bandpass'; bp.frequency.value = 260; bp.Q.value = 0.7;
    g.gain.value = 0.06;
    const lfo = ctx.createOscillator(), lg = ctx.createGain(); lfo.frequency.value = 0.11; lg.gain.value = 0.04; lfo.connect(lg); lg.connect(g.gain); lfo.start();
    const lfo2 = ctx.createOscillator(), l2 = ctx.createGain(); lfo2.frequency.value = 0.07; l2.gain.value = 150; lfo2.connect(l2); l2.connect(bp.frequency); lfo2.start();
    n.connect(lp); lp.connect(bp); bp.connect(g); g.connect(master); n.start();
  }

  /** Play one of the original sounds; like the original engine a new sound cuts off the previous one. */
  function play(n, gain) {
    if (!ctx || !clips[n]) return;
    try { if (cur) cur.stop(); } catch (e) {}
    const src = ctx.createBufferSource(), g = ctx.createGain(); src.buffer = clips[n]; g.gain.value = gain || 1;
    src.connect(g); g.connect(master); src.start(); cur = src;
  }
  A.creak = function () { play(2); };     // the original door creak (1.97 s)
  A.moonrise = function () {              // the original opening organ theme (7.5 s): never cut off by the door or owl
    if (!ctx || !clips[1]) return;
    try { if (theme) theme.stop(); } catch (e) {}
    const src = ctx.createBufferSource(); src.buffer = clips[1]; src.connect(master); src.start(); theme = src;
  };
  A.creakLen = 1.97;
  A.chime = function () { play(4); };     // the original star twinkle sound

  /** Heavy door closing. */
  A.thud = function () {
    if (!ctx) return;
    const t = ctx.currentTime, o = ctx.createOscillator(), g = ctx.createGain(), n = noise(false), ng = ctx.createGain(), lp = ctx.createBiquadFilter();
    o.type = 'sine'; o.frequency.setValueAtTime(90, t); o.frequency.exponentialRampToValueAtTime(38, t + 0.35);
    env(g.gain, t, [[0, 0], [0.01, 0.5], [0.45, 0]]);
    lp.type = 'lowpass'; lp.frequency.value = 500; env(ng.gain, t, [[0, 0], [0.005, 0.25], [0.2, 0]]);
    o.connect(g); g.connect(master); n.connect(lp); lp.connect(ng); ng.connect(master);
    o.start(t); o.stop(t + 0.6); n.start(t, rnd(0, 1)); n.stop(t + 0.3);
  };

  /** The original owl hoot. */
  A.hoot = function () { play(3); };

  /** Rolling thunder, `delay` seconds from now. */
  A.thunder = function (delay) {
    if (!ctx) return;
    const t = ctx.currentTime + (delay || 0), dur = rnd(3.5, 6);
    const n = noise(true), lp = ctx.createBiquadFilter(), g = ctx.createGain(), lfo = ctx.createOscillator(), lg = ctx.createGain();
    lp.type = 'lowpass'; lp.frequency.setValueAtTime(320, t); lp.frequency.exponentialRampToValueAtTime(70, t + dur);
    lfo.frequency.value = rnd(5, 9); lg.gain.value = 0.12; lfo.connect(lg); lg.connect(g.gain);
    env(g.gain, t, [[0, 0], [0.05, 0.55], [0.6, 0.35], [dur, 0]]);
    n.connect(lp); lp.connect(g); g.connect(master); n.start(t, rnd(0, 1)); lfo.start(t); n.stop(t + dur + 0.1); lfo.stop(t + dur + 0.1);
  };
})();
