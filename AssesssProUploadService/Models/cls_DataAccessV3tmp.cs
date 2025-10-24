
//using System;
//using System.Collections.Generic;
//using System.Data;
//using System.Data.SqlClient;
//using System.Data.SqlTypes;
//using System.Linq;
//using System.Web;
//using AssessProUploadService.HelperClasses;
//using System.Diagnostics;
////using System.Data.Entity.Core.Objects;
////using System.Data.Entity.Infrastructure;
//using FastMember;
//using AssessProUploadService.Controllers;
//using System.Web.Configuration;
////using System.Data.Entity.Core.Metadata.Edm;


//namespace AssessProUploadService.Models
//{
//    public static class DataAccessV3
//    {

//        public static List<pr_bld_ut_se_Result> test_qry1()
//        {
//            List<pr_bld_ut_se_Result> objects = new List<pr_bld_ut_se_Result>();

//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.Text;

//                    cmd.CommandText = $@"SELECT * FROM {WebApiApplication.OracleSchemaName()}bld_ut_se where strap = :p_strap";
//                    //cmd.Parameters.Add(new OracleParameter("@p_strap", "143001420840010080"));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", "143001420840010080"));
//                    //cmd.Parameters.Add(new OracleParameter("p_strap",OracleDbType.Varchar2, ParameterDirection.Input)).Value = "143001420840010080";
//                    using (OracleDataReader dr = cmd.ExecuteReader())
//                    {
//                        while (dr.Read())
//                        {
//                            var obj = HelperFunctions.ConvertToObject<pr_bld_ut_se_Result>(dr);
//                            objects.Add(obj);
//                        }
//                    }
//                }
//            }
//            return objects;
//        }

//        public static string ilaStrapValidate(string p_strap)
//        {
//            string p_strap_ret = null;

//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;

//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}ilaStrapValidate";
//                    cmd.Parameters.Add(new OracleParameter("p_strap", p_strap));
//                    //cmd.Parameters.Add(new OracleParameter("p_strap_ret", OracleDbType.Varchar2, 1000, ));
//                    //cmd.Parameters.Add(new OracleParameter("p_strap_ret", OracleDbType.Varchar2, 32767)).Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(new OracleParameter("p_strap_ret", OracleDbType.Varchar2, 50)).Direction = ParameterDirection.Output;

//                    //var NoOfRows = cmd.ExecuteNonQuery();
//                    cmd.ExecuteNonQuery();

//                    try { p_strap_ret = cmd.Parameters["p_strap_ret"].Value.ToString(); } catch (Exception) { throw; };

//                    //using (OracleDataReader dr = cmd.ExecuteReader())
//                    //{
//                    //    while (dr.Read())
//                    //    {
//                    //        var obj = HelperFunctions.ConvertToObject<pr_bld_ut_se_Result>(dr);
//                    //        objects.Add(obj);
//                    //    }
//                    //}
//                }
//            }
//            return p_strap_ret;
//        }

//        public static void ilaInsertCAMAUpdatesV3(ilaUploadV3 requestUploadV3, string requestBody, string requestBodyBasic)
//        //string propertyID, string userName, string uploadedJSON, string hashCode)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;

//                    //OracleClob clob = new OracleClob(connection);
//                    //clob.Write(xmlContent.ToArray(), 0, xmlContent.Length);
//                    //clob_Param.Value = clob;

//                    byte[] arrayByte = System.Text.Encoding.Unicode.GetBytes(requestBody);
//                    OracleClob requestBodyClob = new OracleClob(con);
//                    requestBodyClob.Write(arrayByte, 0, arrayByte.Length);

//                    byte[] arrayByte2= System.Text.Encoding.Unicode.GetBytes(requestBodyBasic);
//                    OracleClob requestBodyClob2 = new OracleClob(con);
//                    requestBodyClob2.Write(arrayByte2, 0, arrayByte2.Length);


//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaInsertCAMAUpdatesV2";
//                    cmd.Parameters.Add(new OracleParameter("p_propertyID", requestUploadV3.propertyID));
//                    cmd.Parameters.Add(new OracleParameter("p_userName", (object)requestUploadV3.userName ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_modifiedDate", requestUploadV3.ModifiedDate));
//                    //cmd.Parameters.Add(new OracleParameter("p_uploadedJSON", (object)requestBody ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_uploadedJSON", (object)requestBodyClob ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_uploadedBasicJSON", (object)requestBodyClob2 ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_hashCode", (object)requestUploadV3.hashCode ?? DBNull.Value));
//                    //cmd.Parameters.Add(new OracleParameter("p_id", OracleDbType.Int32)).Direction = ParameterDirection.Output;
//                    //cmd.Parameters.Add(new OracleParameter("p_statusID", OracleDbType.Int32)).Direction = ParameterDirection.Output;

