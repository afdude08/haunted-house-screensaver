// engine.js - owns the canvas, the cached static layers, the actor list and the frame loop.
//
// Rendering strategy (why this is fast at 4K):
//   * bg / house / fg are painted ONCE per resize into offscreen canvases (GPU textures).
//   * Each frame = a handful of drawImage() calls for those layers + a few hundred small
//     vector/sprite draws for the moving things. No per-frame gradients on big areas.
(function () {
  'use strict';
  const HH = window.HH;

  HH.Engine = class Engine {
    constructor(canvas) {
      this.canvas = canvas;
      this.g = canvas.getContext('2d', { alpha: false });
      // If the GPU drops its textures (driver reset, memory pressure) the cached layers come back garbled: rebuild them all.
      canvas.addEventListener('contextrestored', () => this.resize());
      document.addEventListener('visibilitychange', () => { if (!document.hidden) this.resize(); });
      this.t = 0; this.last = 0;
      this.fpsEl = document.getElementById('fps'); this.frames = 0; this.fpsT = 0;
      this.moon = null; this.glowWhite = null; this.glowWarm = null;
      this.frame = this.frame.bind(this);
      this.resize();
      let tmr = 0;
      addEventListener('resize', () => { clearTimeout(tmr); tmr = setTimeout(() => this.resize(), 150); });
      if (HH.config.debug && this.fpsEl) this.fpsEl.style.display = 'block';
    }

    /** Recompute the design->pixel mapping and rebuild every cached layer. */
    resize() {
      const cfg = HH.config, dpr = window.devicePixelRatio || 1;
      let w = innerWidth * dpr, h = innerHeight * dpr;
      const k = Math.min(1, cfg.maxPixelWidth / w, (cfg.maxPixelWidth * 9 / 16) / h); // never exceed 4K
      w = Math.max(2, Math.round(w * k)); h = Math.max(2, Math.round(h * k));
      this.canvas.width = w; this.canvas.height = h;

      // Fit the 16:9 design canvas; extra width/height becomes extended sky / ground.
      const s = Math.min(w / HH.W, h / HH.H);
      const worldW = w / s, worldH = h / s;
      this.s = s; this.ox = (worldW - HH.W) / 2; this.oy = worldH - HH.H;
      this.world = { x0: -this.ox, x1: HH.W + this.ox, y0: -this.oy, y1: HH.H };
      this.w = w; this.h = h;

      // Sprites are created once and re-used by both static layers and actors.
      if (!this.moon) {
        this.moon = HH.assets.moon(Math.round(Math.min(1400, HH.config.moon.radius * 2 * Math.max(1, s))));
        this.glowWhite = HH.assets.glow(512, [150, 180, 255], 0.36);
        this.glowWarm = HH.assets.glow(256, [255, 190, 90], 0.9);
        this.glowYellow = HH.assets.glow(256, [255, 245, 70], 0.9);
        this.glowAmber = HH.assets.glow(64, [255, 170, 60], 1);
      }
      this.buildLayers();
      this.createActors();
    }

    layer() {
      const c = HH.makeCanvas(this.w, this.h), g = c.getContext('2d');
      g.setTransform(this.s, 0, 0, this.s, this.ox * this.s, this.oy * this.s);
      return { c, g };
    }

    buildLayers() {
      const S = HH.scenery, world = this.world;
      const bg = this.layer(); S.drawSky(bg.g, world, this.moon, this.glowWhite);
      const house = this.layer(), fg = this.layer();
      // The yard, house, trees and rocks never change, so they are pre-rendered at 3840x2160 (tools/bake.ps1) and only
      // loaded here; drawing them from scratch took several seconds at 4K. Other aspect ratios, or a missing bake, draw live.
      const B = HH.bakedImgs, standard = Math.abs(this.ox) < 0.5 && Math.abs(this.oy) < 0.5;
      if (B && standard && B.house.naturalWidth && B.fg.naturalWidth && HH.baked) {
        house.g.drawImage(B.house, 0, 0, HH.W, HH.H); fg.g.drawImage(B.fg, 0, 0, HH.W, HH.H);
        S.layout.perch = HH.baked.perch;
      } else { S.drawHouse(house.g, world); S.drawForeground(fg.g, world); }
      this.bg = bg.c; this.house = house.c; this.fg = fg.c;
    }

    /** Register every animated thing here. Add new creatures to this list. */
    createActors() {
      const A = HH.actors, c = HH.config, world = this.world, L = HH.scenery.layout;
      this.stars = new A.TwinkleStars(world);
      this.clouds = new A.Clouds(world);
      this.bats = new A.BatFlocks(world);
      this.sparks = new A.Sparks(this.glowAmber);
      this.witches = []; for (let i = 0; i < c.witches; i++) this.witches.push(new A.Witch(world, i, this.sparks, this.glowWarm));
      this.lights = new A.HouseLights(L, this.glowYellow);
      this.fogBack = new A.FogBank(world, c.fogBack, 'back');
      this.fogFront = new A.FogBank(world, c.fogFront, 'front');
      this.owl = new A.Owl(this.glowWarm);
      this.cat = new A.Cat(world);
      this.lightning = c.lightning ? new A.Lightning(world) : null;
      this.door = new A.Door();
      this.updatables = [this.stars, this.clouds, this.bats, this.sparks, this.lights, this.fogBack, this.fogFront, this.owl, this.door, this.cat, ...(this.lightning ? [this.lightning] : []), ...this.witches];
    }

    start() { requestAnimationFrame(this.frame); }

    frame(now) {
      requestAnimationFrame(this.frame);
      const dt = Math.min(0.05, Math.max(0, (now - (this.last || now)) / 1000));
      this.last = now;
      // Low-pass the frame delta: browser timestamps jitter by a fraction of a millisecond, which shows as micro-stutter.
      this.dtS = this.dtS && Math.abs(dt - this.dtS) < this.dtS * 0.5 ? this.dtS + (dt - this.dtS) * 0.12 : dt;
      const sdt = this.dtS * HH.config.speed; this.t += sdt; // global speed setting scales simulation time
      this.updateMoon();
      for (const a of this.updatables) a.update(sdt, this.t);
      this.render();
      this.frames++; this.fpsT += dt;
      if (this.fpsT >= 0.5) { if (this.fpsEl && HH.config.debug) this.fpsEl.textContent = (this.frames / this.fpsT).toFixed(0) + ' fps  ' + this.w + 'x' + this.h; this.frames = 0; this.fpsT = 0; }
    }

    /** The moon drifts across the sky (one crossing ~25 min) and fades in/out at the horizon edges. */
    updateMoon() {
      const m = HH.config.moon, w = this.world;
      if (!HH.config.moonTravel) { m.x = 3050; m.y = 520; this.moonAlpha = 1; return; }
      const p = (0.07 + this.t / 1500) % 1;          // like the classic scene the moon rises at the left and drifts right
      if (HH.audio && ((this.t > 0.8 && !this.moonHeard) || p < (this.lastMoonP || 0))) { this.moonHeard = true; HH.audio.moonrise(); }
      this.lastMoonP = p;
      m.x = HH.lerp(w.x0 - 450, w.x1 + 450, p);
      m.y = 900 - 620 * Math.sin(Math.PI * p);
      this.moonAlpha = HH.smooth(HH.clamp(p / 0.06, 0, 1)) * HH.smooth(HH.clamp((1 - p) / 0.06, 0, 1));
    }

    drawMoon(g) {
      const m = HH.config.moon, a = this.moonAlpha, R = m.radius;
      if (a <= 0.01) return;
      g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.1 * a; g.drawImage(this.glowWhite, m.x - 2600, m.y - 2600, 5200, 5200);    // faint wide halo: the sky stays black
      g.globalAlpha = 0.4 * a; g.drawImage(this.glowWhite, m.x - 1150, m.y - 1150, 2300, 2300);
      g.globalCompositeOperation = 'source-over'; g.drawImage(this.moon, m.x - R, m.y - R, R * 2, R * 2);
      g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.4 * a; g.drawImage(this.moon, m.x - R, m.y - R, R * 2, R * 2);            // brighter disc
      g.globalAlpha = 0.5 * a; g.drawImage(this.glowWhite, m.x - 640, m.y - 640, 1280, 1280);                                             // tight bloom over the edge
      g.globalAlpha = 1; g.globalCompositeOperation = 'source-over';
    }

    render() {
      const g = this.g, t = this.t;
      g.setTransform(1, 0, 0, 1, 0, 0);
      g.globalAlpha = 1; g.globalCompositeOperation = 'source-over';
      g.drawImage(this.bg, 0, 0);                         // sky, stars, moon (opaque)
      g.setTransform(this.s, 0, 0, this.s, this.ox * this.s, this.oy * this.s);
      this.drawMoon(g);
      const lt = this.lightning;
      if (lt && lt.flash > 0) { // sky flash + the bolt itself, behind the house
        g.save(); g.setTransform(1, 0, 0, 1, 0, 0); g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.3 * lt.flash;
        g.fillStyle = 'rgb(150,175,255)'; g.fillRect(0, 0, this.w, this.h); g.restore();
      }
      this.stars.draw(g, t);
      this.clouds.draw(g, lt ? lt.flash : 0);
      if (lt && lt.flash > 0) lt.drawBolt(g);              // the bolt leaves the underside of the storm clouds
      this.bats.draw(g, t, false);                        // distant bats
      for (const w of this.witches) w.draw(g, t, false);  // distant witches
      g.setTransform(1, 0, 0, 1, 0, 0);
      g.drawImage(this.house, 0, 0);                      // ground + house
      g.setTransform(this.s, 0, 0, this.s, this.ox * this.s, this.oy * this.s);
      this.lights.draw(g, t);                             // flickering windows, pumpkins
      this.door.draw(g, t);                               // creaking front door + skeleton
      this.fogBack.draw(g, t);
      this.cat.draw(g, t);                                // black cat trotting along the bottom (behind trees and foreground rocks)
      g.setTransform(1, 0, 0, 1, 0, 0);
      g.drawImage(this.fg, 0, 0);                         // trees, fence, rocks, vignette
      g.setTransform(this.s, 0, 0, this.s, this.ox * this.s, this.oy * this.s);
      if (HH.config.owl) this.owl.draw(g, t);
      this.fogFront.draw(g, t);
      this.bats.draw(g, t, true);                         // close bats
      for (const w of this.witches) w.draw(g, t, true);   // close witches
      this.sparks.draw(g);
      if (lt && lt.flash > 0.02) { // faint flash over the whole scene
        g.setTransform(1, 0, 0, 1, 0, 0); g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.09 * lt.flash;
        g.fillStyle = 'rgb(170,190,255)'; g.fillRect(0, 0, this.w, this.h); g.globalAlpha = 1; g.globalCompositeOperation = 'source-over';
      }
    }
  };
})();
