using System.Runtime.InteropServices;

namespace HauntedHouse;

/// <summary>The few Win32 calls we need (kept in one place).</summary>
internal static class NativeMethods
{
    [StructLayout(LayoutKind.Sequential)]
    public struct RECT { public int Left, Top, Right, Bottom; }

    [DllImport("user32.dll")] public static extern bool GetClientRect(IntPtr hWnd, out RECT rect);
    [DllImport("user32.dll")] public static extern bool IsWindow(IntPtr hWnd);
    [DllImport("user32.dll")] public static extern short GetAsyncKeyState(int vKey);

    public const int WS_CHILD = 0x40000000;
    public const int WS_VISIBLE = 0x10000000;
}
