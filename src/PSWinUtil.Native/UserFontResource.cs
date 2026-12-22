using System;
using System.Runtime.InteropServices;

namespace PSWinUtil
{
    public static class UserFontResource
    {
        private static readonly IntPtr HwndBroadcast = new IntPtr(0xffff);
        private const uint WmFontChange = 0x001d;

        [DllImport("gdi32.dll", CharSet = CharSet.Unicode)]
        private static extern int AddFontResource(string path);

        [DllImport("gdi32.dll", CharSet = CharSet.Unicode)]
        [return: MarshalAs(UnmanagedType.Bool)]
        private static extern bool RemoveFontResource(string path);

        [DllImport("user32.dll", CharSet = CharSet.Unicode)]
        [return: MarshalAs(UnmanagedType.Bool)]
        private static extern bool SendNotifyMessage(IntPtr window, uint message, IntPtr wParam, IntPtr lParam);

        public static bool Load(string path)
        {
            return AddFontResource(path) > 0;
        }

        public static bool Unload(string path)
        {
            return RemoveFontResource(path);
        }

        public static bool Broadcast()
        {
            return SendNotifyMessage(HwndBroadcast, WmFontChange, IntPtr.Zero, IntPtr.Zero);
        }
    }
}
