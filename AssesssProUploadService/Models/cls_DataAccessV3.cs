
using AssessProUploadService.Controllers;
using AssessProUploadService.HelperClasses;
using FastMember;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Entity.Core.Metadata.Edm;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.Configuration;

namespace AssessProUploadService.Models
{
    public static class DataAccessV3
    {
        public static void ilaInsertCAMAUpdatesV3(ilaUploadV3 requestUploadV3, string requestBody, string requestBodyBasic)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.CommandText = $@"ila.sp_ilaInsertCAMAUpdatesV2";
                    cmd.Parameters.Add(new SqlParameter("@propertyID", requestUploadV3.propertyID));
                    cmd.Parameters.Add(new SqlParameter("@userName", (object)requestUploadV3.userName ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@modifiedDate", requestUploadV3.ModifiedDate));
                    cmd.Parameters.Add(new SqlParameter("@uploadedJSON", (object)requestBody ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@uploadedBasicJSON", (object)requestBodyBasic ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@hashCode", (object)requestUploadV3.hashCode ?? DBNull.Value));

                    SqlParameter pvNewId = new SqlParameter();
                    pvNewId.ParameterName = "@id";
                    pvNewId.DbType = DbType.Int32;
                    pvNewId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewId);

                    SqlParameter pvNewStatusId = new SqlParameter();
                    pvNewStatusId.ParameterName = "@statusID";
                    pvNewStatusId.DbType = DbType.Int32;
                    pvNewStatusId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewStatusId);

