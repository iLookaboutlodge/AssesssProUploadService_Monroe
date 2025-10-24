using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.InteropServices;
using System.Text;

namespace ExtensionMethods
{
    public static class clsExtentions
    {
        public static string GetTrimValueOrEmpty(this string str)
        {
            if (string.IsNullOrEmpty(str))
            {
                return String.Empty;
            }
            return str.Trim();
        }

    }
}
