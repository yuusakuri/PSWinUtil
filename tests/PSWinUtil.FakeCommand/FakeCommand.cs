namespace PSWinUtil.Tests
{
    using System;
    using System.Diagnostics;
    using System.IO;
    using System.Text;

    /// <summary>
    /// Stands in for adb.exe or docker.exe. Tests copy this executable under the name of the command it replaces,
    /// because the module looks the command up by that name.
    /// </summary>
    public static class FakeCommand
    {
        /// <summary>Runs the behavior of the command named by this executable's file name.</summary>
        public static int Main(string[] args)
        {
            string name = Path.GetFileNameWithoutExtension(Process.GetCurrentProcess().MainModule.FileName);
            if (string.Equals(name, "adb", StringComparison.OrdinalIgnoreCase))
            {
                return RunAdb(args);
            }

            if (string.Equals(name, "docker", StringComparison.OrdinalIgnoreCase))
            {
                return RunDocker(args);
            }

            Console.Error.WriteLine("Unknown fake command: " + name);
            return 2;
        }

        // "devices" lists one ready emulator. "exec-out screencap -p" writes a PNG signature followed by the serial,
        // or nothing when PSWINUTIL_FAKE_ADB_EMPTY is set.
        private static int RunAdb(string[] args)
        {
            string joined = string.Join(" ", args);
            if (joined.Contains("devices"))
            {
                Console.Out.Write("List of devices attached\nemulator-5554\tdevice\n\n");
                return 0;
            }

            if (joined.Contains("exec-out screencap -p"))
            {
                if (!string.IsNullOrEmpty(Environment.GetEnvironmentVariable("PSWINUTIL_FAKE_ADB_EMPTY")))
                {
                    return 0;
                }

                byte[] signature = { 0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A };
                byte[] serial = Encoding.ASCII.GetBytes(args[1]);
                using (Stream output = Console.OpenStandardOutput())
                {
                    output.Write(signature, 0, signature.Length);
                    output.Write(serial, 0, serial.Length);
                }
            }

            return 0;
        }

        // Writes the arguments and the exact bytes of standard input to PSWINUTIL_FAKE_DOCKER_LOG, and fails when
        // PSWINUTIL_FAKE_DOCKER_FAIL is set.
        private static int RunDocker(string[] args)
        {
            string log = Environment.GetEnvironmentVariable("PSWINUTIL_FAKE_DOCKER_LOG");
            using (Stream input = Console.OpenStandardInput())
            using (MemoryStream buffer = new MemoryStream())
            {
                input.CopyTo(buffer);
                File.WriteAllLines(log, new[] { string.Join("|", args), BitConverter.ToString(buffer.ToArray()) });
            }

            return string.IsNullOrEmpty(Environment.GetEnvironmentVariable("PSWINUTIL_FAKE_DOCKER_FAIL")) ? 0 : 1;
        }
    }
}
