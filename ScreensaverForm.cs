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
    private readonly WebView2 _web = new() { DefaultBackgroundColor = Color.Black };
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
        if (!blank && mode != RunMode.Preview) { _splash = new NativeSplash(); Controls.Add(_splash); _splash.BringToFront(); }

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

        Load += async (_, _) => { if (!_blank) await InitWebAsync(); };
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
        try
        {
            var dataDir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "HauntedHouseScreensaver", "WebView2");
            // GPU flags: make sure 2D canvas is GPU-rasterised even on drivers that are on the block-list.
            var opts = new CoreWebView2EnvironmentOptions("--ignore-gpu-blocklist --enable-gpu-rasterization --enable-zero-copy --autoplay-policy=no-user-gesture-required --disable-features=CalculateNativeWinOcclusion");
            var env = await CoreWebView2Environment.CreateAsync(null, dataDir, opts);
            await _web.EnsureCoreWebView2Async(env);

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
            wv.WebMessageReceived += (_, e) => { if (e.TryGetWebMessageAsString() == "exit") RequestExit(); };
            wv.NavigationCompleted += (_, e) =>
            {
                if (!e.IsSuccess) Program.Log("Navigation failed: " + e.WebErrorStatus);
                _web.Focus();
                HideSplashSoon();
            };

            var extra = _mode switch { RunMode.Preview => "&preview", RunMode.Windowed => "&debug", _ => "" };
            wv.Navigate(WebAssets.Origin + "index.html?" + _settings.ToQuery(_sound) + extra);
        }
        catch (Exception ex)
        {
            Program.Log("WebView2 init failed: " + ex);
            if (_mode == RunMode.Fullscreen) RequestExit(); // never leave the user stuck on a black screen
        }
    }

    /// <summary>The page paints its own (identical) splash right after it loads; hand over once that is on screen.</summary>
    private async void HideSplashSoon()
    {
        if (_splash == null) return;
        await Task.Delay(450);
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