                    cmd.ExecuteNonQuery();
                    requestUploadV3.insertedID = (int?)cmd.Parameters["@id"].Value;
                    requestUploadV3.statusID = (int)cmd.Parameters["@statusID"].Value;
                }
            }

        }

        public static void ilaInsertCAMADataUpdatesV3(ilaUploadV3 requestUploadV3, UploadDatumV3 dataItem, string requestBody)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.CommandText = $@"ila.sp_ilaInsertCAMADataUpdatesV2";
                    cmd.Parameters.Add(new SqlParameter("@propertyID", requestUploadV3.propertyID));
                    cmd.Parameters.Add(new SqlParameter("@modifiedBy", (object)dataItem.ModifiedBy ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@modifiedDate", (object)dataItem.ModifiedDate ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetTable", (object)dataItem.TargetTable ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetColumn", (object)dataItem.TargetColumn ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetColumnType", (object)dataItem.TargetColumnType ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DataValue", (object)dataItem.DataValue ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DataValue_old", (object)dataItem.DataValue_old ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetFilter", (object)dataItem.TargetFilter ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@RowPKFilter", (object)dataItem.RowPKFilter ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@BuildingRowPKFilter", (object)dataItem.BuildingRowPKFilter ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@Building_UID", (object)dataItem.Building_UID ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@SParentHashKeyRow", (object)dataItem.SParentHashKeyRow ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@RowOperation", (object)dataItem.RowOperation ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@ItemOperation", (object)dataItem.ItemOperation ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@UpdateType", (object)dataItem.UpdateType ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@hashCode", (object)dataItem.hashCode ?? DBNull.Value));

                    SqlParameter pvNewId = new SqlParameter();
                    pvNewId.ParameterName = "@id";
                    pvNewId.DbType = DbType.Int32;
                    pvNewId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewId);

                    SqlParameter pvNewStatusId = new SqlParameter();
                    pvNewStatusId.ParameterName = "@statusID";
                    pvNewStatusId.DbType = DbType.Int32;
                    pvNewStatusId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewStatusId);

                    SqlParameter pvNewBldSavedRetID = new SqlParameter();
                    pvNewBldSavedRetID.ParameterName = "@Bld_Saved_Ret_ID";
                    pvNewBldSavedRetID.DbType = DbType.Int32;
                    pvNewBldSavedRetID.IsNullable = true;
                    pvNewBldSavedRetID.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewBldSavedRetID);

                    cmd.ExecuteNonQuery();
                    dataItem.insertedID = (int?)cmd.Parameters["@id"].Value;
                    dataItem.statusID = (int)cmd.Parameters["@statusID"].Value;
                    if (cmd.Parameters["@Bld_Saved_Ret_ID"].Value != null && cmd.Parameters["@Bld_Saved_Ret_ID"].Value != DBNull.Value)
                        dataItem.Bld_Saved_Ret_ID = (int)cmd.Parameters["@Bld_Saved_Ret_ID"].Value;

                }
            }

        }

        public static void ilaInsertCAMAMediaUpdatesV3(ilaUploadV3 requestUploadV3, UploadMediaV3 mediaItem, string requestBody)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.CommandText = $@"ila.sp_ilaInsertCAMAMediaUpdatesV2";

                    cmd.Parameters.Add(new SqlParameter("@propertyID", requestUploadV3.propertyID));
                    cmd.Parameters.Add(new SqlParameter("@modifiedBy", (object)mediaItem.ModifiedBy ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@modifiedDate", (object)mediaItem.ModifiedDate ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetTable", (object)mediaItem.TargetTable ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetColumn", (object)mediaItem.TargetColumn ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetColumnType", (object)mediaItem.TargetColumnType ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DataValue", (object)mediaItem.DataValue ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DataValue_old", (object)mediaItem.DataValue_old ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@TargetFilter", (object)mediaItem.TargetFilter ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@RowPKFilter", (object)mediaItem.RowPKFilter ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@BuildingRowPKFilter", (object)mediaItem.BuildingRowPKFilter ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@Building_UID", (object)mediaItem.Building_UID ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@SParentHashKeyRow", (object)mediaItem.SParentHashKeyRow ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@RowOperation", (object)mediaItem.RowOperation ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@ItemOperation", (object)mediaItem.ItemOperation ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@UpdateType", (object)mediaItem.UpdateType ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DescType", (object)mediaItem.DescType ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DescString", (object)mediaItem.DescString ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@DescNote", (object)mediaItem.DescNote ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@ImageData", (object)mediaItem.ImageData ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@IsSketch", (object)mediaItem.IsSketch ?? DBNull.Value));
                    cmd.Parameters.Add(new SqlParameter("@hashCode", (object)mediaItem.hashCode ?? DBNull.Value));

                    SqlParameter pvNewId = new SqlParameter();
                    pvNewId.ParameterName = "@id";
                    pvNewId.DbType = DbType.Int32;
                    pvNewId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewId);

                    SqlParameter pvNewStatusId = new SqlParameter();
                    pvNewStatusId.ParameterName = "@statusID";
                    pvNewStatusId.DbType = DbType.Int32;
                    pvNewStatusId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewStatusId);

                    SqlParameter pvNewBldSavedRetID = new SqlParameter();
                    pvNewBldSavedRetID.ParameterName = "@Bld_Saved_Ret_ID";
                    pvNewBldSavedRetID.DbType = DbType.Int32;
                    pvNewBldSavedRetID.IsNullable = true;
                    pvNewBldSavedRetID.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewBldSavedRetID);

                    cmd.ExecuteNonQuery();
                    mediaItem.insertedID = (int?)cmd.Parameters["@id"].Value;
                    mediaItem.statusID = (int)cmd.Parameters["@statusID"].Value;
                    if (cmd.Parameters["@Bld_Saved_Ret_ID"].Value != null && cmd.Parameters["@Bld_Saved_Ret_ID"].Value != DBNull.Value)
                        mediaItem.Bld_Saved_Ret_ID = (int)cmd.Parameters["@Bld_Saved_Ret_ID"].Value;


                }
            }

        }

        public static int ilaPropertyIDValidate(string propertyID) //, int yearID)
        {
            int DBPropertyID = 0;

            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"[ila].[sp_ilaPropertyIDValidate]";

                    cmd.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                    //cmd.Parameters.Add(new SqlParameter("@yearID", yearID));

                    //cmd.Parameters.Add(new SqlParameter("@modifiedBy", (object)mediaItem.ModifiedBy ?? DBNull.Value));

                    SqlParameter pvNewPropertyId = new SqlParameter();
                    pvNewPropertyId.ParameterName = "@propertyID";
                    pvNewPropertyId.DbType = DbType.Int32;
                    pvNewPropertyId.Direction = ParameterDirection.Output;
                    cmd.Parameters.Add(pvNewPropertyId);

                    cmd.ExecuteNonQuery();

                    DBPropertyID = Convert.ToInt32(cmd.Parameters["@propertyID"].Value);
                }
            }

            return DBPropertyID;
        }

        public static bool GetPropertyNewConstruction_List(string propertyID, int yearID, int DBPropertyID)
        {
            bool needToMakeACopy = false;

            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"dbo.GetPropertyNewConstruction_List";

                    cmd.Parameters.Add(new SqlParameter("@xrCustomerID", 1));
                    cmd.Parameters.Add(new SqlParameter("@PropertyID", DBPropertyID));
                    cmd.Parameters.Add(new SqlParameter("@YearID", yearID));
                    cmd.Parameters.Add(new SqlParameter("@ActiveFlag", 1));

                    using (SqlDataReader reader = cmd.ExecuteReader())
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
            }

            return needToMakeACopy;
        }

        public static void NCDataTablesCopy(string propertyID, int yearID, int DBPropertyID, bool needToMakeACopy)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"dbo.NCDataTablesCopy";

                    //@YearID=2023,@DestinationDatabase=N'Assess50NC',@PropertyID=128,@FilterString=N'',@xrCustomerID=1,@overrideNC=1,@NCYearID=2023
                    cmd.Parameters.Add(new SqlParameter("@YearID", yearID));
                    cmd.Parameters.Add(new SqlParameter("@DestinationDatabase", "Assess50NC"));
                    cmd.Parameters.Add(new SqlParameter("@PropertyID", DBPropertyID));
                    cmd.Parameters.Add(new SqlParameter("@FilterString", ""));
                    cmd.Parameters.Add(new SqlParameter("@xrCustomerID", 1));
                    cmd.Parameters.Add(new SqlParameter("@overrideNC", 1));
                    cmd.Parameters.Add(new SqlParameter("@NCYearID", yearID));

                    cmd.ExecuteNonQuery();
                }
            }
        }

        public static void ilaPostRecalc(ilaUploadV3 requestUploadV3WithCap, string userName)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"ila.sp_ilaPostRecalc";

                    cmd.Parameters.Add(new SqlParameter("@parcelID", requestUploadV3WithCap.propertyID));
                    cmd.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public static void UpdateAllTablesV3_UpdateType(string propertyID, int yearID, string userName, string updateType)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"ila.sp_ila_AllTablesUpdateV2_UpdateType";

                    cmd.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                    cmd.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                    cmd.Parameters.Add(new SqlParameter("@rowOperation", "U"));
                    cmd.Parameters.Add(new SqlParameter("@updateType", updateType));
                    cmd.Parameters.Add(new SqlParameter("@yearID", yearID));

                    int spresults = cmd.ExecuteNonQuery();
                }
            }
        }

        public static void InsertAllTablesV3_UpdateType(string propertyID, int yearID, string userName, string updateType)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"ila.sp_ila_AllTablesInsertV2_UpdateType";

                    cmd.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                    cmd.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                    cmd.Parameters.Add(new SqlParameter("@rowOperation", "I"));
                    cmd.Parameters.Add(new SqlParameter("@updateType", updateType));
                    cmd.Parameters.Add(new SqlParameter("@yearID", yearID));

                    int spresults = cmd.ExecuteNonQuery();
                }
            }
        }
        public static void DeleteAllTablesV3_UpdateType(string propertyID, int yearID, string userName, string updateType)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"ila.sp_ila_AllTablesDeleteV2_UpdateType";

                    cmd.Parameters.Add(new SqlParameter("@parcelID", propertyID));
                    cmd.Parameters.Add(new SqlParameter("@modifiedBy", userName));
                    cmd.Parameters.Add(new SqlParameter("@rowOperation", "D"));
                    cmd.Parameters.Add(new SqlParameter("@updateType", updateType));
                    cmd.Parameters.Add(new SqlParameter("@yearID", yearID));

                    int spresults = cmd.ExecuteNonQuery();
                }
            }
        }

        public static void UpdateCAMAUploadV3Status(int? transID)
        {
            using (SqlConnection con = new SqlConnection(WebApiApplication.connString_Sql()))
            {
                using (SqlCommand cmd = new SqlCommand())
                {
                    if (con.State != ConnectionState.Open)
                    {
                        con.Open();
                    }
                    cmd.Connection = con;
                    cmd.CommandTimeout = 300;
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.CommandText = $@"ila.sp_ilaUpdateCAMAStatusV2";

                    // Mark each item to "status 100"
                    cmd.Parameters.Add(new SqlParameter("@ID", transID));

                    int spresults = cmd.ExecuteNonQuery();
                }
            }
        }




    }
}