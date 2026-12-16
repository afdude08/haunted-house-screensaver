# Haunted House Screensaver (Windows 10/11)


## Screenshots
Classic (remastered original) | Enhanced (new vector art)
--- | ---
![Classic](docs/Haunted_House_Classic_4K.jpg) | ![Enhanced](docs/Haunted_House_4K.jpg)

Full-resolution 4K renders (PNG) are in `docs/`.
Two scenes in one screensaver (pick one in Configure):

1. **Classic Mystery (remastered) - the default.** The original Microsoft Plus! "Mystery" screensaver, faithfully rebuilt for modern
   Windows: the scene logic is a clean port of the original scene DLL (verified event-for-event against the original running with the
   same random seed), the artwork is the original re-processed at 5x resolution (colour-key removed, de-dithered, upscaled, sharpened),
   and the sounds are the original four samples decoded to plain audio. The original moved things in 55 ms steps (~18 fps);
   this version interpolates that motion every frame and cross-fades the slow frame changes (window lights, owl blink, door, twinkle).
   It lays itself out for any resolution exactly like the original did, so it fills 4K, ultrawide or a laptop screen.
2. **Enhanced haunted house (vector art).** A hand-drawn 4K scene of the same house, dressed like the classic one (black sky, rubble yard, moon rising at the left, brown bats with glowing eyes, a black cat, traced from your reference silhouettes, that walks across the yard with its tail up and sometimes stops to sit, an owl) and with extras of its own: witches, lightning, a front door that creeps open and shut with the original creak.

* **Enhanced scene**: native 4K vector art at your display's refresh rate; it uses the original creak, owl, moonrise and star sounds (wind, door slam and thunder are synthesised).
* Extras: the moon drifts across the sky (~25 min per crossing), windows fade on/off one at a time (the wide window left of the door shows the classic study: a scholar reading by candlelight), lightning + thunder, wind, door creaks, owl hoots (Web Audio, volume 0 = silent; plays on the primary monitor only).
* **Settings dialog** (right-click the `.scr` -> Configure, or the Settings button in Screen Saver Settings): bat flocks / lone bats / witches, fog, clouds (storm cloud cover that lights up with the lightning), stars, animation speed, owl, flickering windows, jack-o'-lanterns, bat burst, front door creeping open, render resolution (4K / 1440p / 1080p / 720p) and all-monitors vs primary-only. Saved per user in `HKCU\Software\HauntedHouseScreensaver`.
* Standard switches: `/s` run, `/p <hwnd>` live preview in the Settings dialog, `/c` configure. Extra: `/w` windowed debug (FPS counter + dev tools).
* No paid dependencies: .NET 8 (WinForms) + the free Microsoft WebView2 runtime (preinstalled on Windows 11).

## Build