//                    OracleParameter pvNewId = new OracleParameter();
//                    pvNewId.ParameterName = "p_id";
//                    pvNewId.DbType = DbType.Int32;
//                    pvNewId.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewId);

//                    OracleParameter pvNewStatusId = new OracleParameter();
//                    pvNewStatusId.ParameterName = "p_statusID";
//                    pvNewStatusId.DbType = DbType.Int32;
//                    pvNewStatusId.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewStatusId);

//                    cmd.ExecuteNonQuery();
//                    requestUploadV3.insertedID = (int?)cmd.Parameters["p_id"].Value;
//                    requestUploadV3.statusID = (int)cmd.Parameters["p_statusID"].Value;
//                }
//            }

//        }

//        public static void ilaInsertCAMADataUpdatesV3(ilaUploadV3 requestUploadV3, UploadDatumV3 dataItem, string requestBody)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;

//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaInsertCAMADataUpdatesV2";
//                    cmd.Parameters.Add(new OracleParameter("p_propertyID", requestUploadV3.propertyID));
//                    cmd.Parameters.Add(new OracleParameter("p_modifiedBy", (object)dataItem.ModifiedBy ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_modifiedDate", (object)dataItem.ModifiedDate ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetTable", (object)dataItem.TargetTable ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetColumn", (object)dataItem.TargetColumn ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetColumnType", (object)dataItem.TargetColumnType ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DataValue", (object)dataItem.DataValue ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DataValue_old", (object)dataItem.DataValue_old ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetFilter", (object)dataItem.TargetFilter ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_RowPKFilter", (object)dataItem.RowPKFilter ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_BuildingRowPKFilter", (object)dataItem.BuildingRowPKFilter ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_Building_UID", (object)dataItem.Building_UID ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_SParentHashKeyRow", (object)dataItem.SParentHashKeyRow ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_RowOperation", (object)dataItem.RowOperation ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ItemOperation", (object)dataItem.ItemOperation ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_UpdateType", (object)dataItem.UpdateType ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_hashCode", (object)dataItem.hashCode ?? DBNull.Value));

//                    OracleParameter pvNewId = new OracleParameter();
//                    pvNewId.ParameterName = "p_id";
//                    pvNewId.DbType = DbType.Int32;
//                    pvNewId.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewId);

//                    OracleParameter pvNewStatusId = new OracleParameter();
//                    pvNewStatusId.ParameterName = "p_statusID";
//                    pvNewStatusId.DbType = DbType.Int32;
//                    pvNewStatusId.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewStatusId);

//                    OracleParameter pvNewBldSavedRetID = new OracleParameter();
//                    pvNewBldSavedRetID.ParameterName = "p_Bld_Saved_Ret_ID";
//                    pvNewBldSavedRetID.DbType = DbType.Int32;
//                    pvNewBldSavedRetID.IsNullable = true;
//                    pvNewBldSavedRetID.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewBldSavedRetID);

//                    cmd.ExecuteNonQuery();
//                    dataItem.insertedID = (int?)cmd.Parameters["p_id"].Value;
//                    dataItem.statusID = (int)cmd.Parameters["p_statusID"].Value;
//                    if(cmd.Parameters["p_Bld_Saved_Ret_ID"].Value != null && cmd.Parameters["p_Bld_Saved_Ret_ID"].Value != DBNull.Value)
//                        dataItem.Bld_Saved_Ret_ID = (int)cmd.Parameters["p_Bld_Saved_Ret_ID"].Value;
                    
//                }
//            }

//        }

//        public static void ilaInsertCAMAMediaUpdatesV3(ilaUploadV3 requestUploadV3, UploadMediaV3 mediaItem, string requestBody)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;

//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaInsertCAMAMediaUpdatesV2";

//                    //test
//                    //mediaItem.ImageData = "";

//                    byte[] arrayByte = System.Text.Encoding.Unicode.GetBytes(mediaItem.ImageData);
//                    OracleClob imageDataClob = new OracleClob(con);
//                    imageDataClob.Write(arrayByte, 0, arrayByte.Length);

//                    cmd.Parameters.Add(new OracleParameter("p_propertyID", requestUploadV3.propertyID));
//                    cmd.Parameters.Add(new OracleParameter("p_modifiedBy", (object)mediaItem.ModifiedBy ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_modifiedDate", (object)mediaItem.ModifiedDate ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetTable", (object)mediaItem.TargetTable ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetColumn", (object)mediaItem.TargetColumn ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetColumnType", (object)mediaItem.TargetColumnType ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DataValue", (object)mediaItem.DataValue ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DataValue_old", (object)mediaItem.DataValue_old ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_TargetFilter", (object)mediaItem.TargetFilter ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_RowPKFilter", (object)mediaItem.RowPKFilter ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_BuildingRowPKFilter", (object)mediaItem.BuildingRowPKFilter ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_Building_UID", (object)mediaItem.Building_UID ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_SParentHashKeyRow", (object)mediaItem.SParentHashKeyRow ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_RowOperation", (object)mediaItem.RowOperation ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ItemOperation", (object)mediaItem.ItemOperation ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_UpdateType", (object)mediaItem.UpdateType ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DescType", (object)mediaItem.DescType ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DescString", (object)mediaItem.DescString ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_DescNote", (object)mediaItem.DescNote ?? DBNull.Value));
//                    //cmd.Parameters.Add(new OracleParameter("p_ImageData", (object)mediaItem.ImageData ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ImageData", (object)imageDataClob ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_IsSketch", (object)mediaItem.IsSketch ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_hashCode", (object)mediaItem.hashCode ?? DBNull.Value));

