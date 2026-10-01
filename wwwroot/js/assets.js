// assets.js - procedurally generated sprites. No image files needed: the moon, glows,
// fog and clouds are all painted into offscreen canvases once and then re-used.
(function () {
  'use strict';
  const HH = window.HH;
  const { TAU } = HH;
  const A = (HH.assets = {});

  /** Detailed full moon: maria, ~300 craters with rims, Tycho ray system, limb darkening. */
  A.moon = function (d) {
    const r = HH.rng(1337);
    const c = HH.makeCanvas(d, d);
    const g = c.getContext('2d');
    const R = d / 2;

    g.save();
    g.beginPath(); g.arc(R, R, R, 0, TAU); g.clip();

    // Base regolith
    let gr = g.createRadialGradient(R * 0.8, R * 0.75, R * 0.1, R, R, R);
    gr.addColorStop(0, '#fbf8ec'); gr.addColorStop(0.6, '#e3e0d3'); gr.addColorStop(1, '#bcbbb4');
    g.fillStyle = gr; g.fillRect(0, 0, d, d);

    // Maria: [cx, cy, rx, ry] in unit-disc coordinates
    const maria = [[-.15, -.4, .34, .26], [.28, -.3, .2, .2], [.42, 0, .22, .18], [.78, -.22, .1, .09],
                   [.62, .28, .15, .13], [-.2, .38, .22, .18], [-.62, -.05, .36, .3], [.1, -.05, .14, .12]];
    for (const [mx, my, rx, ry] of maria) {
      for (let i = 0; i < 18; i++) {
        const a = r() * TAU, k = Math.sqrt(r());
        const px = R + (mx + Math.cos(a) * rx * k * 0.7) * R;
        const py = R + (my + Math.sin(a) * ry * k * 0.7) * R;
        const rr = R * rx * (0.35 + r() * 0.35);
        const gg = g.createRadialGradient(px, py, 0, px, py, rr);
        gg.addColorStop(0, 'rgba(84,92,110,0.15)'); gg.addColorStop(1, 'rgba(84,92,110,0)');
        g.fillStyle = gg; g.fillRect(px - rr, py - rr, rr * 2, rr * 2);
      }
    }

    // Tycho rays
    const tx = R - R * 0.12, ty = R + R * 0.62;
    g.lineCap = 'round';
    for (let i = 0; i < 34; i++) {
      const a = r() * TAU, len = R * (0.3 + r() * 0.75);
      g.strokeStyle = `rgba(255,255,250,${0.05 + r() * 0.08})`;
      g.lineWidth = 1 + r() * d * 0.004;
      g.beginPath(); g.moveTo(tx, ty); g.lineTo(tx + Math.cos(a) * len, ty + Math.sin(a) * len); g.stroke();
    }

    // Craters (power-law sizes)
    for (let i = 0; i < 420; i++) {
      const a = r() * TAU, k = Math.sqrt(r()) * 0.97;
      const cx = R + Math.cos(a) * k * R, cy = R + Math.sin(a) * k * R;
      const cr = R * (0.008 + 0.075 * Math.pow(r(), 4));
      const fg = g.createRadialGradient(cx + cr * 0.2, cy + cr * 0.2, 0, cx, cy, cr);
      fg.addColorStop(0, 'rgba(70,74,88,0.20)'); fg.addColorStop(0.8, 'rgba(70,74,88,0.10)'); fg.addColorStop(1, 'rgba(70,74,88,0)');
      g.fillStyle = fg; g.beginPath(); g.arc(cx, cy, cr, 0, TAU); g.fill();
      g.lineWidth = Math.max(1, cr * 0.12);
      g.strokeStyle = 'rgba(255,255,250,0.16)';
      g.beginPath(); g.arc(cx, cy, cr, Math.PI * 0.85, Math.PI * 1.65); g.stroke();   // lit rim
      g.strokeStyle = 'rgba(40,44,58,0.12)';
      g.beginPath(); g.arc(cx, cy, cr, -Math.PI * 0.15, Math.PI * 0.65); g.stroke();  // shadowed rim
    }
    // Tycho itself
    g.fillStyle = 'rgba(255,255,255,0.35)'; g.beginPath(); g.arc(tx, ty, R * 0.03, 0, TAU); g.fill();

    // Fine speckle grain
    for (let i = 0; i < 7000; i++) {
      const a = r() * TAU, k = Math.sqrt(r());
      g.fillStyle = r() < 0.5 ? 'rgba(60,64,80,0.07)' : 'rgba(255,255,255,0.07)';
      g.fillRect(R + Math.cos(a) * k * R, R + Math.sin(a) * k * R, 1 + r() * 2, 1 + r() * 2);
    }

    // Limb darkening + cool night tint
    gr = g.createRadialGradient(R, R, R * 0.55, R, R, R);
    gr.addColorStop(0, 'rgba(25,32,60,0)'); gr.addColorStop(1, 'rgba(25,32,60,0.5)');
    g.fillStyle = gr; g.fillRect(0, 0, d, d);
    g.fillStyle = 'rgba(140,170,240,0.07)'; g.fillRect(0, 0, d, d);
    g.restore();
    return c;
  };

  /** Soft round glow. rgb = [r,g,b]; a = peak alpha. */
  A.glow = function (size, rgb, a) {
    const c = HH.makeCanvas(size, size), g = c.getContext('2d'), h = size / 2;
    const gr = g.createRadialGradient(h, h, 0, h, h, h);
    const col = (k) => `rgba(${rgb[0]},${rgb[1]},${rgb[2]},${(a * k).toFixed(4)})`;
    gr.addColorStop(0, col(1)); gr.addColorStop(0.2, col(0.6)); gr.addColorStop(0.5, col(0.2));
    gr.addColorStop(0.8, col(0.04)); gr.addColorStop(1, col(0));
    g.fillStyle = gr; g.fillRect(0, 0, size, size);
    return c;
  };

  /** Wide, soft ground fog bank (many overlapping feathered blobs). */
  A.fog = function (seed) {
    const r = HH.rng(seed), w = 1400, h = 320;
    const c = HH.makeCanvas(w, h), g = c.getContext('2d');
    for (let i = 0; i < 26; i++) {
      const px = 200 + r() * (w - 400), py = h * (0.35 + r() * 0.35);
      const rx = 130 + r() * 200, ry = 40 + r() * 70;
      g.save(); g.translate(px, py); g.scale(1, ry / rx);
      const gr = g.createRadialGradient(0, 0, 0, 0, 0, rx);
      gr.addColorStop(0, 'rgba(176,196,232,0.22)'); gr.addColorStop(0.6, 'rgba(150,172,214,0.08)'); gr.addColorStop(1, 'rgba(150,172,214,0)');
      g.fillStyle = gr; g.fillRect(-rx, -rx, rx * 2, rx * 2); g.restore();
    }
    return c;
  };

  /** Night cloud built from fractal noise: soft billowing body, flat base, moonlit top edges. Returns {base, glow}: `glow` is the
   *  same shape lit from inside, added on top during lightning flashes. kind 'thick' = storm cumulus, 'wisp' = thin stretched cloud. */
  A.cloud = function (seed, kind) {
    const W = 640, H = 240, thick = kind !== 'wisp';
    const hash = (x, y) => { let h = Math.imul(x, 374761393) ^ Math.imul(y, 668265263) ^ Math.imul(seed, 2147483647); h = Math.imul(h ^ (h >>> 13), 1274126177); return ((h ^ (h >>> 16)) >>> 0) / 4294967296; };
    const vnoise = (x, y) => {
      const ix = Math.floor(x), iy = Math.floor(y), fx = x - ix, fy = y - iy, ux = fx * fx * (3 - 2 * fx), uy = fy * fy * (3 - 2 * fy);
      const a = hash(ix, iy), b = hash(ix + 1, iy), c = hash(ix, iy + 1), d = hash(ix + 1, iy + 1);
      return a + (b - a) * ux + (c - a) * uy + (a - b - c + d) * ux * uy;
    };
    const fbm = (x, y) => { let s = 0, amp = 0.5, f = 1; for (let o = 0; o < 5; o++) { s += amp * vnoise(x * f, y * f); f *= 2.03; amp *= 0.5; } return s; };
    const v = new Float32Array(W * H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      const nx = x / W, ny = y / H;
      let dx = (nx - 0.5) * 2 + (fbm(nx * 2.2 + 9, ny * 2.2) - 0.5) * 0.55, dy = (ny - 0.5) * 2;
      let mask = 1 - (dx * dx * 0.95 + dy * dy * (thick ? 1.5 : 2.6));
      if (thick && dy > 0.25) mask -= (dy - 0.25) * 1.4;                     // flatter base
      v[y * W + x] = fbm(nx * (thick ? 4.4 : 7) + seed, ny * (thick ? 3.2 : 2.4)) * 1.05 + mask * (thick ? 0.8 : 0.6) - (thick ? 0.46 : 0.6);
    }
    const sm = (a, b, x) => { const t = Math.min(1, Math.max(0, (x - a) / (b - a))); return t * t * (3 - 2 * t); };
    const cb = HH.makeCanvas(W, H), cg = HH.makeCanvas(W, H);
    const ib = cb.getContext('2d').createImageData(W, H), ig = cg.getContext('2d').createImageData(W, H);
    for (let y = 0; y < H; y++) for (let x = 0; x < W; x++) {
      const i = y * W + x, d = v[i], al = thick ? sm(0.16, 0.46, d) : sm(0.18, 0.55, d) * 0.6;
      if (al <= 0.003) continue;
      const down = v[Math.min(H - 1, y + 7) * W + x], lit = Math.min(1, Math.max(0, (down - d) * 3.4)) * (1 - 0.5 * Math.min(1, d * 1.6));
      const body = Math.min(1, Math.max(0, d * 1.5 - 0.15));                                // denser = darker
      const j = i * 4;
      ib.data[j] = 34 - 26 * body + 100 * lit; ib.data[j + 1] = 42 - 30 * body + 112 * lit; ib.data[j + 2] = 68 - 42 * body + 150 * lit; ib.data[j + 3] = al * 255;
      const gl = 0.35 + 0.65 * (1 - body * 0.7);
      ig.data[j] = 150 * gl; ig.data[j + 1] = 175 * gl; ig.data[j + 2] = 255 * gl; ig.data[j + 3] = al * 255;
    }
    cb.getContext('2d').putImageData(ib, 0, 0); cg.getContext('2d').putImageData(ig, 0, 0);
    return { base: cb, glow: cg, w: W, h: H };
  };
})();
