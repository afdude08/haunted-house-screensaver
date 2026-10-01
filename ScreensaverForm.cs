using System.Diagnostics;
using Microsoft.Web.WebView2.Core;
using Microsoft.Web.WebView2.WinForms;

namespace HauntedHouse;

internal enum RunMode { Fullscreen, Preview, Windowed }

/// <summary>
/// One borderless, topmost, black window covering one monitor and hosting the WebView2 that
/// renders the animated scene. Also owns the "any input closes the screensaver" logic.
/// </summary>
internal sealed class ScreensaverForm : Form
{
    private WebView2 _web = new() { DefaultBackgroundColor = Color.Black };
    private readonly RunMode _mode;
    private readonly IntPtr _previewParent;
    private readonly System.Windows.Forms.Timer _watch = new() { Interval = 100 };
    private readonly Stopwatch _age = Stopwatch.StartNew();
    private readonly Settings _settings;
    private readonly bool _sound; // only one monitor plays audio, otherwise thunder would be repeated per screen
    private readonly bool _blank; // black-only window (used for secondary monitors when 'primary only' is chosen)
    private Point _startCursor;
    private NativeSplash? _splash;   // orange 'Happy Halloween' shown natively until the page has painted its own

    public ScreensaverForm(Rectangle bounds, RunMode mode, Settings settings, IntPtr previewParent = default, bool blank = false, bool sound = true)
    {
        _mode = mode;
        _settings = settings;
        _blank = blank;
        _sound = sound;
        _previewParent = previewParent;

        BackColor = Color.Black;
        StartPosition = FormStartPosition.Manual;
        ShowInTaskbar = mode == RunMode.Windowed;
        _web.Dock = DockStyle.Fill;
        Controls.Add(_web);
        if (!blank) { _splash = new NativeSplash(); Controls.Add(_splash); _splash.BringToFront(); }   // in the little preview window the splash is the whole show

        switch (mode)
        {
            case RunMode.Fullscreen:
                FormBorderStyle = FormBorderStyle.None;
                Bounds = bounds;
                TopMost = true;
                break;
            case RunMode.Preview:
                FormBorderStyle = FormBorderStyle.None;
                NativeMethods.GetClientRect(previewParent, out var r);
                Bounds = new Rectangle(0, 0, r.Right - r.Left, r.Bottom - r.Top);
                break;
            default:
                ClientSize = new Size(1280, 720);
                Text = "Haunted House Screensaver (debug window)";
                StartPosition = FormStartPosition.CenterScreen;
                break;
        }

        // The tiny preview inside the Screen Saver Settings dialog is a child of another process's window, where WebView2 can't be hosted
        // reliably, so it just shows the native splash picture instead of running the scene.
        Load += async (_, _) => { if (!_blank && _mode != RunMode.Preview) await InitWebAsync(); };
        Shown += (_, _) =>
        {
            _startCursor = Cursor.Position;
            if (_mode == RunMode.Fullscreen) { Cursor.Hide(); Activate(); }
            _web.Focus();
        };
        _watch.Tick += (_, _) => Watch();
        if (mode != RunMode.Windowed) _watch.Start();
    }

    // A preview is a child window inside the small monitor in the Screen Saver Settings dialog.
    protected override CreateParams CreateParams
    {
        get
        {
            var cp = base.CreateParams;
            if (_mode == RunMode.Preview)
            {
                cp.Style = NativeMethods.WS_CHILD | NativeMethods.WS_VISIBLE;
                cp.Parent = _previewParent;
            }
            return cp;
        }
    }