//                    OracleParameter pvNewId = new OracleParameter();
//                    pvNewId.ParameterName = "p_id";
//                    pvNewId.DbType = DbType.Int32;
//                    pvNewId.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewId);

//                    OracleParameter pvNewStatusId = new OracleParameter();
//                    pvNewStatusId.ParameterName = "p_statusID";
//                    pvNewStatusId.DbType = DbType.Int32;
//                    pvNewStatusId.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewStatusId);

//                    OracleParameter pvNewBldSavedRetID = new OracleParameter();
//                    pvNewBldSavedRetID.ParameterName = "p_Bld_Saved_Ret_ID";
//                    pvNewBldSavedRetID.DbType = DbType.Int32;
//                    pvNewBldSavedRetID.IsNullable = true;
//                    pvNewBldSavedRetID.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewBldSavedRetID);

//                    cmd.ExecuteNonQuery();
//                    mediaItem.insertedID = (int?)cmd.Parameters["p_id"].Value;
//                    mediaItem.statusID = (int)cmd.Parameters["p_statusID"].Value;
//                    //mediaItem.Bld_Saved_Ret_ID = (int?)cmd.Parameters["p_Bld_Saved_Ret_ID"].Value;
//                    if (cmd.Parameters["p_Bld_Saved_Ret_ID"].Value != null && cmd.Parameters["p_Bld_Saved_Ret_ID"].Value != DBNull.Value)
//                        mediaItem.Bld_Saved_Ret_ID = (int)cmd.Parameters["p_Bld_Saved_Ret_ID"].Value;


//                }
//            }

//        }

//        public static void sp_ilaDatesV3(ilaDates requestDates)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;

//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaDatesV2";
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestDates.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestDates.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestDates.strap));

//                    cmd.Parameters.Add(new OracleParameter("p_main_dt", (object)requestDates.main_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_la_dt", (object)requestDates.la_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_lg_dt", (object)requestDates.lg_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_sa_dt", (object)requestDates.sa_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_bt_dt", (object)requestDates.bt_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_xf_dt", (object)requestDates.xf_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ex_dt", (object)requestDates.ex_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pc_dt", (object)requestDates.pc_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_in_dt", (object)requestDates.in_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_si_dt", (object)requestDates.si_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_se_dt", (object)requestDates.se_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_vr_dt", (object)requestDates.vr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pt_dt", (object)requestDates.pt_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_dn_dt", (object)requestDates.dn_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_rev_dt", (Object)requestDates.rev_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_rev_by", (object)requestDates.rev_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_la_appr_dt", (object)requestDates.la_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_la_appr_by", (object)requestDates.la_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_xf_appr_dt", (object)requestDates.xf_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_xf_appr_by", (object)requestDates.xf_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_lg_appr_dt", (object)requestDates.lg_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_lg_appr_by", (object)requestDates.lg_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_in_appr_dt", (object)requestDates.in_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_in_appr_by", (object)requestDates.in_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pt_appr_dt", (object)requestDates.pt_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pt_appr_by", (object)requestDates.pt_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_vr_appr_dt", (object)requestDates.vr_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_vr_appr_by", (object)requestDates.vr_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_sh_appr_dt", (object)requestDates.sh_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_sh_appr_by", (object)requestDates.sh_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_new_own_dt", (object)requestDates.new_own_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_follow_up_dt", (object)requestDates.follow_up_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_follow_up_by", (object)requestDates.follow_up_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_insp_src_cd", (object)requestDates.insp_src_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_last_appr_dt", (object)requestDates.last_appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_last_appr_by", (object)requestDates.last_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_appr_dt", (object)requestDates.appr_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_notice_dt", (object)requestDates.notice_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_settle_dt", (object)requestDates.settle_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_certified_dt", (object)requestDates.certified_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_correction_dt", (object)requestDates.correction_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ex_use_dt", (object)requestDates.ex_use_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ex_use_appr_by", (object)requestDates.ex_use_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_aerial_insp_dt", (object)requestDates.aerial_insp_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_aerial_appr_by", (object)requestDates.aerial_appr_by ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_aerial_pht_dt", (object)requestDates.aerial_pht_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_rev_insp_src_cd", (object)requestDates.rev_insp_src_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pt_appr_insp_src_cd", (object)requestDates.pt_appr_insp_src_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_vr_appr_insp_src_cd", (object)requestDates.vr_appr_insp_src_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_sh_appr_insp_src_cd", (object)requestDates.sh_appr_insp_src_cd ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }

