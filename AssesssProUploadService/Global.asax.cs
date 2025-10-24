using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Http;
using System.Web.Routing;

namespace AssessProUploadService
{
    public class WebApiApplication : System.Web.HttpApplication
    {
        public static String dbCAMA = ConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
        public static String dbCAMA_Prod = ConfigurationManager.ConnectionStrings["dbCAMA_Prod"].ConnectionString;
        public static String SqlEnv = new AppSettingsReader().GetValue("SqlEnv", typeof(string)).ToString();
        public static int YearID = int.Parse(System.Configuration.ConfigurationManager.AppSettings["YearID"]);

        //public static String SqlSchemaName_Dev = new AppSettingsReader().GetValue("SqlSchemaName_Dev", typeof(string)).ToString();
        //public static String SqlSchemaName_Prod = new AppSettingsReader().GetValue("SqlSchemaName_Prod", typeof(string)).ToString();
        //public static String SqlSchemaName_ILA = new AppSettingsReader().GetValue("SqlSchemaName_ILA", typeof(string)).ToString();

        protected void Application_Start()
        {
            GlobalConfiguration.Configure(WebApiConfig.Register);

            GlobalConfiguration.Configuration.Formatters.JsonFormatter.SerializerSettings.ReferenceLoopHandling = Newtonsoft.Json.ReferenceLoopHandling.Ignore;
            GlobalConfiguration.Configuration.Formatters.Remove(GlobalConfiguration.Configuration.Formatters.XmlFormatter);
        }

        public static String connString_Sql()
        {
            if (SqlEnv.ToLower() == "Production".ToLower())
            {
                return dbCAMA_Prod;
            }
            return dbCAMA;
        }

        //public static String SqlSchemaName()
        //{
        //    if (SqlEnv.ToLower() == "Production".ToLower())
        //    {
        //        return SqlSchemaName_Prod.Trim() + ".";
        //    }
        //    return SqlSchemaName_Dev.Trim() + ".";
        //}
        //public static String SqlSchemaNameILA()
        //{
        //    return SqlSchemaName_ILA.Trim() + ".";
        //}

    }
}
