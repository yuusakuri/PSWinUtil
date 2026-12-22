using System;
using System.IO;

namespace PSWinUtil
{
    public static class GoogleJapaneseInputConfig
    {
        private static ulong ReadVarint(byte[] data, ref int offset)
        {
            ulong result = 0;
            for (int shift = 0; shift < 64 && offset < data.Length; shift += 7)
            {
                byte item = data[offset++];
                if (shift == 63 && (item & 0xfe) != 0)
                {
                    throw new InvalidDataException("A configuration varint exceeds 64 bits.");
                }
                result |= (ulong)(item & 0x7f) << shift;
                if ((item & 0x80) == 0)
                {
                    return result;
                }
            }
            throw new InvalidDataException("A configuration varint is incomplete.");
        }

        private static void SkipField(byte[] data, ref int offset, int wireType)
        {
            ulong length;
            switch (wireType)
            {
                case 0:
                    ReadVarint(data, ref offset);
                    return;
                case 1:
                    length = 8;
                    break;
                case 2:
                    length = ReadVarint(data, ref offset);
                    break;
                case 5:
                    length = 4;
                    break;
                default:
                    throw new InvalidDataException("Unsupported configuration field type.");
            }
            if (length > (ulong)(data.Length - offset))
            {
                throw new InvalidDataException("A configuration field is incomplete.");
            }
            offset += (int)length;
        }

        private static void WriteVarint(Stream stream, ulong value)
        {
            while (value >= 128)
            {
                stream.WriteByte((byte)((value & 0x7f) | 0x80));
                value >>= 7;
            }
            stream.WriteByte((byte)value);
        }

        public static byte[] SetEnum(byte[] data, int field, int value)
        {
            if (field != 41 && field != 47)
            {
                throw new ArgumentException("Only the session keymap and space character form are supported.", nameof(field));
            }
            using (var output = new MemoryStream(data.Length + 8))
            {
                int offset = 0;
                while (offset < data.Length)
                {
                    int start = offset;
                    ulong tag = ReadVarint(data, ref offset);
                    ulong number = tag >> 3;
                    int wireType = (int)(tag & 7);
                    if (number == 0 || number > 0x1fffffff || (number == (ulong)field && wireType != 0))
                    {
                        throw new InvalidDataException("The configuration has an invalid field tag.");
                    }
                    SkipField(data, ref offset, wireType);
                    if (number != (ulong)field)
                    {
                        output.Write(data, start, offset - start);
                    }
                }
                WriteVarint(output, (ulong)field << 3);
                WriteVarint(output, (ulong)value);
                return output.ToArray();
            }
        }
    }
}