//        }

//        public static void sp_ilaUpdateCAMADataBldSavedIDV2(UploadDatumV3 dataItem)
//        {
//            // Update the CAMA Data status
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaUpdateCAMADataBldSavedIDV2";

//                    //Update building id saved in building data table on previous step
//                    cmd.Parameters.Add(new OracleParameter("p_ID", dataItem.insertedID));
//                    cmd.Parameters.Add(new OracleParameter("p_Bld_Saved_Ret_ID", (object)dataItem.Bld_Saved_Ret_ID ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();
//                }
//            }

//        }

//        public static void sp_ilaUpdateCAMAMediaBldSavedIDV2(UploadMediaV3 mediaItem)
//        {
//            // Update the CAMA Data status
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaUpdateCAMAMediaBldSavedIDV2";

//                    //Update building id saved in building data table on previous step
//                    cmd.Parameters.Add(new OracleParameter("p_ID", mediaItem.insertedID));
//                    cmd.Parameters.Add(new OracleParameter("p_Bld_Saved_Ret_ID", (object)mediaItem.Bld_Saved_Ret_ID ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();
//                }
//            }

//        }


//        public static void sp_ilaUpdateCAMAStatusV3(ilaUploadV3 ilaUploadV3)
//        {
//            // Update the CAMA Data status
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaUpdateCAMAStatusV2";

//                    // Mark each item to "status 100"
//                    cmd.Parameters.Add(new OracleParameter("p_ID", ilaUploadV3.insertedID));
//                    cmd.Parameters.Add(new OracleParameter("p_statusID", ilaUploadV3.statusID));

//                    int spresults = cmd.ExecuteNonQuery();
//                }
//            }
//        }

//        public static void sp_ilaUpdateCAMADataStatusV3(UploadDatumV3 dataItem)
//        {
//            // Update the CAMA Data status
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaUpdateCAMADataStatusV2";

//                    // Mark each item to "status 100"
//                    cmd.Parameters.Add(new OracleParameter("p_ID", dataItem.insertedID));
//                    cmd.Parameters.Add(new OracleParameter("p_statusID", dataItem.statusID));

//                    int spresults = cmd.ExecuteNonQuery();
//                }
//            }

//        }

//        //public static void sp_ilaUpdateCAMADataStatusV3(List<UploadDatumV3> datesItems)
//        //{
//        //    // Update the CAMA Data status
//        //    using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//        //    {
//        //        using (OracleCommand cmd = new OracleCommand())
//        //        {
//        //            if (con.State != ConnectionState.Open)
//        //            {
//        //                con.Open();
//        //            }
//        //            cmd.Connection = con;
//        //            cmd.CommandTimeout = 300;
//        //            cmd.CommandType = CommandType.StoredProcedure;
//        //            cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaUpdateCAMADataStatusV2";

//        //            // Uploaded every item to the database sucessfully
//        //            foreach (UploadDatumV3 dataItem in datesItems)
//        //            {
//        //                cmd.CommandTimeout = 300;
//        //                cmd.Parameters.Clear();

//        //                // Mark each item to "status 100"
//        //                cmd.Parameters.Add(new OracleParameter("p_ID", dataItem.insertedID));
//        //                cmd.Parameters.Add(new OracleParameter("p_statusID", dataItem.statusID));

//        //                int spresults = cmd.ExecuteNonQuery();
//        //            }
//        //        }
//        //    }

//        //}

//        public static void sp_ilaUpdateCAMAMediaStatusV3(UploadMediaV3 mediaItem)
//        {
//            // Update the CAMA Data status
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaUpdateCAMAMediaStatusV2";

//                    // Mark each item to "status 100"
//                    cmd.Parameters.Add(new OracleParameter("p_ID", mediaItem.insertedID));
//                    cmd.Parameters.Add(new OracleParameter("p_statusID", mediaItem.statusID));

//                    int spresults = cmd.ExecuteNonQuery();
//                }
//            }

//        }

//        public static void sp_ilaNotesV3(ilaNotes requestNotes)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaNotesV2";

