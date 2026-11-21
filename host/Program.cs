using System.Runtime.InteropServices;
using System.Text;
using System.Text.Json;

// Reference host: runs the ORIGINAL Mystery.dll (32-bit) against a faithful emulation of the Wildlife engine's
// sprite system (sequences, per-step motion, sound triggers) on a virtual clock, and logs every engine call.
// Usage: MysteryHost <Mystery.dll> <data.json> <bmpdir> <virtual seconds> <drawStepMs> <log path> <screenW> <screenH> <seed>
internal static unsafe class Host
{
    [DllImport("kernel32", CharSet = CharSet.Unicode, SetLastError = true)] static extern IntPtr LoadLibraryW(string p);
    [DllImport("kernel32", CharSet = CharSet.Ansi)] static extern IntPtr GetProcAddress(IntPtr h, string n);
    [DllImport("kernel32")] static extern bool VirtualProtect(IntPtr a, UIntPtr s, uint p, out uint old);
    [DllImport("kernel32")] static extern IntPtr AddVectoredExceptionHandler(uint first, IntPtr handler);

    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int VEH(IntPtr ep);
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int Init(IntPtr table, IntPtr info);
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int Draw(int a);
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate uint Tick();
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int F0();
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int F1(int a);
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int F2(int a, int b);
    [UnmanagedFunctionPointer(CallingConvention.StdCall)] delegate int F3(int a, int b, int c);

    static uint vt = 100000, t0 = 100000;
    static StreamWriter log;
    static int nextHandle = 1000;
    static readonly List<Delegate> keep = new();

    // ---------------- engine emulation ----------------
    class Seq { public int delay; public int n; public int[][] e; }
    class Spr
    {
        public int id, hand, seqCount, curSeq = 0xFFFF, step = 0xFFFF, lastFrame = 0xFFFF, frame, x, y, w, h;
        public bool vis;
        public Seq[] seqs; public uint[] next;
    }
    static readonly Dictionary<int, Spr> spr = new();
    static JsonElement data;
    static string bmpDir;
    static readonly Dictionary<int, (int w, int h)> bmpSize = new();

    static (int w, int h) BmpSize(int id)
    {
        if (bmpSize.TryGetValue(id, out var s)) return s;
        var b = File.ReadAllBytes(Path.Combine(bmpDir, id + ".bmp"));
        s = (BitConverter.ToInt32(b, 18), Math.Abs(BitConverter.ToInt32(b, 22))); bmpSize[id] = s; return s;
    }
    static Spr MakeSprite(int id)
    {
        var d = data.GetProperty("sprites").GetProperty(id.ToString());
        int defId = d.GetProperty("def").GetInt32();
        var def = data.GetProperty("defs").GetProperty(defId.ToString());
        int bmp = def.GetProperty("bitmap").GetInt32(), frames = Math.Max(1, def.GetProperty("frames").GetInt32());
        var (bw, bh) = BmpSize(bmp);
        var seqIds = d.GetProperty("seqs").EnumerateArray().Select(x => x.GetInt32()).ToArray();
        var s = new Spr { id = id, w = bw / frames, h = bh, vis = true, x = -(bw / frames + 1), y = -(bh + 1), seqCount = seqIds.Length, seqs = new Seq[seqIds.Length], next = new uint[seqIds.Length] };
        for (int i = 0; i < seqIds.Length; i++)
        {
            var q = data.GetProperty("seqs").GetProperty(seqIds[i].ToString());
            s.seqs[i] = new Seq { delay = q.GetProperty("delay").GetInt32(), n = q.GetProperty("n").GetInt32(), e = q.GetProperty("entries").EnumerateArray().Select(en => en.EnumerateArray().Select(v => v.GetInt32()).ToArray()).ToArray() };
        }
        return s;
    }
    static void Place(Spr s, int frame, int px, int py) { if (frame >= 0xFFFF) frame = 0; s.frame = frame; s.x = px; s.y = py; }
    static bool Advance(Spr s)
    {
        if (s.curSeq == 0xFFFF || s.curSeq >= s.seqCount) return false;
        var q = s.seqs[s.curSeq]; if (q.n <= 0) return true;
        s.step = (ushort)(s.step + 1) % q.n;
        var en = q.e[s.step];
        if (en[3] != 0) L($"SOUND {en[3]} by id={s.id}");
        if (en[0] == 0 && en[1] == 0 && s.lastFrame == en[2]) { }
        else { s.lastFrame = en[2]; Place(s, en[2], s.x + en[0], s.y + en[1]); }
        return s.step == q.n - 1;
    }
    static int StepSprite(Spr s)
    {
        if (s == null || s.seqCount == 0 || s.curSeq == 0xFFFF) return 0;
        uint now = vt; if (s.next[s.curSeq] > now) return 0;
        bool r = Advance(s); s.next[s.curSeq] = now + (uint)s.seqs[s.curSeq].delay; return r ? 1 : 0;
    }
    static void L(string s) => log.WriteLine($"{vt - t0,8} {s}");
    static Spr S(int h) => spr.TryGetValue(h, out var s) ? s : null;

