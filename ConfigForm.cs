namespace HauntedHouse;

/// <summary>Wraps a raw HWND so the dialog can be owned by the Windows Screen Saver Settings window.</summary>
internal sealed class Win32Window : IWin32Window
{
    public IntPtr Handle { get; }
    public Win32Window(IntPtr handle) => Handle = handle;
}

/// <summary>The screensaver's Settings dialog (opened by right-click -> Configure, or the Settings button).</summary>
internal sealed class ConfigForm : Form
{
    private static readonly (string Label, int Width)[] Resolutions =
    {
        ("Native (up to 4K)", 3840), ("1440p (2560 wide)", 2560), ("1080p (1920 wide)", 1920), ("720p (1280 wide)", 1280),
    };

    private readonly Settings _s;
    private readonly float _sc;
    private int P(int v) => (int)Math.Round(v * _sc); // design pixels -> device pixels
    private readonly Dictionary<string, TrackBar> _sliders = new();
    private readonly Dictionary<string, CheckBox> _checks = new();
    private readonly ComboBox _res = new() { DropDownStyle = ComboBoxStyle.DropDownList, Width = 200 };
    private readonly ComboBox _scene = new() { DropDownStyle = ComboBoxStyle.DropDownList, Width = 200 };
    private readonly ComboBox _monitors = new() { DropDownStyle = ComboBoxStyle.DropDownList, Width = 200 };

    public ConfigForm(Settings settings)
    {
        _s = settings;
        _sc = DeviceDpi / 96f;
        Text = "Haunted House Screensaver - Settings";
        FormBorderStyle = FormBorderStyle.FixedDialog;
        MaximizeBox = false; MinimizeBox = false; ShowInTaskbar = false;
        StartPosition = FormStartPosition.CenterScreen;
        AutoScaleMode = AutoScaleMode.None; // we scale by hand with P()

        var root = new FlowLayoutPanel { FlowDirection = FlowDirection.TopDown, WrapContents = false, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, Padding = new Padding(P(12)) };
        Controls.Add(root);

        // ---- Scene ----
        var scene = Group(root, "Scene");
        _scene.Items.AddRange(new object[] { "Classic Mystery (the original, remastered)", "Enhanced haunted house (vector art)" });
        _scene.SelectedIndex = _s.Scene;
        _scene.Width = P(300);
        Row(scene, "Scene", _scene);
        Slider(scene, "Zoom", "Zoom (classic scene)", 50, 200, _s.Zoom, "%");
        Checks(scene, ("Glow", "Soft window and moon glow (classic scene)", _s.Glow));
        var note = new Label { Text = "The creature and atmosphere options below apply to the Enhanced scene. Volume, animation speed, resolution and monitors apply to both.", AutoSize = true, MaximumSize = new Size(P(470), 0), ForeColor = SystemColors.GrayText, Margin = new Padding(3, P(6), 3, 0) };
        int nr = scene.RowCount; scene.Controls.Add(note, 0, nr); scene.SetColumnSpan(note, 3); scene.RowCount++;

        // ---- Creatures ----
        var creatures = Group(root, "Creatures");
        Slider(creatures, "BatFlocks", "Bat flocks", 0, 8, _s.BatFlocks);
        Slider(creatures, "LoneBats", "Lone bats", 0, 30, _s.LoneBats);
        Slider(creatures, "Witches", "Witches on brooms", 0, 8, _s.Witches);
        Checks(creatures, ("BatBurst", "Bats burst from the dormer", _s.BatBurst), ("Owl", "Owl in the tree", _s.Owl), ("Skeleton", "Front door creeps open and shut", _s.Skeleton), ("Cat", "Black cat in the yard", _s.Cat));

        // ---- Atmosphere ----
        var atmos = Group(root, "Atmosphere");
        Slider(atmos, "Fog", "Ground fog", 0, 100, _s.Fog, "%");
        Slider(atmos, "Clouds", "Clouds", 0, 8, _s.Clouds);
        Slider(atmos, "Stars", "Twinkling stars", 0, 300, _s.Stars);
        Slider(atmos, "Speed", "Animation speed", 25, 200, _s.Speed, "%");
        Slider(atmos, "Volume", "Sound volume", 0, 100, _s.Volume, "%");
        Checks(atmos, ("Flicker", "Flickering windows", _s.Flicker), ("Pumpkins", "Jack-o'-lanterns", _s.Pumpkins),
            ("MoonTravels", "Moon travels across the sky", _s.MoonTravels), ("Lightning", "Lightning and thunder", _s.Lightning));

        // ---- Display ----
        var display = Group(root, "Display");
        foreach (var r in Resolutions) _res.Items.Add(r.Label);
        _res.Width = P(230); _monitors.Width = P(230);
        _res.SelectedIndex = Math.Max(0, Array.FindIndex(Resolutions, r => r.Width == _s.MaxWidth));
        _monitors.Items.AddRange(new object[] { "Show on all monitors", "Primary monitor only (others black)" });
        _monitors.SelectedIndex = _s.AllMonitors ? 0 : 1;
        Row(display, "Render resolution", _res);
        Row(display, "Monitors", _monitors);
        var hint = new Label { Text = "Lower the resolution or the creature counts if animation stutters on older graphics hardware.", AutoSize = true, MaximumSize = new Size(P(470), 0), ForeColor = SystemColors.GrayText, Margin = new Padding(3, P(6), 3, 0) };
        display.Controls.Add(hint, 0, display.RowCount); display.SetColumnSpan(hint, 3); display.RowCount++;

        // ---- Buttons ----
        var buttons = new FlowLayoutPanel { FlowDirection = FlowDirection.RightToLeft, Width = P(490), Height = P(44), Margin = new Padding(0, P(8), 0, 0) };
        var cancel = new Button { Text = "Cancel", DialogResult = DialogResult.Cancel, Width = P(90), Height = P(30) };
        var ok = new Button { Text = "OK", Width = P(90), Height = P(30) };
        var defaults = new Button { Text = "Defaults", Width = P(90), Height = P(30) };
        ok.Click += (_, _) => { Apply(); DialogResult = DialogResult.OK; Close(); };
        defaults.Click += (_, _) => ShowSettings(new Settings());
        buttons.Controls.AddRange(new Control[] { cancel, ok, defaults });
        root.Controls.Add(buttons);
        AcceptButton = ok; CancelButton = cancel;

        root.PerformLayout();
        ClientSize = new Size(root.PreferredSize.Width, root.PreferredSize.Height + P(8));
    }