//                    cmd.Parameters.Add(new OracleParameter("p_action", requestNotes.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestNotes.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestNotes.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestNotes.ln_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pg_num", (object)requestNotes.pg_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cd", (object)requestNotes.cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_dt", (object)requestNotes.dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_prc_flg", (object)requestNotes.prc_flg ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_flg", (object)requestNotes.flg ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_note", (object)requestNotes.note ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)requestNotes.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_note_type", (object)requestNotes.note_type ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        public static void sp_ilaxFobV3(ilaXFob requestXFob)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaxFobV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestXFob.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestXFob.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestXFob.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestXFob.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_xf_id", (object)requestXFob.xf_id ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestXFob.ln_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)requestXFob.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cd", (object)requestXFob.cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln", (object)requestXFob.ln ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_wd", (object)requestXFob.wd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ht", (object)requestXFob.ht ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_note", (object)requestXFob.note ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_orig_cond", (object)requestXFob.orig_cond ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ob_pct", (object)requestXFob.ob_pct ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_yr_blt", (object)requestXFob.yr_blt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_yr_eff", (object)requestXFob.yr_eff ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_yr_roll", (object)requestXFob.yr_roll ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pct_cond", (object)requestXFob.pct_cond ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_key_prc", (object)requestXFob.key_prc ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_adj_key_prc", (object)requestXFob.adj_key_prc ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cap_pct_hx", (object)requestXFob.cap_pct_hx ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_grade", (object)requestXFob.grade ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_uts", (object)requestXFob.uts ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        //public static void sp_ilaxFobV3(ilaXFob requestXFob)
//        //{
//        //    using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//        //    {
//        //        using (OracleCommand cmd = new OracleCommand())
//        //        {
//        //            if (con.State != ConnectionState.Open)
//        //            {
//        //                con.Open();
//        //            }
//        //            cmd.Connection = con;
//        //            cmd.CommandTimeout = 300;
//        //            cmd.CommandType = CommandType.StoredProcedure;
//        //            cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaxFobV2";

//        //            cmd.Parameters.Add(new OracleParameter("p_Mode", requestXFob.mode));
//        //            cmd.Parameters.Add(new OracleParameter("p_action", requestXFob.action));
//        //            cmd.Parameters.Add(new OracleParameter("p_user_ID", requestXFob.userName));
//        //            cmd.Parameters.Add(new OracleParameter("p_strap", requestXFob.strap));
//        //            if (requestXFob.xf_id != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_xf_id", requestXFob.xf_id));
//        //            if (requestXFob.ln_num != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_ln_num", requestXFob.ln_num));
//        //            if (requestXFob.bld_num != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_bld_num", requestXFob.bld_num));
//        //            if (requestXFob.cd != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_cd", requestXFob.cd));
//        //            if (requestXFob.ln != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_ln", requestXFob.ln));
//        //            if (requestXFob.wd != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_wd", requestXFob.wd));
//        //            if (requestXFob.ht != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_ht", requestXFob.ht));
//        //            if (requestXFob.note != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_note", requestXFob.note));
//        //            if (requestXFob.orig_cond != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_orig_cond", requestXFob.orig_cond));
//        //            if (requestXFob.ob_pct != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_ob_pct", requestXFob.ob_pct));
//        //            if (requestXFob.yr_blt != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_yr_blt", requestXFob.yr_blt));
//        //            if (requestXFob.yr_eff != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_yr_eff", requestXFob.yr_eff));
//        //            if (requestXFob.yr_roll != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_yr_roll", requestXFob.yr_roll));
//        //            if (requestXFob.pct_cond != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_pct_cond", requestXFob.pct_cond));
//        //            if (requestXFob.key_prc != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_key_prc", requestXFob.key_prc));
//        //            if (requestXFob.adj_key_prc != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_adj_key_prc", requestXFob.adj_key_prc));
//        //            if (requestXFob.cap_pct_hx != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_cap_pct_hx", requestXFob.cap_pct_hx));
//        //            if (requestXFob.grade != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_grade", requestXFob.grade));
//        //            if (requestXFob.uts != null)
//        //                cmd.Parameters.Add(new OracleParameter("p_uts", requestXFob.uts));

//        //            int spresults = cmd.ExecuteNonQuery();

//        //        }
//        //    }
//        //}

//        public static void sp_ilaPermitV3(ilaPermitV3 requestPermit)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaPermitV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestPermit.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestPermit.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestPermit.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestPermit.strap));
//                    //if (requestPermit.ID > 0)
//                    cmd.Parameters.Add(new OracleParameter("p_ID", (object)requestPermit.ID ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_status", (object)requestPermit.status ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_yr", (object)requestPermit.yr ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_issue_dt", (object)requestPermit.issue_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_final_dt", (object)requestPermit.final_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_co_dt", (object)requestPermit.co_dt ?? DBNull.Value));
//                    //if (requestPermit.permit_type != null && requestPermit.permit_type.Length == 2)
//                    //{
//                    //    cmd.Parameters.Add(new OracleParameter("p_permit_type", requestPermit.permit_type.Substring(0, 1)));
//                    //    cmd.Parameters.Add(new OracleParameter("p_property_tp", requestPermit.permit_type.Substring(1, 1)));
//                    //}
//                    //else
//                    //{
//                    //    cmd.Parameters.Add(new OracleParameter("p_permit_type", (object)requestPermit.permit_type ?? DBNull.Value));
//                    //    cmd.Parameters.Add(new OracleParameter("p_property_tp", (object)requestPermit.property_tp ?? DBNull.Value));
//                    //}
//                    cmd.Parameters.Add(new OracleParameter("p_permit_type", (object)requestPermit.permit_type ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_property_tp", (object)requestPermit.property_tp ?? DBNull.Value));