    static int Main(string[] a)
    {
        string dll = a[0]; data = JsonDocument.Parse(File.ReadAllText(a[1])).RootElement; bmpDir = a[2];
        int seconds = int.Parse(a[3]), step = int.Parse(a[4]); string logPath = a[5]; int SW = int.Parse(a[6]), SH = int.Parse(a[7]); uint seed = a.Length > 8 ? uint.Parse(a[8]) : 100000;
        vt = seed; t0 = seed;
        log = new StreamWriter(logPath) { AutoFlush = true };
        VEH veh = ep => {
            var er = Marshal.ReadIntPtr(ep); var cx = Marshal.ReadIntPtr(ep, 4); uint code = (uint)Marshal.ReadInt32(er);
            if (code == 0xC0000005) { int addr = Marshal.ReadInt32(er, 12); Console.WriteLine($"ACCESS VIOLATION eip={addr:x} eax={Marshal.ReadInt32(cx,0xB0):x} esi={Marshal.ReadInt32(cx,0xA0):x}"); log.WriteLine("ACCESS VIOLATION"); }
            return 0; };
        keep.Add(veh); AddVectoredExceptionHandler(1, Marshal.GetFunctionPointerForDelegate(veh));
        var h = LoadLibraryW(Path.GetFullPath(dll));
        if (h == IntPtr.Zero) { Console.WriteLine("LoadLibrary failed " + Marshal.GetLastWin32Error()); return 1; }
        long b = h.ToInt64();

        Tick tick = () => vt; keep.Add(tick);
        var iat = (IntPtr)(b + 0xB0E0); VirtualProtect(iat, (UIntPtr)4, 0x40, out _);
        Marshal.WriteIntPtr(iat, Marshal.GetFunctionPointerForDelegate(tick));

        var table = Marshal.AllocHGlobal(22 * 4);
        for (int i = 0; i < 22; i++) Marshal.WriteInt32(table, i * 4, 0);
        void Put(int slot, Delegate d) { keep.Add(d); Marshal.WriteIntPtr(table, slot * 4, Marshal.GetFunctionPointerForDelegate(d)); }

        Put(1, (F2)((hd, rp) => { var s = S(hd); Marshal.WriteInt32((IntPtr)rp, 0, s?.x ?? 0); Marshal.WriteInt32((IntPtr)rp, 4, s?.y ?? 0); return 1; }));            // GetPos
        Put(2, (F2)((hd, rp) => { var s = S(hd); var q = (IntPtr)rp; Marshal.WriteInt32(q, 0, s.x); Marshal.WriteInt32(q, 4, s.y); Marshal.WriteInt32(q, 8, s.x + s.w); Marshal.WriteInt32(q, 12, s.y + s.h); return 1; })); // GetRect
        Put(4, (F1)(hd => { var s = S(hd); if (s != null) s.vis = false; L($"HIDE id={s?.id}"); return 1; }));
        Put(6, (F2)((hi, id0) => { int id = id0 & 0xFFFF; var s = MakeSprite(id); s.hand = nextHandle++; spr[s.hand] = s; L($"CREATE id={id}"); return s.hand; }));
        Put(9, (F1)(hd => StepSprite(S(hd))));
        Put(11, (F2)((hd, sq) => { var s = S(hd); if (s != null && s.curSeq != sq && s.seqCount > sq) { s.curSeq = sq; s.step = 0xFFFF; s.lastFrame = 0xFFFF; } L($"SETSEQ id={s?.id} seq={sq}"); return 1; }));
        Put(12, (F1)(hd => { var s = S(hd); if (s != null) s.vis = true; L($"SHOW id={s?.id}"); return 1; }));
        Put(13, (F3)((hd, st, rp) => { var s = S(hd); int px = Marshal.ReadInt32((IntPtr)rp), py = Marshal.ReadInt32((IntPtr)rp, 4);
            int fr = st; if (s.curSeq != 0xFFFF) { var q = s.seqs[s.curSeq]; fr = st >= q.n ? q.e[0][2] : q.e[st][2]; } Place(s, fr, px, py); L($"PLACE id={s.id} step={st} at ({px},{py}) frame={fr}"); return 1; }));
        Put(14, (F2)((hd, f) => 1));
        Put(15, (F2)((hd, f) => { L($"DELETE id={S(hd)?.id}"); spr.Remove(hd); return 1; }));
        Put(16, (F2)((hd, pp) => { var s = S(hd); int px = Marshal.ReadInt32((IntPtr)pp), py = Marshal.ReadInt32((IntPtr)pp, 4); Place(s, s.frame, px, py); L($"MOVE id={s.id} to ({px},{py}) vis={s.vis}"); return 1; }));
        Put(17, (F3)((hi, id0, pp) => { int id = id0 & 0xFFFF; int px = Marshal.ReadInt32((IntPtr)pp), py = Marshal.ReadInt32((IntPtr)pp, 4); L($"STATIC id={id} at ({px},{py})"); return nextHandle++; }));
        Put(18, (F3)((hi, id0, rp) => { int id = id0 & 0xFFFF; var q = (IntPtr)rp; L($"STATICRECT id={id} ({Marshal.ReadInt32(q,0)},{Marshal.ReadInt32(q,4)},{Marshal.ReadInt32(q,8)},{Marshal.ReadInt32(q,12)})"); return 1; }));
        Put(19, (F0)(() => { L("BEGIN"); return 1; }));
        for (int i = 0; i < 22; i++) if (Marshal.ReadInt32(table, i * 4) == 0) { int s = i; Put(i, (F0)(() => { L($"!! UNKNOWN SLOT {s} CALLED"); return 0; })); }

        var info = Marshal.AllocHGlobal(0x40); for (int i = 0; i < 0x40; i += 4) Marshal.WriteInt32(info, i, 0);
        Marshal.WriteInt32(info, 0x10, SW); Marshal.WriteInt32(info, 0x14, SH);

        var init = Marshal.GetDelegateForFunctionPointer<Init>(GetProcAddress(h, "Initialize"));
        var draw = Marshal.GetDelegateForFunctionPointer<Draw>(GetProcAddress(h, "DoDraw"));
        L("--- Initialize"); init(table, info);
        L("--- DoDraw loop");
        for (int t = 0; t < seconds * 1000; t += step) { vt += (uint)step; draw(0); }
        log.Flush(); log.Close();
        Console.WriteLine("done");
        return 0;
    }
}
