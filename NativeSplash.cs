using System.Drawing.Drawing2D;
using System.Drawing.Text;

namespace HauntedHouse;

/// <summary>
/// The bright orange "Happy Halloween" message, painted natively so it is on screen the moment the window appears,
/// before WebView2 (a whole browser engine) has finished starting. The page shows the same message once it loads,
/// and this control hides itself shortly after the first page has been drawn.
/// </summary>
internal sealed class NativeSplash : Control
{
    public NativeSplash()
    {
        SetStyle(ControlStyles.AllPaintingInWmPaint | ControlStyles.OptimizedDoubleBuffer | ControlStyles.UserPaint | ControlStyles.ResizeRedraw, true);
        Dock = DockStyle.Fill;
        BackColor = Color.FromArgb(10, 4, 1);
    }

    private static FontFamily Pick(params string[] names)
    {
        using var installed = new InstalledFontCollection();
        foreach (var n in names)
            foreach (var f in installed.Families)
                if (string.Equals(f.Name, n, StringComparison.OrdinalIgnoreCase)) return f;
        return FontFamily.GenericSansSerif;
    }

    protected override void OnPaint(PaintEventArgs e)
    {
        var g = e.Graphics;
        g.SmoothingMode = SmoothingMode.AntiAlias;
        g.TextRenderingHint = TextRenderingHint.AntiAlias;
        int W = ClientSize.Width, H = ClientSize.Height;
        if (W < 80 || H < 60) return;

        using (var bg = new GraphicsPath())
        {
            bg.AddEllipse(-W * 0.2f, -H * 0.15f, W * 1.4f, H * 1.3f);
            using var pb = new PathGradientBrush(bg) { CenterColor = Color.FromArgb(42, 13, 2), SurroundColors = new[] { Color.FromArgb(3, 1, 0) }, CenterPoint = new PointF(W / 2f, H * 0.55f) };
            g.FillRectangle(pb, 0, 0, W, H);
        }

        float u = Math.Min(W / 1600f, H / 900f);                 // everything is laid out on a 1600x900 canvas
        g.TranslateTransform((W - 1600 * u) / 2f, (H - 900 * u) / 2f);
        g.ScaleTransform(u, u);

        var fam = Pick("Chiller", "Jokerman", "Impact", "Arial Black");
        void Word(string text, float cy)
        {
            using var path = new GraphicsPath();
            path.AddString(text, fam, (int)FontStyle.Bold, 200, new PointF(800, cy), new StringFormat { Alignment = StringAlignment.Center, LineAlignment = StringAlignment.Center });
            for (int i = 6; i >= 1; i--)                          // soft orange glow around the letters
            {
                using var pen = new Pen(Color.FromArgb(22, 255, 110, 0), i * 9f) { LineJoin = LineJoin.Round };
                g.DrawPath(pen, path);
            }
            var rc = path.GetBounds();
            using var fill = new LinearGradientBrush(new RectangleF(rc.X, rc.Y - 2, rc.Width, rc.Height + 4), Color.FromArgb(255, 213, 106), Color.FromArgb(255, 90, 0), LinearGradientMode.Vertical);
            using var outline = new Pen(Color.FromArgb(107, 29, 0), 6f) { LineJoin = LineJoin.Round };
            g.DrawPath(outline, path);
            g.FillPath(fill, path);
        }
        Word("HAPPY", 300);
        Word("HALLOWEEN", 500);

        void Pumpkin(float cx, float cy)
        {
            using var body = new GraphicsPath(); body.AddEllipse(cx - 112, cy - 84, 224, 184);
            using var pg = new PathGradientBrush(body) { CenterColor = Color.FromArgb(255, 179, 71), SurroundColors = new[] { Color.FromArgb(184, 63, 0) }, CenterPoint = new PointF(cx - 30, cy - 30) };
            using var edge = new Pen(Color.FromArgb(90, 28, 0), 5f);
            g.FillPath(pg, body); g.DrawPath(edge, body);
            using var rib = new Pen(Color.FromArgb(150, 166, 60, 0), 4f);
            foreach (var dx in new[] { -58f, -24f, 24f, 58f }) g.DrawArc(rib, cx + dx - 18, cy - 82, 36, 182, 100, 160);
            using var stem = new SolidBrush(Color.FromArgb(61, 42, 10)); g.FillPolygon(stem, new[] { new PointF(cx - 14, cy - 80), new PointF(cx + 22, cy - 118), new PointF(cx + 12, cy - 78) });
            using var glow = new SolidBrush(Color.FromArgb(255, 226, 122));
            g.FillPolygon(glow, new[] { new PointF(cx - 62, cy - 10), new PointF(cx - 20, cy - 10), new PointF(cx - 41, cy - 54) });
            g.FillPolygon(glow, new[] { new PointF(cx + 20, cy - 10), new PointF(cx + 62, cy - 10), new PointF(cx + 41, cy - 54) });
            g.FillPolygon(glow, new[] { new PointF(cx - 84, cy + 32), new PointF(cx - 56, cy + 54), new PointF(cx - 34, cy + 34), new PointF(cx - 8, cy + 58), new PointF(cx + 16, cy + 34), new PointF(cx + 40, cy + 56), new PointF(cx + 66, cy + 34), new PointF(cx + 86, cy + 32), new PointF(cx + 66, cy + 80), new PointF(cx, cy + 92), new PointF(cx - 66, cy + 80) });
        }
        Pumpkin(190, 640); Pumpkin(1410, 640);

        using (var bat = new SolidBrush(Color.FromArgb(255, 138, 28)))
            foreach (var (x, y, s) in new[] { (300f, 170f, 1.5f), (1290f, 140f, 1.8f), (820f, 90f, 1.1f), (1130f, 260f, 0.9f), (470f, 275f, 0.8f) })
            {
                var st = g.Save(); g.TranslateTransform(x, y); g.ScaleTransform(s, s);
                g.FillPolygon(bat, new[] { new PointF(0, 0), new PointF(-34, -22), new PointF(-70, -14), new PointF(-54, 4), new PointF(-50, 14), new PointF(-30, 6), new PointF(-22, 16), new PointF(-8, 8), new PointF(0, 22), new PointF(8, 8), new PointF(22, 16), new PointF(30, 6), new PointF(50, 14), new PointF(54, 4), new PointF(70, -14), new PointF(34, -22) });
                g.FillPolygon(bat, new[] { new PointF(-6, -4), new PointF(-10, -20), new PointF(0, -10), new PointF(10, -20), new PointF(6, -4) });
                g.Restore(st);
            }

        using var sub = new Font("Georgia", 34, FontStyle.Italic, GraphicsUnit.Pixel);
        using var subBrush = new SolidBrush(Color.FromArgb(230, 255, 184, 107));
        var center = new StringFormat { Alignment = StringAlignment.Center };
        g.DrawString("something wicked this way comes", sub, subBrush, new RectangleF(0, 690, 1600, 50), center);
        using var small = new Font("Segoe UI", 22, FontStyle.Regular, GraphicsUnit.Pixel);
        using var smallBrush = new SolidBrush(Color.FromArgb(255, 154, 58));
        g.DrawString("S U M M O N I N G   T H E   H A U N T E D   H O U S E . . .", small, smallBrush, new RectangleF(0, 808, 1600, 40), center);
        using var track = new SolidBrush(Color.FromArgb(58, 21, 0)); g.FillRectangle(track, 470, 770, 660, 10);
    }
}