//                    cmd.Parameters.Add(new OracleParameter("p_permit_num", (object)requestPermit.permit_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_project_id", (object)requestPermit.project_id ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_dscr", (object)requestPermit.dscr ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_Permitln_Type", (object)requestPermit.Permitln_Type ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();
//                }
//            }
//        }

//        public static void sp_ilaPermitNoteV3(ilaPermitNoteV3 requestPermitNote)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaPermitNoteV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestPermitNote.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestPermitNote.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestPermitNote.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestPermitNote.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_permit_id", (object)requestPermitNote.permit_id ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln", (object)requestPermitNote.ln ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_fld", (object)requestPermitNote.fld ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_dscr", (object)requestPermitNote.dscr ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        public static void sp_ilaLndV3(ilaLandV3 requestLand)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaLndV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestLand.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestLand.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestLand.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestLand.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_lnd_id", (object)requestLand.lnd_id ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_LandType", (object)requestLand.LandType ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tp", (object)requestLand.tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_num", (object)requestLand.num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_use_cd", (object)requestLand.use_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_zone", (object)requestLand.zone ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_frnt", (object)requestLand.frnt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_dpth", (object)requestLand.dpth ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_acreage", (object)requestLand.acreage ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cond", (object)requestLand.cond ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_unit_prc", (object)requestLand.unit_prc ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_uts", (object)requestLand.uts ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tot_adj", (object)requestLand.tot_adj ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_lnd_note", (object)requestLand.lnd_note ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cap_pct_hx", (object)requestLand.cap_pct_hx ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cap_yr_hx", (object)requestLand.cap_yr_hx ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        public static void sp_ilaSiteV3(ilaSite requestSite)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaSiteV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestSite.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestSite.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestSite.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestSite.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestSite.ln_num ?? DBNull.Value));

//                    cmd.Parameters.Add(new OracleParameter("p_str", (object)requestSite.str ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_str_pfx", (object)requestSite.str_pfx ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_str_num", (object)requestSite.str_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_str_sfx", (object)requestSite.str_sfx ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_str_unit", (object)requestSite.str_unit ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_zip", (object)requestSite.zip ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_city", (object)requestSite.city ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        public static void sp_ilaParcelV3(ilaParcel requestParcel)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaParcelV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestParcel.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestParcel.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestParcel.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestParcel.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_dor_cd", requestParcel.dor_cd));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        public static void sp_ilaDetailV3(ilaDetail requestDetail)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaDetailV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestDetail.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestDetail.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestDetail.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestDetail.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_aka", requestDetail.aka));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        public static int? sp_ilaGetTaxYearInfo()
//        {
//            int? TaxYear = null; 

//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaGetTaxYearInfo";

//                    OracleParameter pvNewNum = new OracleParameter();
//                    pvNewNum.ParameterName = "p_taxyear";
//                    pvNewNum.DbType = DbType.Int32;
//                    pvNewNum.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewNum);

//                    cmd.ExecuteNonQuery();

//                    TaxYear = (int?)cmd.Parameters["p_taxyear"].Value;
//                }
//            }
//            return TaxYear;
//        }


//        public static PathInfoV3 sp_ilaGetPathInfoV3(string propertyID)
//        {
//            PathInfoV3 obj = new PathInfoV3();
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaGetPathInfoV2";

//                    cmd.Parameters.Add(new OracleParameter("p_folio", propertyID));

//                    OracleParameter newPathInfo = new OracleParameter();
//                    newPathInfo.ParameterName = "p_PathInfo";
//                    newPathInfo.OracleDbType = OracleDbType.Varchar2;
//                    newPathInfo.Size = 255;
//                    newPathInfo.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(newPathInfo);

//                    OracleParameter newRootPath = new OracleParameter();
//                    newRootPath.ParameterName = "p_RootPath";
//                    newRootPath.OracleDbType = OracleDbType.Varchar2;
//                    newRootPath.Size = 255;
//                    newRootPath.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(newRootPath);

//                    OracleParameter newStrap = new OracleParameter();
//                    newStrap.ParameterName = "p_Strap";
//                    newStrap.OracleDbType = OracleDbType.Varchar2;
//                    newStrap.Size = 25;
//                    newStrap.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(newStrap);

//                    cmd.ExecuteNonQuery();

//                    obj.pathInfo = cmd.Parameters["p_PathInfo"].Value.ToString();
//                    obj.rootPath = cmd.Parameters["p_RootPath"].Value.ToString();
//                    obj.strap = cmd.Parameters["p_Strap"].Value.ToString();

//                }
//            }

//            return obj;
//        }

