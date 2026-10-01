// actors.js - everything that moves. Each actor is a small class with the same contract:
//     update(dt, t)   advance the simulation (dt = seconds since last frame, t = total seconds)
//     draw(g, t, ...) paint into a context already set to design-space coordinates
// To add a new creature, write one more class here and register it in Engine.createActors().
(function () {
  'use strict';
  const HH = window.HH;
  const { TAU, clamp, lerp } = HH;
  const A = (HH.actors = {});
  const R = (a, b) => a + Math.random() * (b - a);       // live (non-seeded) randomness for behaviour

  // ------------------------------------------------------------------ twinkling stars
  A.TwinkleStars = class {
    constructor(world) {
      const m = HH.config.moon, r = HH.rng(808);
      this.stars = [];
      while (this.stars.length < HH.config.twinkleStars) {
        const x = world.x0 + r() * (world.x1 - world.x0), y = world.y0 + r() * (1250 - world.y0);
        this.stars.push({ x, y, s: 1.6 + r() * 2.4, sp: 0.6 + r() * 2.2, ph: r() * TAU, tint: r() < 0.3 ? '255,232,190' : '215,230,255' });
      }
    }
    update(dt) { this.chimeT = (this.chimeT === undefined ? R(20, 50) : this.chimeT) - dt; if (this.chimeT <= 0) { if (HH.audio) HH.audio.chime(); this.chimeT = R(50, 120); } }
    draw(g, t) {
      for (const s of this.stars) {
        const k = 0.5 + 0.5 * Math.sin(t * s.sp + s.ph), a = 0.15 + 0.85 * k * k;
        g.fillStyle = `rgba(${s.tint},${a.toFixed(3)})`;
        g.fillRect(s.x - s.s / 2, s.y - s.s / 2, s.s, s.s);
        if (s.s > 3 && k > 0.6) { // little cross flare on the brightest ones
          g.fillRect(s.x - s.s * 2.2, s.y - 0.5, s.s * 4.4, 1); g.fillRect(s.x - 0.5, s.y - s.s * 2.2, 1, s.s * 4.4);
        }
      }
    }
  };

  // ------------------------------------------------------------------ drifting clouds
  A.Clouds = class {
    constructor(world) {
      this.world = world;
      this.sprites = HH.assets.CLOUD_SET.map((k, i) => HH.assets.cloud(i));
      this.items = [];
      const n = HH.config.clouds > 0 ? Math.min(14, HH.config.clouds * 2 + 3) : 0;      // a real cloud cover, more with a higher setting
      for (let i = 0; i < n; i++) {
        const sp = this.sprites[i % this.sprites.length], wisp = sp.kind === 'wisp', sc = wisp ? R(1.8, 2.8) : sp.kind === 'big' ? R(1.2, 2.2) : R(0.9, 1.7);
        this.items.push({ sp, sc, x: world.x0 - 1200 + Math.random() * (world.x1 - world.x0 + 1200), y: wisp ? R(120, 760) : R(-200, 420), v: R(4, 13) / (sc * 0.4), a: wisp ? R(0.5, 0.8) : R(0.62, 0.92) });
      }
      this.items.sort((p, q) => p.sc - q.sc);                                            // small (far) clouds first
    }
    update(dt) {
      const w = this.world;
      for (const c of this.items) { c.x += c.v * dt; if (c.x > w.x1 + 200) c.x = w.x0 - c.sp.w * c.sc - R(0, 800); }
    }
    draw(g, flash) {
      for (const c of this.items) {
        const dw = c.sp.w * c.sc, dh = c.sp.h * c.sc;
        if (c.x > this.world.x1 + 50 || c.x + dw < this.world.x0 - 50) continue;
        g.globalAlpha = c.a; g.drawImage(c.sp.base, c.x, c.y, dw, dh);
        if (flash > 0.02) { g.globalCompositeOperation = 'lighter'; g.globalAlpha = Math.min(1, c.a * flash * 0.9); g.drawImage(c.sp.glow, c.x, c.y, dw, dh); g.globalCompositeOperation = 'source-over'; }
      }
      g.globalAlpha = 1;
    }
  };

  // ------------------------------------------------------------------ ground fog
  A.FogBank = class {
    constructor(world, count, band) { // band 'back' (behind the tree/fence layer) or 'front'
      this.world = world;
      this.sprites = [HH.assets.fog(1), HH.assets.fog(2), HH.assets.fog(3)];
      this.items = [];
      for (let i = 0; i < count; i++) {
        const sc = band === 'back' ? R(1.0, 1.7) : R(1.4, 2.4);
        this.items.push({
          sp: this.sprites[i % 3], sc,
          x: world.x0 + Math.random() * (world.x1 - world.x0), y: band === 'back' ? R(1560, 1700) : R(1880, 2020),
          v: R(8, 28) * (Math.random() < 0.85 ? 1 : -0.6), ph: R(0, TAU), a: band === 'back' ? R(0.18, 0.32) : R(0.12, 0.26),
        });
      }
    }
    update(dt) {
      const w = this.world;
      for (const f of this.items) {
        f.x += f.v * dt; const fw = 1400 * f.sc;
        if (f.v > 0 && f.x > w.x1 + 100) f.x = w.x0 - fw; else if (f.v < 0 && f.x + fw < w.x0 - 100) f.x = w.x1;
      }
    }
    draw(g, t) {
      for (const f of this.items) {
        g.globalAlpha = f.a * (0.7 + 0.3 * Math.sin(t * 0.25 + f.ph));
        g.drawImage(f.sp, f.x, f.y + Math.sin(t * 0.1 + f.ph) * 12, 1400 * f.sc, 320 * f.sc);
      }
      g.globalAlpha = 1;
    }
  };

  // ------------------------------------------------------------------ flickering windows + jack-o'-lanterns
  A.HouseLights = class {
    constructor(layout, glow) {
      this.glow = glow; this.layout = layout;
      this.lights = layout.windows.filter((w) => !w.never).map((w, i) => {
        const p = HH.scenery.shapePath(w), m = new Path2D();
        const round = w.shape === 'round';
        const left = round ? w.x - w.w / 2 : w.x, top = round ? w.y - w.w / 2 : w.y, h = round ? w.w : w.h;
        const cx = left + w.w / 2, cy = top + h / 2;
        for (let k = 1; k < (w.cols || 1); k++) { m.moveTo(left + (w.w * k) / w.cols, top); m.lineTo(left + (w.w * k) / w.cols, top + h); }
        for (let k = 1; k < (w.rows || 1); k++) { m.moveTo(left, top + (h * k) / w.rows); m.lineTo(left + w.w, top + (h * k) / w.rows); }
        const on = !w.dark || !!w.always;
        return { w, p, m, cx, cy, top, h, ph: i * 1.7 + 0.4, sp: R(1.4, 3.2), blinky: i % 3 === 1, always: !!w.always, on, level: on ? 1 : 0, timer: R(4, 26) };
      });
      this.pumpkins = !HH.config.pumpkins ? [] : layout.pumpkins.map((p, i) => ({ ...p, ph: i * 2.9 }));
      // The wide ground-floor window left of the door is the classic scene's study: a scholar reading by candlelight.
      const wide = this.lights.filter((l) => l.w.shape === 'rect' && l.w.cols === 3).sort((a, b) => a.w.x - b.w.x)[0];
      if (wide) { wide.study = true; wide.always = true; wide.on = false; wide.level = 0; }
      this.st = { state: 'dark', t: R(6, 14), level: 0 };
    }
    /** Study cycle like the classic: dark, the light fades up on the man reading, the candle flickers, then it fades out. */
    updateStudy(dt) {
      const st = this.st; st.t -= dt;
      switch (st.state) {
        case 'dark': if (st.t <= 0) { st.state = 'in'; st.t = 1.4; } break;
        case 'in': st.level = 1 - Math.max(0, st.t) / 1.4; if (st.t <= 0) { st.state = 'hold'; st.t = R(7, 11); st.level = 1; } break;
        case 'hold': if (st.t <= 0) { st.state = 'out'; st.t = 1.4; } break;
        default: st.level = Math.max(0, st.t) / 1.4; if (st.t <= 0) { st.state = 'dark'; st.t = R(18, 35); st.level = 0; }
      }
    }
    update(dt) {
      this.updateStudy(dt);
      // Lights come on and go off one window at a time, fading smoothly; always 3-7 windows lit.
      let lit = 0; for (const l of this.lights) if (l.on && !l.always) lit++;
      for (const l of this.lights) {
        if (l.always) continue;
        l.timer -= dt;
        if (l.timer <= 0) {
          if (l.on) { if (lit > 3) { l.on = false; lit--; l.timer = R(8, 35); } else l.timer = R(3, 8); }
          else { if (lit < 7) { l.on = true; lit++; l.timer = R(15, 45); } else l.timer = R(3, 8); }
        }
      }
      for (const l of this.lights) { if (l.study) l.level = this.st.level; else l.level += ((l.on ? 1 : 0) - l.level) * Math.min(1, dt / 0.9); }
    }
    flicker(l, t) {
      if (!HH.config.flicker) return 0.9;
      let f = 0.86 + 0.07 * Math.sin(t * l.sp + l.ph) + 0.04 * Math.sin(t * l.sp * 2.3 + l.ph * 1.7) + 0.03 * Math.sin(t * 17 + l.ph * 3);
      if (l.blinky && Math.sin(t * 0.21 + l.ph * 5) > 0.985) f *= 0.25 + 0.75 * Math.abs(Math.sin(t * 40)); // candle gutters out
      return f;
    }
    draw(g, t) {
      for (const l of this.lights) {
        if (l.level < 0.01) continue;
        const f = this.flicker(l, t) * l.level, w = l.w;
        const gw = Math.max(w.w * 3.2, 200), gh = Math.max(l.h * 2.2, 200);
        g.globalCompositeOperation = 'lighter'; g.globalAlpha = f * 0.5;
        g.drawImage(this.glow, l.cx - gw / 2, l.cy - gh / 2, gw, gh);
        g.globalCompositeOperation = 'source-over'; g.globalAlpha = f;
        if (l.study) this.drawStudy(g, l, t, l.level);
        else {
          const gr = g.createLinearGradient(0, l.top, 0, l.top + l.h);
          gr.addColorStop(0, '#fff0a0'); gr.addColorStop(0.55, '#ffd04a'); gr.addColorStop(1, '#f39a1e');
          g.fillStyle = gr; g.fill(l.p);
        }
        g.globalAlpha = 1; g.strokeStyle = HH.scenery.TRIM; g.lineWidth = 3.5 * HH.scenery.K; g.stroke(l.m);
        g.lineWidth = 11; g.stroke(l.p);
      }
      for (const p of this.pumpkins) this.drawPumpkin(g, p, t);
    }
    /** Vector redraw of the classic study window (sprite 8802): wardrobe, bookcases, the rim-lit scholar, a candle and a carved bench. */
    drawStudy(g, l, t, a) {
      // Redrawn from the classic study window: three panes split by blue mullions. A wardrobe and a bookcase on the left, the scholar
      // (a black cloak rim-lit in gold, head bowed, profile facing right) in the middle, a tall bookcase with a candlestick and a carved bench on the right.
      const { x, y, w: W, h: H } = l.w, u = W / 156, fl = 0.86 + 0.09 * Math.sin(t * 9.3) + 0.05 * Math.sin(t * 23.1 + 1) + 0.03 * Math.sin(t * 41);
      const P = (fx, fy) => [x + fx * W, y + fy * H];
      const rect = (fx0, fy0, fx1, fy1, fill) => { g.fillStyle = fill; g.fillRect(x + fx0 * W, y + fy0 * H, (fx1 - fx0) * W, (fy1 - fy0) * H); };
      const poly = (pts, fill) => { g.fillStyle = fill; g.beginPath(); pts.forEach((q, i) => { const p = P(q[0], q[1]); if (i) g.lineTo(p[0], p[1]); else g.moveTo(p[0], p[1]); }); g.closePath(); g.fill(); };
      const trace = (pts, close) => {                                  // path through the midpoints of the points = a smooth outline
        const q = pts.map((f) => P(f[0], f[1])), n = q.length;
        if (close) { g.moveTo((q[n - 1][0] + q[0][0]) / 2, (q[n - 1][1] + q[0][1]) / 2); for (let i = 0; i < n; i++) { const b = q[(i + 1) % n]; g.quadraticCurveTo(q[i][0], q[i][1], (q[i][0] + b[0]) / 2, (q[i][1] + b[1]) / 2); } }
        else { g.moveTo(q[0][0], q[0][1]); for (let i = 1; i < n - 1; i++) g.quadraticCurveTo(q[i][0], q[i][1], (q[i][0] + q[i + 1][0]) / 2, (q[i][1] + q[i + 1][1]) / 2); g.lineTo(q[n - 1][0], q[n - 1][1]); }
      };
      const vgrad = (fy0, fy1, stops) => { const gr = g.createLinearGradient(0, y + fy0 * H, 0, y + fy1 * H); stops.forEach((s) => gr.addColorStop(s[0], s[1])); return gr; };
      if (!this.books) {
        const r = HH.rng(77), pal = ['#7a3a22', '#35524a', '#9a7030', '#4c3a5a', '#a67e38', '#2e4560', '#6a2a26', '#4e5a34', '#b49a62', '#5a6a78'];
        this.books = [];
        for (const [bx0, bx1, rows] of [[0.175, 0.30, [0.20, 0.35, 0.50]], [0.715, 0.965, [0.20, 0.34, 0.48]]]) for (const base of rows) {
          let bx = bx0 + 0.006; while (bx < bx1 - 0.02) { const bw = 0.012 + r() * 0.02, bh = 0.07 + r() * 0.05; this.books.push({ x: bx, base, w: bw, h: bh, c: pal[(r() * pal.length) | 0], lean: r() < 0.08 }); bx += bw + 0.002; }
        }
      }
      g.save(); g.clip(l.p); g.globalAlpha = a;
      // ---- the room: dark wood, warm toward the floor
      rect(0, 0, 1, 1, vgrad(0, 1, [[0, '#120a06'], [0.55, '#2a190c'], [0.8, '#3b230f'], [1, '#2a170a']]));
      rect(0, 0, 1, 0.07, '#4a3321'); rect(0, 0.07, 1, 0.085, '#1a0f08');                                           // cornice
      // left pane: a tall wardrobe door and a small bookcase
      rect(0.01, 0.1, 0.17, 0.92, vgrad(0.1, 0.92, [[0, '#4a2f1e'], [1, '#2e1b10']]));
      rect(0.03, 0.14, 0.15, 0.5, '#3b2416'); rect(0.03, 0.54, 0.15, 0.88, '#3b2416');
      g.strokeStyle = '#5a3a24'; g.lineWidth = 0.8 * u; g.strokeRect(x + 0.03 * W, y + 0.14 * H, 0.12 * W, 0.36 * H); g.strokeRect(x + 0.03 * W, y + 0.54 * H, 0.12 * W, 0.34 * H);
      rect(0.17, 0.12, 0.30, 0.64, '#150d07');
      // right pane: tall bookcase
      rect(0.70, 0.085, 0.985, 0.66, '#1b1008'); rect(0.935, 0.085, 0.985, 0.7, '#35210f');
      for (const sy of [0.2, 0.35, 0.5, 0.64]) { rect(0.175, sy + 0.0, 0.30, sy + 0.015, '#4d3016'); rect(0.715, sy, 0.935, sy + 0.015, '#4d3016'); }
      for (const b of this.books) {
        g.fillStyle = b.c; const bx = x + b.x * W, by = y + (b.base - b.h) * H;
        if (b.lean) { g.save(); g.translate(bx + b.w * W, y + b.base * H); g.rotate(-0.28); g.fillRect(-b.w * W, -b.h * H, b.w * W, b.h * H); g.restore(); }
        else g.fillRect(bx, by, b.w * W, b.h * H);
        g.fillStyle = 'rgba(0,0,0,0.38)'; g.fillRect(bx, by, b.w * W * 0.28, b.h * H);
        g.fillStyle = 'rgba(255,215,140,0.35)'; g.fillRect(bx + b.w * W * 0.1, by + b.h * H * 0.18, b.w * W * 0.7, 0.8 * u);
      }
      // middle pane: dark arched alcove behind the scholar
      poly([[0.35, 0.085], [0.65, 0.085], [0.65, 0.5], [0.35, 0.5]], vgrad(0.085, 0.5, [[0, '#2a190d'], [1, '#1c1008']]));
      g.fillStyle = '#4a3020'; g.beginPath(); const a0 = P(0.37, 0.4); g.moveTo(a0[0], a0[1]); const a1 = P(0.5, 0.0), a2 = P(0.63, 0.4); g.quadraticCurveTo(a1[0], a1[1], a2[0], a2[1]); g.lineTo(a2[0], y + 0.5 * H); g.lineTo(a0[0], y + 0.5 * H); g.closePath(); g.globalAlpha = a * 0.5; g.fill(); g.globalAlpha = a;
      // floor + desk glowing amber in the candlelight
      rect(0, 0.76, 1, 1, vgrad(0.76, 1, [[0, '#d99a2c'], [0.18, '#b9741c'], [0.6, '#7e4a16'], [1, '#4c2a0e']]));
      rect(0, 0.74, 1, 0.765, '#f0b84a');
      poly([[0.76, 0.93], [1.0, 0.84], [1.0, 1.0], [0.7, 1.0]], 'rgba(120,36,24,0.7)');                              // rug
      g.strokeStyle = 'rgba(70,35,8,0.45)'; g.lineWidth = 0.7 * u;
      for (let k = 1; k < 5; k++) { const p = P(0, 0.76 + k * 0.05), q = P(1, 0.76 + k * 0.05); g.beginPath(); g.moveTo(p[0], p[1]); g.lineTo(q[0], q[1]); g.stroke(); }
      // desk clutter: a teal cloth, open book, brass inkwell
      poly([[0.45, 0.66], [0.64, 0.66], [0.66, 0.74], [0.44, 0.74]], '#356a62');
      poly([[0.47, 0.64], [0.6, 0.64], [0.61, 0.69], [0.46, 0.69]], '#ddc88c'); rect(0.532, 0.64, 0.536, 0.69, 'rgba(80,50,20,0.7)');
      g.fillStyle = '#c99a30'; g.beginPath(); g.ellipse(...P(0.43, 0.74), 3.2 * u, 2 * u, 0, 0, TAU); g.fill();
      // carved bench (right)
      rect(0.775, 0.62, 0.97, 0.7, '#d8a238'); rect(0.78, 0.7, 0.965, 0.77, '#c08a2c');
      g.fillStyle = '#24130a';
      for (const cx of [0.82, 0.87, 0.92]) { g.beginPath(); const c0 = P(cx, 0.635), c1 = P(cx, 0.69); g.moveTo(c0[0] - 2.4 * u, c0[1]); g.lineTo(c0[0] + 2.4 * u, c0[1]); g.quadraticCurveTo(c0[0] - 0.4 * u, (c0[1] + c1[1]) / 2, c1[0] + 3 * u, c1[1]); g.lineTo(c1[0] - 3 * u, c1[1]); g.quadraticCurveTo(c0[0] + 0.4 * u, (c0[1] + c1[1]) / 2, c0[0] - 2.4 * u, c0[1]); g.fill(); }
      rect(0.775, 0.60, 0.97, 0.625, '#e8b44a'); rect(0.785, 0.77, 0.80, 0.9, '#8a5a1c'); rect(0.94, 0.77, 0.955, 0.9, '#8a5a1c');
      // candle on a brass stand (right pane)
      const cx = x + 0.785 * W, top = y + 0.36 * H;
      g.fillStyle = '#d6a43a'; g.beginPath(); g.ellipse(cx, y + 0.585 * H, 8 * u, 2.6 * u, 0, 0, TAU); g.fill();
      g.fillRect(cx - 1.5 * u, top + 0.06 * H, 3 * u, 0.17 * H); g.beginPath(); g.ellipse(cx, top + 0.1 * H, 3.6 * u, 1.6 * u, 0, 0, TAU); g.fill();
      g.fillStyle = '#efe2b0'; g.fillRect(cx - 2.5 * u, top - 0.02 * H, 5 * u, 0.09 * H);
      const fh = (9 + 2 * Math.sin(t * 13) + 1.5 * Math.sin(t * 29)) * u, sway = Math.sin(t * 7.3) * 1.5 * u, ft = top - 0.02 * H;
      g.fillStyle = `rgba(230,50,20,${(0.95 * fl).toFixed(3)})`; g.beginPath(); g.moveTo(cx - 3.2 * u, ft); g.quadraticCurveTo(cx - 3.4 * u, ft - fh * 0.5, cx + sway, ft - fh); g.quadraticCurveTo(cx + 3.4 * u, ft - fh * 0.5, cx + 3.2 * u, ft); g.closePath(); g.fill();
      g.fillStyle = `rgba(255,220,90,${(0.97 * fl).toFixed(3)})`; g.beginPath(); g.moveTo(cx - 1.7 * u, ft); g.quadraticCurveTo(cx - 1.7 * u, ft - fh * 0.3, cx + sway * 0.6, ft - fh * 0.62); g.quadraticCurveTo(cx + 1.7 * u, ft - fh * 0.3, cx + 1.7 * u, ft); g.closePath(); g.fill();
      // ---- candle glow washing over the room
      g.globalCompositeOperation = 'lighter';
      let gr = g.createRadialGradient(cx, ft, 1.5 * u, cx, ft, W * 0.72); gr.addColorStop(0, `rgba(255,170,60,${(0.34 * fl).toFixed(3)})`); gr.addColorStop(1, 'rgba(255,140,40,0)');
      g.fillStyle = gr; g.fillRect(x, y, W, H);
      g.globalCompositeOperation = 'source-over';
      // ---- the scholar: black cloak sweeping up from the lower left, bowed head and beard in profile, one hand resting on the desk
      g.fillStyle = vgrad(0.1, 1, [[0, '#0a0608'], [1, '#020103']]); g.beginPath(); trace([[0.02, 1.0], [0.02, 0.86], [0.08, 0.68], [0.17, 0.52], [0.27, 0.4], [0.34, 0.35], [0.375, 0.29], [0.385, 0.2], [0.41, 0.15], [0.46, 0.125], [0.52, 0.125], [0.565, 0.15], [0.59, 0.2], [0.605, 0.27], [0.595, 0.31], [0.61, 0.335], [0.59, 0.37], [0.555, 0.385], [0.545, 0.43], [0.505, 0.47], [0.5, 0.52], [0.54, 0.57], [0.6, 0.57], [0.64, 0.545], [0.65, 0.6], [0.6, 0.66], [0.52, 0.69], [0.47, 0.72], [0.47, 0.8], [0.5, 0.86], [0.44, 0.9], [0.36, 0.88], [0.32, 0.95], [0.3, 1.0]], true); g.fill();
      g.lineCap = 'round'; g.lineJoin = 'round'; const rimA = (0.96 * fl).toFixed(3);
      const rim = (arr, w, col) => { g.strokeStyle = col || `rgba(242,178,40,${rimA})`; g.lineWidth = (w || 1.0) * u; g.beginPath(); trace(arr, false); g.stroke(); };
      rim([[0.47, 0.13], [0.53, 0.13], [0.57, 0.16], [0.595, 0.21], [0.608, 0.27], [0.597, 0.31], [0.612, 0.335], [0.595, 0.365], [0.56, 0.385]]);   // brow, nose, lips, beard
      rim([[0.52, 0.2], [0.55, 0.22], [0.57, 0.26]], 0.8);                                                                               // cheek and eye socket
      rim([[0.56, 0.385], [0.545, 0.43], [0.505, 0.47], [0.5, 0.52], [0.54, 0.57]]);                                                       // chest and sleeve
      rim([[0.54, 0.57], [0.6, 0.57], [0.64, 0.545]], 1.1);                                                                              // hand on the book
      rim([[0.47, 0.72], [0.47, 0.8], [0.5, 0.86]], 0.8);                                                                                // knee
      g.fillStyle = `rgba(255,214,110,${rimA})`; g.beginPath(); g.arc(...P(0.568, 0.245), 0.7 * u, 0, TAU); g.fill();
      rim([[0.2, 0.62], [0.26, 0.74], [0.3, 0.9]], 0.7, 'rgba(150,90,20,0.35)'); rim([[0.38, 0.5], [0.4, 0.66], [0.43, 0.84]], 0.7, 'rgba(150,90,20,0.3)');   // folds of the cloak
      rim([[0.385, 0.2], [0.41, 0.15], [0.46, 0.125]], 0.8, `rgba(190,130,30,${rimA})`);                                                  // hair
      rim([[0.08, 0.68], [0.17, 0.52], [0.27, 0.4]], 0.8, 'rgba(160,100,24,0.55)');                                                         // back, only a hint of light
      // blue mullions between the panes, as in the original
      for (const [m0, m1] of [[0.30, 0.35], [0.648, 0.70]]) {
        gr = g.createLinearGradient(x + m0 * W, 0, x + m1 * W, 0); gr.addColorStop(0, '#6b82c0'); gr.addColorStop(0.5, '#4d62a0'); gr.addColorStop(1, '#3a4a82');
        g.fillStyle = gr; g.fillRect(x + m0 * W, y, (m1 - m0) * W, H);
      }
      // darker edges so it feels like a deep room
      gr = g.createLinearGradient(x, 0, x + W, 0); gr.addColorStop(0, 'rgba(0,0,0,0.4)'); gr.addColorStop(0.12, 'rgba(0,0,0,0)'); gr.addColorStop(0.9, 'rgba(0,0,0,0)'); gr.addColorStop(1, 'rgba(0,0,0,0.35)');
      g.fillStyle = gr; g.fillRect(x, y, W, H);
      g.restore(); g.globalAlpha = 1;
    }
    drawPumpkin(g, p, t) {
      const f = 0.85 + 0.1 * Math.sin(t * 9 + p.ph) + 0.05 * Math.sin(t * 23 + p.ph * 2), r = p.r;
      g.save(); g.translate(p.x, p.y - r * 0.9);
      g.globalCompositeOperation = 'lighter'; g.globalAlpha = f * 0.55; g.drawImage(this.glow, -r * 3, -r * 3, r * 6, r * 6);
      g.globalCompositeOperation = 'source-over'; g.globalAlpha = 1;
      const gr = g.createRadialGradient(-r * 0.3, -r * 0.3, r * 0.1, 0, 0, r * 1.3);
      gr.addColorStop(0, '#ff9a2a'); gr.addColorStop(1, '#9c3c0a');
      g.fillStyle = gr; g.strokeStyle = '#0a1230'; g.lineWidth = 5;
      g.beginPath(); g.ellipse(0, 0, r * 1.2, r * 0.95, 0, 0, TAU); g.fill(); g.stroke();
      g.strokeStyle = 'rgba(90,30,0,0.5)'; g.lineWidth = 3;
      for (const k of [-0.7, -0.35, 0.35, 0.7]) { g.beginPath(); g.ellipse(0, 0, r * 1.2 * Math.abs(k), r * 0.95, 0, -Math.PI / 2, Math.PI / 2, k < 0); g.stroke(); }
      g.fillStyle = '#3a4a1e'; g.fillRect(-4, -r * 1.12, 9, r * 0.28);
      g.globalAlpha = f; g.fillStyle = '#ffe680';
      g.beginPath(); g.moveTo(-r * 0.62, -r * 0.1); g.lineTo(-r * 0.2, -r * 0.1); g.lineTo(-r * 0.42, -r * 0.42); g.closePath(); g.fill();
      g.beginPath(); g.moveTo(r * 0.2, -r * 0.1); g.lineTo(r * 0.62, -r * 0.1); g.lineTo(r * 0.42, -r * 0.42); g.closePath(); g.fill();
      g.beginPath(); g.moveTo(-r * 0.6, r * 0.22);
      for (let i = 0; i <= 6; i++) g.lineTo(-r * 0.6 + i * r * 0.2, r * (i & 1 ? 0.5 : 0.24));
      g.lineTo(r * 0.6, r * 0.24); g.closePath(); g.fill();
      g.restore(); g.globalAlpha = 1;
    }
  };

  // ------------------------------------------------------------------ bats
  // Realistic bat silhouette: arm bone up to a wrist, long swept tip, and a scalloped trailing edge between the finger tips.
  function wingPath(g, side, f) {
    g.save(); g.scale(side, 1); g.beginPath();
    const S = [5, -5], W = [40, -10 - 30 * f], T = [104, 6 - 74 * f];
    const F = [[86, 30 - 44 * f], [58, 36 - 22 * f], [32, 30 - 8 * f]], B = [6, 22];
    g.moveTo(S[0], S[1]);
    g.quadraticCurveTo(22, -22 - 20 * f, W[0], W[1]);                       // leading edge to the wrist
    g.quadraticCurveTo(66, W[1] - 8 - 14 * f, T[0], T[1]);                  // long swept tip
    let p = T;
    for (const q of F.concat([B])) {                                        // scallops, pulled toward the wrist
      const mx = (p[0] + q[0]) / 2, my = (p[1] + q[1]) / 2;
      g.quadraticCurveTo(mx + (W[0] - mx) * 0.3, my + (W[1] - my) * 0.3, q[0], q[1]); p = q;
    }
    g.closePath(); g.fill(); g.stroke();
    g.fillStyle = 'rgba(255,255,255,0.055)'; g.beginPath();                 // faint membrane fold, like the paper-cut reference
    g.moveTo(S[0], S[1]); g.lineTo(W[0], W[1]); g.lineTo(F[1][0], F[1][1]); g.lineTo(B[0], B[1]); g.closePath(); g.fill();
    g.restore();
  }
  function drawBat(g, span, f, eyes) {
    const s = span / 208;
    g.save(); g.scale(s, s);
    g.fillStyle = '#1c130b'; g.strokeStyle = 'rgba(214,176,116,0.4)'; g.lineWidth = 2.2; g.lineJoin = 'round'; // faint moonlit rim so bats read against dark trees
    wingPath(g, 1, f); wingPath(g, -1, f);
    g.beginPath(); g.moveTo(-6, 22); g.lineTo(0, 36); g.lineTo(6, 22); g.closePath(); g.fill();  // tail
    g.beginPath(); g.moveTo(0, -12); g.bezierCurveTo(9, -6, 8, 14, 0, 26); g.bezierCurveTo(-8, 14, -9, -6, 0, -12); g.fill(); g.stroke();   // body
    g.beginPath(); g.ellipse(0, -14, 6.5, 7.2, 0, 0, TAU); g.fill(); g.stroke();                  // head
    g.beginPath(); g.moveTo(-6.5, -17); g.lineTo(-7.5, -33); g.lineTo(-1, -21); g.closePath(); g.fill();   // pointed ears
    g.beginPath(); g.moveTo(6.5, -17); g.lineTo(7.5, -33); g.lineTo(1, -21); g.closePath(); g.fill();
    if (eyes) { g.fillStyle = '#e84ad8'; g.fillRect(-4.2, -16, 2.6, 2.6); g.fillRect(1.6, -16, 2.6, 2.6); }   // the classic bats' magenta eyes
    g.restore();
  }

  A.BatFlocks = class {
    constructor(world) {
      this.world = world; this.flocks = [];
      const c = HH.config, n = c.batFlocks;
      for (let i = 0; i < n; i++) this.flocks.push(this.makeFlock(Math.round(R(c.batFlockSize[0], c.batFlockSize[1])), R(0.3, 0.95), false, true));
      for (let i = 0; i < c.batLoners; i++) this.flocks.push(this.makeFlock(1, R(0.25, 1), false, true));
      if (c.batBurst) this.flocks.push(this.makeFlock(Math.round(R(7, 11)), 0.5, true, false)); // burst from the centre dormer
    }
    makeFlock(n, z, belfry, initial) {
      const f = { n, z, belfry, bats: [], wait: 0 };
      for (let i = 0; i < n; i++) f.bats.push({ dx: i * R(40, 90), dy: R(-110, 110) * (n > 1 ? 1 : 0), mz: z * R(0.8, 1.15), ph: R(0, TAU), fr: R(0, 1) });
      this.reset(f, initial);
      return f;
    }
    reset(f, initial) {
      const w = this.world, c = HH.config;
      f.dir = Math.random() < 0.5 ? -1 : 1;
      const L = HH.scenery.layout;
      f.startX = f.belfry ? L.belfry.x : (f.dir > 0 ? w.x0 - 300 : w.x1 + 300);
      f.endX = f.dir > 0 ? w.x1 + 300 : w.x0 - 300;
      f.speed = R(260, 520) * (0.55 + 0.6 * f.z) * (f.belfry ? 0.9 : 1);
      f.baseY = f.belfry ? L.belfry.y : R(240, 1000);
      f.arcH = f.belfry ? R(420, 760) : R(60, 300);
      f.amp = R(18, 60); f.freq = R(0.0018, 0.0042); f.ph = R(0, TAU);
      f.dist = 0; f.total = Math.abs(f.endX - f.startX);
      if (f.belfry) { f.wait = R(c.belfryBurstEvery[0], c.belfryBurstEvery[1]) * (initial ? R(0.3, 0.9) : 1); f.active = false; }
      else if (initial) { f.dist = f.total * R(0.05, 0.85); f.active = true; }
      else { f.wait = R(1, 10); f.active = false; }
    }
    pathY(f, x) {
      const p = clamp(Math.abs(x - f.startX) / f.total, 0, 1);
      return f.baseY - f.arcH * Math.sin(Math.PI * p) + f.amp * Math.sin(f.freq * x + f.ph);
    }
    update(dt, t) {
      for (const f of this.flocks) {
        if (!f.active) { f.wait -= dt; if (f.wait <= 0) { f.active = true; f.dist = 0; } continue; }
        f.dist += f.speed * (1 + 0.15 * Math.sin(t * 0.8 + f.ph)) * dt;
        const tail = f.bats[f.bats.length - 1].dx;
        if (f.dist - tail > f.total + 100) { this.reset(f, false); if (f.belfry) f.wait = R(HH.config.belfryBurstEvery[0], HH.config.belfryBurstEvery[1]); }
      }
    }
    /** near=false draws distant bats (behind the house), near=true the close ones. */
    draw(g, t, near) {
      for (const f of this.flocks) {
        if (!f.active) continue;
        for (const b of f.bats) {
          const d = f.dist - b.dx; if (d < 0) continue;
          const x = f.startX + f.dir * d;
          if ((b.mz >= 0.5) !== near) continue;
          const yPath = this.pathY(f, x), slope = (this.pathY(f, x + f.dir * 12) - yPath) / 12;
          const y = yPath + b.dy + Math.sin(t * 2.6 + b.ph) * 14;
          const grow = f.belfry ? clamp(0.25 + d / 500, 0.25, 1) : 1;
          const span = (56 + 230 * Math.pow(b.mz, 1.15)) * grow;
          const rate = 6.5 + 6 * (1 - b.mz), amp = 0.78 + 0.22 * Math.sin(t * 0.7 + b.ph);
          const flap = Math.sin(t * rate * TAU * 0.5 + b.ph) * amp;
          g.save(); g.translate(x, y); g.rotate(Math.atan(slope) * 0.25 * f.dir);
          drawBat(g, span, flap, span > 80);
          g.restore();
        }
      }
    }
  };

  // ------------------------------------------------------------------ witches (+ spark trail)
  A.Sparks = class {
    constructor(glow) { this.glow = glow; this.p = []; }
    emit(x, y, vx, size) {
      if (this.p.length > 260) return;
      this.p.push({ x, y, vx: vx * 0.15 + R(-25, 25), vy: R(-20, 40), life: 0, max: R(0.8, 1.9), s: size * R(0.5, 1.1) });
    }
    update(dt) {
      for (let i = this.p.length - 1; i >= 0; i--) {
        const s = this.p[i]; s.life += dt; s.x += s.vx * dt; s.y += s.vy * dt; s.vy += 40 * dt;
        if (s.life >= s.max) this.p.splice(i, 1);
      }
    }
    draw(g) {
      g.globalCompositeOperation = 'lighter';
      for (const s of this.p) {
        const k = 1 - s.life / s.max; g.globalAlpha = k * k * 0.9;
        const r = s.s * (0.4 + 0.6 * k) * 9; g.drawImage(this.glow, s.x - r, s.y - r, r * 2, r * 2);
      }
      g.globalAlpha = 1; g.globalCompositeOperation = 'source-over';
    }
  };

  A.Witch = class {
    constructor(world, idx, sparks, glow) {
      this.world = world; this.idx = idx; this.sparks = sparks; this.glow = glow;
      this.reset(true);
    }
    reset(initial) {
      const w = this.world, c = HH.config;
      this.dir = Math.random() < 0.5 ? -1 : 1;
      this.z = this.idx === 0 ? 0.62 : R(0.35, 1);
      this.sc = 0.55 + 0.95 * this.z;
      this.speed = R(c.witchSpeed[0], c.witchSpeed[1]) * (0.6 + 0.6 * this.z);
      // witch #0 always glides across the moon; the others take random altitudes
      this.baseY = this.idx === 0 ? c.moon.y + R(-70, 70) : R(200, 880);
      this.bobA = R(25, 55); this.bobF = R(0.35, 0.7); this.ph = R(0, TAU);
      const span = w.x1 - w.x0 + 800;
      this.prog = initial ? ((this.idx + R(0.1, 0.9)) / HH.config.witches) * span : 0;
      this.span = span; this.wait = initial ? 0 : R(2, 12);
      this.x = this.dir > 0 ? w.x0 - 400 + this.prog : w.x1 + 400 - this.prog;
      this.y = this.baseY; this.tilt = 0;
    }
    update(dt, t) {
      if (this.wait > 0) { this.wait -= dt; return; }
      this.prog += this.speed * dt;
      const w = this.world;
      this.x = this.dir > 0 ? w.x0 - 400 + this.prog : w.x1 + 400 - this.prog;
      const bob = Math.sin(t * this.bobF + this.ph);
      this.y = this.baseY + bob * this.bobA;
      const vy = Math.cos(t * this.bobF + this.ph) * this.bobF * this.bobA;
      this.tilt = Math.atan2(vy, this.speed) * this.dir * 2.2 + Math.sin(t * 1.3 + this.ph) * 0.03;
      if (this.prog > this.span) this.reset(false);
      // embers from the bristles
      if (Math.random() < dt * 34 * this.sc) {
        const lx = -205 * this.sc * this.dir, ly = 0;
        const c = Math.cos(this.tilt), s = Math.sin(this.tilt);
        this.sparks.emit(this.x + lx * c - ly * s, this.y + lx * s + ly * c, -this.dir * this.speed, this.sc);
      }
    }
    draw(g, t, near) {
      if (this.wait > 0 || (this.z >= 0.72) !== near) return;
      const sc = this.sc, w1 = Math.sin(t * 5.5 + this.ph), w2 = Math.sin(t * 7.3 + this.ph * 2);
      const FILL = '#120b28', RIM = 'rgba(150,172,255,0.6)', part = (fn) => { g.beginPath(); fn(); g.fill(); g.stroke(); };
      g.save(); g.translate(this.x, this.y); g.rotate(this.tilt); g.scale(this.dir * sc, sc);
      g.lineJoin = 'round'; g.lineCap = 'round'; g.fillStyle = FILL; g.strokeStyle = RIM; g.lineWidth = 2.5;

      // broom: handle, bristles, lantern
      g.strokeStyle = '#3a2a20'; g.lineWidth = 9; g.beginPath(); g.moveTo(-120, 4); g.lineTo(138, -10); g.stroke();
      g.strokeStyle = 'rgba(160,180,255,0.35)'; g.lineWidth = 2; g.beginPath(); g.moveTo(-120, 0); g.lineTo(138, -14); g.stroke();
      g.fillStyle = '#2c2018'; g.strokeStyle = RIM; g.lineWidth = 2.5;
      part(() => { g.moveTo(-116, -4); g.quadraticCurveTo(-170, -34 + w1 * 4, -212, -30 + w2 * 5); g.lineTo(-226 + w1 * 3, 4); g.lineTo(-212, 38 + w2 * 5); g.quadraticCurveTo(-170, 20, -116, 12); g.closePath(); });
      g.strokeStyle = 'rgba(0,0,0,0.5)'; g.lineWidth = 2;
      for (let i = -3; i <= 3; i++) { g.beginPath(); g.moveTo(-120, 4 + i * 1.5); g.lineTo(-218 + w1 * 2, 4 + i * 10); g.stroke(); }
      g.strokeStyle = '#6b5a48'; g.lineWidth = 5; g.beginPath(); g.moveTo(-134, -6); g.lineTo(-134, 14); g.stroke(); // binding

      const sw = Math.sin(t * 2.1 + this.ph) * 0.12;
      g.save(); g.translate(-72, 0); g.rotate(sw);
      g.strokeStyle = '#4a3a2a'; g.lineWidth = 2; g.beginPath(); g.moveTo(0, 0); g.lineTo(0, 24); g.stroke();
      g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.75 + 0.2 * Math.sin(t * 11 + this.ph);
      g.drawImage(this.glow, -70, -46 + 24, 140, 140);
      g.globalCompositeOperation = 'source-over'; g.globalAlpha = 1;
      g.fillStyle = '#ffb648'; g.fillRect(-7, 24, 14, 18); g.strokeStyle = '#2a1c08'; g.lineWidth = 2.5; g.strokeRect(-7, 24, 14, 18);
      g.restore();

      g.fillStyle = FILL; g.strokeStyle = RIM; g.lineWidth = 2.5;
      // cape (behind body)
      part(() => { g.moveTo(8, -58); g.bezierCurveTo(-40, -72 + w1 * 5, -100 + w2 * 6, -46 + w1 * 8, -146 + w2 * 8, 4 + w1 * 10);
        g.lineTo(-118 + w1 * 6, 14 + w2 * 5); g.lineTo(-104 + w2 * 5, 34 + w1 * 6); g.lineTo(-70, 18 + w2 * 3); g.lineTo(-52, 32 + w1 * 4); g.lineTo(-14, 6); g.closePath(); });
      // rear leg, front leg
      g.strokeStyle = FILL; g.lineWidth = 12;
      g.beginPath(); g.moveTo(-8, -8); g.lineTo(14, 24); g.lineTo(2, 66 + w1 * 2); g.stroke();
      g.beginPath(); g.moveTo(4, -8); g.lineTo(30, 20); g.lineTo(24, 62 + w2 * 2); g.stroke();
      g.strokeStyle = RIM; g.lineWidth = 2.5;
      // skirt
      part(() => { g.moveTo(-26, -16); g.lineTo(30, -16); g.quadraticCurveTo(44, 20, 32, 46 + w1 * 2); g.lineTo(20, 34); g.lineTo(10, 48 + w2 * 2); g.lineTo(-2, 34); g.lineTo(-14, 46 + w1 * 2); g.lineTo(-24, 30); g.quadraticCurveTo(-42, 8, -26, -16); g.closePath(); });
      // torso, arm
      part(() => { g.moveTo(-16, -14); g.quadraticCurveTo(-12, -54, 12, -66); g.lineTo(32, -52); g.quadraticCurveTo(20, -30, 26, -12); g.closePath(); });
      g.strokeStyle = FILL; g.lineWidth = 11; g.beginPath(); g.moveTo(16, -56); g.lineTo(42, -34); g.lineTo(68, -8); g.stroke();
      // hair, head, nose
      g.strokeStyle = RIM; g.lineWidth = 2.5;
      part(() => { g.moveTo(14, -92); g.bezierCurveTo(-10, -98 + w1 * 4, -40, -80 + w2 * 6, -66 + w2 * 5, -64 + w1 * 10);
        g.lineTo(-42, -62 + w1 * 4); g.bezierCurveTo(-12, -70, 6, -68, 18, -66); g.closePath(); });
      part(() => { g.arc(26, -78, 14, 0, TAU); });
      part(() => { g.moveTo(37, -85); g.lineTo(60, -71); g.lineTo(38, -69); g.closePath(); });
      // hat
      part(() => { g.ellipse(24, -97, 38, 8, -0.14, 0, TAU); });
      part(() => { g.moveTo(2, -99); g.lineTo(46, -99); g.quadraticCurveTo(38, -152, -4, -178); g.quadraticCurveTo(-26, -192, -46 + w1 * 4, -170 + w2 * 3); g.quadraticCurveTo(-8, -158, 2, -99); g.closePath(); });
      g.strokeStyle = '#6b43a8'; g.lineWidth = 6; g.beginPath(); g.moveTo(4, -106); g.lineTo(45, -106); g.stroke();
      g.restore();
    }
  };

  // ------------------------------------------------------------------ owl on the right tree
  A.Owl = class {
    constructor(glow) {
      this.perch = HH.scenery.layout.perch; this.glow = glow;
      this.turn = 0; this.target = 0; this.nextTurn = R(2, 5); this.hold = 0;
      this.blink = 0; this.nextBlink = R(1, 3); this.bob = 0;
    }
    update(dt, t) {
      if (!this.perch) return;
      this.nextTurn -= dt;
      if (this.nextTurn <= 0) {
        if (this.target === 0) { this.target = Math.random() < 0.5 ? -1 : 1; this.nextTurn = R(1.6, 3.6); if (HH.audio && Math.random() < 0.6) HH.audio.hoot(); }
        else { this.target = 0; this.nextTurn = R(3, 8); }
      }
      this.turn += (this.target - this.turn) * Math.min(1, dt * 3.5);
      this.nextBlink -= dt;
      if (this.nextBlink <= 0) { this.blink = 0.001; this.nextBlink = R(1.5, 5); if (Math.random() < 0.2) this.nextBlink = 0.35; }
      if (this.blink > 0) { this.blink += dt / 0.09; if (this.blink >= 2) this.blink = 0; }
    }
    draw(g, t) {
      const p = this.perch; if (!p) return;
      const sc = 1.7, tn = this.turn, hx = tn * 14, fx = tn * 26;
      const bl = this.blink > 0 ? (this.blink < 1 ? this.blink : 2 - this.blink) : 0;
      g.save(); g.translate(p.x, p.y); g.scale(sc, sc);
      g.lineJoin = 'round'; g.lineCap = 'round';
      const rim = 'rgba(150,172,255,0.55)';
      // body
      let gr = g.createLinearGradient(-38, 0, 38, 0); gr.addColorStop(0, '#2a2438'); gr.addColorStop(1, '#4e4664');
      g.fillStyle = gr; g.strokeStyle = rim; g.lineWidth = 2;
      g.beginPath(); g.ellipse(0, -54, 38, 54, 0, 0, TAU); g.fill(); g.stroke();
      g.fillStyle = '#8b8497'; g.beginPath(); g.ellipse(0, -44, 24, 38, 0, 0, TAU); g.fill();
      g.strokeStyle = 'rgba(40,32,56,0.6)'; g.lineWidth = 2;
      for (let r = 0; r < 4; r++) for (let c = -1; c <= 1; c++) { g.beginPath(); g.arc(c * 13 + (r & 1) * 6, -66 + r * 16, 7, 0.2, Math.PI - 0.2); g.stroke(); }
      g.fillStyle = '#332c42'; // folded wings
      for (const s of [-1, 1]) { g.beginPath(); g.ellipse(s * 33, -50, 12, 42, s * 0.12, 0, TAU); g.fill(); }
      g.strokeStyle = '#c99a3c'; g.lineWidth = 5; // claws
      for (const s of [-1, 1]) for (let k = -1; k <= 1; k++) { g.beginPath(); g.moveTo(s * 14 + k * 4, 0); g.lineTo(s * 14 + k * 7, 8); g.stroke(); }
      // head
      g.fillStyle = '#413a52'; g.strokeStyle = rim; g.lineWidth = 2;
      g.beginPath(); g.moveTo(hx - 34, -122); g.lineTo(hx - 27, -150); g.lineTo(hx - 10, -132); g.moveTo(hx + 34, -122); g.lineTo(hx + 27, -150); g.lineTo(hx + 10, -132); g.fill();
      g.beginPath(); g.ellipse(hx, -112, 38, 30, 0, 0, TAU); g.fill(); g.stroke();
      // facial discs
      g.fillStyle = '#9d95ab';
      for (const s of [-1, 1]) { g.beginPath(); g.ellipse(hx + s * 19 + fx * 0.55, -111, 20, 22, 0, 0, TAU); g.fill(); }
      // eyes
      for (const s of [-1, 1]) {
        const ex = hx + s * 19 + fx * 0.6, ey = -112;
        g.globalCompositeOperation = 'lighter'; g.globalAlpha = 0.35; g.drawImage(this.glow, ex - 34, ey - 34, 68, 68);
        g.globalCompositeOperation = 'source-over'; g.globalAlpha = 1;
        const ry = 13 * (1 - bl);
        if (ry > 1.5) {
          g.fillStyle = '#ffd23c'; g.beginPath(); g.ellipse(ex, ey, 13, ry, 0, 0, TAU); g.fill();
          g.fillStyle = '#100c18'; g.beginPath(); g.ellipse(ex + tn * 3.5, ey, 5.5, Math.min(7, ry), 0, 0, TAU); g.fill();
        } else { g.strokeStyle = '#100c18'; g.lineWidth = 3; g.beginPath(); g.moveTo(ex - 11, ey); g.lineTo(ex + 11, ey); g.stroke(); }
      }
      // beak
      const bx = hx + fx * 0.6;
      g.fillStyle = '#e8a23a'; g.beginPath(); g.moveTo(bx - 6, -106); g.lineTo(bx + 6, -106); g.lineTo(bx, -92); g.closePath(); g.fill();
      g.restore();
    }
  };

  // ------------------------------------------------------------------ front door + skeleton
  // A small state machine: closed (wait) -> opening (creaky, ~8 s) -> open (skeleton lurks/waves) -> closing -> closed.
  A.Door = class {
    constructor() {
      const S = HH.scenery;
      // Inner opening (slightly inset so the painted arch surround stays visible)
      this.x0 = S.X(966); this.x1 = S.X(1034); this.yTop = S.Y(846); this.yBot = S.Y(982);
      this.w = this.x1 - this.x0; this.h = this.yBot - this.yTop; this.k = S.K;
      this.path = S.shapePath({ shape: 'arch', x: this.x0, y: this.yTop, w: this.w, h: this.h });
      this.state = 'closed'; this.p = 0; this.open = 0; this.timer = R(10, 13); this.st = 0;   // the opening theme plays first
    }
    /** Like the classic scene: one creak, and the door swings open and shut in a single ~2 s motion (opening smoothly,
     *  closing faster and faster), then slams with a thud and bounces once. */
    update(dt) {
      if (!HH.config.skeleton) return;
      this.st += dt;
      const T = 1.97, UP = 0.95;                                         // the creak lasts 1.97 s; the door is fully open at 0.95 s
      switch (this.state) {
        case 'closed': this.timer -= dt; if (this.timer <= 0) { this.state = 'swing'; this.st = 0; if (HH.audio) HH.audio.creak(); } break;
        case 'swing': {
          if (this.st < UP) { const u = this.st / UP; this.p = 0.5 - 0.5 * Math.cos(Math.PI * u); }     // eases open
          else { const u = clamp((this.st - UP) / (T - UP), 0, 1); this.p = 1 - Math.pow(u, 1.8); }   // swings back, gathering speed
          if (this.st >= T) { this.p = 0; this.state = 'bounce'; this.st = 0; if (HH.audio) HH.audio.thud(); }
          break;
        }
        case 'bounce': { const u = this.st / 0.42; this.p = u >= 1 ? 0 : 0.09 * Math.exp(-4.5 * u) * Math.abs(Math.sin(Math.PI * 1.5 * u)); if (u >= 1) { this.state = 'closed'; this.timer = R(45, 70); } break; }
      }
      this.open = clamp(this.p, 0, 1.03);
    }
    draw(g, t) {
      const o = this.open, { x0, x1, yTop, yBot, w, h, k } = this;
      const fl = 0.85 + 0.15 * Math.sin(t * 7) * Math.sin(t * 3.1);
      g.save();
      g.clip(this.path);

      if (o > 0.02) { // what is behind the door
        g.fillStyle = '#03040a'; g.fill(this.path);
        const cx = (x0 + x1) / 2, gr = g.createRadialGradient(cx, yBot - h * 0.3, 4, cx, yBot - h * 0.3, h * 0.95);
        gr.addColorStop(0, `rgba(120,235,175,${(0.5 * o * fl).toFixed(3)})`); gr.addColorStop(1, 'rgba(120,235,175,0)');
        g.fillStyle = gr; g.fillRect(x0, yTop, w, h);
      }

      // the door leaf, hinged on the left, swinging inward (narrows and shrinks toward the free edge)
      const th = o * 1.3, c = Math.cos(th), s = Math.sin(th), fh = 1 - 0.17 * s, cy = (yTop + yBot) / 2;
      const yt1 = cy - (h / 2) * fh, yb1 = cy + (h / 2) * fh, xr = x0 + w * c;
      const P = (u, v) => { const top = HH.lerp(yTop, yt1, u), bot = HH.lerp(yBot, yb1, u); return [x0 + w * c * u, HH.lerp(top, bot, v)]; };
      if (o > 0.03) { // soft shadow the swinging leaf throws into the hallway
        const sh = g.createLinearGradient(xr, 0, xr + w * 0.5, 0); sh.addColorStop(0, `rgba(0,0,0,${(0.55 * s).toFixed(3)})`); sh.addColorStop(1, 'rgba(0,0,0,0)');
        g.fillStyle = sh; g.beginPath(); g.moveTo(xr, yt1); g.lineTo(xr + w * 0.5, yTop); g.lineTo(xr + w * 0.5, yBot); g.lineTo(xr, yb1); g.closePath(); g.fill();
      }
      const quad = (u0, v0, u1, v1) => { const a1 = P(u0, v0), b1 = P(u1, v0), c1 = P(u1, v1), d1 = P(u0, v1); g.beginPath(); g.moveTo(a1[0], a1[1]); g.lineTo(b1[0], b1[1]); g.lineTo(c1[0], c1[1]); g.lineTo(d1[0], d1[1]); g.closePath(); };
      const lineUV = (u0, v0, u1, v1) => { const a1 = P(u0, v0), b1 = P(u1, v0 === v1 ? v1 : v1); g.beginPath(); g.moveTo(a1[0], a1[1]); const b2 = P(u1, v1); g.lineTo(b2[0], b2[1]); };
      // ---- oak boards: warm wood with grain, planks and knots
      const wood = g.createLinearGradient(x0, 0, xr, 0); wood.addColorStop(0, '#4a2a16'); wood.addColorStop(0.5, '#7d5230'); wood.addColorStop(1, '#5c3a20');
      g.fillStyle = wood; quad(0, 0, 1, 1); g.fill();
      // ---- raised panels with bevelled edges (lit on the top-left, shaded bottom-right)
      const panelCols = [[0.1, 0.47], [0.53, 0.9]], panelRows = [[0.1, 0.37], [0.42, 0.66], [0.71, 0.89]];
      for (const [u0, u1] of panelCols) for (const [v0, v1] of panelRows) {
        const iu = 0.045, iv = 0.03;
        g.fillStyle = 'rgba(0,0,0,0.38)'; quad(u0, v0, u1, v1); g.fill();                                         // recess
        g.fillStyle = '#6a4325'; quad(u0 + iu, v0 + iv, u1 - iu, v1 - iv); g.fill();                              // raised field
        const A = P(u0, v0), B = P(u1, v0), C = P(u1, v1), D = P(u0, v1), a2 = P(u0 + iu, v0 + iv), b2 = P(u1 - iu, v0 + iv), c2 = P(u1 - iu, v1 - iv), d2 = P(u0 + iu, v1 - iv);
        const tri = (p1, p2, p3, p4, col) => { g.fillStyle = col; g.beginPath(); g.moveTo(p1[0], p1[1]); g.lineTo(p2[0], p2[1]); g.lineTo(p3[0], p3[1]); g.lineTo(p4[0], p4[1]); g.closePath(); g.fill(); };
        tri(A, B, b2, a2, 'rgba(235,180,120,0.30)'); tri(A, a2, d2, D, 'rgba(235,180,120,0.22)');                   // lit bevels
        tri(B, C, c2, b2, 'rgba(0,0,0,0.38)'); tri(D, C, c2, d2, 'rgba(0,0,0,0.48)');                              // shaded bevels
        g.strokeStyle = 'rgba(15,6,0,0.7)'; g.lineWidth = 1.1 * k / 1.7; quad(u0, v0, u1, v1); g.stroke();
      }
      g.strokeStyle = 'rgba(15,6,0,0.55)'; g.lineWidth = 1.4 * k / 1.7;                           // rails and stiles
      for (const vv of [0.395, 0.685]) { const l1 = P(0.1, vv), r1 = P(0.9, vv); g.beginPath(); g.moveTo(l1[0], l1[1]); g.lineTo(r1[0], r1[1]); g.stroke(); }
      { const t1 = P(0.5, 0.1), t2 = P(0.5, 0.89); g.beginPath(); g.moveTo(t1[0], t1[1]); g.lineTo(t2[0], t2[1]); g.stroke(); }
      // ---- visible wood grain over boards, rails and panels: long wavy streaks, cathedral figure on the panels, and knots
      {
        const gr2 = HH.rng(61); g.lineCap = 'round';
        for (let i = 0; i < 84; i++) {
          const u = (i + gr2()) / 84, wob = (gr2() - 0.5) * 0.035, v0 = gr2() * 0.12, v1 = 1 - gr2() * 0.12;
          const a1 = P(u, v0), b1 = P(u + wob, (v0 + v1) / 2), c1 = P(u - wob * 0.7, v1);
          g.strokeStyle = gr2() < 0.55 ? `rgba(18,7,0,${(0.28 + gr2() * 0.2).toFixed(2)})` : `rgba(230,170,100,${(0.14 + gr2() * 0.14).toFixed(2)})`; g.lineWidth = (0.6 + gr2() * 1.3) * k / 1.7;
          g.beginPath(); g.moveTo(a1[0], a1[1]); g.quadraticCurveTo(b1[0], b1[1], c1[0], c1[1]); g.stroke();
        }
        for (const [u0, u1] of panelCols) for (const [v0, v1] of panelRows) {                        // arched "cathedral" figure in each raised panel
          for (let j = 0; j < 5; j++) {
            const f = 0.15 + j * 0.15, ua = u0 + (u1 - u0) * (0.5 - f), ub = u0 + (u1 - u0) * (0.5 + f), top = v0 + (v1 - v0) * (0.12 + j * 0.1), bot = v1 - (v1 - v0) * 0.08;
            const l1 = P(ua, bot), t1 = P((ua + ub) / 2, top), r1 = P(ub, bot);
            g.strokeStyle = j % 2 ? 'rgba(20,8,0,0.30)' : 'rgba(225,165,95,0.20)'; g.lineWidth = 0.9 * k / 1.7;
            g.beginPath(); g.moveTo(l1[0], l1[1]); g.quadraticCurveTo(l1[0] + (t1[0] - l1[0]) * 0.1, t1[1], t1[0], t1[1]); g.quadraticCurveTo(r1[0] - (r1[0] - t1[0]) * 0.1, t1[1], r1[0], r1[1]); g.stroke();
          }
        }
        for (const [ku, kv] of [[0.2, 0.47], [0.78, 0.25], [0.3, 0.8], [0.7, 0.55]]) {
          const kp = P(ku, kv); g.fillStyle = 'rgba(25,10,2,0.55)'; g.beginPath(); g.ellipse(kp[0], kp[1], 2.2 * k * Math.max(0.25, c), 3.2 * k, 0, 0, TAU); g.fill();
          g.strokeStyle = 'rgba(25,10,2,0.4)'; g.lineWidth = 0.9; for (let r2 = 1; r2 <= 2; r2++) { g.beginPath(); g.ellipse(kp[0], kp[1], (2.2 + r2 * 1.8) * k * Math.max(0.25, c), (3.2 + r2 * 2.6) * k, 0, 0, TAU); g.stroke(); }
        }
      }
      // ---- wrought-iron strap hinges with rivets and spade ends, on the hinge side
      for (const [vv, hh] of [[0.2, 0.07], [0.5, 0.07], [0.8, 0.07]]) {
        const a1 = P(0, vv - hh / 2), b1 = P(0.5, vv - hh / 4), tip = P(0.62, vv), c1 = P(0.5, vv + hh / 4), d1 = P(0, vv + hh / 2);
        g.fillStyle = '#17161c'; g.beginPath(); g.moveTo(a1[0], a1[1]); g.lineTo(b1[0], b1[1]); g.lineTo(tip[0], tip[1]); g.lineTo(c1[0], c1[1]); g.lineTo(d1[0], d1[1]); g.closePath(); g.fill();
        g.strokeStyle = 'rgba(150,150,175,0.35)'; g.lineWidth = 0.9; g.beginPath(); g.moveTo(a1[0], a1[1] + 1.2); g.lineTo(b1[0], b1[1] + 1.2); g.stroke();   // glint on the top edge
        const pin = P(0.02, vv); g.fillStyle = '#26252c'; g.beginPath(); g.ellipse(pin[0] + 2, pin[1], 3.4 * k * Math.max(0.3, c), 4.2 * k, 0, 0, TAU); g.fill();   // hinge barrel
        for (const ru of [0.1, 0.22, 0.34, 0.46]) { const rp = P(ru, vv); g.fillStyle = '#34333b'; g.beginPath(); g.arc(rp[0], rp[1], 1.4 * k / 1.2, 0, TAU); g.fill(); g.fillStyle = 'rgba(190,190,210,0.5)'; g.fillRect(rp[0] - 0.7, rp[1] - 0.9, 0.9, 0.9); }
      }
      // ---- iron studs along the stiles
      for (let i = 0; i < 11; i++) for (const su of [0.045, 0.955]) {
        const sp = P(su, 0.07 + i * 0.085); g.fillStyle = '#2b2a31'; g.beginPath(); g.arc(sp[0], sp[1], 1.5 * k / 1.2 * Math.max(0.4, c), 0, TAU); g.fill();
        g.fillStyle = 'rgba(200,200,220,0.45)'; g.fillRect(sp[0] - 0.6, sp[1] - 0.9, 0.9, 0.9);
      }
      // ---- brass kick plate and lion-head knocker with its ring
      g.fillStyle = '#9d7a2c'; quad(0.04, 0.935, 0.96, 0.995); g.fill();
      g.fillStyle = 'rgba(255,230,150,0.35)'; quad(0.04, 0.935, 0.96, 0.945); g.fill();
      g.strokeStyle = 'rgba(40,25,0,0.6)'; g.lineWidth = 0.9; quad(0.04, 0.935, 0.96, 0.995); g.stroke();
      { const kp = P(0.5, 0.2), rp = P(0.5, 0.265);
        g.fillStyle = '#b48a30'; g.beginPath(); g.ellipse(kp[0], kp[1], 4.2 * k * Math.max(0.3, c), 4.6 * k, 0, 0, TAU); g.fill();            // lion's head
        g.fillStyle = '#6e5016'; g.beginPath(); g.ellipse(kp[0] - 1.4, kp[1] - 1, 0.9 * k * Math.max(0.3, c), 1.1 * k, 0, 0, TAU); g.ellipse(kp[0] + 1.4, kp[1] - 1, 0.9 * k * Math.max(0.3, c), 1.1 * k, 0, 0, TAU); g.fill();
        g.strokeStyle = '#c9a43c'; g.lineWidth = 1.8 * k / 1.7; g.beginPath(); g.ellipse(rp[0], rp[1], 5.6 * k * Math.max(0.2, c), 6.4 * k, 0, 0, TAU); g.stroke();   // the ring
        g.strokeStyle = 'rgba(40,25,0,0.5)'; g.lineWidth = 0.7; g.beginPath(); g.ellipse(rp[0], rp[1], 6.6 * k * Math.max(0.2, c), 7.4 * k, 0, 0, TAU); g.stroke();
        g.fillStyle = '#7a5a1c'; g.beginPath(); g.ellipse(rp[0], rp[1] + 6.8 * k, 2 * k * Math.max(0.3, c), 1.4 * k, 0, 0, TAU); g.fill();
      }
      // ---- lock: brass back plate, keyhole and a round knob
      { const lp = P(0.84, 0.56), top = P(0.78, 0.5), bot = P(0.9, 0.63);
        g.fillStyle = '#a8842f'; g.beginPath(); g.moveTo(top[0], top[1]); g.lineTo(bot[0], top[1]); g.lineTo(bot[0], bot[1]); g.lineTo(top[0], bot[1]); g.closePath(); g.fill();
        g.strokeStyle = 'rgba(40,25,0,0.6)'; g.lineWidth = 0.9; g.stroke();
        g.fillStyle = '#120a02'; g.beginPath(); g.arc(lp[0], P(0.84, 0.595)[1], 1.1 * k * Math.max(0.4, c), 0, TAU); g.fill(); g.fillRect(lp[0] - 0.6, P(0.84, 0.595)[1], 1.2, 3.4 * k);   // keyhole
        const kn = P(0.84, 0.535); const kg = g.createRadialGradient(kn[0] - 1.5, kn[1] - 1.8, 0.5, kn[0], kn[1], 4.6 * k);
        kg.addColorStop(0, '#fff0b0'); kg.addColorStop(0.5, '#d7ae45'); kg.addColorStop(1, '#6a4c12');
        g.fillStyle = kg; g.beginPath(); g.ellipse(kn[0], kn[1], 3.6 * k * Math.max(0.35, c), 3.6 * k, 0, 0, TAU); g.fill();
      }
      // wear: darker toward the bottom, and the whole leaf turns away from the moonlight as it opens
      const wear = g.createLinearGradient(0, yTop, 0, yBot); wear.addColorStop(0, 'rgba(0,0,0,0)'); wear.addColorStop(1, 'rgba(8,3,0,0.32)');
      g.fillStyle = wear; quad(0, 0, 1, 1); g.fill();
      if (o > 0.03) { // the thickness of the door, visible on its free edge
        const e = 3.2 * k * s; g.fillStyle = '#9a7048'; g.beginPath(); g.moveTo(xr, yt1); g.lineTo(xr + e, yt1 + 1.5); g.lineTo(xr + e, yb1 - 1.5); g.lineTo(xr, yb1); g.closePath(); g.fill();
      }
      g.fillStyle = `rgba(0,0,12,${(0.55 * s).toFixed(3)})`; quad(0, 0, 1, 1); g.fill();
      if (o > 0.02) { g.strokeStyle = 'rgba(0,0,0,0.7)'; g.lineWidth = 3; g.beginPath(); g.moveTo(xr, yt1); g.lineTo(xr, yb1); g.stroke(); }
      g.restore();

      if (o > 0.05) { // green light spilling down the steps
        g.save(); g.globalCompositeOperation = 'lighter'; g.globalAlpha = Math.min(1, o * 1.4) * fl;
        const sp = g.createLinearGradient(0, yBot, 0, yBot + k * 75); sp.addColorStop(0, 'rgba(110,230,170,0.22)'); sp.addColorStop(1, 'rgba(110,230,170,0)');
        g.fillStyle = sp; g.beginPath(); g.moveTo(x0 + w * 0.05, yBot); g.lineTo(x1 - w * 0.05, yBot); g.lineTo(x1 + w * 0.7, yBot + k * 75); g.lineTo(x0 - w * 0.7, yBot + k * 75); g.closePath(); g.fill();
        g.restore();
      }
    }
    skeleton(g, t, o, fl, cx) {
      const k = this.k, BONE = '#d9dccb', DARK = '#0a0c14';
      const bone = (x1, y1, x2, y2, lw) => {
        g.lineCap = 'round'; g.strokeStyle = DARK; g.lineWidth = lw + 1.6; g.beginPath(); g.moveTo(x1, y1); g.lineTo(x2, y2); g.stroke();
        g.strokeStyle = BONE; g.lineWidth = lw; g.beginPath(); g.moveTo(x1, y1); g.lineTo(x2, y2); g.stroke();
      };
      const sc = HH.lerp(0.86, 1, o);
      g.save();
      g.globalAlpha = clamp((o - 0.08) / 0.3, 0, 1);
      g.translate(cx + Math.sin(t * 0.9) * 1.6 * k, this.yBot); g.scale(k * sc, k * sc);

      // legs, pelvis, spine, ribs (units are the same as the house drawing; y is up = negative)
      for (const sx of [-1, 1]) { bone(sx * 6, -52, sx * 7.5, -28, 3.4); bone(sx * 7.5, -28, sx * 8.5, -3, 3.2); bone(sx * 8.5, -2, sx * 12.5, -1.5, 2.8); }
      g.strokeStyle = DARK; g.fillStyle = BONE; g.lineWidth = 1.2;
      g.beginPath(); g.ellipse(0, -55, 12, 6.5, 0, 0, TAU); g.fill(); g.stroke();
      g.fillStyle = DARK; g.beginPath(); g.ellipse(0, -54, 4, 3, 0, 0, TAU); g.fill();
      bone(0, -98, 0, -58, 3.6);
      for (let i = 0; i < 5; i++) {
        const y = -92 + i * 6.6, half = 15 - i * 1.7;
        for (const sx of [-1, 1]) {
          g.strokeStyle = DARK; g.lineWidth = 3.9; g.beginPath(); g.moveTo(0, y); g.quadraticCurveTo(sx * half, y - 2, sx * half * 0.92, y + 6); g.stroke();
          g.strokeStyle = BONE; g.lineWidth = 2.4; g.stroke();
        }
      }
      bone(-18, -96, 18, -96, 3);                      // collar bones

      // arms: the right arm waves now and then
      const wv = HH.smooth(clamp((Math.sin(t * 0.45) + 0.3) * 2, 0, 1)), sw = 0.3 + 0.45 * Math.sin(t * 3.4) * wv;
      bone(-18, -95, -24, -72, 3.1); bone(-24, -72, -22, -50, 2.9);
      const ex = HH.lerp(25, 27, wv), ey = HH.lerp(-72, -84, wv);
      const hx = HH.lerp(23, 27 + 19 * Math.sin(sw), wv), hy = HH.lerp(-52, -84 - 19 * Math.cos(sw), wv);
      bone(18, -95, ex, ey, 3.1); bone(ex, ey, hx, hy, 2.9);
      g.fillStyle = BONE; g.beginPath(); g.arc(hx, hy, 2.4, 0, TAU); g.fill();

      // skull: tilts side to side, jaw clacks
      const tilt = Math.sin(t * 0.7) * 0.13, jaw = Math.max(0, Math.sin(t * 2.3)) * Math.max(0, Math.sin(t * 0.31 + 1)) * 4.5;
      g.save(); g.translate(0, -106); g.rotate(tilt); g.translate(0, 106);
      for (let i = 0; i < 3; i++) { g.fillStyle = BONE; g.strokeStyle = DARK; g.lineWidth = 1; g.beginPath(); g.arc(0, -104 + i * 3.2, 2.1, 0, TAU); g.fill(); g.stroke(); }
      g.fillStyle = BONE; g.strokeStyle = DARK; g.lineWidth = 1.3;
      g.beginPath(); g.ellipse(0, -119, 11, 12, 0, 0, TAU); g.fill(); g.stroke();                       // cranium
      g.beginPath(); g.moveTo(-7.5, -110); g.lineTo(-7, -107 + jaw); g.quadraticCurveTo(0, -101 + jaw, 7, -107 + jaw); g.lineTo(7.5, -110); g.closePath(); g.fill(); g.stroke(); // jaw
      g.fillStyle = '#05060c';
      for (const sx of [-1, 1]) { g.beginPath(); g.ellipse(sx * 4.6, -120, 3.3, 4.1, 0, 0, TAU); g.fill(); }
      g.beginPath(); g.moveTo(0, -116); g.lineTo(-1.8, -112); g.lineTo(1.8, -112); g.closePath(); g.fill();
      g.strokeStyle = DARK; g.lineWidth = 0.9;
      for (let x = -5.5; x <= 5.5; x += 2.2) { g.beginPath(); g.moveTo(x, -109.5); g.lineTo(x, -106 + jaw); g.stroke(); }
      g.globalCompositeOperation = 'lighter'; // glowing eyes
      for (const sx of [-1, 1]) { g.fillStyle = `rgba(140,255,190,${(0.28 * fl).toFixed(3)})`; g.beginPath(); g.arc(sx * 4.6, -120, 4.4, 0, TAU); g.fill(); g.fillStyle = `rgba(200,255,225,${(0.9 * fl).toFixed(3)})`; g.beginPath(); g.arc(sx * 4.6, -120, 1.6, 0, TAU); g.fill(); }
      g.restore();
      g.restore();
    }
  };

  // ------------------------------------------------------------------ lightning + thunder
  A.Lightning = class {
    constructor(world) { this.world = world; this.timer = R(20, 45); this.flash = 0; this.queue = []; this.bolt = null; }
    update(dt) {
      this.timer -= dt;
      if (this.timer <= 0) { this.strike(); this.timer = R(45, 110); }
      for (let i = this.queue.length - 1; i >= 0; i--) { this.queue[i] -= dt; if (this.queue[i] <= 0) { this.flash = 0.75; this.queue.splice(i, 1); } }
      this.flash *= Math.exp(-dt * 8);
      if (this.flash < 0.01) { this.flash = 0; if (!this.queue.length) this.bolt = null; }
    }
    strike() {
      const w = this.world; this.flash = 1; this.queue = [R(0.16, 0.26)];
      let x = R(w.x0 + 300, w.x1 - 300), y = R(220, 420); const pts = [[x, y]];   // starts inside the cloud layer
      
      while (y < 1560) { y += R(70, 130); x += R(-70, 70); pts.push([x, y]); }
      const br = [];
      for (let k = 0; k < 2; k++) {
        const i = 2 + ((Math.random() * (pts.length - 4)) | 0), d = Math.random() < 0.5 ? -1 : 1; let bx = pts[i][0], by = pts[i][1]; const b = [[bx, by]];
        for (let j = 0; j < 5; j++) { bx += d * R(30, 80); by += R(50, 100); b.push([bx, by]); } br.push(b);
      }
      this.bolt = { pts, br };
      if (HH.audio) HH.audio.thunder(R(0.5, 2.6));
    }
    drawBolt(g) {
      if (!this.bolt || this.flash < 0.03) return;
      const line = (pts) => { g.beginPath(); g.moveTo(pts[0][0], pts[0][1]); for (let i = 1; i < pts.length; i++) g.lineTo(pts[i][0], pts[i][1]); g.stroke(); };
      g.save(); g.lineJoin = 'round'; g.lineCap = 'round'; g.globalCompositeOperation = 'lighter';
      for (const [w, a, col] of [[22, 0.18, '120,150,255'], [9, 0.45, '190,210,255'], [3.5, 1, '255,255,255']]) {
        g.lineWidth = w; g.strokeStyle = `rgba(${col},${Math.min(1, a * this.flash * 1.4).toFixed(3)})`;
        line(this.bolt.pts); for (const b of this.bolt.br) line(b);
      }
      g.restore();
    }
  };

  // ------------------------------------------------------------------ black cat (from the classic scene)
  // The silhouettes are traced from the reference picture (js/cat_data.js): a cat walking with its tail up, one prowling low, and one
  // sitting. The walkers are split into body / tail / leg pieces (thigh + lower leg + paw) that swing and bend in a walk cycle.
  // Every 1-3 minutes it crosses the yard; sometimes it stops midway, sits, and then walks on.
  A.Cat = class {
    constructor(world) {
      this.world = world; this.state = 'wait'; this.timer = R(10, 25); this.x = 0; this.dir = 1; this.speed = 250; this.phase = 0; this.y = 2020; this.sc = 1.05;
      this.v = 0; this.sit = 0; this.mode = 'walk'; this.sitX = null; 
      this.prep = {};
    }
    /** Neutral lean of every leg (angle that would hang it straight down from the hip), from the traced foot position. */
    prepare() {
      if (this.prep.walk) return this.prep.walk;
      return (this.prep.walk = HH.catData.walk.legs.map((l) => {
        let maxY = -1e9; const poly = l.poly; for (let i = 1; i < poly.length; i += 2) maxY = Math.max(maxY, poly[i]);
        let sx = 0, n = 0; for (let i = 0; i < poly.length; i += 2) if (poly[i + 1] > maxY - 10) { sx += poly[i]; n++; }
        return Math.atan2(sx / n - l.hip[0], maxY - l.hip[1]);
      }));
    }
    update(dt) {
      if (!HH.config.cat || !HH.catData) return;
      const w = this.world;
      if (this.state === 'wait') {
        this.timer -= dt;
        if (this.timer <= 0) {
          this.state = 'walk'; this.mode = 'walk'; this.dir = Math.random() < 0.8 ? 1 : -1; this.sc = R(0.95, 1.2);
          this.x = this.dir > 0 ? w.x0 - 420 : w.x1 + 420; this.speed = R(230, 275); this.y = R(1995, 2055); this.phase = Math.random(); this.v = 0; this.sit = 0;
          
          this.sitX = Math.random() < 0.55 ? HH.lerp(w.x0 + 700, w.x1 - 700, R(0.2, 0.8)) : null;      // stop and sit here (or never)
        }
        return;
      }
      switch (this.mode) {
        case 'walk': this.v = Math.min(1, this.v + dt / 0.7); if (this.sitX !== null && (this.x - this.sitX) * this.dir >= 0) this.mode = 'stop'; break;
        case 'stop': this.v = Math.max(0, this.v - dt / 0.9); if (this.v <= 0) this.mode = 'sitdown'; break;
        case 'sitdown': this.sit = Math.min(1, this.sit + dt / 0.6); if (this.sit >= 1) { this.mode = 'hold'; this.holdT = R(4, 8); } break;
        case 'hold': this.holdT -= dt; if (this.holdT <= 0) this.mode = 'rise'; break;
        default: this.sit = Math.max(0, this.sit - dt / 0.6); if (this.sit <= 0) { this.mode = 'walk'; this.sitX = null; }
      }
      const dx = this.speed * this.v * dt;
      this.x += this.dir * dx; this.phase += dx / (105 * this.sc);                                  // one gait cycle per ~105 px of travel
      if ((this.dir > 0 && this.x > w.x1 + 520) || (this.dir < 0 && this.x < w.x0 - 520)) { this.state = 'wait'; this.timer = R(70, 160); }
    }
    draw(g, t) {
      if (this.state !== 'walk' || !HH.catData) return;
      const D = HH.catData, BODY = '#2b2d37', RIM = 'rgba(170,190,240,0.7)', s = this.sit;
      const sitLen = D.sit.length;
      g.save(); g.translate(this.x, this.y); g.scale(-this.dir * this.sc, this.sc);               // pictures face left; mirror to walk right
      g.fillStyle = 'rgba(0,0,0,0.35)'; g.beginPath(); g.ellipse((s > 0.5 ? sitLen : D.walk.length) * 0.5, 4, (s > 0.5 ? sitLen : D.walk.length) * 0.5, 11, 0, 0, TAU); g.fill();
      const path = (poly) => { g.moveTo(poly[0], poly[1]); for (let i = 2; i < poly.length; i += 2) g.lineTo(poly[i], poly[i + 1]); g.closePath(); };
      const eye = (e) => {
        g.globalCompositeOperation = 'lighter'; g.fillStyle = 'rgba(90,255,120,0.3)'; g.beginPath(); g.arc(e[0], e[1], 10, 0, TAU); g.fill();
        g.fillStyle = 'rgba(200,255,200,0.95)'; g.beginPath(); g.ellipse(e[0], e[1], 3, 5, 0, 0, TAU); g.fill(); g.globalCompositeOperation = 'source-over';
      };
      // ---- walking rig: body + tail + four legs. Legs and tail are single polygons bent smoothly (skinned) around their joints.
      if (s < 1) {
        const main = g; let buf = null;
        if (s > 0) { buf = this.buf || (this.buf = HH.makeCanvas(560, 440)); const bg = buf.getContext('2d'); bg.setTransform(1, 0, 0, 1, 0, 0); bg.clearRect(0, 0, 560, 440); bg.translate(90, 360); g = bg; }   // fade the whole walker as one image (no seams)
        const rig = D.walk, prep = this.prepare(), v = this.v, ph = this.phase;
        const bob = -Math.abs(Math.sin(ph * TAU)) * 2.6 * v;
        const PH = [0, 0.5, 0.25, 0.75], AMP = [0.42, 0.42, 0.38, 0.38], LEAN = 0.5;
        const smooth = (x) => { x = Math.min(1, Math.max(0, x)); return x * x * (3 - 2 * x); };
        const pose = rig.legs.map((l, i) => {
          const p = (((ph + PH[i]) % 1) + 1) % 1, front = l.kind === 'front';
          let a, lift = 0;
          if (p < 0.6) a = 1 - 2 * (p / 0.6);                                                        // stance: paw slides back
          else { const u = (p - 0.6) / 0.4, e = u * u * (3 - 2 * u); a = -1 + 2 * e; lift = Math.sin(Math.PI * u); }   // swing: lift and reach forward
          return { hip: prep[i] * LEAN + AMP[i] * a * v, knee: (front ? -1.15 : -0.95) * lift * v };
        });
        const sway = Math.sin(t * 1.9) * 0.16 + Math.sin(t * 4.3) * 0.04;
        const rot = (x, y, cx, cy, ang) => { const c = Math.cos(ang), sn = Math.sin(ang), dx = x - cx, dy = y - cy; return [cx + dx * c - dy * sn, cy + dx * sn + dy * c]; };
        const legPath = (l, q) => {
          const poly = l.poly, hx = l.hip[0], hy = l.hip[1], kx = l.knee[0], ky = l.knee[1];
          g.beginPath();
          for (let k = 0; k < poly.length; k += 2) {
            const x = poly[k], y = poly[k + 1];
            const wh = smooth((y - l.y0) / (l.yc - l.y0 + 24)), wk = smooth((y - (ky - 15)) / 30);      // 0 inside the body, 1 in the free leg
            const p1 = rot(x, y, hx, hy, q.hip * wh);
            let px = p1[0], py = p1[1];
            if (wk > 0) { const kk = rot(x, y, kx, ky, q.knee), p2 = rot(kk[0], kk[1], hx, hy, q.hip * wh); px += (p2[0] - px) * wk; py += (p2[1] - py) * wk; }
            if (k === 0) g.moveTo(px, py); else g.lineTo(px, py);
          }
          g.closePath();
        };
        const tailPath = () => {
          const cx = rig.tail.pivot[0], cy = rig.tail.pivot[1];
          g.beginPath();
          for (const poly of rig.tail.poly) {
            for (let k = 0; k < poly.length; k += 2) {
              const x = poly[k], y = poly[k + 1], w = Math.pow(Math.min(1, Math.max(0, (cy - y) / 150)), 1.2);   // the tip moves most
              const p = rot(x, y, cx, cy, sway * w);
              if (k === 0) g.moveTo(p[0], p[1]); else g.lineTo(p[0], p[1]);
            }
            g.closePath();
          }
        };
        const FAR = '#1c1d24';
        const draw = (pass) => {
          const paint = (col) => { if (pass === 0) { g.fill(); g.stroke(); } else { g.fillStyle = col; g.strokeStyle = col; g.fill(); g.stroke(); } };
          legPath(rig.legs[1], pose[1]); paint(FAR);                                                   // far front leg (a shade darker so the legs read apart)
          legPath(rig.legs[3], pose[3]); paint(BODY);
          g.beginPath(); for (const poly of rig.body) path(poly); paint(BODY);
          tailPath(); paint(BODY);
          for (const i of [0, 2]) { legPath(rig.legs[i], pose[i]); paint(BODY); }                      // near legs
        };
        g.save(); g.translate(0, bob); g.globalAlpha = 1;
        g.lineJoin = 'round'; g.fillStyle = RIM; g.strokeStyle = RIM; g.lineWidth = 4; draw(0);
        g.lineWidth = 1.2; draw(1);
        eye(rig.eye);
        g.restore();
        if (buf) { g = main; g.save(); g.globalAlpha = 1 - s * s; g.drawImage(buf, -90, -360); g.restore(); }
      }
      // ---- sitting (drawn cross-faded in while the walker fades out)
      if (s > 0) {
        const breathe = 1 + Math.sin(t * 1.6) * 0.006;
        g.save(); g.globalAlpha = s * (2 - s > 1 ? 1 : 1); g.scale(1, breathe);
        g.lineJoin = 'round'; g.strokeStyle = RIM; g.lineWidth = 4; g.beginPath(); for (const poly of D.sit.body) path(poly); g.stroke();
        g.fillStyle = BODY; g.beginPath(); for (const poly of D.sit.body) path(poly); g.fill();
        eye(D.sit.eye);
        g.restore();
      }
      g.restore();
    }
  };
})();
