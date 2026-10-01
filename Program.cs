using System.Globalization;

namespace HauntedHouse;

/// <summary>
/// Entry point. Implements the standard Windows screensaver command line:
///   /s        run full screen on every monitor
///   /p HWND   render a live preview inside the given window (Screen Saver Settings dialog)
///   /c        Settings dialog (also what right-click -> Configure runs)
///   /w        (extra) windowed debug mode with an FPS counter and dev-tools enabled
/// </summary>
internal static class Program
{
    [STAThread]
    private static int Main(string[] args)
    {
        Application.SetHighDpiMode(HighDpiMode.PerMonitorV2); // true physical pixels => real 4K
        Application.EnableVisualStyles();
        Application.SetCompatibleTextRenderingDefault(false);

        // Accept "/s", "-s", "/p:1234", "/p 1234", "/c:1234" ... (case-insensitive)
        char mode = 'c'; string? arg = null;
        if (args.Length > 0)
        {
            var a = args[0].Trim().ToLowerInvariant();
            if (a.Length >= 2 && (a[0] == '/' || a[0] == '-'))
            {
                mode = a[1];
                if (a.Length > 3 && a[2] == ':') arg = a[3..];
                else if (args.Length > 1) arg = args[1];
            }
        }

        switch (mode)
        {
            case 's': return RunFullscreen();
            case 'p':
                if (arg != null && long.TryParse(arg, NumberStyles.Integer, CultureInfo.InvariantCulture, out var h))
                    return RunPreview(new IntPtr(h));
                return 0;
            case 'w':
                Application.Run(new ScreensaverForm(Rectangle.Empty, RunMode.Windowed, Settings.Load()));
                return 0;
            default: // /c (with or without :HWND), no args, anything else -> Settings dialog
                using (var dlg = new ConfigForm(Settings.Load()))
                {
                    if (arg != null && long.TryParse(arg, NumberStyles.Integer, CultureInfo.InvariantCulture, out var owner) && owner != 0)
                        dlg.ShowDialog(new Win32Window(new IntPtr(owner)));
                    else
                        dlg.ShowDialog();
                }
                return 0;
        }
    }

    private static int RunFullscreen()
    {
        using var mutex = new Mutex(true, @"Local\HauntedHouseScreensaver", out bool first);
        if (!first) return 0; // already running

        var settings = Settings.Load();
        foreach (var screen in Screen.AllScreens)
            new ScreensaverForm(screen.Bounds, RunMode.Fullscreen, settings, blank: !settings.AllMonitors && !screen.Primary, sound: screen.Primary).Show();
        Application.Run(new ApplicationContext());
        return 0;
    }

    private static int RunPreview(IntPtr parent)
    {
        new ScreensaverForm(Rectangle.Empty, RunMode.Preview, Settings.Load(), parent).Show();
        Application.Run(new ApplicationContext());
        return 0;
    }

    /// <summary>Tiny diagnostic log in %LOCALAPPDATA%\HauntedHouseScreensaver\log.txt</summary>
    public static void Log(string message)
    {
        try
        {
            var dir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "HauntedHouseScreensaver");
            Directory.CreateDirectory(dir);
            File.AppendAllText(Path.Combine(dir, "log.txt"), $"{DateTime.Now:s} {message}{Environment.NewLine}");
        }
        catch { /* logging must never crash a screensaver */ }
    }
}