//        public static void sp_ilaAttachmentV3(UploadMediaV3 mediaItem, string propertyID, int? buildingNum, string fileName, string fileFullpath, int fileSize)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaAttachmentV2";

//                    ilaMediaAttachmentV3 Att = new ilaMediaAttachmentV3();
//                    Att.mode = "MAINTENANCE"; // requested by HBO, all the attachments are always "MAINTENANCE"
//                    Att.action = "I";
//                    Att.user_ID = mediaItem.ModifiedBy;
//                    Att.strap = propertyID;
//                    Att.ln_num = null;
//                    Att.bld_num = buildingNum;
//                    Att.tp = null;
//                    Att.full_path = fileFullpath;
//                    Att.file_size = fileSize;
//                    Att.file_name = fileName;
//                    Att.note = mediaItem.DescNote;
//                    Att.taken_dt = mediaItem.ModifiedDate;
//                    Att.priority = mediaItem.DescNote.ToLower().Contains("primary") == true ? 1 : (int?)null;
//                    Att.add_by = mediaItem.ModifiedBy;
//                    Att.add_dt = mediaItem.ModifiedDate;


//                    cmd.Parameters.Add(new OracleParameter("p_Mode", Att.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", Att.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", Att.user_ID));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", Att.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)Att.ln_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)Att.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tp", (object)Att.tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_Full_Path", (object)Att.full_path ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_file_size", (object)Att.file_size ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_file_name", (object)Att.file_name ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_note", (object)Att.note ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_taken_dt", (object)Att.taken_dt ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_priority", (object)Att.priority ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_add_by", (object)Att.add_by  ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_add_Dt", (object)Att.add_dt ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }
//        }

//        //public static void sp_ilaAttachmentV3(UploadMediaV3 mediaItem, string propertyID, int? buildingNum, string fileName, string fileFullpath, int fileSize)
//        //{
//        //    using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//        //    {
//        //        using (OracleCommand cmd = new OracleCommand())
//        //        {
//        //            if (con.State != ConnectionState.Open)
//        //            {
//        //                con.Open();
//        //            }
//        //            cmd.Connection = con;
//        //            cmd.CommandTimeout = 300;
//        //            cmd.CommandType = CommandType.StoredProcedure;
//        //            //cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaAttachmentV2";
//        //            cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaAttachmentTESTPROC";


//        //            cmd.Parameters.Add(new OracleParameter("p_Mode", "MAINTENANCE")); // requested by HBO, all the attachments are always "MAINTENANCE"
//        //            cmd.Parameters.Add(new OracleParameter("p_action", "I"));
//        //            cmd.Parameters.Add(new OracleParameter("p_user_ID", mediaItem.ModifiedBy));
//        //            cmd.Parameters.Add(new OracleParameter("p_strap", propertyID));
//        //            cmd.Parameters.Add(new OracleParameter("p_ln_num", DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)buildingNum ?? DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_tp", DBNull.Value));

//        //            cmd.Parameters.Add(new OracleParameter("p_file_name", (object)fileName ?? DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_Full_Path", (object)fileFullpath ?? DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_file_size", (object)fileSize ?? DBNull.Value));
//        //            //if (mediaItem.DescNote != null)
//        //            cmd.Parameters.Add(new OracleParameter("p_note", (object)mediaItem.DescNote ?? DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_taken_dt", (object)mediaItem.ModifiedDate ?? DBNull.Value));
//        //            //if (mediaItem.DescNote != null)
//        //            //cmd.Parameters.Add(new OracleParameter("p_priority", mediaItem.DescNote.ToLower().Contains("primary") == true ? 1 : (int?)null));
//        //            int? p_priority = mediaItem.DescNote.ToLower().Contains("primary") == true ? 1 : (int?)0;
//        //            cmd.Parameters.Add(new OracleParameter("p_priority", (object)p_priority ?? DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_add_by", (object)mediaItem.ModifiedBy ?? DBNull.Value));
//        //            cmd.Parameters.Add(new OracleParameter("p_add_Dt", (object)mediaItem.ModifiedDate ?? DBNull.Value));

//        //            int spresults = cmd.ExecuteNonQuery();

//        //        }
//        //    }
//        //}

//        public static void sp_ilaBldV3(ilaBuildingV3 requestBuilding)
//        {
//            // Update the CAMA Data status
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaBldV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestBuilding.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestBuilding.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestBuilding.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestBuilding.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_num", (object)requestBuilding.num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_act", (object)requestBuilding.act ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_eff", (object)requestBuilding.eff ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_impr_tp", (object)requestBuilding.impr_tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_impr_mdl_cd", (object)requestBuilding.impr_mdl_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_class", (object)requestBuilding.bld_class ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_qa_cd", (object)requestBuilding.qa_cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_note", (object)requestBuilding.note ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_trav", (object)requestBuilding.trav ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cap_pct_hx", (object)requestBuilding.cap_pct_hx ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cap_yr_hx", (object)requestBuilding.cap_yr_hx ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_apex_year", (object)requestBuilding.apex_year ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_apx_flg", (object)requestBuilding.apx_flg ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_surpressNextEditId", true));

