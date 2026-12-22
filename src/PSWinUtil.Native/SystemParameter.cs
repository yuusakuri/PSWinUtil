using System;
using System.Runtime.InteropServices;
namespace PSWinUtil
{
    public static class SystemParameter
    {
        [DllImport("user32.dll", EntryPoint = "SystemParametersInfoW", SetLastError = true)]
        [return: MarshalAs(UnmanagedType.Bool)]
        public static extern bool Set(uint action, uint value, IntPtr pointer, uint flags);
    }
}
