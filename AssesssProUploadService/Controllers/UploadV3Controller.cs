using AssessProUploadService.Models;
using ExtensionMethods;
using Newtonsoft.Json;

using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

//using System.Data.Entity.Core.Objects;
//using System.Data.SqlClient;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Configuration;
using System.Web.Http;

namespace AssessProUploadService.Controllers
{
    public class UploadV3Controller : ApiController
    {
        public HttpResponseMessage Get()
        {
            //List <pr_bld_ut_se_Result> results = DataAccessV3.test_qry1();
            //foreach (pr_bld_ut_se_Result r in results)
            //{
            //    System.Diagnostics.Debug.Print(r.strap);
            //}
            //string p_strap_ret = DataAccessV3.ilaStrapValidate("1430014208400100801");

            return Request.CreateResponse(HttpStatusCode.OK, "I am alive from UploadController.");
        }

        [HttpPost]
        public HttpResponseMessage Post()
        {
            ilaUploadV3 requestUploadV3 = new ilaUploadV3();

            // Get the request body (JSON)
            var httpRequest = HttpContext.Current.Request;
            string requestBody = string.Empty;
            try
            {
                requestBody = GetDocumentContents(httpRequest);
            }
            catch (Exception ex)
            {
                // request body failed
                return Request.CreateErrorResponse(HttpStatusCode.ExpectationFailed, ex.InnerException != null ? ex.InnerException.Message : ex.Message);
            }

            // If there is no request body
            if (requestBody.GetTrimValueOrEmpty() == string.Empty)
                return Request.CreateResponse(HttpStatusCode.BadRequest, "Missing request body.");

            // Extracting parameters from the JSON
            Dictionary<string, Dictionary<string, string>> successMessages = new Dictionary<string, Dictionary<string, string>>();

            try
            {
                //Dictionary<string, string> rtnMessages = new Dictionary<string, string>();
                List<string> rtnMessages = new List<string>();
                try
                {
                    //GetUploadDataV3.ConvertPropertyDataToUploadV3(requestBody, requestUploadV3);
                    rtnMessages = GetUploadDataV3.ConvertPropertyDataToUploadV3(requestBody, requestUploadV3);
                }
                catch (Exception ex)
                {
                    return Request.CreateErrorResponse(HttpStatusCode.ExpectationFailed, ex.InnerException != null ? ex.InnerException.Message : ex.Message);
                }

                //return if not valid
                if (rtnMessages.Count > 0)
                {
                    successMessages.Add("Failure (Validation)", rtnMessages.Distinct().ToDictionary(x => x, x => x));
                    return Request.CreateResponse(HttpStatusCode.SeeOther, successMessages);
                }

                //Convert to Basic Json From object
                string requestBodyBasic = GetUploadDataV3.ConvertToBasicJson(requestUploadV3);

                // Upload the JSON and log the updates into DataBase
                GetUploadDataV3.LogUploadUpdatesV3(requestUploadV3, requestBody, requestBodyBasic);

                //if (requestUploadV3.statusID != 100)
                //    return Request.CreateResponse(HttpStatusCode.OK, "Test Done.");

                // If all the data items have been uploaded before, return the service
                if (requestUploadV3.statusID == 100)
                    return Request.CreateResponse(HttpStatusCode.OK, "All the data items were uploaded before, no need to upload again.");

                // Check and remove the items that have been done
                GetUploadDataV3.CheckAndRemoveDuplicatedItems(requestUploadV3);

                //int yearID = 2025;
                int yearID = WebApiApplication.YearID;

                Dictionary<string, string> messageFailNew = GetUploadDataV3.UploadDataV3WithCapMode(yearID, requestUploadV3, requestUploadV3.userName, "new");
                if (messageFailNew.Count > 0)
                    successMessages.Add("Failure (New mode)", messageFailNew);

                Dictionary<string, string> messageFailMaintenance = GetUploadDataV3.UploadDataV3WithCapMode(yearID, requestUploadV3, requestUploadV3.userName, "maintenance");
                if (messageFailMaintenance.Count > 0)
                    successMessages.Add("Failure (Maintenance mode)", messageFailMaintenance);

                Dictionary<string, string> messageFailNone = GetUploadDataV3.UploadDataV3WithCapMode(yearID, requestUploadV3, requestUploadV3.userName, "none");
                if (messageFailNone.Count > 0)
                    successMessages.Add("Failure (None mode)", messageFailNone);

                Dictionary<string, string> messageFailDemo = GetUploadDataV3.UploadDataV3WithCapMode(yearID, requestUploadV3, requestUploadV3.userName, "demo");
                if (messageFailDemo.Count > 0)
                    successMessages.Add("Failure (Demo mode)", messageFailDemo);

                //move up for building add first
                //Dictionary<string, string> messageFailNew = GetUploadDataV3.UploadDataV3WithCapMode(yearID, requestUploadV3, requestUploadV3.userName, "new");
                //if (messageFailNew.Count > 0)
                //    successMessages.Add("Failure (New mode)", messageFailNew);

                // Update the CAMA JSON status
                DataAccessV3.UpdateCAMAUploadV3Status(requestUploadV3.insertedID);


                ////Move to top to fix issue with CAP Modes
                //List<ilaBuildingV3> buildingsSaved = new List<ilaBuildingV3>();

                ////Get New Buildings which are saved before with status=100 and running second time makes buildings not visible into list
                //GetUploadDataV3.GetNewSavedBuildings(buildingsSaved, requestUploadV3);


                //// Check and remove the items that have been done
                //ilaUploadV3 requestUploadV3DEMO = new ilaUploadV3();
                //ilaUploadV3 requestUploadV3MAINTENANCE = new ilaUploadV3();
                //ilaUploadV3 requestUploadV3NEW = new ilaUploadV3();

                //GetUploadDataV3.CheckAndRemoveDuplicatedItems(requestUploadV3, requestUploadV3DEMO, requestUploadV3MAINTENANCE, requestUploadV3NEW);

                ////Get TaxYear info
                //int? TaxYear = DataAccessV3.sp_ilaGetTaxYearInfo();
                //if (TaxYear.GetValueOrDefault() <=0)
                //{
                //    throw new Exception("Tax Year is invalid or missing.");
                //}

                //// Upload the "DEMO" items
                //Dictionary<string, string> messageDEMO = GetUploadDataV3.UploadDataV3WithCapMode(buildingsSaved, requestUploadV3DEMO, "DEMO", requestUploadV3DEMO.userName, TaxYear.GetValueOrDefault());
                //if (messageDEMO.Count > 0)
                //    successMessages.Add("DEMO", messageDEMO);

                //// Upload the "MAINTENANCE" and "NOCAP" items together
                //Dictionary<string, string> messageMAINTENANCE = GetUploadDataV3.UploadDataV3WithCapMode(buildingsSaved,requestUploadV3MAINTENANCE, "MAINTENANCE", requestUploadV3MAINTENANCE.userName, TaxYear.GetValueOrDefault()  );
                //if (messageMAINTENANCE.Count > 0)
                //    successMessages.Add("MAINTENANCE", messageMAINTENANCE);

                //// Upload the "NEW" items
                //Dictionary<string, string> messageNew = GetUploadDataV3.UploadDataV3WithCapMode(buildingsSaved, requestUploadV3NEW, "NEW", requestUploadV3NEW.userName, TaxYear.GetValueOrDefault());
                //if (messageNew.Count > 0)
                //    successMessages.Add("NEW", messageNew);

                //// ReAdjust ln_num for "xFob"
                //DataAccessV3.sp_ilaxFobAdjustLineNumberV3(requestUploadV3.propertyID);

                //// ReAdjust ln_num for "Bld_cd_se"
                //DataAccessV3.sp_ilaBld_cd_se_AdjustLineNumberV3(requestUploadV3.propertyID);

                //// For the datumV3, there are some items need to bypass
                //// For example, the sub-area in building, when deleting one building, the deleting of subarea will pass to the service, but, we don't have th SP to support it.
                //// Thus, set the TargetTable="BypassCAMAUpdate" to ignore
                //List<UploadDatumV3> bypassDataItems = requestUploadV3.dataV3.Where(item => item.TargetTable.ToLower() == "BypassCAMAUpdate".ToLower()).ToList();
                //foreach (UploadDatumV3 itemDataV3 in bypassDataItems)
                //    itemDataV3.statusID = 100;

                //// For the mediaV3, we are not really deleting anything.
                //// Force all "D" mediaV3 items to 100
                //List<UploadMediaV3> deleteMediaItems = requestUploadV3.mediaV3.Where(item => item.ItemOperation == "D").ToList();
                //foreach (UploadMediaV3 itemV3 in deleteMediaItems)
                //    itemV3.statusID = 100;

                //// Update the status for the JSON
                //int dataItemTotal = requestUploadV3.dataV3.Count();
                //int dataItemPass = requestUploadV3DEMO.dataV3.Where(item => item.statusID == 100).Count()
                //    + requestUploadV3MAINTENANCE.dataV3.Where(item => item.statusID == 100).Count()
                //    + requestUploadV3NEW.dataV3.Where(item => item.statusID == 100).Count();
                //int mediaItemTotal = requestUploadV3.mediaV3.Count();
                ////int mediaItemPass = requestUploadV3DEMO.mediaV3.Where(item => item.statusID == 100).Count()
                ////    + requestUploadV3MAINTENANCE.mediaV3.Where(item => item.statusID == 100).Count()
                ////    + requestUploadV3NEW.mediaV3.Where(item => item.statusID == 100).Count();
                //int mediaItemPass = requestUploadV3DEMO.mediaV3.Where(item => item.statusID == 100)
                //    .Union(requestUploadV3MAINTENANCE.mediaV3.Where(item => item.statusID == 100))
                //    .Union(requestUploadV3NEW.mediaV3.Where(item => item.statusID == 100)).Count();

                //if ((dataItemTotal == dataItemPass) && (mediaItemTotal == mediaItemPass))
                //{
                //    requestUploadV3.statusID = 100;
                //    DataAccessV3.sp_ilaUpdateCAMAStatusV3(requestUploadV3);
                //}

            }
            catch (Exception ex)
            {
                // request body failed
                return Request.CreateErrorResponse(HttpStatusCode.ExpectationFailed, ex.InnerException != null ? ex.InnerException.Message : ex.Message);
            }

            if (successMessages.Count <= 0)
                return Request.CreateResponse(HttpStatusCode.OK);
            else
                return Request.CreateResponse(HttpStatusCode.SeeOther, successMessages);
        }

        private string GetDocumentContents(HttpRequest Request)
        {
            string documentContents;
            using (Stream receiveStream = Request.InputStream)
            {
                using (StreamReader readStream = new StreamReader(receiveStream, Encoding.UTF8))
                {
                    documentContents = readStream.ReadToEnd();
                }
            }
            return documentContents;
        }

        public HttpResponseMessage Put()
        {
            return Request.CreateResponse(HttpStatusCode.OK, "Updated -- to be implemented!");
        }

        [AcceptVerbs("OPTIONS")]
        public HttpResponseMessage Options()
        {
            var resp = new HttpResponseMessage(HttpStatusCode.OK);
            resp.Headers.Add("Access-Control-Allow-Methods", "GET,POST,PUT");

            return resp;
        }
    }
}