Requirements: [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0). (WebView2 Runtime is already on Windows 11;
otherwise install the free "Evergreen" runtime from Microsoft.)

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
```

This produces **`dist\HauntedHouse.scr`** - one self-contained file (the whole scene is embedded; no .NET install needed to run it).

## Install

Either:

* `powershell -ExecutionPolicy Bypass -File .\install.ps1` (copies to `C:\Windows\System32`, opens the Settings dialog), or
* right-click `dist\HauntedHouse.scr` -> **Install**, or
* copy it to `C:\Windows\System32` yourself, then *Settings -> Personalization -> Lock screen -> Screen saver settings* and pick **HauntedHouse**.

Uninstall: delete `C:\Windows\System32\HauntedHouse.scr`.

## Try it without installing

```powershell
dotnet run -c Release -- /w      # windowed, with FPS counter
dotnet run -c Release -- /s      # full screen (move the mouse / press a key to exit)
```

You can also open the scene in any browser: serve `wwwroot/` with any static server and visit `index.html?debug`
(e.g. `cd wwwroot; python -m http.server 8123`). Handy for iterating on art without rebuilding the .NET host.

Troubleshooting: failures are logged to `%LOCALAPPDATA%\HauntedHouseScreensaver\log.txt`.
If it never draws, make sure the WebView2 Runtime is installed and hardware acceleration isn't disabled.

## Project layout

This repository holds three related projects:

| Folder | What it is |
|---|---|
| (root) | the screensaver: Classic and Enhanced scenes |
| `packed/` | wraps the original, unmodified screensaver and its DLLs into a single `.scr` (`packed/build.ps1`) |
| `research/` | reverse-engineering notes and tools behind the Classic scene, including the reference host |
| `original/` | one copy of the four original files (`Mystery.scr` and its DLLs), used by `packed/` and `research/` |

The screensaver itself:

```
HauntedHouse.csproj      .NET 10 WinForms host; embeds wwwroot/** into the exe
Program.cs               command-line switches (/s /p /c /w), one window per monitor
ScreensaverForm.cs       borderless topmost window + WebView2 + "any input exits" watcher
WebAssets.cs             serves the embedded files to WebView2 (https://haunted.local/)
NativeMethods.cs         the few Win32 calls
wwwroot/
  index.html             canvas + script tags (load order matters)
  js/util.js             HH namespace, math helpers, seeded RNG
  js/config.js           ALL tunables: counts, speeds, moon position
  js/assets.js           procedural sprites: moon (craters/maria), glows, fog, clouds
  js/scenery.js          static art: sky, house, trees, ground, rocks  (drawn once)
  js/actors.js           animated things: bats, witches, owl, fog, lights, stars, clouds
  js/engine.js           canvas sizing, cached layers, actor list, frame loop, draw order
  js/main.js             bootstrap + exit-on-input
```

## How the animation system works

* **Design space.** Everything is authored on a fixed 3840x2160 canvas. `engine.resize()` picks a uniform scale
  `s` that fits the screen (capped at 4K pixels), centres the design horizontally and bottom-aligns it, so the
  sky and ground simply extend on ultrawide / tall displays. Static layers and actors share that transform.
* **Cached layers.** `scenery.js` draws the sky+moon (`bg`), the ground+house (`house`) and trees/fence/rocks/vignette (`fg`)
  once per resize into offscreen canvases.
* **Frame order** (`Engine.render`): `bg` -> stars -> clouds -> far bats/witches -> `house` -> window & pumpkin
  light -> back fog -> `fg` -> owl -> front fog -> near bats/witches -> sparks. Depth is just draw order plus a
  per-creature depth value `z` (0..1) that scales size, speed and which pass draws it.
* **Actors** are small classes with `update(dt, t)` and `draw(g, t)`. Time is delta-based (clamped to 50 ms), so
  speed is identical at 30, 60 or 144 Hz.
  * *Bats*: a `Flock` follows a shared arc-plus-sine path; members trail the leader with offsets, flap at
    depth-dependent rates and bank along the path slope. A special flock erupts from the tower's belfry every 22-40 s.
  * *Witches*: slow horizontal glide + sine bob, tilt from vertical velocity, cape/hair waving via sine offsets,
    lantern flicker and ember particles from the broom. Witch #0 always crosses the moon.
  * *Windows*: layered sines + occasional "candle gutters out" dropouts.
  * *Front door*: like the classic scene it swings open and shut once in about 2 s under a single original creak (opening smoothly, closing faster and faster), then slams with a thud and bounces once; it repeats every 45-70 s. The leaf is hinged on the left and foreshortened as it swings, with visible thickness and a shadow cast into the hallway.
  * *Owl*: small state machine (turn head / hold / return, random blinks).

## Adding more stuff

1. **More bats / witches / fog / stars:** change the defaults in `js/config.js` (users can also change them in the Settings dialog). To add a new option: add a field in `Settings.cs`, a control in `ConfigForm.cs`, a URL parameter in `Settings.ToQuery()`, and read it in `js/config.js`.
2. **A new creature (ghost, cat, UFO...):** add a class to `js/actors.js` with `update(dt,t)` / `draw(g,t)`, then in
   `Engine.createActors()` instantiate it and add it to `this.updatables`; call its `draw` in `Engine.render()` at the depth you want
   (before `house` = behind the house, after `fg` = in front of everything).
3. **New window / pumpkin / prop:** add an entry to `S.layout` in `js/scenery.js`; frames, shutters and flicker are automatic
   for windows.
4. **Different look:** the palette lives in `scenery.js` (`OUT`, `siding()`, `roof()`, sky gradient) and the moon in `assets.js`.
5. **Debug the art in a browser** with `index.html?debug` - no rebuild needed.

## Notes

* Multi-monitor: each monitor runs its own copy of the scene. If that is too heavy for an older GPU, lower
  `batLoners`, `fogBack/fogFront` in `config.js`, or run on the primary monitor only by filtering `Screen.AllScreens` in `Program.cs`.
* The scene is entirely procedural (no image files), so the install is a single ~70 MB self-contained file
  (most of that is the bundled .NET runtime; use `--self-contained false` in `build.ps1` for a ~200 KB file that needs the .NET 8 Desktop Runtime).

## The Classic scene: how it was made

* `wwwroot/js/mystery-core.js` - the ported scene logic (actor/timer state machine, 82 script records, sprite-sequence engine model). It runs
  in the browser and in Node. `research/host` runs the *original* 32-bit scene DLL against an emulated engine, and `research/cmp.py` diffs the
  two event traces: they are identical over 30-minute runs at 640x480, 854x480, 1366x768, 1920x1080 and 3840x2160.
* `wwwroot/js/classic.js` - renderer: pre-scales each image to screen size, interpolates movement, cross-fades slow animations, one-sound-at-a-time audio like the original engine.
* `wwwroot/classic/` - generated by `research/build_assets.py` (needs Python, numpy, opencv-python-headless, Pillow): remastered PNGs, decoded WAVs and `data.json`.
* Classic-only settings: **Zoom** (how much of the world is visible) and **Soft glow**. Volume, speed, resolution and monitors apply to both scenes.
* The artwork and sounds are the original Microsoft Plus! 95 assets (c) Microsoft / Socha Computing - keep this build for personal use.

## Start-up speed and the "Happy Halloween" splash
* The yard, house, trees and rocks never change, so they are pre-rendered at 3840x2160 into `wwwroot/baked/*.webp` and just loaded at start (drawing them live took ~9 s at 4K; loading takes well under a second). Other aspect ratios, or a missing bake, fall back to live drawing.
* After editing the house, yard, trees or rocks in `js/scenery.js`, run `tools/bake.ps1` (needs Chrome, Python and Pillow) and then `build.ps1`.
* A bright orange "Happy Halloween" message is painted natively the moment the window appears (`NativeSplash.cs`), then the page shows the same message (`index.html`) and fades into the scene once it is drawing.
