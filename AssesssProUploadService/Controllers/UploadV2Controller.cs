using AssessProUploadService.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity.Core.Objects;
using System.Data.SqlClient;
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
    public class UploadDatumV2
    {
        public int? insertedID { get; set; }
        public int statusID { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime ModifiedDate { get; set; }
        public string hashCode { get; set; }
        public string TargetTable { get; set; }
        public string TargetColumn { get; set; }
        public string TargetColumnType { get; set; }
        public string DataValue { get; set; }
        public string DataValue_old { get; set; }
        public string TargetFilter { get; set; }
        public string RowPKFilter { get; set; }
        public string RowOperation { get; set; }
        public string ItemOperation { get; set; }
        public string UpdateType { get; set; }
        public UploadDatumV2()
        {
            insertedID = null;
            statusID = 0;
            hashCode = "";
        }
        public string Get8CharacterMD5Hash()
        {
            string rtnHash = "";

            string val = "";
            if (TargetTable != null && TargetTable != "")
                val += TargetTable;
            if (TargetColumn != null && TargetColumn != "")
                val += TargetColumn;
            if (TargetColumnType != null && TargetColumnType != "")
                val += TargetColumnType;
            if (DataValue != null && DataValue != "")
                val += DataValue;
            if (DataValue_old != null && DataValue_old != "")
                val += DataValue_old;
            if (TargetFilter != null && TargetFilter != "")
                val += TargetFilter;
            if (RowPKFilter != null && RowPKFilter != "")
                val += RowPKFilter;
            if (RowOperation != null && RowOperation != "")
                val += RowOperation;
            if (ItemOperation != null && ItemOperation != "")
                val += ItemOperation;
            if (UpdateType != null && UpdateType != "")
                val += UpdateType;

            using (var md5 = MD5.Create())
            {
                Byte[] encodedBytes = md5.ComputeHash(ASCIIEncoding.Default.GetBytes(val));
                rtnHash = BitConverter.ToString(encodedBytes, 0, 8).Replace("-", "");
            }

            return rtnHash;
        }
    }

    public class UploadMediaV2
    {
        public int? insertedID { get; set; }
        public int statusID { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime ModifiedDate { get; set; }
        public string hashCode { get; set; }
        public string TargetTable { get; set; }
        public string TargetColumn { get; set; }
        public string TargetColumnType { get; set; }
        public string DataValue { get; set; }
        public string DataValue_old { get; set; }
        public string TargetFilter { get; set; }
        public string RowPKFilter { get; set; }
        public string RowOperation { get; set; }
        public string ItemOperation { get; set; }
        public string UpdateType { get; set; }

        // 5 extra fields for media
        public string DescType { get; set; }
        public string DescString { get; set; }
        public string DescNote { get; set; }
        public string ImageData { get; set; }
        public string IsSketch { get; set; }
        public UploadMediaV2()
        {
            insertedID = null;
            statusID = 0;
            hashCode = "";
        }
        public string Get8CharacterMD5Hash()
        {
            string rtnHash = "";

            string val = "";
            if (TargetTable != null && TargetTable != "")
                val += TargetTable;
            if (TargetColumn != null && TargetColumn != "")
                val += TargetColumn;
            if (TargetColumnType != null && TargetColumnType != "")
                val += TargetColumnType;
            if (DataValue != null && DataValue != "")
                val += DataValue;
            if (DataValue_old != null && DataValue_old != "")
                val += DataValue_old;
            if (TargetFilter != null && TargetFilter != "")
                val += TargetFilter;
            if (RowPKFilter != null && RowPKFilter != "")
                val += RowPKFilter;
            if (RowOperation != null && RowOperation != "")
                val += RowOperation;
            if (ItemOperation != null && ItemOperation != "")
                val += ItemOperation;
            if (UpdateType != null && UpdateType != "")
                val += UpdateType;

            // 5 Extra for media
            if (DescType != null && DescType != "")
                val += DescType;
            if (DescString != null && DescString != "")
                val += DescString;
            if (DescNote != null && DescNote != "")
                val += DescNote;
            if (ImageData != null && ImageData != "")
                val += ImageData;
            if (IsSketch != null && IsSketch != "")
                val += IsSketch;

            using (var md5 = MD5.Create())
            {
                Byte[] encodedBytes = md5.ComputeHash(ASCIIEncoding.Default.GetBytes(val));
                rtnHash = BitConverter.ToString(encodedBytes, 0, 8).Replace("-", "");
            }

            return rtnHash;
        }
    }

    public class ilaUploadV2
    {
        public int? insertedID { get; set; }
        public int statusID { get; set; }
        public string hashCode { get; set; }
        public string propertyID { get; set; }
        public string userName { get; set; }
        public UploadDatumV2[] dataV2 { get; set; }
        public UploadMediaV2[] mediaV2 { get; set; }


        public ilaUploadV2()
        {
            propertyID = "1830103Z4000012000070A";
            userName = "shane";
            insertedID = null;
            statusID = 0;
            hashCode = "";
        }

        public string Get8CharacterMD5Hash()
        {
            string rtnHash = "";

            string val = "";
            if (propertyID != null && propertyID != "")
                val += propertyID;
            if (userName != null && userName != "")
                val += userName;

            // Data items
            foreach (UploadDatumV2 di in dataV2)
            {
                val += di.Get8CharacterMD5Hash();
            }

            // Media items
            foreach (UploadMediaV2 mi in mediaV2)
            {
                val += mi.Get8CharacterMD5Hash();
            }

            using (var md5 = MD5.Create())
            {
                Byte[] encodedBytes = md5.ComputeHash(ASCIIEncoding.Default.GetBytes(val));
                rtnHash = BitConverter.ToString(encodedBytes, 0, 8).Replace("-", "");
            }

            return rtnHash;
        }
    }

    public class UploadV2Controller : ApiController
    {
        public HttpResponseMessage Get()
        {
            return Request.CreateResponse(HttpStatusCode.OK, "I am alive from UploadV2Controller.");
        }

        public HttpResponseMessage Post()
        {
            ilaUploadV2 requestUploadV2 = new ilaUploadV2();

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
            if (requestBody == string.Empty)
                return Request.CreateResponse(HttpStatusCode.BadRequest, "Missing request body.");

            // Extracting parameters from the JSON
            Dictionary<string, Dictionary<string, string>> successMessages = new Dictionary<string, Dictionary<string, string>>();
            try
            {
                // Get the object
                ilaUpload requestUpload = JsonConvert.DeserializeObject<ilaUpload>(requestBody);
                requestUploadV2 = ConvertRequestUploadToV2(requestUpload);

                // Upload the JSON and log the updates into DataBase
                LogUploadUpdatesV2(requestUploadV2, requestBody);

                // If all the data items have been uploaded before, return the service
                if (requestUploadV2.statusID == 100)
                    return Request.CreateResponse(HttpStatusCode.OK, "All the data items were uploaded before, no need to upload again.");

                // Check and remove the items that have been done
                CheckAndRemoveDuplicatedItems(requestUploadV2);

                // Upload the items
                //Dictionary<string, string> messageFail = UploadDataV2WithoutCapMode(requestUploadV2, requestUploadV2.userName);
                //if (messageFail.Count > 0)
                //    successMessages.Add("Failure", messageFail);
                Dictionary<string, string> messageFailMaintenance = UploadDataV2WithCapMode(requestUploadV2, requestUploadV2.userName, "maintenance");
                if (messageFailMaintenance.Count > 0)
                    successMessages.Add("Failure (Maintenance mode)", messageFailMaintenance);

                Dictionary<string, string> messageFailNone = UploadDataV2WithCapMode(requestUploadV2, requestUploadV2.userName, "none");
                if (messageFailNone.Count > 0)
                    successMessages.Add("Failure (None mode)", messageFailNone);

                Dictionary<string, string> messageFailDemo = UploadDataV2WithCapMode(requestUploadV2, requestUploadV2.userName, "demo");
                if (messageFailDemo.Count > 0)
                    successMessages.Add("Failure (Demo mode)", messageFailDemo);

                Dictionary<string, string> messageFailNew = UploadDataV2WithCapMode(requestUploadV2, requestUploadV2.userName, "new");
                if (messageFailNew.Count > 0)
                    successMessages.Add("Failure (New mode)", messageFailNew);


                // Update the CAMA JSON status
                string ConnectionString2 = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString2))
                {
                    connection.Open();

                    UpdateCAMAUploadV2Status(requestUploadV2.insertedID, connection);
                }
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

        private Dictionary<string, string> UploadDataV2WithoutCapMode(ilaUploadV2 requestUploadV2WithoutCap, string userName)
        {
            Dictionary<string, string> rtnMessages = new Dictionary<string, string>();

            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            // Update/Insert data and media for all the tables
            //
            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            if ((requestUploadV2WithoutCap.dataV2 != null && requestUploadV2WithoutCap.dataV2.Length > 0)
                || (requestUploadV2WithoutCap.mediaV2 != null && requestUploadV2WithoutCap.mediaV2.Length > 0))
            {
                // 1. Update data and Media for all the tables
                List<UploadDatumV2> datesItems = requestUploadV2WithoutCap.dataV2.Where(item => item.RowOperation == "U").ToList();
                List<UploadMediaV2> mediaItems = requestUploadV2WithoutCap.mediaV2.Where(item => item.RowOperation == "U").ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        UpdateAllTablesV2(requestUploadV2WithoutCap.propertyID, userName);
                    }
                    catch (Exception ex)
                    {
                        string msg = ex.Message != null ? ex.Message : "No details";
                        if (ex.InnerException != null && ex.InnerException.Message != null)
                            msg += " (Inner Message-" + ex.InnerException.Message + ")";

                        rtnMessages.Add("Update all tables Failure", msg);
                    }
                }

                // 2. Insert data and Media for all the tables
                datesItems = requestUploadV2WithoutCap.dataV2.Where(item => item.RowOperation == "I").ToList();
                mediaItems = requestUploadV2WithoutCap.mediaV2.Where(item => item.RowOperation == "I").ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        InsertAllTablesV2(requestUploadV2WithoutCap.propertyID, userName);
                    }
                    catch (Exception ex)
                    {
                        string msg = ex.Message != null ? ex.Message : "No details";
                        if (ex.InnerException != null && ex.InnerException.Message != null)
                            msg += " (Inner Message-" + ex.InnerException.Message + ")";

                        rtnMessages.Add("Insert all tables Failure", msg);
                    }
                }

                // 3. Delete data and Media for all the tables
                datesItems = requestUploadV2WithoutCap.dataV2.Where(item => item.RowOperation == "D").ToList();
                mediaItems = requestUploadV2WithoutCap.mediaV2.Where(item => item.RowOperation == "D").ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        DeleteAllTablesV2(requestUploadV2WithoutCap.propertyID, userName);
                    }
                    catch (Exception ex)
                    {
                        string msg = ex.Message != null ? ex.Message : "No details";
                        if (ex.InnerException != null && ex.InnerException.Message != null)
                            msg += " (Inner Message-" + ex.InnerException.Message + ")";

                        rtnMessages.Add("Insert all tables Failure", msg);
                    }
                }

            }

            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            // ilaPostRecalcTasks and Update the CAMA JSON status
            // 
            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            ///
            try
            {
                string ConnectionString2 = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString2))
                {
                    connection.Open();

                    // Post Recal-
                    using (SqlCommand command = new SqlCommand("ila.sp_ilaPostRecalc", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;
                        command.Parameters.Add(new SqlParameter("@parcelID", requestUploadV2WithoutCap.propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                        command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                string msg = ex.Message != null ? ex.Message : "No details";
                if (ex.InnerException != null && ex.InnerException.Message != null)
                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

                rtnMessages.Add("Post Recalculation Failure", msg);

            }

            return rtnMessages;
        }
        private Dictionary<string, string> UploadDataV2WithCapMode(ilaUploadV2 requestUploadV2WithCap, string userName, string updateType)
        {
            Dictionary<string, string> rtnMessages = new Dictionary<string, string>();

            // Validate the cap items
            if (requestUploadV2WithCap.dataV2.Where(item => item.UpdateType == updateType).ToList().Count <= 0
                && requestUploadV2WithCap.mediaV2.Where(item => item.UpdateType == updateType).ToList().Count <= 0)
            {
                // No items for this updateType
                return rtnMessages;
            }

            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            // For the new constructions, we will need to make a snapshot of the property into the NC database first
            // 1. Check if the NC copy exists for the same year;
            // 2. If not, make a copy to the NC database first;
            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            if (updateType.ToLower() == "new" && (requestUploadV2WithCap.dataV2.Where(item => item.UpdateType == updateType).ToList().Count > 0
                || requestUploadV2WithCap.mediaV2.Where(item => item.UpdateType == updateType).ToList().Count > 0))
            {
                try
                {
                    CheckAndVerifyNewConstructionDatabaseEntry(requestUploadV2WithCap.propertyID, 2023);
                }
                catch (Exception ex)
                {
                    string msg = ex.Message != null ? ex.Message : "No details";
                    if (ex.InnerException != null && ex.InnerException.Message != null)
                        msg += " (Inner Message-" + ex.InnerException.Message + ")";

                    rtnMessages.Add("Check and Verify NewConstruction Database Entry Failure", msg);

                    return rtnMessages;
                }
            }


            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            // Update/Insert data and media for all the tables
            //
            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            if ((requestUploadV2WithCap.dataV2 != null && requestUploadV2WithCap.dataV2.Length > 0)
                || (requestUploadV2WithCap.mediaV2 != null && requestUploadV2WithCap.mediaV2.Length > 0))
            {
                // 1. Update data and Media for all the tables
                List<UploadDatumV2> datesItems = requestUploadV2WithCap.dataV2.Where(item => (item.RowOperation == "U" && item.UpdateType == updateType)).ToList();
                List<UploadMediaV2> mediaItems = requestUploadV2WithCap.mediaV2.Where(item => (item.RowOperation == "U" && item.UpdateType == updateType)).ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        UpdateAllTablesV2_UpdateType(requestUploadV2WithCap.propertyID, userName, updateType);
                    }
                    catch (Exception ex)
                    {
                        string msg = ex.Message != null ? ex.Message : "No details";
                        if (ex.InnerException != null && ex.InnerException.Message != null)
                            msg += " (Inner Message-" + ex.InnerException.Message + ")";

                        rtnMessages.Add("Update all tables Failure", msg);
                    }
                }

                // 2. Insert data and Media for all the tables
                datesItems = requestUploadV2WithCap.dataV2.Where(item => (item.RowOperation == "I" && item.UpdateType == updateType)).ToList();
                mediaItems = requestUploadV2WithCap.mediaV2.Where(item => (item.RowOperation == "I" && item.UpdateType == updateType)).ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        InsertAllTablesV2_UpdateType(requestUploadV2WithCap.propertyID, userName, updateType);
                    }
                    catch (Exception ex)
                    {
                        string msg = ex.Message != null ? ex.Message : "No details";
                        if (ex.InnerException != null && ex.InnerException.Message != null)
                            msg += " (Inner Message-" + ex.InnerException.Message + ")";

                        rtnMessages.Add("Insert all tables Failure", msg);
                    }
                }

                // 3. Delete data and Media for all the tables
                datesItems = requestUploadV2WithCap.dataV2.Where(item => (item.RowOperation == "D" && item.UpdateType == updateType)).ToList();
                mediaItems = requestUploadV2WithCap.mediaV2.Where(item => (item.RowOperation == "D" && item.UpdateType == updateType)).ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        DeleteAllTablesV2_UpdateType(requestUploadV2WithCap.propertyID, userName, updateType);
                    }
                    catch (Exception ex)
                    {
                        string msg = ex.Message != null ? ex.Message : "No details";
                        if (ex.InnerException != null && ex.InnerException.Message != null)
                            msg += " (Inner Message-" + ex.InnerException.Message + ")";

                        rtnMessages.Add("Insert all tables Failure", msg);
                    }
                }

            }

            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            // ilaPostRecalcTasks and Update the CAMA JSON status
            // 
            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            ///
            try
            {
                string ConnectionString2 = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString2))
                {
                    connection.Open();

                    // Post Recal-
                    using (SqlCommand command = new SqlCommand("ila.sp_ilaPostRecalc", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;
                        command.Parameters.Add(new SqlParameter("@parcelID", requestUploadV2WithCap.propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                        command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                string msg = ex.Message != null ? ex.Message : "No details";
                if (ex.InnerException != null && ex.InnerException.Message != null)
                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

                rtnMessages.Add("Post Recalculation Failure", msg);

            }

            return rtnMessages;
        }

        private int CheckAndVerifyNewConstructionDatabaseEntry(string propertyID, int yearID)
        {
            int DBPropertyID = 0;

            try
            {
                string ConnectionString2 = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString2))
                {
                    connection.Open();

                    // Get the propertyID first
                    using (SqlCommand command = new SqlCommand("[ila].[sp_ilaPropertyIDValidate]", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;
                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add("@propertyID", SqlDbType.Int);
                        command.Parameters["@propertyID"].Direction = ParameterDirection.Output;

                        command.ExecuteNonQuery();

                        DBPropertyID = Convert.ToInt32(command.Parameters["@propertyID"].Value);
                    }

                    // Check and verify
                    if (DBPropertyID > 0)
                    {
                        bool needToMakeACopy = false;

                        // Check if there is a copy in the NC Database
                        using (SqlCommand command = new SqlCommand("dbo.GetPropertyNewConstruction_List", connection))
                        {
                            //@xrCustomerID=1,@PropertyID=128,@YearID=2023,@ActiveFlag=1
                            command.CommandType = System.Data.CommandType.StoredProcedure;
                            command.CommandTimeout = 300;
                            command.Parameters.Add(new SqlParameter("@xrCustomerID", 1));
                            command.Parameters.Add(new SqlParameter("@PropertyID", DBPropertyID));
                            command.Parameters.Add(new SqlParameter("@YearID", yearID));
                            command.Parameters.Add(new SqlParameter("@ActiveFlag", 1));

                            using (SqlDataReader reader = command.ExecuteReader())
                            {
                                // If doesn't exist
                                if (reader.HasRows == false)
                                    needToMakeACopy = true;

                                if (reader.Read() && (reader["YearID"] == System.DBNull.Value || Convert.ToInt32(reader["YearID"].ToString()) != yearID))
                                {
                                    // If doesn't exist or not in the same year, make a copy to the NC DB
                                    needToMakeACopy = true;
                                }

                            }
                        }

                        // Need to make a copy
                        if (needToMakeACopy == true)
                        {
                            using (SqlCommand command = new SqlCommand("dbo.NCDataTablesCopy", connection))
                            {
                                //@YearID=2023,@DestinationDatabase=N'Assess50NC',@PropertyID=128,@FilterString=N'',@xrCustomerID=1,@overrideNC=1,@NCYearID=2023
                                command.CommandType = System.Data.CommandType.StoredProcedure;
                                command.CommandTimeout = 300;
                                command.Parameters.Add(new SqlParameter("@YearID", yearID));
                                command.Parameters.Add(new SqlParameter("@DestinationDatabase", "Assess50NC"));
                                command.Parameters.Add(new SqlParameter("@PropertyID", DBPropertyID));
                                command.Parameters.Add(new SqlParameter("@FilterString", ""));
                                command.Parameters.Add(new SqlParameter("@xrCustomerID", 1));
                                command.Parameters.Add(new SqlParameter("@overrideNC", 1));
                                command.Parameters.Add(new SqlParameter("@NCYearID", yearID));

                                command.ExecuteNonQuery();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                string msg = ex.Message != null ? ex.Message : "No details";
                if (ex.InnerException != null && ex.InnerException.Message != null)
                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

            }

            // If suceeds, return the propertyID
            return DBPropertyID;

        }

        private void CheckAndRemoveDuplicatedItems(ilaUploadV2 requestUploadV2)
        {

            // Transfer non-finished data items
            List<UploadDatumV2> dataItemsV2 = new List<UploadDatumV2>();
            foreach (UploadDatumV2 dataItem in requestUploadV2.dataV2)
            {
                if (dataItem.statusID != 100)
                {
                    dataItemsV2.Add(dataItem);
                }
            }

            // Transfer non-finished media items
            List<UploadMediaV2> mediaItemsV2 = new List<UploadMediaV2>();
            foreach (UploadMediaV2 mediaItem in requestUploadV2.mediaV2)
            {
                if (mediaItem.statusID != 100)
                {
                    mediaItemsV2.Add(mediaItem);
                }
            }

            requestUploadV2.dataV2 = dataItemsV2.ToArray();
            requestUploadV2.mediaV2 = mediaItemsV2.ToArray();
        }

        private ilaUploadV2 ConvertRequestUploadToV2(ilaUpload requestUpload)
        {
            ilaUploadV2 rtnRequestUploadV2 = new ilaUploadV2();

            rtnRequestUploadV2.insertedID = null;
            rtnRequestUploadV2.statusID = 0;
            rtnRequestUploadV2.hashCode = "";
            rtnRequestUploadV2.propertyID = requestUpload.propertyID;
            rtnRequestUploadV2.userName = requestUpload.userExternalID;

            // Add data items
            List<UploadDatumV2> dataItemsV2 = new List<UploadDatumV2>();
            foreach (UploadDatum dataItem in requestUpload.data)
            {
                UploadDatumV2 newDataItemV2 = new UploadDatumV2();

                newDataItemV2.insertedID = null;
                newDataItemV2.statusID = 0;
                newDataItemV2.hashCode = "";
                newDataItemV2.TargetTable = dataItem.TargetTable;
                newDataItemV2.TargetColumn = dataItem.TargetColumn;
                newDataItemV2.TargetColumnType = dataItem.TargetColumnType;
                newDataItemV2.DataValue = dataItem.DataValue;
                newDataItemV2.DataValue_old = dataItem.DataValue_old;
                newDataItemV2.TargetFilter = dataItem.TargetFilter;
                newDataItemV2.RowPKFilter = dataItem.RowPKFilter;
                newDataItemV2.RowOperation = dataItem.RowOperation;
                newDataItemV2.ItemOperation = dataItem.ItemOperation;
                newDataItemV2.UpdateType = dataItem.UpdateType;
                newDataItemV2.ModifiedBy = dataItem.ModifiedBy;
                newDataItemV2.ModifiedDate = dataItem.ModifiedDate;

                // Force the DataValue=0, if int, smallint
                if (dataItem.TargetColumnType != null && dataItem.DataValue != null && dataItem.DataValue == "")
                {
                    switch (dataItem.TargetColumnType.ToLower())
                    {
                        case "int":
                        case "smallint":
                            newDataItemV2.DataValue = "0";
                            break;
                    }
                }

                newDataItemV2.hashCode = newDataItemV2.Get8CharacterMD5Hash();

                dataItemsV2.Add(newDataItemV2);
            }

            // Add media items
            List<UploadMediaV2> mediaItemsV2 = new List<UploadMediaV2>();
            foreach (UploadMedia mediaItem in requestUpload.media)
            {
                UploadMediaV2 newMediaItemV2 = new UploadMediaV2();

                newMediaItemV2.insertedID = null;
                newMediaItemV2.statusID = 0;
                newMediaItemV2.hashCode = "";
                newMediaItemV2.TargetTable = mediaItem.TargetTable;
                newMediaItemV2.TargetColumn = mediaItem.TargetColumn;
                newMediaItemV2.TargetColumnType = mediaItem.TargetColumnType;
                newMediaItemV2.DataValue = mediaItem.DataValue;
                newMediaItemV2.DataValue_old = mediaItem.DataValue_old;
                newMediaItemV2.TargetFilter = mediaItem.TargetFilter;
                newMediaItemV2.RowPKFilter = mediaItem.RowPKFilter;
                newMediaItemV2.RowOperation = mediaItem.RowOperation;
                newMediaItemV2.ItemOperation = mediaItem.ItemOperation;
                newMediaItemV2.UpdateType = mediaItem.UpdateType;
                newMediaItemV2.ModifiedBy = mediaItem.ModifiedBy;
                newMediaItemV2.ModifiedDate = mediaItem.ModifiedDate;

                newMediaItemV2.DescType = mediaItem.DescType;
                newMediaItemV2.DescString = mediaItem.DescString;
                newMediaItemV2.DescNote = mediaItem.DescNote;
                newMediaItemV2.ImageData = mediaItem.ImageData;
                newMediaItemV2.IsSketch = mediaItem.IsSketch;

                newMediaItemV2.hashCode = newMediaItemV2.Get8CharacterMD5Hash();

                // For image, resize the image
                if (newMediaItemV2.IsSketch == "0" && newMediaItemV2.ImageData != null)
                {
                    newMediaItemV2.ImageData = ResizeImageBase64String(newMediaItemV2.ImageData);
                }

                mediaItemsV2.Add(newMediaItemV2);
            }
            rtnRequestUploadV2.dataV2 = dataItemsV2.ToArray();
            rtnRequestUploadV2.mediaV2 = mediaItemsV2.ToArray();

            // Compute hash
            rtnRequestUploadV2.hashCode = rtnRequestUploadV2.Get8CharacterMD5Hash();

            return rtnRequestUploadV2;
        }

        private void UpdateAllTablesV2(string propertyID, string userName)
        {
            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // Upload the dates
                    using (SqlCommand command = new SqlCommand("ila.sp_ila_AllTablesUpdateV2", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));

                        int spresults = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        private void UpdateAllTablesV2_UpdateType(string propertyID, string userName, string updateType)
        {
            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // Upload the dates
                    using (SqlCommand command = new SqlCommand("ila.sp_ila_AllTablesUpdateV2_UpdateType", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                        command.Parameters.Add(new SqlParameter("@updateType", updateType));

                        int spresults = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void InsertAllTablesV2(string propertyID, string userName)
        {
            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // Upload the dates
                    using (SqlCommand command = new SqlCommand("ila.sp_ila_AllTablesInsertV2", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));

                        int spresults = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void InsertAllTablesV2_UpdateType(string propertyID, string userName, string updateType)
        {
            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // Upload the dates
                    using (SqlCommand command = new SqlCommand("ila.sp_ila_AllTablesInsertV2_UpdateType", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                        command.Parameters.Add(new SqlParameter("@updateType", updateType));

                        int spresults = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        private void DeleteAllTablesV2(string propertyID, string userName)
        {
            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // Upload the dates
                    using (SqlCommand command = new SqlCommand("ila.sp_ila_AllTablesDeleteV2", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));

                        int spresults = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }

        private void DeleteAllTablesV2_UpdateType(string propertyID, string userName, string updateType)
        {
            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // Upload the dates
                    using (SqlCommand command = new SqlCommand("ila.sp_ila_AllTablesDeleteV2_UpdateType", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                        command.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                        command.Parameters.Add(new SqlParameter("@updateType", updateType));

                        int spresults = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        private void UpdateCAMAUploadV2Status(int? transID, SqlConnection connection)
        {
            // Update the CAMA Data status
            using (SqlCommand command = new SqlCommand("ila.sp_ilaUpdateCAMAStatusV2", connection))
            {
                command.CommandType = System.Data.CommandType.StoredProcedure;

                command.CommandTimeout = 300;
                command.Parameters.Clear();

                // Mark each item to "status 100"
                command.Parameters.Add(new SqlParameter("@ID", transID));

                int spresults = command.ExecuteNonQuery();
            }

        }

        private string ResizeImageBase64String(string imageDataBase64String)
        {
            string imageString = imageDataBase64String;
            string imageType = string.Empty;
            byte[] imageBlob = new byte[1];
            GetBlobAndType(imageString, ref imageBlob, ref imageType);

            imageBlob = Resize2_640x480(imageBlob);

            if (imageType == "image/png")
            {
                imageBlob = ConvertPngToJpg(imageBlob); // Convert to jpg as customCAMA only accepts jpg
            }

            imageString = "data:image / png; base64," + System.Convert.ToBase64String(imageBlob);

            return imageString;
        }
        private string GetBlobAndType(string base64String, ref byte[] blob, ref string imageType)
        {
            imageType = "";

            string[] splitStr = base64String.Split(';');
            foreach (string i in splitStr)
            {
                if (i.IndexOf("data:") >= 0)
                {
                    imageType = i.Substring(i.IndexOf("data:") + 5, (i.Length - i.IndexOf("data:") - 5));
                }
                if (i.IndexOf("base64,") >= 0)
                {
                    string blobStr = i.Substring(i.IndexOf("base64,") + 7, (i.Length - i.IndexOf("base64,") - 7));
                    blob = System.Convert.FromBase64String(blobStr);
                }
            }

            return imageType;
        }

        public static byte[] Resize2_640x480(byte[] byteImageIn)
        {
            byte[] currentByteImageArray = byteImageIn;
            double scale = 1f;

            MemoryStream inputMemoryStream = new MemoryStream(byteImageIn);
            Image fullsizeImage = Image.FromStream(inputMemoryStream);

            if (fullsizeImage.Width > 640)
            {
                scale = 640.0f / fullsizeImage.Width;
                if (480.0f / fullsizeImage.Height < scale)
                    scale = 480.0f / fullsizeImage.Height;

                Bitmap fullSizeBitmap = new Bitmap(fullsizeImage, new Size((int)(fullsizeImage.Width * scale), (int)(fullsizeImage.Height * scale)));
                MemoryStream resultStream = new MemoryStream();

                fullSizeBitmap.Save(resultStream, fullsizeImage.RawFormat);

                currentByteImageArray = resultStream.ToArray();
                resultStream.Dispose();
                resultStream.Close();
            }

            return currentByteImageArray;
        }

        // "data:image/png;base64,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"
        private static byte[] ConvertPngToJpg(byte[] pngByteArray)
        {
            byte[] returnValue = null;
            using (var inStream = new MemoryStream(pngByteArray))
            {
                using (var outStream = new MemoryStream())
                {
                    var imageStream = Image.FromStream(inStream);
                    Bitmap bmp = new Bitmap(imageStream.Width, imageStream.Height);
                    using (var g = Graphics.FromImage(bmp))
                    {
                        g.Clear(Color.White);
                        g.DrawImageUnscaled(imageStream, 0, 0);
                    }

                    bmp.Save(outStream, ImageFormat.Jpeg);
                    returnValue = outStream.ToArray();
                }
            }

            return returnValue;
        }

        private static byte[] AddWaterMark(byte[] byteImageIn, string watermarkText)
        {
            byte[] currentByteImageArray = byteImageIn;
            MemoryStream ms = new MemoryStream(byteImageIn);

            System.Drawing.Image img = System.Drawing.Image.FromStream(ms);
            Graphics gr = Graphics.FromImage(img);

            gr.FillRectangle(Brushes.Black, 0, 0, img.Width, 20);
            gr.DrawString(watermarkText, new Font("Arial", 12f), Brushes.White, 2, 2);

            MemoryStream outputStream = new MemoryStream();
            img.Save(outputStream, ImageFormat.Jpeg);

            currentByteImageArray = outputStream.ToArray();
            outputStream.Dispose();
            outputStream.Close();

            return currentByteImageArray;
        }


        private void LogUploadUpdatesV2(ilaUploadV2 requestUploadV2, string requestBody)
        {
            if (requestBody == null)
                return;


            try
            {
                string ConnectionString = WebConfigurationManager.ConnectionStrings["dbCAMA"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(ConnectionString))
                {
                    connection.Open();

                    // to ilaCAMAUpdates
                    using (SqlCommand command = new SqlCommand("ila.sp_ilaInsertCAMAUpdatesV2", connection))
                    {
                        command.CommandType = System.Data.CommandType.StoredProcedure;
                        command.CommandTimeout = 300;

                        command.Parameters.Add(new SqlParameter("@propertyID", requestUploadV2.propertyID));
                        command.Parameters.Add(new SqlParameter("@userName", requestUploadV2.userName));
                        command.Parameters.Add(new SqlParameter("@uploadedJSON", requestBody));
                        command.Parameters.Add(new SqlParameter("@hashCode", requestUploadV2.hashCode));

                        SqlParameter pvNewId = new SqlParameter();
                        pvNewId.ParameterName = "@id";
                        pvNewId.DbType = DbType.Int32;
                        pvNewId.Direction = ParameterDirection.Output;
                        command.Parameters.Add(pvNewId);

                        SqlParameter pvNewStatusId = new SqlParameter();
                        pvNewStatusId.ParameterName = "@statusID";
                        pvNewStatusId.DbType = DbType.Int32;
                        pvNewStatusId.Direction = ParameterDirection.Output;
                        command.Parameters.Add(pvNewStatusId);

                        command.ExecuteNonQuery();
                        requestUploadV2.insertedID = (int?)command.Parameters["@id"].Value;
                        requestUploadV2.statusID = (int)command.Parameters["@statusID"].Value;
                    }

                    // to ilaCAMADataUpdates
                    foreach (UploadDatumV2 dataItem in requestUploadV2.dataV2)
                    {
                        using (SqlCommand command = new SqlCommand("ila.sp_ilaInsertCAMADataUpdatesV2", connection))
                        {
                            command.CommandType = System.Data.CommandType.StoredProcedure;
                            command.CommandTimeout = 300;

                            command.Parameters.Add(new SqlParameter("@propertyID", requestUploadV2.propertyID));
                            command.Parameters.Add(new SqlParameter("@modifiedBy", dataItem.ModifiedBy));
                            command.Parameters.Add(new SqlParameter("@modifiedDate", dataItem.ModifiedDate));
                            command.Parameters.Add(new SqlParameter("@TargetTable", dataItem.TargetTable));
                            command.Parameters.Add(new SqlParameter("@TargetColumn", dataItem.TargetColumn));
                            command.Parameters.Add(new SqlParameter("@TargetColumnType", dataItem.TargetColumnType));
                            command.Parameters.Add(new SqlParameter("@DataValue", dataItem.DataValue));
                            command.Parameters.Add(new SqlParameter("@DataValue_old", dataItem.DataValue_old));
                            command.Parameters.Add(new SqlParameter("@TargetFilter", dataItem.TargetFilter));
                            command.Parameters.Add(new SqlParameter("@RowPKFilter", dataItem.RowPKFilter));
                            command.Parameters.Add(new SqlParameter("@RowOperation", dataItem.RowOperation));
                            command.Parameters.Add(new SqlParameter("@ItemOperation", dataItem.ItemOperation));
                            command.Parameters.Add(new SqlParameter("@UpdateType", dataItem.UpdateType));
                            command.Parameters.Add(new SqlParameter("@hashCode", dataItem.hashCode));

                            SqlParameter pvNewId = new SqlParameter();
                            pvNewId.ParameterName = "@id";
                            pvNewId.DbType = DbType.Int32;
                            pvNewId.Direction = ParameterDirection.Output;
                            command.Parameters.Add(pvNewId);

                            SqlParameter pvNewStatusId = new SqlParameter();
                            pvNewStatusId.ParameterName = "@statusID";
                            pvNewStatusId.DbType = DbType.Int32;
                            pvNewStatusId.Direction = ParameterDirection.Output;
                            command.Parameters.Add(pvNewStatusId);

                            command.ExecuteNonQuery();
                            dataItem.insertedID = (int?)command.Parameters["@id"].Value;
                            dataItem.statusID = (int)command.Parameters["@statusID"].Value;
                        }
                    }

                    // to ilaCAMAMediaUpdates
                    foreach (UploadMediaV2 mediaItem in requestUploadV2.mediaV2)
                    {
                        using (SqlCommand command = new SqlCommand("ila.sp_ilaInsertCAMAMediaUpdatesV2", connection))
                        {
                            command.CommandType = System.Data.CommandType.StoredProcedure;
                            command.CommandTimeout = 300;

                            command.Parameters.Add(new SqlParameter("@propertyID", requestUploadV2.propertyID));
                            command.Parameters.Add(new SqlParameter("@modifiedBy", mediaItem.ModifiedBy));
                            command.Parameters.Add(new SqlParameter("@modifiedDate", mediaItem.ModifiedDate));
                            command.Parameters.Add(new SqlParameter("@TargetTable", mediaItem.TargetTable));
                            command.Parameters.Add(new SqlParameter("@TargetColumn", mediaItem.TargetColumn));
                            command.Parameters.Add(new SqlParameter("@TargetColumnType", mediaItem.TargetColumnType));
                            command.Parameters.Add(new SqlParameter("@DataValue", mediaItem.DataValue));
                            command.Parameters.Add(new SqlParameter("@DataValue_old", mediaItem.DataValue_old));
                            command.Parameters.Add(new SqlParameter("@TargetFilter", mediaItem.TargetFilter));
                            command.Parameters.Add(new SqlParameter("@RowPKFilter", mediaItem.RowPKFilter));
                            command.Parameters.Add(new SqlParameter("@RowOperation", mediaItem.RowOperation));
                            command.Parameters.Add(new SqlParameter("@ItemOperation", mediaItem.ItemOperation));
                            command.Parameters.Add(new SqlParameter("@UpdateType", mediaItem.UpdateType));
                            command.Parameters.Add(new SqlParameter("@DescType", mediaItem.DescType));
                            command.Parameters.Add(new SqlParameter("@DescString", mediaItem.DescString));
                            command.Parameters.Add(new SqlParameter("@DescNote", mediaItem.DescNote));
                            command.Parameters.Add(new SqlParameter("@ImageData", mediaItem.ImageData));
                            command.Parameters.Add(new SqlParameter("@IsSketch", mediaItem.IsSketch));
                            command.Parameters.Add(new SqlParameter("@hashCode", mediaItem.hashCode));

                            SqlParameter pvNewId = new SqlParameter();
                            pvNewId.ParameterName = "@id";
                            pvNewId.DbType = DbType.Int32;
                            pvNewId.Direction = ParameterDirection.Output;
                            command.Parameters.Add(pvNewId);

                            SqlParameter pvNewStatusId = new SqlParameter();
                            pvNewStatusId.ParameterName = "@statusID";
                            pvNewStatusId.DbType = DbType.Int32;
                            pvNewStatusId.Direction = ParameterDirection.Output;
                            command.Parameters.Add(pvNewStatusId);

                            command.ExecuteNonQuery();
                            mediaItem.insertedID = (int?)command.Parameters["@id"].Value;
                            mediaItem.statusID = (int)command.Parameters["@statusID"].Value;
                        }
                    }

                }

            }
            catch (Exception ex)
            {
                throw ex;
            }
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
            return Request.CreateResponse(HttpStatusCode.OK, "Put -- to be implemented!");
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
