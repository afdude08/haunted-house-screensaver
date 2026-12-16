// mystery-core.js - a clean re-implementation of the logic of the original "Mystery" screensaver scene DLL
// (a data-driven actor/timer state machine) plus the Wildlife engine's sprite-sequence model.
// It is renderer-agnostic: it talks to the outside world through an `env` object (create sprite, place, sound, ...).
// Works in the browser (window.MysteryCore) and in Node (module.exports) so it can be verified against traces.
(function (root) {
  'use strict';

  // ---------------------------------------------------------------- data decoding helpers
  const hexBytes = (h) => { const b = new Uint8Array(h.length / 2); for (let i = 0; i < b.length; i++) b[i] = parseInt(h.substr(i * 2, 2), 16); return b; };
  const dv = (b) => new DataView(b.buffer, b.byteOffset, b.byteLength);

  /** Parse the original's packed 158-byte actor records into objects. */
  function parseActor(hex, index) {
    const b = hexBytes(hex), v = dv(b), u32 = (o) => v.getUint32(o, true), i32 = (o) => v.getInt32(o, true), u16 = (o) => v.getUint16(o, true);
    return {
      index, ident: u16(0), id: u16(2), X: i32(4), Y: i32(8), A: i32(12), kind: i32(0x10), tile: i32(0x14), f18: i32(0x18), f1c: i32(0x1c),
      w: i32(0x20), h: i32(0x24), f28: i32(0x28), f2c: i32(0x2c), f30: i32(0x30), f34: i32(0x34), a2: i32(0x38), x2: i32(0x3c), y2: i32(0x40),
      f44: i32(0x44), f48: i32(0x48), minW: i32(0x4c), minH: i32(0x50), F: u16(0x54), sx: i32(0x56), sy: i32(0x5a), dir: i32(0x5e), group: i32(0x62),
      state: i32(0x66), tflags: i32(0x6a), pmask: i32(0x6e), count: i32(0x72), flags: i32(0x76), anim: i32(0x7a), t1: u32(0x7e), t2: u32(0x82),
      needShow: i32(0x86), moving: i32(0x8a), match: i32(0x8e), spr: null, offX: i32(0x96), offY: i32(0x9a),
    };
  }
  function parseStatic(w, index) { // w = [w0,id, 20 dwords]
    const d = w.slice(2);
    return { index, id: w[1], X: d[0], Y: d[1], A: d[2], kind: d[3], tile: d[4], f18: d[5], f1c: d[6], w: d[7], h: d[8], f28: d[9], f2c: d[10], f30: d[11], f34: d[12],
      a2: d[13], x2: d[14], y2: d[15], f44: d[16], f48: d[17], minW: d[18], minH: d[19] };
  }
  function parseAnim(hex) {
    const b = hexBytes(hex), v = dv(b), i32 = (o) => v.getInt32(o, true), u16 = (o) => v.getUint16(o, true);
    return { seq: i32(2), kind: i32(6), p0a: [i32(0x0a), i32(0x0e)], p12: [i32(0x12), i32(0x16)], p1a: [i32(0x1a), i32(0x1e)], p22: [i32(0x22), i32(0x26)], p2a: [i32(0x2a), i32(0x2e)],
      linkId: u16(0x32), link: i32(0x36), f3a: b[0x3a], f3e: b[0x3e], f3f: b[0x3f] };
  }

  // ---------------------------------------------------------------- engine model (sprites, sequences, sounds)
  class Sprite {
    constructor(id, data, bmpSize) {
      const d = data.sprites[id], def = data.defs[d.def];
      const bs = bmpSize(def.bitmap), frames = Math.max(1, def.frames);
      this.id = id; this.frames = frames; this.w = Math.floor(bs.w / frames); this.h = bs.h; this.bitmap = def.bitmap;
      this.seqs = d.seqs.map((sid) => data.seqs[sid]); this.seqCount = this.seqs.length;
      this.next = new Array(this.seqCount).fill(0);
      this.curSeq = 0xFFFF; this.step = 0xFFFF; this.lastFrame = 0xFFFF; this.frame = 0; this.vis = true;
      // like the original engine, a new sprite starts just outside the top-left corner
      this.x = -(this.w + 1); this.y = -(this.h + 1);
      this.px = this.x; this.py = this.y; this.stepAt = 0; this.stepMs = 55;   // previous position / time of last step (renderer interpolates between steps)
      this.prevFrame = 0; this.frameAt = 0; this.actor = null;      // previous frame + when the frame changed (renderer cross-fades slow animations)
    }
  }

  class Engine {
    constructor(data, bmpSize, clock, hooks) { this.data = data; this.bmpSize = bmpSize; this.clock = clock; this.hooks = hooks || {}; this.sprites = new Set(); }
    create(id) { const s = new Sprite(id, this.data, this.bmpSize); this.sprites.add(s); this.hooks.onCreate && this.hooks.onCreate(s); return s; }
    del(s) { this.sprites.delete(s); this.hooks.onDelete && this.hooks.onDelete(s); }
    show(s) { s.vis = true; this.hooks.onShow && this.hooks.onShow(s, true); }
    hide(s) { s.vis = false; this.hooks.onShow && this.hooks.onShow(s, false); }
    setSeq(s, q) {
      if (s.curSeq !== q && s.seqCount > q) { s.curSeq = q; s.step = 0xFFFF; s.lastFrame = 0xFFFF; }
      this.hooks.onSetSeq && this.hooks.onSetSeq(s, q);
    }
    /** glide = true only for movement produced by a sequence step (the renderer interpolates it); teleports never glide */
    place(s, frame, x, y, glide) {
      if (frame >= 0xFFFF) frame = 0;
      const now = this.clock();
      if (glide) { s.px = s.x; s.py = s.y; } else { s.px = x; s.py = y; }
      s.stepAt = now;
      if (frame !== s.frame) { s.prevFrame = s.frame; s.frameAt = now; }
      s.frame = frame; s.x = x; s.y = y;
      this.hooks.onPlace && this.hooks.onPlace(s);
    }
    /** slot 13: show the frame of `step` of the current sequence at (x,y) without advancing */
    placeStep(s, step, x, y) {
      let fr = step;
      if (s.curSeq !== 0xFFFF) { const q = s.seqs[s.curSeq]; fr = step >= q.n ? q.entries[0][2] : q.entries[step][2]; }
      if (s.curSeq !== 0xFFFF) s.stepMs = s.seqs[s.curSeq].delay;
      this.place(s, fr, x, y, false);
      this.hooks.onPlaceStep && this.hooks.onPlaceStep(s, step, x, y, fr);
    }
    move(s, x, y) { this.place(s, s.frame, x, y, false); this.hooks.onMove && this.hooks.onMove(s, x, y); }
    advance(s) {
      if (s.curSeq === 0xFFFF || s.curSeq >= s.seqCount) return 0;
      const q = s.seqs[s.curSeq]; if (q.n <= 0) return 1;
      s.step = ((s.step + 1) & 0xFFFF) % q.n;
      const en = q.entries[s.step];
      if (en[3] !== 0) this.hooks.onSound && this.hooks.onSound(en[3], s);
      if (!(en[0] === 0 && en[1] === 0 && s.lastFrame === en[2])) { s.lastFrame = en[2]; s.stepMs = q.delay; this.place(s, en[2], s.x + en[0], s.y + en[1], true); }
      return s.step === q.n - 1 ? 1 : 0;
    }
    /** slot 9: advance the sprite's sequence if its step time has come; returns 1 when the last step of the sequence just played */
    stepSprite(s) {
      if (!s || s.seqCount === 0 || s.curSeq === 0xFFFF) return 0;
      const now = this.clock(); if (s.next[s.curSeq] > now) return 0;
      const r = this.advance(s); s.next[s.curSeq] = now + s.seqs[s.curSeq].delay; return r;
    }
  }

  // ---------------------------------------------------------------- the scene logic (port of Mystery.dll)
  class Scene {
    /**
     * @param data   decoded resources + tables (mystery_data.json)
     * @param env    { engine, drawStatic(id,x,y,S), log?(string) }
     * @param W,H    virtual screen size
     * @param clock  () => ms
     * @param seed   value passed to srand() at start (original used GetTickCount())
     */
    constructor(data, env, W, H, clock, seed) {
      this.data = data; this.env = env; this.eng = env.engine; this.W = W; this.H = H; this.clock = clock; this.err = false;
      this.actors = data.actors.map(parseActor);
      this.statics = data.statics.map(parseStatic);
      this.anim = data.anim.map(parseAnim);
      this.groups = data.groups;
      this.rseed = 1; this.log = env.log || (() => {});
      // "Initialize"
      this.srand(1);
      this.drawStatics();
      this.srand(seed >>> 0);
      this.startActors();
    }

    // ---- CRT rand()
    srand(s) { this.rseed = s >>> 0; }
    rand() { this.rseed = (Math.imul(this.rseed, 214013) + 2531011) >>> 0; return (this.rseed >>> 16) & 0x7fff; }
    randRange(a, b) { const r = this.rand(); return a + ((Math.imul(b - a, r) / 32767) | 0); }
    now() { return this.clock() >>> 0; }

    // ---- 792715a0: resolve an anchor code to screen coordinates
    align(pt, code) {
      const W = this.W, H = this.H;
      switch (code) { case 2: case 3: case 7: pt.x = W - pt.x; break; case 5: case 6: case 8: pt.x += (W / 2) | 0; break; }
      switch (code) { case 3: case 4: case 8: pt.y = H - pt.y; break; case 5: case 7: case 9: pt.y += (H / 2) | 0; break; }
      return pt;
    }

    // ---------------------------------------------------------------- static scenery (79271210)
    drawStatics() {
      for (const S of this.statics) {
        if (this.err) break;
        if (S.minW < this.W || S.minH < this.H) {
          if (S.tile !== 0) this.drawTiled(S);
          else { const pt = this.align({ x: S.X, y: S.Y }, S.A); this.env.drawStatic(S.id, pt.x, pt.y, S); }
        }
      }
    }
    /** 792712a0 - tiled / scattered scenery (rocks, fence strips) */
    drawTiled(S) {
      if (S.tile === 0) return;
      const p1 = this.align({ x: S.X, y: S.Y }, S.A);
      const p2 = this.align({ x: S.x2, y: S.y2 }, S.a2);
      p2.x += S.X; p2.y += S.Y;
      let stepX = S.f28, stepY = S.f2c;
      const spanX = S.w + (p2.x - p1.x), spanY = S.h + (p2.y - p1.y);
      let nx, ny;
      if (S.f1c & 1) {
        nx = S.f30 > 0 ? (((spanX - S.w) / S.f30) | 0) + 1 : 1;
        ny = S.f34 > 0 ? (((spanY - S.h) / S.f34) | 0) + 1 : 1;
      } else if (S.f1c & 2) {
        nx = S.f30 > 0 ? (((spanX - S.w) / S.f30) | 0) + 2 : 1;
        ny = S.f34 > 0 ? (((spanY - S.h) / S.f34) | 0) + 2 : 1;
        if (nx > 1) stepX = S.w + (((spanX - nx * S.w) / (nx - 1)) | 0);
        if (ny > 1) stepY = S.h + (((spanY - ny * S.h) / (ny - 1)) | 0);
        if (stepX < S.f28) stepX = S.f28;
        if (stepY < S.f2c) stepY = S.f2c;
      } else { nx = p1.x; ny = 1; }
      if (S.f18 !== 0) nx = 1;
      const cur = { x: p1.x, y: p1.y };
      const draw = (x, y) => this.env.drawStatic(S.id, x, y, S);
      if (S.f1c & 4) {
        const limX = p2.x + ((S.f44 / 2) | 0);
        for (let row = 0; row < ny && !this.err; row++) {
          for (;;) {
            cur.x += this.randRange(0, S.f44) - ((S.f44 / 2) | 0);
            const px = cur.x, py = cur.y + this.randRange(0, S.f48) - ((S.f48 / 2) | 0);
            draw(px, py);
            cur.x += stepX;
            if (S.f18 !== 0 || cur.x > limX) break;
          }
          if (S.f18 === 0) cur.x = p1.x;
          cur.y += stepY;
        }
      } else {
        for (let row = 0; row < ny && !this.err; row++) {
          for (let col = 0; col < nx && !this.err; col++) { draw(cur.x, cur.y); cur.x += stepX; }
          if (S.f18 === 0) cur.x = p1.x;
          cur.y += stepY;
        }
      }
    }

    // ---------------------------------------------------------------- actors
    startActors() {
      for (const A of this.actors) {
        if (this.err) break;
        if (A.minW < this.W || A.minH < this.H) {
          if (A.tile !== 0) this.drawTiled(A);
          else if (A.kind === 1) { const pt = this.align({ x: A.X, y: A.Y }, A.A); this.env.drawStatic(A.id, pt.x, pt.y, A); }
          else this.startActor(A);
        }
      }
    }
    findActor(ident) { return this.actors.find((a) => a.ident === ident) || null; }
    rec(A) { return this.anim[A.anim]; }

    // ---- 79271f90: (re)start an actor's script group
    startActor(A) {
      const g = this.groups[A.group];
      A.anim = g ? g[0] : 0;
      if (A.anim <= 0) return;
      if (A.state === 0) {
        if (A.F & 4) { const r = this.rec(A); if (r.kind === 0 && r.link !== 0) { this.nextRec(A); return; } }
        this.execRec(A);
      } else if (A.state === 6) {
        if (A.F & 2) this.place(A, (A.F & 0x1000) ? 1 : 2);
        if (!(A.F & 0x4000)) {
          const r = this.rec(A);
          if (r.kind === 0 && r.link !== 0) this.execRec(A);
          return;
        }
        if (this.rec(A).kind === 0) { do { A.anim++; } while (this.rec(A).kind === 0); }
        this.execRec(A);
      } else this.execRec(A);
    }

    // ---- 792720c0: next record, or wrap around at the end of the group
    nextRec(A) {
      A.anim++;
      if (this.groups[A.group][1] >= A.anim) this.execRec(A);
      else { this.finishGroup(A); this.startActor(A); }
    }
    // ---- 79272080
    finishGroup(A) {
      A.pmask = 0;
      this.clearTimers(A);
      this.setState(A, 6);
    }
    clearTimers(A) { A.t2 = 0; A.t1 = 0; A.tflags = 0; }

    // ---- 79272100: execute the current record
    execRec(A) {
      const r = this.rec(A);
      A.pmask = 0; this.clearTimers(A);
      if (r.kind === 2) {
        this.enterSequence(A, r);
        this.setState(A, 3);
        if (r.f3a & 2) this.setTimer(A, 2, r.p12);
        else if (r.f3a & 4) this.setTimer(A, 4, r.p0a);
        // (link triggers are not used by this scene)
        A.F = (r.f3e & 0x40) ? (A.F | 0x40) : (A.F & ~0x40);
        A.F = (r.f3f & 2) ? (A.F | 0x200) : (A.F & ~0x200);
        A.F = (r.f3f & 4) ? (A.F | 0x400) : (A.F & ~0x400);
        A.F = (r.f3e & 0x80) ? (A.F | 0x80) : (A.F & ~0x80);
        A.F = (r.f3f & 1) ? (A.F | 0x100) : (A.F & ~0x100);
        return;
      }
      if (r.f3a & 1) { this.setTimer(A, 1, r.p22); this.setState(A, 2); return; }
      this.nextRec(A);
    }
    // ---- 79272240: make the actor's sprite show sequence rec.seq at its current position
    enterSequence(A, r) {
      this.ensureSprite(A);
      this.eng.setSeq(A.spr, r.seq & 0xFFFF);
      const s = A.spr; this.eng.placeStep(s, 0, s.x, s.y);
    }
    // ---- 79272340
    ensureSprite(A) {
      if (!A.spr) { A.spr = this.eng.create(A.id); A.spr.actor = A; }
      if (A.needShow) { this.eng.show(A.spr); A.needShow = 0; }
    }
    // ---- 79272440: arm a timer. mode 4 = loop counter; mode 2 = absolute deadline; others (1,8,16) = deadline in t1
    setTimer(A, mode, pair) {
      const v = this.randRange(pair[0], pair[1]);
      if (mode === 4) { A.t2 = v >>> 0; A.tflags |= 4; }
      else if (mode === 2) { A.t2 = (this.now() + 55 * v) >>> 0; A.tflags |= 2; }
      else { A.t1 = (this.now() + 55 * v) >>> 0; A.tflags |= mode; }
    }
    // ---- 792724f0: has the armed timer expired?
    timerExpired(A) {
      const f = A.tflags; if (!f) return false;
      if (f & 0x19) { if (this.now() < A.t1) return false; A.tflags &= ~0x19; return true; }
      if (f & 4) { if (A.t2 > 0) { /* still counting */ } else { A.tflags &= ~4; return true; } }
      if (A.tflags & 2) { if (this.now() < A.t2) return false; A.tflags &= ~2; return true; }
      return false;
    }

    // ---- 79271d50: state transitions (0 idle, 1/2 waiting, 3 active, 4/5 wait after run/edge, 6 group finished)
    setState(A, ns) {
      switch (A.state) {
        case 0:
          if (ns === 0) return;
          if (ns === 1 || ns === 2) { this.enterWaiting(A); A.state = ns; return; }
          if (ns === 3) { this.ensureSprite(A); this.computeOffsets(A); A.state = ns; return; }
          A.state = ns; return;
        case 1: if (ns === 1) return; if (ns === 3) { this.ensureSprite(A); this.computeOffsets(A); } A.state = ns; return;
        case 2: if (ns === 2) return; if (ns === 3) { this.ensureSprite(A); this.computeOffsets(A); } A.state = ns; return;
        case 3:
          if (ns === 3) return;
          this.deactivate(A); A.state = ns; return;
        case 4: if (ns === 4) return; if (ns === 3) this.ensureSprite(A); A.state = ns; return;
        case 5: if (ns === 5) return; if (ns === 3) this.ensureSprite(A); A.state = ns; return;
        case 6:
          if (ns === 6) return;
          if (ns === 3) { this.ensureSprite(A); A.state = ns; return; }
          A.state = ns; return;
        default: A.state = ns;
      }
    }
    // ---- 79272300: first entry into a waiting state: create the sprite (hidden if F&0x10)
    enterWaiting(A) {
      if (A.F & 8) return;
      A.needShow = (A.F & 0x10) === 0 ? 1 : 0;
      this.ensureSprite(A);
      this.deactivate(A);
      this.computeOffsets(A);
    }
    // ---- 792723a0: leave the active state
    deactivate(A) {
      if (A.F & 8) {
        if (this.edgeStatus(A) === 0) { const p = this.eng2pos(A); this.exitTarget(A, p, 0); }
        this.eng.del(A.spr); A.spr = null;
      } else if (A.F & 0x10) { if (A.spr) this.eng.hide(A.spr); A.needShow = 1; }
    }
    eng2pos(A) { return { x: A.spr.x, y: A.spr.y }; }
    // ---- 79272560: remember the sprite size; (re)positions the sprite at its start position
    computeOffsets(A) {
      this.place(A, (A.F & 0x800) ? 1 : 2);
      A.offX = A.spr.w; A.offY = A.spr.h;
    }
    // ---- 792725c0: position the sprite. mode 1 = start just off-screen (entry), 2 = start position, 3 = exit target
    place(A, mode) {
      const s = A.spr; let pt;
      if (mode === 1) {
        pt = this.align({ x: A.sx, y: A.sy }, A.A); this.entryPoint(pt, A.dir, A.w, A.h); A.moving = 1;
      } else if (mode === 2) {
        pt = this.align({ x: A.sx, y: A.sy }, A.A);
      } else if (mode === 3) {
        const code = this.edgeStatus(A); pt = { x: s.x, y: s.y }; this.exitTarget(A, pt, code); A.moving = 1;
      } else { return { x: s.x, y: s.y }; }
      this.eng.move(s, pt.x, pt.y);
      return pt;
    }
    // ---- 792727a0
    entryPoint(pt, dir, w, h) {
      switch (dir) { case 6: pt.y = -h; break; case 7: pt.x = this.W; break; case 8: pt.y = this.H; break; case 9: pt.x = -w; break; }
    }
    // ---- 79272730 (pt already holds the sprite's current position)
    exitTarget(A, pt, code) {
      switch (code) { case 6: pt.y = this.H; break; case 7: pt.x = -A.w; break; case 8: pt.y = -A.h; break; case 9: pt.x = this.W; break; }
    }
    // ---- 79272690: which screen edge has the sprite left? (0 = still on screen)
    edgeStatus(A) {
      if (!A.spr) return 99;
      const p = A.spr; let di = 0;
      if (!(this.W > p.x)) di = 7;
      if (!(this.H > p.y)) di = 8;
      if (A.offX + p.x < 0) di = 9;
      if (A.offY + p.y < 0) di = 6;
      if (A.moving !== 0) { if (di !== 0) { A.moving = 0; return di; } di = 0; }
      return di;
    }

    // ---------------------------------------------------------------- per-tick update (DoDraw, 79271700)
    tick() {
      for (const A of this.actors) {
        if (this.err) break;
        if (A.state === 3) {
          if (this.edgeStatus(A) !== 0) this.edgeHit(A);
        }
        if (A.tflags !== 0) { if (this.timerExpired(A)) this.onTimer(A); }
        if (A.state === 3) { if (this.eng.stepSprite(A.spr) !== 0) this.onSequenceDone(A); }
      }
    }
    // ---- 79271ba0
    onTimer(A) { if (A.state === 4) this.afterRun(A); else if (A.state === 5) this.afterEdge(A); else this.nextRec(A); }
    // ---- 79271bd0
    onSequenceDone(A) { this.afterRun(A); }
    // ---- 79271c10
    afterRun(A) {
      if (A.F & 0x100) this.place(A, (A.F & 0x1000) ? 1 : 2);
      if (A.tflags & 4) A.t2 = (A.t2 - 1) >>> 0;
      if (A.F & 0x80) { this.nextRec(A); return; }
      this.setState(A, 3);
      if (A.tflags !== 0) { if (this.timerExpired(A)) this.onTimer(A); }
    }
    // ---- 79271c90 (sprite left the screen while active)
    edgeHit(A) {
      if (A.F & 0x200) { this.setTimer(A, 0x10, this.rec(A).p2a); this.setState(A, 5); return; }
      this.afterEdge(A);
    }
    // ---- 79271cf0
    afterEdge(A) {
      this.setState(A, 3);
      this.place(A, (A.F & 0x2000) ? ((A.F & 0x1000) ? 1 : 2) : 3);
      if (A.F & 0x400) this.nextRec(A);
    }
  }

  root.MysteryCore = { Engine, Sprite, Scene, parseActor, parseStatic, parseAnim };
  if (typeof module !== 'undefined') module.exports = root.MysteryCore;
})(typeof window !== 'undefined' ? window : globalThis);