    private async Task InitWebAsync()
    {
        // Each mode gets its own WebView2 profile folder: the Settings dialog's Preview button starts a second copy while the first is still
        // running, and two processes sharing one folder with different settings make WebView2 fail with 0x8007139F.
        var root = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "HauntedHouseScreensaver", "WebView2");
        var primary = Path.Combine(root, _mode == RunMode.Fullscreen ? "run" : "debug");
        try { await InitWebAsync(primary); }
        catch (Exception ex)
        {
            Program.Log("WebView2 init failed (retrying with a private profile): " + ex.Message);
            try
            {
                Controls.Remove(_web); _web.Dispose();                       // a control whose first start failed can't be started again
                _web = new WebView2 { DefaultBackgroundColor = Color.Black, Dock = DockStyle.Fill };
                Controls.Add(_web); _splash?.BringToFront();
                await InitWebAsync(Path.Combine(root, "p" + Environment.ProcessId));
            }
            catch (Exception ex2)
            {
                Program.Log("WebView2 init failed: " + ex2);
                if (_mode == RunMode.Fullscreen) RequestExit(); // never leave the user stuck on a black screen
            }
        }
    }

    private async Task InitWebAsync(string dataDir)
    {
        {
            // GPU flags: make sure 2D canvas is GPU-rasterised even on drivers that are on the block-list.
            var opts = new CoreWebView2EnvironmentOptions("--ignore-gpu-blocklist --enable-gpu-rasterization --enable-zero-copy --autoplay-policy=no-user-gesture-required --disable-features=CalculateNativeWinOcclusion");
            var env = await CoreWebView2Environment.CreateAsync(null, dataDir, opts);
            Program.Log("webview environment ready, profile " + dataDir);
            await _web.EnsureCoreWebView2Async(env);
            Program.Log("webview controller ready");

            var wv = _web.CoreWebView2;
            wv.Settings.AreDefaultContextMenusEnabled = false;
            wv.Settings.AreDevToolsEnabled = _mode == RunMode.Windowed;
            wv.Settings.AreBrowserAcceleratorKeysEnabled = false;
            wv.Settings.IsStatusBarEnabled = false;
            wv.Settings.IsZoomControlEnabled = false;
            wv.Settings.IsPinchZoomEnabled = false;
            wv.Settings.IsSwipeNavigationEnabled = false;

            wv.AddWebResourceRequestedFilter(WebAssets.Origin + "*", CoreWebView2WebResourceContext.All);
            wv.WebResourceRequested += (_, e) => WebAssets.OnRequest(wv, e);
            wv.WebMessageReceived += (_, e) =>
            {
                var msg = e.TryGetWebMessageAsString();
                Program.Log("page message: " + msg);
                if (msg == "exit") RequestExit();
                else if (msg == "splash") HideSplashSoon(150);   // the page has painted its own copy of the splash: hand over without a black gap
            };
            wv.ProcessFailed += (_, e) =>
            {
                // A GPU / renderer crash can leave the canvas textures garbled: log it and start the page again.
                Program.Log("webview process failed: " + e.ProcessFailedKind + " " + e.Reason);
                if (e.ProcessFailedKind != CoreWebView2ProcessFailedKind.BrowserProcessExited && e.ProcessFailedKind != CoreWebView2ProcessFailedKind.UtilityProcessExited)
                    BeginInvoke(new Action(() => { try { wv.Reload(); } catch (Exception ex) { Program.Log("reload failed: " + ex.Message); } }));
            };
            wv.NavigationCompleted += (_, e) =>
            {
                Program.Log("navigation completed: " + e.IsSuccess + " " + e.WebErrorStatus);
                if (!e.IsSuccess) Program.Log("Navigation failed: " + e.WebErrorStatus);
                _web.Focus();
                HideSplashSoon(4000);   // fallback in case the page never reports in
            };

            var extra = _mode switch { RunMode.Preview => "&preview", RunMode.Windowed => "&debug", _ => "" };
            wv.Navigate(WebAssets.Origin + "index.html?" + _settings.ToQuery(_sound) + extra);
        }
    }

    /// <summary>The page paints its own (identical) splash right after it loads; hand over once that is on screen.</summary>
    private async void HideSplashSoon(int delayMs)
    {
        if (_splash == null) return;
        await Task.Delay(delayMs);
        if (_splash != null) { Controls.Remove(_splash); _splash.Dispose(); _splash = null; }
    }

    /// <summary>Belt-and-braces input watcher: covers the moments when WebView2 does not have focus.</summary>
    private void Watch()
    {
        if (_mode == RunMode.Preview)
        {
            if (!NativeMethods.IsWindow(_previewParent)) Application.Exit(); // settings dialog closed
            return;
        }
        if (_age.ElapsedMilliseconds < 1500) { _startCursor = Cursor.Position; return; } // grace period
        var p = Cursor.Position;
        if (Math.Abs(p.X - _startCursor.X) > 15 || Math.Abs(p.Y - _startCursor.Y) > 15) { RequestExit(); return; }
        for (int vk = 1; vk < 255; vk++)
            if ((NativeMethods.GetAsyncKeyState(vk) & 0x8000) != 0) { RequestExit(); return; }
    }

    private void RequestExit()
    {
        _watch.Stop();
        if (_mode == RunMode.Windowed) Close(); else Application.Exit();
    }

    protected override void OnFormClosed(FormClosedEventArgs e)
    {
        _watch.Stop();
        if (_mode == RunMode.Fullscreen) Cursor.Show();
        base.OnFormClosed(e);
    }
}
