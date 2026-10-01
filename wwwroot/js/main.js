// main.js - bootstrap + screensaver "exit on any input" behaviour.
(function () {
  'use strict';
  const HH = window.HH;
  const classic = HH.config.scene === 'classic';
  const splash = document.getElementById('splash');
  if (splash && HH.config.preview) splash.remove();                  // the tiny live preview in the Settings dialog has no room for it
  const shown = performance.now();
  // The orange splash is already on screen. Build the (slow) scene a moment later so the splash gets painted first,
  // then fade it out once the scene is drawing (and it has been up long enough to read).
  const boot = () => {
    const engine = classic ? new HH.Classic(document.getElementById('c')) : new HH.Engine(document.getElementById('c'));
    HH.engine = engine; // exposed for debugging
    if (!classic && HH.audio) HH.audio.init();
    engine.start();
    const tmr = setInterval(() => {
      if (engine.ready === false || performance.now() - shown < 2200) return;
      clearInterval(tmr);
      if (splash) { splash.classList.add('gone'); setTimeout(() => splash.remove(), 1000); }
    }, 100);
  };
  // load the pre-rendered scenery layers (vector scene), then build the scene
  if (classic || !HH.baked) setTimeout(boot, 120);
  else {
    let left = 4; HH.bakedImgs = {};
    for (const n of ['house', 'fg', 'moon', 'clouds']) { const im = new Image(); im.onload = im.onerror = () => { if (--left === 0) setTimeout(boot, 30); }; im.src = 'baked/' + n + '.webp'; HH.bakedImgs[n] = im; }
  }

  // Ask the native host (WebView2) to close. Harmless when opened in a normal browser.
  function requestExit() {
    try { if (window.chrome && window.chrome.webview) window.chrome.webview.postMessage('exit'); } catch (e) { /* ignore */ }
  }

  if (HH.config.debug || HH.config.preview) return; // windowed test / tiny preview: never auto-exit

  const t0 = performance.now();
  let sx = null, sy = null;
  addEventListener('mousemove', (e) => {
    if (sx === null) { sx = e.screenX; sy = e.screenY; return; }          // first event only sets the baseline
    if (performance.now() - t0 < 1500) { sx = e.screenX; sy = e.screenY; return; } // ignore start-up jitter
    if (Math.hypot(e.screenX - sx, e.screenY - sy) > 12) requestExit();
  });
  for (const ev of ['mousedown', 'keydown', 'wheel', 'touchstart', 'pointerdown']) addEventListener(ev, requestExit, { passive: true });
})();
