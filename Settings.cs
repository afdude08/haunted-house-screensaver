using Microsoft.Win32;

namespace HauntedHouse;

/// <summary>
/// User options, stored per-user in HKCU\Software\HauntedHouseScreensaver (the classic screensaver way).
/// They reach the web scene as URL parameters - see wwwroot/js/config.js for what each one does.
/// </summary>
internal sealed class Settings
{
    public int BatFlocks = 3;      // 0-8   groups of bats
    public int LoneBats = 6;       // 0-30
    public int Witches = 4;        // 0-8
    public int Fog = 100;          // 0-100 %
    public int Stars = 80;         // 0-300 twinkling stars
    public int Clouds = 3;         // 0-8
    public int Speed = 100;        // 25-200 %
    public int MaxWidth = 3840;    // render-resolution cap in pixels (3840 = native up to 4K)
    public bool Owl = true;
    public int Scene = 0;          // 0 = Classic Mystery (remastered original), 1 = Enhanced vector haunted house
    public int Zoom = 100;         // 50-200 %, classic scene only
    public bool Glow = true;       // soft window/moon glow, classic scene only
    public bool MoonTravels = true; // moon drifts across the sky
    public bool Lightning = true;   // lightning + thunder now and then
    public int Volume = 50;         // 0-100, 0 = silent
    public bool Cat = true;        // black cat crossing the yard (enhanced scene)
    public bool Skeleton = true;   // (setting name kept) front door creeps open and shut
    public bool Pumpkins = true;
    public bool Flicker = true;    // window/pumpkin candle flicker
    public bool BatBurst = true;   // bats erupt from the centre dormer now and then
    public bool AllMonitors = true;

    private const string KeyPath = @"Software\HauntedHouseScreensaver";

    public static Settings Load()
    {
        var s = new Settings();
        try
        {
            using var k = Registry.CurrentUser.OpenSubKey(KeyPath);
            if (k == null) return s;
            s.BatFlocks = Int(k, nameof(BatFlocks), s.BatFlocks, 0, 8);
            s.LoneBats = Int(k, nameof(LoneBats), s.LoneBats, 0, 30);
            s.Witches = Int(k, nameof(Witches), s.Witches, 0, 8);
            s.Fog = Int(k, nameof(Fog), s.Fog, 0, 100);
            s.Stars = Int(k, nameof(Stars), s.Stars, 0, 300);
            s.Clouds = Int(k, nameof(Clouds), s.Clouds, 0, 8);
            s.Speed = Int(k, nameof(Speed), s.Speed, 25, 200);
            s.MaxWidth = Int(k, nameof(MaxWidth), s.MaxWidth, 640, 3840);
            s.Owl = Int(k, nameof(Owl), s.Owl ? 1 : 0, 0, 1) == 1;
            s.Scene = Int(k, nameof(Scene), s.Scene, 0, 1);
            s.Zoom = Int(k, nameof(Zoom), s.Zoom, 50, 200);
            s.Glow = Int(k, nameof(Glow), s.Glow ? 1 : 0, 0, 1) == 1;
            s.MoonTravels = Int(k, nameof(MoonTravels), s.MoonTravels ? 1 : 0, 0, 1) == 1;
            s.Lightning = Int(k, nameof(Lightning), s.Lightning ? 1 : 0, 0, 1) == 1;
            s.Volume = Int(k, nameof(Volume), s.Volume, 0, 100);
            s.Cat = Int(k, nameof(Cat), s.Cat ? 1 : 0, 0, 1) == 1;
            s.Skeleton = Int(k, nameof(Skeleton), s.Skeleton ? 1 : 0, 0, 1) == 1;
            s.Pumpkins = Int(k, nameof(Pumpkins), s.Pumpkins ? 1 : 0, 0, 1) == 1;
            s.Flicker = Int(k, nameof(Flicker), s.Flicker ? 1 : 0, 0, 1) == 1;
            s.BatBurst = Int(k, nameof(BatBurst), s.BatBurst ? 1 : 0, 0, 1) == 1;
            s.AllMonitors = Int(k, nameof(AllMonitors), s.AllMonitors ? 1 : 0, 0, 1) == 1;
        }
        catch (Exception ex) { Program.Log("Settings load failed: " + ex.Message); }
        return s;
    }

    public void Save()
    {
        try
        {
            using var k = Registry.CurrentUser.CreateSubKey(KeyPath);
            k.SetValue(nameof(BatFlocks), BatFlocks); k.SetValue(nameof(LoneBats), LoneBats);
            k.SetValue(nameof(Witches), Witches); k.SetValue(nameof(Fog), Fog);
            k.SetValue(nameof(Stars), Stars); k.SetValue(nameof(Clouds), Clouds);
            k.SetValue(nameof(Speed), Speed); k.SetValue(nameof(MaxWidth), MaxWidth);
            k.SetValue(nameof(Owl), Owl ? 1 : 0); k.SetValue(nameof(Skeleton), Skeleton ? 1 : 0); k.SetValue(nameof(Cat), Cat ? 1 : 0);
            k.SetValue(nameof(Scene), Scene); k.SetValue(nameof(Zoom), Zoom); k.SetValue(nameof(Glow), Glow ? 1 : 0);
            k.SetValue(nameof(MoonTravels), MoonTravels ? 1 : 0); k.SetValue(nameof(Lightning), Lightning ? 1 : 0); k.SetValue(nameof(Volume), Volume); k.SetValue(nameof(Pumpkins), Pumpkins ? 1 : 0);
            k.SetValue(nameof(Flicker), Flicker ? 1 : 0); k.SetValue(nameof(BatBurst), BatBurst ? 1 : 0);
            k.SetValue(nameof(AllMonitors), AllMonitors ? 1 : 0);
        }
        catch (Exception ex) { Program.Log("Settings save failed: " + ex.Message); }
    }

    /// <summary>URL query understood by wwwroot/js/config.js (without a leading '?').</summary>
    public string ToQuery(bool sound = true) =>
        $"bf={BatFlocks}&bl={LoneBats}&w={Witches}&fog={Fog}&stars={Stars}&clouds={Clouds}&speed={Speed}&res={MaxWidth}" +
        $"&owl={(Owl ? 1 : 0)}&skel={(Skeleton ? 1 : 0)}&cat={(Cat ? 1 : 0)}&pump={(Pumpkins ? 1 : 0)}&flick={(Flicker ? 1 : 0)}&burst={(BatBurst ? 1 : 0)}" +
        $"&moon={(MoonTravels ? 1 : 0)}&lit={(Lightning ? 1 : 0)}&vol={(sound ? Volume : 0)}" +
        $"&scene={(Scene == 0 ? "classic" : "vector")}&zoom={Zoom}{(Glow ? "" : "&noglow")}";

    private static int Int(RegistryKey k, string name, int def, int lo, int hi) =>
        k.GetValue(name) is int v ? Math.Clamp(v, lo, hi) : def;
}