    // ---- UI helpers ----
    private TableLayoutPanel Group(FlowLayoutPanel parent, string title)
    {
        var box = new GroupBox { Text = title, Width = P(490), AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, Padding = new Padding(P(8), P(4), P(8), P(8)) };
        var table = new TableLayoutPanel { AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, ColumnCount = 3, Dock = DockStyle.Fill };
        table.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, P(150)));
        table.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, P(250)));
        table.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, P(50)));
        box.Controls.Add(table);
        parent.Controls.Add(box);
        return table;
    }

    private void Slider(TableLayoutPanel t, string key, string label, int min, int max, int value, string suffix = "")
    {
        var tb = new TrackBar { Minimum = min, Maximum = max, Value = Math.Clamp(value, min, max), TickFrequency = Math.Max(1, (max - min) / 8), AutoSize = false, Height = P(36), Dock = DockStyle.Fill };
        var val = new Label { AutoSize = true, Text = tb.Value + suffix, Anchor = AnchorStyles.Left };
        tb.ValueChanged += (_, _) => val.Text = tb.Value + suffix;
        t.Controls.Add(new Label { Text = label, AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(3, 6, 3, 6) }, 0, t.RowCount);
        t.Controls.Add(tb, 1, t.RowCount);
        t.Controls.Add(val, 2, t.RowCount);
        t.RowCount++;
        _sliders[key] = tb;
    }

    private void Checks(TableLayoutPanel t, params (string Key, string Text, bool On)[] items)
    {
        var flow = new FlowLayoutPanel { AutoSize = true, FlowDirection = FlowDirection.LeftToRight, WrapContents = true, Width = P(450) };
        foreach (var (key, text, on) in items)
        {
            var cb = new CheckBox { Text = text, Checked = on, AutoSize = true, Margin = new Padding(3, 3, P(18), 3) };
            _checks[key] = cb; flow.Controls.Add(cb);
        }
        t.Controls.Add(flow, 0, t.RowCount); t.SetColumnSpan(flow, 3); t.RowCount++;
    }

    private void Row(TableLayoutPanel t, string label, Control c)
    {
        t.Controls.Add(new Label { Text = label, AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(3, 6, 3, 6) }, 0, t.RowCount);
        t.Controls.Add(c, 1, t.RowCount); t.SetColumnSpan(c, 2); t.RowCount++;
    }

    // ---- Settings <-> controls ----
    private void ShowSettings(Settings s)
    {
        _sliders["BatFlocks"].Value = s.BatFlocks; _sliders["LoneBats"].Value = s.LoneBats; _sliders["Witches"].Value = s.Witches;
        _sliders["Fog"].Value = s.Fog; _sliders["Clouds"].Value = s.Clouds; _sliders["Stars"].Value = s.Stars; _sliders["Speed"].Value = s.Speed; _sliders["Volume"].Value = s.Volume;
        _checks["BatBurst"].Checked = s.BatBurst; _checks["Owl"].Checked = s.Owl; _checks["Skeleton"].Checked = s.Skeleton; _checks["Cat"].Checked = s.Cat; _checks["Flicker"].Checked = s.Flicker; _checks["Pumpkins"].Checked = s.Pumpkins; _checks["MoonTravels"].Checked = s.MoonTravels; _checks["Lightning"].Checked = s.Lightning;
        _res.SelectedIndex = Math.Max(0, Array.FindIndex(Resolutions, r => r.Width == s.MaxWidth));
        _monitors.SelectedIndex = s.AllMonitors ? 0 : 1;
        _scene.SelectedIndex = s.Scene; _sliders["Zoom"].Value = s.Zoom; _checks["Glow"].Checked = s.Glow;
    }

    private void Apply()
    {
        _s.BatFlocks = _sliders["BatFlocks"].Value; _s.LoneBats = _sliders["LoneBats"].Value; _s.Witches = _sliders["Witches"].Value;
        _s.Fog = _sliders["Fog"].Value; _s.Clouds = _sliders["Clouds"].Value; _s.Stars = _sliders["Stars"].Value; _s.Speed = _sliders["Speed"].Value; _s.Volume = _sliders["Volume"].Value;
        _s.BatBurst = _checks["BatBurst"].Checked; _s.Owl = _checks["Owl"].Checked; _s.Skeleton = _checks["Skeleton"].Checked; _s.Cat = _checks["Cat"].Checked; _s.Flicker = _checks["Flicker"].Checked; _s.Pumpkins = _checks["Pumpkins"].Checked; _s.MoonTravels = _checks["MoonTravels"].Checked; _s.Lightning = _checks["Lightning"].Checked;
        _s.MaxWidth = Resolutions[Math.Max(0, _res.SelectedIndex)].Width;
        _s.AllMonitors = _monitors.SelectedIndex == 0;
        _s.Scene = Math.Max(0, _scene.SelectedIndex); _s.Zoom = _sliders["Zoom"].Value; _s.Glow = _checks["Glow"].Checked;
        _s.Save();
    }
}
