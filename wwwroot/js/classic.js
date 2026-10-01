// classic.js - "Classic Mystery (remastered)": the original scene's exact behaviour (mystery-core.js) drawn with the
// original artwork re-processed at 5x resolution, running on the display's refresh rate instead of 18 fps.
//
//  * Scene logic is a port of the original scene DLL, verified event-for-event against it.
//  * Movement that the original applied in 55 ms steps is interpolated every frame (smooth), slow frame changes
//    (window lights, owl blink, door, twinkle) are cross-faded.
//  * The virtual screen is 480 px tall and as wide as the display's aspect ratio requires, exactly like the original
//    laid itself out for any resolution; it is scaled to fill the real screen.
(function () {
  'use strict';
  const HH = window.HH;
  // The original lays itself out in real pixels, so on a typical ~1366x768 screen the house fills about half the width
  // (the look in the reference image). VH = height of the virtual screen; a zoom setting scales it.
  const BASE_VH = 768;

  HH.Classic = class Classic {
    constructor(canvas) {
      this.canvas = canvas; this.g = canvas.getContext('2d', { alpha: false });
      this.ready = false; this.imgs = {}; this.sounds = {}; this.frame = this.frame.bind(this);
      this.fpsEl = document.getElementById('fps'); this.frames = 0; this.fpsT = 0; this.last = 0;
      this.t = 0;                       // scene clock in ms (scaled by the speed setting)
      this.glowWarm = HH.assets.glow(256, [255, 200, 90], 0.9);
      this.glowMoon = HH.assets.glow(512, [200, 215, 255], 0.5);
      this.load().then(() => { this.ready = true; this.resize(); let tmr = 0; addEventListener('resize', () => { clearTimeout(tmr); tmr = setTimeout(() => this.resize(), 150); }); });
      if (HH.config.debug && this.fpsEl) this.fpsEl.style.display = 'block';
    }

    async load() {
      const base = 'classic/';
      this.data = await (await fetch(base + 'data.json')).json();
      const ids = Object.keys(this.data.bmpSize);
      await Promise.all(ids.map((id) => new Promise((res) => { const im = new Image(); im.onload = () => res(); im.onerror = () => res(); im.src = base + 'img/' + id + '.png'; this.imgs[id] = im; })));
      this.upscale = this.data.upscale;
      this.framesOf = {}; for (const d of Object.values(this.data.defs)) this.framesOf[d.bitmap] = Math.max(1, d.frames);
      if (HH.config.volume > 0 && !HH.config.preview) {
        try {
          const AC = window.AudioContext || window.webkitAudioContext; this.actx = new AC();
          this.master = this.actx.createGain(); this.master.gain.value = HH.config.volume; this.master.connect(this.actx.destination);
          await Promise.all([1, 2, 3, 4].map(async (n) => { const r = await fetch(base + 'snd/' + n + '.wav'); this.sounds[n] = await this.actx.decodeAudioData(await r.arrayBuffer()); }));
          if (this.actx.state === 'suspended') this.actx.resume().catch(() => {});
        } catch (e) { this.actx = null; }
      }
    }

    /** Original engine behaviour: one sound at a time; a new sound cuts off the previous one. */
    playSound(n) {
      if (!this.actx || !this.sounds[n]) return;
      try { if (this.cur) this.cur.stop(); } catch (e) {}
      const src = this.actx.createBufferSource(); src.buffer = this.sounds[n]; src.connect(this.master); src.start(); this.cur = src;
    }

    resize() {
      const cfg = HH.config, dpr = window.devicePixelRatio || 1;
      let w = innerWidth * dpr, h = innerHeight * dpr;
      const k0 = Math.min(1, cfg.maxPixelWidth / w, (cfg.maxPixelWidth * 9 / 16) / h);
      w = Math.max(2, Math.round(w * k0)); h = Math.max(2, Math.round(h * k0));
      this.canvas.width = w; this.canvas.height = h; this.w = w; this.h = h;
      this.VH = Math.max(480, Math.round(BASE_VH / HH.config.zoom));
      this.k = h / this.VH;                             // device pixels per virtual pixel
      this.W = Math.max(640, Math.round(w / this.k));   // virtual width (never narrower than the original's 640)
      this.startScene();
    }

    layer() { const c = HH.makeCanvas(this.w, this.h); const g = c.getContext('2d'); g.imageSmoothingEnabled = true; g.imageSmoothingQuality = 'high'; return { c, g }; }

    startScene() {
      this.scaledCache = {};
      const bg = this.layer(); this.bg = bg.c; const bgg = bg.g;
      bgg.fillStyle = '#000'; bgg.fillRect(0, 0, this.w, this.h);
      this.actorStatics = [];
      this.t = 0; this.t0 = performance.now(); this.cur = null;
      const clock = () => this.t;
      const self = this;
      const engine = new MysteryCore.Engine(this.data, (id) => { const s = self.data.bmpSize[id]; return { w: s[0], h: s[1] }; }, clock, {
        onSound: (n) => self.playSound(n),
      });
      const env = {
        engine,
        drawStatic: (id, x, y, S) => {
          if (S && S.ident !== undefined) { this.actorStatics.push({ z: S.index, id, x, y }); return; }   // big house/tree pieces are drawn in z-order at runtime
          this.drawFrame(bgg, id, 0, x, y);
        },
      };
      this.engine = engine;
      // The original seeded its random generator from the tick count; do the same so every run is different.
      this.scene = new MysteryCore.Scene(this.data, env, this.W, this.VH, clock, (Math.random() * 0xFFFFFFFF) >>> 0);
      this.actorStatics.sort((a, b) => a.z - b.z);
    }

    /** Draw frame `fi` of bitmap-sprite `spriteId` (a 256-resource id) or of a raw bitmap id at virtual coords (x,y). */
    bitmapOf(spriteId) { const d = this.data.sprites[spriteId]; return d ? this.data.defs[d.def] : null; }
    /** Each bitmap is scaled once to its exact on-screen size (high quality), frame by frame, so per-frame drawing is a cheap 1:1 blit. */
    scaled(bitmapId) {
      let c = this.scaledCache[bitmapId];
      if (c) return c;
      const im = this.imgs[bitmapId]; if (!im || !im.complete || !im.naturalWidth) return null;
      const [bw, bh] = this.data.bmpSize[bitmapId], k = this.k;
      const fr = this.framesOf[bitmapId] || 1, cw = Math.max(1, Math.round((bw / fr) * k)), ch = Math.max(1, Math.round(bh * k));
      c = HH.makeCanvas(cw * fr, ch); c.cw = cw; c.ch = ch;
      const g = c.getContext('2d'); g.imageSmoothingEnabled = true; g.imageSmoothingQuality = 'high';
      const fwSrc = im.naturalWidth / fr;
      for (let i = 0; i < fr; i++) g.drawImage(im, i * fwSrc, 0, fwSrc, im.naturalHeight, i * cw, 0, cw, ch);
      return (this.scaledCache[bitmapId] = c);
    }
    drawFrame(g, spriteId, fi, x, y, alpha) {
      const def = this.bitmapOf(spriteId); if (!def) return;
      const c = this.scaled(def.bitmap); if (!c) return;
      if (alpha !== undefined) g.globalAlpha = alpha;
      g.drawImage(c, fi * c.cw, 0, c.cw, c.ch, x * this.k, y * this.k, c.cw, c.ch);
      if (alpha !== undefined) g.globalAlpha = 1;
    }

    start() { requestAnimationFrame(this.frame); }

    frame(now) {
      requestAnimationFrame(this.frame);
      if (!this.ready || !this.scene) return;
      const dt = Math.min(100, Math.max(0, now - (this.last || now))); this.last = now;
      this.dtS = this.dtS && Math.abs(dt - this.dtS) < this.dtS * 0.5 ? this.dtS + (dt - this.dtS) * 0.12 : dt;   // smooth timestamp jitter
      this.t += this.dtS * HH.config.speed;
      this.scene.tick();
      this.render();
      this.frames++; this.fpsT += dt;
      if (this.fpsT >= 500) { if (this.fpsEl && HH.config.debug) this.fpsEl.textContent = (this.frames * 1000 / this.fpsT).toFixed(0) + ' fps  ' + this.w + 'x' + this.h + '  virtual ' + this.W + 'x' + this.VH; this.frames = 0; this.fpsT = 0; }
    }

    render() {
      const g = this.g, k = this.k, t = this.t;
      g.imageSmoothingEnabled = true; g.imageSmoothingQuality = 'high';
      g.globalCompositeOperation = 'source-over'; g.globalAlpha = 1;
      g.drawImage(this.bg, 0, 0);

      // z-order: the moon (flags 0x4800) sits behind everything; every other actor is layered by its index, like the original
      // (the cat walks behind the trees, the bats fly in front of the house)
      const movers = [], others = [];
      for (const s of this.engine.sprites) {
        if (!s.vis || !s.actor) continue;
        ((s.actor.F & 0x4800) === 0x4800 ? movers : others).push({ z: s.actor.index, s });
      }
      movers.sort((a, b) => a.z - b.z);
      for (const m of movers) this.drawSprite(g, m.s, t);
      const list = others.concat(this.actorStatics.map((a) => ({ z: a.z, st: a }))).sort((a, b) => a.z - b.z);
      for (const it of list) { if (it.s) this.drawSprite(g, it.s, t); else this.drawFrame(g, it.st.id, 0, it.st.x, it.st.y); }
    }

    drawSprite(g, s, t) {
      const def = this.bitmapOf(s.id); if (!def) return;
      // interpolate sequence movement between the original's 55 ms steps
      let f = 1; if (s.stepMs > 0 && (s.px !== s.x || s.py !== s.y)) f = Math.min(1, Math.max(0, (t - s.stepAt) / s.stepMs));
      const x = s.px + (s.x - s.px) * f, y = s.py + (s.y - s.py) * f;
      // cross-fade slow frame changes (>= 150 ms per step): window lights, owl blink, twinkle
      const fade = s.stepMs >= 150 && s.id !== 8205 ? Math.min(s.stepMs, 400) : 0;   // the door swings in crisp steps like the original (a blend would ghost two door positions)
      let a = 1;
      if (fade && s.prevFrame !== s.frame) { a = Math.min(1, (t - s.frameAt) / fade); if (a < 1) this.drawFrame(g, s.id, s.prevFrame, x, y); }
      this.drawFrame(g, s.id, s.frame, x, y, a < 1 ? a : undefined);

      if (HH.config.glow) this.drawGlow(g, s, def, x, y, a, t);
    }

    /** Soft modern touches that don't change the look: warm window bloom and a moon halo. */
    drawGlow(g, s, def, x, y, a, t) {
      const [bw, bh] = this.data.bmpSize[def.bitmap], fw = bw / Math.max(1, def.frames), k = this.k;
      let lit = 0;
      if (s.id === 8227 || s.id === 8228 || s.id === 8229) lit = (s.frame === 1 ? a : 0) + (s.prevFrame === 1 && a < 1 ? 1 - a : 0) * (s.frame === 1 ? 0 : 1);
      if (lit > 0.01) {
        const cx = (x + fw / 2) * k, cy = (y + bh / 2) * k, r = Math.max(fw, bh) * 1.7 * k;
        g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.5 * lit * (0.94 + 0.06 * Math.sin(t / 130 + s.id));
        g.drawImage(this.glowWarm, cx - r, cy - r, r * 2, r * 2); g.globalAlpha = 1; g.globalCompositeOperation = 'source-over';
      } else if (s.id === 8216) {
        const cx = (x + fw / 2) * k, cy = (y + bh / 2) * k, r = fw * 1.9 * k;
        g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.85; g.drawImage(this.glowMoon, cx - r, cy - r, r * 2, r * 2); g.globalAlpha = 1; g.globalCompositeOperation = 'source-over';
      }
    }
  };
})();