//                    //changed to get building number when inserting
//                    //int spresults = cmd.ExecuteNonQuery();

//                    OracleParameter pvNewNum = new OracleParameter();
//                    pvNewNum.ParameterName = "p_ret_num";
//                    pvNewNum.DbType = DbType.Int32;
//                    pvNewNum.Direction = ParameterDirection.Output;
//                    cmd.Parameters.Add(pvNewNum);

//                    cmd.ExecuteNonQuery();

//                    requestBuilding.ret_num = (int?)cmd.Parameters["p_ret_num"].Value;
//                }
//            }

//        }

//        public static void sp_ilaBld_cd_seV3(ilaBuildingCDSEV3 requestBuildingCDSE)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaBld_cd_seV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestBuildingCDSE.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestBuildingCDSE.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestBuildingCDSE.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestBuildingCDSE.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)requestBuildingCDSE.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_id_num", (object)requestBuildingCDSE.id_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tp", (object)requestBuildingCDSE.tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cd", (object)requestBuildingCDSE.cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_pct", (object)requestBuildingCDSE.pct ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestBuildingCDSE.ln_num ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }

//        }

//        public static void sp_ilaBld_ut_seV3(ilaBuildingUTSEV3 requestBuildingUTSE)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaBld_ut_seV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestBuildingUTSE.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestBuildingUTSE.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestBuildingUTSE.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestBuildingUTSE.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)requestBuildingUTSE.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_id_num", (object)requestBuildingUTSE.id_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tp", (object)requestBuildingUTSE.tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_cd", (object)requestBuildingUTSE.cd ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_uts", (object)requestBuildingUTSE.uts ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestBuildingUTSE.ln_num ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }

//        }

//        public static void sp_ilaBld_idxV3(ilaBuildingIdxV3 requestBuildingIdx)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaBld_idxV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestBuildingIdx.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestBuildingIdx.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestBuildingIdx.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestBuildingIdx.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)requestBuildingIdx.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestBuildingIdx.ln_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tp", (object)requestBuildingIdx.tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_adj", (object)requestBuildingIdx.adj ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }

//        }

//        public static void sp_ilabld_dpr_adjV3(ilaBuildingDprAdjV3 requestBuildingDprAdj)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilabld_dpr_adjV2";

//                    cmd.Parameters.Add(new OracleParameter("p_Mode", requestBuildingDprAdj.mode));
//                    cmd.Parameters.Add(new OracleParameter("p_action", requestBuildingDprAdj.action));
//                    cmd.Parameters.Add(new OracleParameter("p_user_ID", requestBuildingDprAdj.userName));
//                    cmd.Parameters.Add(new OracleParameter("p_strap", requestBuildingDprAdj.strap));
//                    cmd.Parameters.Add(new OracleParameter("p_bld_num", (object)requestBuildingDprAdj.bld_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_ln_num", (object)requestBuildingDprAdj.ln_num ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_tp", (object)requestBuildingDprAdj.tp ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_adj", (object)requestBuildingDprAdj.adj ?? DBNull.Value));
//                    cmd.Parameters.Add(new OracleParameter("p_note", (object)requestBuildingDprAdj.note ?? DBNull.Value));

//                    int spresults = cmd.ExecuteNonQuery();

//                }
//            }

//        }

//        public static void ilaPostRecalcTasks(string capMode)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}ilaPostRecalcTasks";

//                    cmd.Parameters.Add(new OracleParameter("p_mode", capMode));
//                    cmd.ExecuteNonQuery();
//                }
//            }

//        }
//        public static void sp_ilaxFobAdjustLineNumberV3(string propertyID)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaxFobAdjustLineNumberV2";

//                    cmd.Parameters.Add(new OracleParameter("p_strap", propertyID));
//                    cmd.ExecuteNonQuery();
//                }
//            }
//        }

//        public static void sp_ilaBld_cd_se_AdjustLineNumberV3(string propertyID)
//        {
//            using (OracleConnection con = new OracleConnection(WebApiApplication.connString_Ora()))
//            {
//                using (OracleCommand cmd = new OracleCommand())
//                {
//                    if (con.State != ConnectionState.Open)
//                    {
//                        con.Open();
//                    }
//                    cmd.Connection = con;
//                    cmd.CommandTimeout = 300;
//                    cmd.CommandType = CommandType.StoredProcedure;
//                    cmd.CommandText = $@"{WebApiApplication.OracleSchemaNameILA()}sp_ilaBld_cd_se_AdjustLineNumberV2";

//                    cmd.Parameters.Add(new OracleParameter("p_strap", propertyID));
//                    cmd.ExecuteNonQuery();
//                }
//            }
//        }


//    }
//}