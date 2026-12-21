using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO;
using System.Runtime.InteropServices;
using Microsoft.Win32.SafeHandles;

namespace PSWinUtil
{
    public static class UsbDiskImage
    {
        private const uint ReadAccess = 0x80000000;
        private const uint WriteAccess = 0x40000000;
        private const uint ShareReadWrite = 3;
        private const uint OpenExisting = 3;
        private const uint WriteThrough = 0x80000000;
        private const uint LockVolume = 0x00090018;
        private const uint DismountVolume = 0x00090020;
        private const uint DiskLength = 0x0007405c;
        private const uint StorageDeviceNumber = 0x002D1080;

        [DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern SafeFileHandle CreateFile(string name, uint access, uint share, IntPtr security,
            uint disposition, uint flags, IntPtr template);

        [DllImport("kernel32.dll", SetLastError = true)]
        [return: MarshalAs(UnmanagedType.Bool)]
        private static extern bool DeviceIoControl(SafeFileHandle handle, uint code, IntPtr input, int inputSize,
            [Out] byte[] output, int outputSize, out int bytesReturned, IntPtr overlapped);

        private static SafeFileHandle Open(string path, uint flags)
        {
            var device = CreateFile(path, ReadAccess | WriteAccess, ShareReadWrite, IntPtr.Zero, OpenExisting, flags, IntPtr.Zero);
            if (device.IsInvalid)
            {
                int error = Marshal.GetLastWin32Error();
                device.Dispose();
                throw new Win32Exception(error, "Could not open " + path);
            }
            return device;
        }

        private static byte[] Query(SafeFileHandle handle, uint code, int size)
        {
            var buffer = size > 0 ? new byte[size] : null;
            int actual;
            if (!DeviceIoControl(handle, code, IntPtr.Zero, 0, buffer, size, out actual, IntPtr.Zero))
            {
                throw new Win32Exception(Marshal.GetLastWin32Error(), "Storage control request failed: 0x" + code.ToString("X"));
            }
            if (actual < size)
            {
                throw new IOException("A storage control request returned incomplete information.");
            }
            return buffer;
        }

        public static void Write(string source, int diskNumber, long diskSize, int logicalSectorSize, string[] volumes)
        {
            var locks = new List<SafeFileHandle>();
            try
            {
                using (var input = new FileStream(source, FileMode.Open, FileAccess.Read, FileShare.Read))
                {
                    if (logicalSectorSize <= 0 || (1048576 % logicalSectorSize) != 0 ||
                        input.Length == 0 || input.Length % logicalSectorSize != 0 || input.Length > diskSize)
                    {
                        throw new IOException("The image must fit the USB disk and contain complete logical sectors.");
                    }

                    foreach (string volumePath in volumes)
                    {
                        var volume = Open(volumePath, 0);
                        locks.Add(volume);
                        byte[] number = Query(volume, StorageDeviceNumber, 12);
                        if (BitConverter.ToInt32(number, 4) != diskNumber)
                        {
                            throw new IOException("A volume no longer belongs to the selected USB disk.");
                        }
                        Query(volume, LockVolume, 0);
                        Query(volume, DismountVolume, 0);
                    }

                    string devicePath = @"\\.\PhysicalDrive" + diskNumber.ToString(System.Globalization.CultureInfo.InvariantCulture);
                    using (var device = Open(devicePath, WriteThrough))
                    {
                        byte[] number = Query(device, StorageDeviceNumber, 12);
                        byte[] length = Query(device, DiskLength, 8);
                        if (BitConverter.ToInt32(number, 4) != diskNumber || BitConverter.ToInt64(length, 0) != diskSize)
                        {
                            throw new IOException("The selected USB disk changed before it was opened.");
                        }
                        using (var output = new FileStream(device, FileAccess.ReadWrite, 1048576, false))
                        {
                            // Read to the end of each buffer so every write contains whole sectors.
                            var buffer = new byte[1048576];
                            long remaining = input.Length;
                            while (remaining > 0)
                            {
                                int bytes = (int)Math.Min(buffer.Length, remaining);
                                int offset = 0;
                                while (offset < bytes)
                                {
                                    int read = input.Read(buffer, offset, bytes - offset);
                                    if (read == 0)
                                    {
                                        throw new EndOfStreamException("The image became shorter during the write.");
                                    }
                                    offset += read;
                                }
                                output.Write(buffer, 0, bytes);
                                remaining -= bytes;
                            }
                            output.Flush(true);
                        }
                    }
                }
            }
            finally
            {
                foreach (var handle in locks)
                {
                    handle.Dispose();
                }
            }
        }
    }
}
