using System.Diagnostics;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Security.Cryptography;

namespace MysteryPacked;

/// <summary>
/// Single-file wrapper for the original Mystery screensaver (Mystery.scr + Mystery.dll + wl32dll.dll + wildlb32.dll).
/// On start it makes sure the four original, unmodified files exist in a per-user cache folder, runs Mystery.scr
/// from there with exactly the arguments Windows gave us (/s, /p HWND, /c ...), and exits when it exits.
/// </summary>
internal static class Program
{
    private static readonly string[] Files = { "Mystery.scr", "Mystery.dll", "wildlb32.dll", "wl32dll.dll" };

    [STAThread]
    private static int Main(string[] args)
    {
        try
        {
            var dir = Unpack();
            var psi = new ProcessStartInfo(Path.Combine(dir, "Mystery.scr"))
            {
                UseShellExecute = false,
                WorkingDirectory = dir,
                Arguments = string.Join(" ", args.Select(Quote)),
            };
            using var job = new Job();            // if we are killed, the child dies with us
            using var child = Process.Start(psi) ?? throw new InvalidOperationException("Could not start Mystery.scr");
            job.Add(child);
            child.WaitForExit();
            return child.ExitCode;
        }
        catch (Exception ex)
        {
            NativeMethods.MessageBox(IntPtr.Zero, "Mystery screensaver could not start:\n\n" + ex.Message, "Mystery", 0x10);
            return 1;
        }
    }

    /// <summary>Extract the embedded files to %LOCALAPPDATA%\MysteryScreensaver\&lt;content-hash&gt;\ (once per version).</summary>
    private static string Unpack()
    {
        var asm = Assembly.GetExecutingAssembly();
        // Folder name derives from the content, so a rebuilt package never reuses stale files.
        using var sha = SHA256.Create();
        foreach (var f in Files)
        {
            using var s = asm.GetManifestResourceStream("payload/" + f) ?? throw new FileNotFoundException("Missing embedded " + f);
            var h = sha.ComputeHash(s); sha.TransformBlock(h, 0, h.Length, null, 0);
        }
        sha.TransformFinalBlock(Array.Empty<byte>(), 0, 0);
        var id = Convert.ToHexString(sha.Hash!)[..12];

        var dir = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "MysteryScreensaver", id);
        Directory.CreateDirectory(dir);
        foreach (var f in Files)
        {
            var target = Path.Combine(dir, f);
            using var s = asm.GetManifestResourceStream("payload/" + f)!;
            if (File.Exists(target) && new FileInfo(target).Length == s.Length) continue;
            var tmp = target + "." + Environment.ProcessId + ".tmp";
            using (var o = File.Create(tmp)) s.CopyTo(o);
            try { File.Move(tmp, target, true); } catch { File.Delete(tmp); } // another instance may have won the race
        }
        return dir;
    }

    private static string Quote(string a) => a.Length > 0 && !a.Contains(' ') && !a.Contains('"') ? a : "\"" + a.Replace("\"", "\\\"") + "\"";

    /// <summary>Win32 job object with KILL_ON_JOB_CLOSE.</summary>
    private sealed class Job : IDisposable
    {
        private readonly IntPtr _h = NativeMethods.CreateJobObject(IntPtr.Zero, null);
        public Job()
        {
            var info = new NativeMethods.JOBOBJECT_EXTENDED_LIMIT_INFORMATION();
            info.BasicLimitInformation.LimitFlags = 0x2000; // JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE
            int len = Marshal.SizeOf(info); var p = Marshal.AllocHGlobal(len);
            try { Marshal.StructureToPtr(info, p, false); NativeMethods.SetInformationJobObject(_h, 9, p, (uint)len); }
            finally { Marshal.FreeHGlobal(p); }
        }
        public void Add(Process p) => NativeMethods.AssignProcessToJobObject(_h, p.Handle);
        public void Dispose() => NativeMethods.CloseHandle(_h);
    }
}

internal static class NativeMethods
{
    [DllImport("user32.dll", CharSet = CharSet.Unicode)] public static extern int MessageBox(IntPtr h, string text, string caption, uint type);
    [DllImport("kernel32.dll", CharSet = CharSet.Unicode)] public static extern IntPtr CreateJobObject(IntPtr attrs, string? name);
    [DllImport("kernel32.dll")] public static extern bool SetInformationJobObject(IntPtr job, int cls, IntPtr info, uint len);
    [DllImport("kernel32.dll")] public static extern bool AssignProcessToJobObject(IntPtr job, IntPtr process);
    [DllImport("kernel32.dll")] public static extern bool CloseHandle(IntPtr h);

    [StructLayout(LayoutKind.Sequential)]
    public struct JOBOBJECT_BASIC_LIMIT_INFORMATION
    {
        public long PerProcessUserTimeLimit, PerJobUserTimeLimit; public uint LimitFlags; public UIntPtr MinimumWorkingSetSize, MaximumWorkingSetSize;
        public uint ActiveProcessLimit; public UIntPtr Affinity; public uint PriorityClass, SchedulingClass;
    }
    [StructLayout(LayoutKind.Sequential)]
    public struct IO_COUNTERS { public ulong a, b, c, d, e, f; }
    [StructLayout(LayoutKind.Sequential)]
    public struct JOBOBJECT_EXTENDED_LIMIT_INFORMATION
    {
        public JOBOBJECT_BASIC_LIMIT_INFORMATION BasicLimitInformation; public IO_COUNTERS IoInfo;
        public UIntPtr ProcessMemoryLimit, JobMemoryLimit, PeakProcessMemoryUsed, PeakJobMemoryUsed;
    }
}
