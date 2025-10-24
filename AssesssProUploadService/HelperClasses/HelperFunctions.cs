using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Runtime.Serialization.Formatters.Binary;
using System.Text;
using System.Web;
using System.Reflection;
using FastMember;

namespace AssessProUploadService.HelperClasses
{
    public static class HelperFunctions
    {

        public static string sha256(string randomString)
        {
            var crypt = new System.Security.Cryptography.SHA256Managed();
            var hash = new System.Text.StringBuilder();
            //Encoding.ASCII.GetBytes(randomString)
            //Encoding.UTF32.GetBytes(randomString)
            byte[] crypto = crypt.ComputeHash(Encoding.UTF8.GetBytes(randomString));
            foreach (byte theByte in crypto)
            {
                hash.Append(theByte.ToString("x2"));
            }
            return hash.ToString();
        }

        public static T ConvertToObject<T>(this SqlDataReader rd) where T : class, new()
        {
            Type type = typeof(T);
            var accessor = TypeAccessor.Create(type);
            var members = accessor.GetMembers();
            var t = new T();

            for (int i = 0; i < rd.FieldCount; i++)
            {
                //if (!rd.IsDBNull(i))
                //{
                //    string fieldName = rd.GetName(i);

                //    if (members.Any(m => string.Equals(m.Name, fieldName, StringComparison.OrdinalIgnoreCase)))
                //    {
                //        accessor[t, fieldName] = rd.GetValue(i);
                //    }
                //}

                string fieldName = rd.GetName(i).ToLower();

                //if (fieldName == "isObjectionableContent") {
                //    System.Diagnostics.Debug.Print("TEST");
                //}

                if (members.Any(m => string.Equals(m.Name, fieldName, StringComparison.OrdinalIgnoreCase)))
                {
                    if (!rd.IsDBNull(i))
                    {
                        accessor[t, fieldName] = rd.GetValue(i);
                    }
                    else
                    {
                        accessor[t, fieldName] = null;
                    }

                }

            }

            return t;
        }

        public static T GetValueForType<T>(this SqlDataReader dr, int i) where T : new()
        {
            Type type = typeof(T);
            var accessor = TypeAccessor.Create(type);
            var members = accessor.GetMembers();
            var t = new T();
            return t;
        }

    }
}