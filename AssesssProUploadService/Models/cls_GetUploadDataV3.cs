using AssessProUploadService.Controllers;
using ExtensionMethods;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.Collections.ObjectModel;
using System.Configuration;
using System.Data;
using System.Data.Entity.Core.Mapping;
using System.Data.Entity.Core.Metadata.Edm;
using System.Data.SqlClient;
using System.Drawing;
//using System.CodeDom;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.Configuration;
using System.Web.Http.Results;

namespace AssessProUploadService.Models
{
    public static class GetUploadDataV3
    {

        //public static void ConvertPropertyDataToUploadV3(string requestBody, ilaUploadV3 rtnRequestUploadV3)
        public static List<string> ConvertPropertyDataToUploadV3(string requestBody, ilaUploadV3 rtnRequestUploadV3)
        {
            //Dictionary<string, string> rtnMessages = new Dictionary<string, string>();
            List<string> rtnMessages = new List<string>();

            MA_Property_Data_GetR_V2 Property = null;
            try
            {
                Property = JsonConvert.DeserializeObject<MA_Property_Data_GetR_V2>(requestBody, new JsonSerializerSettings
                {
                    MissingMemberHandling = MissingMemberHandling.Ignore
                });

                if (Property == null)
                {
                    throw new Exception("Invalid request property data.");
                }
            }
            catch (Exception ex)
            {
                throw new Exception(ex.InnerException != null ? ex.InnerException.Message : ex.Message);
            }

            //convert to Upload format
            if (Property != null && Property.ParcelHeader != null && !string.IsNullOrEmpty(Property.ParcelHeader.PropertyID.GetTrimValueOrEmpty()))
            {
                rtnRequestUploadV3.insertedID = null;
                rtnRequestUploadV3.statusID = 0;
                rtnRequestUploadV3.hashCode = "";
                rtnRequestUploadV3.propertyID = Property.ParcelHeader.PropertyID.GetTrimValueOrEmpty();
                rtnRequestUploadV3.userName = Property.ParcelHeader.UpdatedBy.GetTrimValueOrEmpty();
                rtnRequestUploadV3.ModifiedDate = (Property.ParcelHeader.UpdatedDate.HasValue ? Property.ParcelHeader.UpdatedDate.Value : DateTime.Now);
            }

            // Add data items
            List<UploadDatumV3> dataItemsV3 = new List<UploadDatumV3>();

            // Add media items
            List<UploadMediaV3> mediaItemsV3 = new List<UploadMediaV3>();

            if (Property != null)
            {
                if (Property.List_Groups != null && Property.List_Groups.Count > 0)
                {
                    Get_Data_For_Each_Group(rtnMessages, rtnRequestUploadV3, dataItemsV3, null, Property.List_Groups);
                }
                if (Property.List_Images != null && Property.List_Images.Count > 0)
                {
                    Get_Data_For_Parcel_Image(rtnMessages, rtnRequestUploadV3, mediaItemsV3, Property.List_Images);
                }

                if (Property.List_Buildings != null && Property.List_Buildings.Count > 0)
                {
                    foreach (MA_Property_Building_V2 Bld_Orig in Property.List_Buildings)
                    {
                        //if (string.IsNullOrEmpty(Bld_Orig.SParentHashKeyRow.GetTrimValueOrEmpty()))
                        //{
                        //    throw new Exception("parentHashKeyRow is missing from Buildings Data.");
                        //}

                        //to fix first row is inserted and after updated 
                        Action_Previous_V2 a_old = (Bld_Orig.List_Action_Previous != null ?
                                                        (from ao in Bld_Orig.List_Action_Previous
                                                             //where v != null && v.Version.GetValueOrDefault() == 0
                                                         where ao != null && ao.Action.GetTrimValueOrEmpty() != "" && ao.Action.GetTrimValueOrEmpty() != "0"
                                                         select ao
                                                        ).OrderBy(x => x.Version.GetValueOrDefault()).FirstOrDefault()
                                                    : null);

                        if (a_old != null && a_old.Action.GetTrimValueOrEmpty() == "1" && Bld_Orig.Action.GetTrimValueOrEmpty() == "2")
                        {
                            Bld_Orig.Action = "1";
                        }

                        if (Bld_Orig != null && Bld_Orig.List_Groups != null && Bld_Orig.List_Groups.Count > 0 && (Bld_Orig.Action.GetTrimValueOrEmpty() == "1" || Bld_Orig.Action.GetTrimValueOrEmpty() == "2" || Bld_Orig.Action.GetTrimValueOrEmpty() == "3"))
                        {
                            Get_Data_For_Each_Group(rtnMessages, rtnRequestUploadV3, dataItemsV3, Bld_Orig, Bld_Orig.List_Groups);
                        }

                        //if (Bld_Orig != null && Bld_Orig.List_Sketches != null && (Bld_Orig.Action.GetTrimValueOrEmpty() == "1" || Bld_Orig.Action.GetTrimValueOrEmpty() == "2" || Bld_Orig.Action.GetTrimValueOrEmpty() == "3"))
                        if (Bld_Orig != null && Bld_Orig.List_Sketches != null && Bld_Orig.List_Sketches.Count > 0)
                        {
                            Get_Data_For_Building_Sketch(rtnMessages, rtnRequestUploadV3, mediaItemsV3, Bld_Orig, Bld_Orig.List_Sketches);
                        }

                        if (Bld_Orig != null && Bld_Orig.List_Images != null && Bld_Orig.List_Images.Count > 0)
                        {
                            Get_Data_For_Building_Image(rtnMessages, rtnRequestUploadV3, mediaItemsV3, Bld_Orig, Bld_Orig.List_Images);
                        }

                    }
                }

            }

            rtnRequestUploadV3.dataV3 = dataItemsV3;
            rtnRequestUploadV3.mediaV3 = mediaItemsV3;
            // Compute hash
            rtnRequestUploadV3.hashCode = rtnRequestUploadV3.Get8CharacterMD5Hash();
            return rtnMessages;
        }

        //public static void Get_Data_For_Each_Group(ilaUploadV3 rtnRequestUploadV3, List<UploadDatumV3> dataItemsV3, MA_Property_Building_V2 Bld_Orig, IList<MA_Property_Group_V2> orig_List_Groups)
        public static void Get_Data_For_Each_Group(List<string> rtnMessages, ilaUploadV3 rtnRequestUploadV3, List<UploadDatumV3> dataItemsV3, MA_Property_Building_V2 Bld_Orig, IList<MA_Property_Group_V2> orig_List_Groups)
        {
            foreach (MA_Property_Group_V2 origGroup in orig_List_Groups)
            {
                if (origGroup != null && origGroup.List_Rows != null && origGroup.List_Rows.Count > 0)
                {
                    foreach (MA_Property_Row_V2 origRow in origGroup.List_Rows)
                    {
                        if (origRow != null && origRow.List_Row_Values != null && origRow.List_Row_Values.Count > 0)
                        {
                            //to fix first row is inserted and after updated 
                            Action_Previous_V2 a_old = (origRow.List_Action_Previous != null ?
                                                            (from ao in origRow.List_Action_Previous
                                                             //where v != null && v.Version.GetValueOrDefault() == 0
                                                             where ao != null && ao.Action.GetTrimValueOrEmpty() != "" && ao.Action.GetTrimValueOrEmpty() != "0"
                                                             select ao
                                                            ).OrderBy(x => x.Version.GetValueOrDefault()).FirstOrDefault()
                                                        : null);

                            if (a_old != null && a_old.Action.GetTrimValueOrEmpty() == "1" && origRow.Action.GetTrimValueOrEmpty() == "2")
                            {
                                origRow.Action = "1";
                            }

                            foreach (MA_Property_Row_Value_V2 origRowValue in origRow.List_Row_Values)
                            {
                                //if row is insert then all the columns will be insert
                                if (origRowValue != null && origRow.Action.GetTrimValueOrEmpty() == "1")
                                {
                                    origRowValue.Action = "1";
                                }

                                if (origRowValue != null && (origRowValue.Action.GetTrimValueOrEmpty() == "1" || origRowValue.Action.GetTrimValueOrEmpty() == "2" || origRowValue.Action.GetTrimValueOrEmpty() == "3"))
                                {
                                    //manuall add for special case where column is a combition of 2 columns 
                                    //if (origRowValue.SourceTableName.ToLower() == "bld_cd_se".ToLower() && origRowValue.Label.ToLower() == "TP_CD".ToLower())
                                    //{
                                    //    if (!string.IsNullOrEmpty(origRowValue.dataValue.GetTrimValueOrEmpty()) && origRowValue.dataValue.Contains("~"))
                                    //    {
                                    //        List<string> splitVals = origRowValue.dataValue.Split('~').ToList();

                                    //        //newDataItemV3.DataValue_old = v_old != null ? v_old.dataValue_OLD : null;

                                    //        if (splitVals != null && splitVals.Count > 1)
                                    //        {
                                    //            MA_Property_Row_Value_Previous_V2 v_old = (origRowValue.List_Row_Values_Previous != null ?
                                    //                                                        (from v in origRowValue.List_Row_Values_Previous
                                    //                                                         where v != null && v.Version.GetValueOrDefault() == 0
                                    //                                                         select v
                                    //                                                        ).OrderBy(x => x.Version.GetValueOrDefault()).FirstOrDefault()
                                    //                                                       : null);
                                    //            List<string> splitOldVals = null;
                                    //            if (v_old != null && !string.IsNullOrEmpty(v_old.dataValue_OLD))
                                    //                splitOldVals = v_old.dataValue_OLD.Split('~').ToList();

                                    //            //TP
                                    //            UploadDatumV3 newDataItemV3 = new UploadDatumV3();

                                    //            newDataItemV3.insertedID = null;
                                    //            newDataItemV3.statusID = 0;
                                    //            newDataItemV3.hashCode = "";
                                    //            newDataItemV3.TargetTable = origRowValue.SourceTableName;

                                    //            newDataItemV3.TargetColumn = "TP";
                                    //            newDataItemV3.TargetColumnType = "VARCHAR(4)";
                                    //            newDataItemV3.DataValue = splitVals != null && splitVals.Count > 0 ? splitVals[0] : null;

                                    //            //MA_Property_Row_Value_Previous_V2 v_old = (origRowValue.List_Row_Values_Previous != null ?
                                    //            //                                            (from v in origRowValue.List_Row_Values_Previous
                                    //            //                                             where v != null && v.Version.GetValueOrDefault() == 0
                                    //            //                                             select v
                                    //            //                                            ).OrderBy(x => x.Version.GetValueOrDefault()).FirstOrDefault()
                                    //            //                                           : null);

                                    //            //newDataItemV3.DataValue_old = v_old != null ? v_old.dataValue_OLD : null;
                                    //            newDataItemV3.DataValue_old = splitOldVals != null && splitOldVals.Count > 0 ? splitOldVals[0] : null;

                                    //            newDataItemV3.List_Primary_Column_Values = origRowValue.List_Primary_Column_Values;
                                    //            //if building data and Primary Columns are missing then update from parent i.e. from building.
                                    //            if (Bld_Orig != null && !string.IsNullOrEmpty(Bld_Orig.SourceTableName.GetTrimValueOrEmpty()) && Bld_Orig.SourceTableName.GetTrimValueOrEmpty().ToLower() == origRowValue.SourceTableName.GetTrimValueOrEmpty().ToLower() && (newDataItemV3.List_Primary_Column_Values == null || newDataItemV3.List_Primary_Column_Values.Count <= 0))
                                    //            {
                                    //                newDataItemV3.List_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                                    //            }
                                    //            newDataItemV3.RowPKFilter = ConvertToStringRowPkFilter(newDataItemV3.List_Primary_Column_Values);

                                    //            //for IsBuilding=True tables/groups add building primary keys for using later when insert row
                                    //            if (Bld_Orig != null)
                                    //            {
                                    //                newDataItemV3.List_Building_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                                    //            }
                                    //            newDataItemV3.BuildingRowPKFilter = ConvertToStringRowPkFilter(newDataItemV3.List_Building_Primary_Column_Values);

                                    //            //added if row is inserted and after the column is updated row action changes from insert to update to fix that Itemaction will change to old action and all columns are "I" row will be also "I" in the code 
                                    //            if (origRowValue.List_Primary_Column_Values == null || origRowValue.List_Primary_Column_Values.Count <= 0)
                                    //            {
                                    //                // if the column was "I" inserted when added new row, before made change to update
                                    //                if (v_old != null && v_old.Action.GetTrimValueOrEmpty() == "1")
                                    //                {
                                    //                    origRowValue.Action = "1";
                                    //                }
                                    //            }

                                    //            if (Bld_Orig != null)
                                    //            {
                                    //                newDataItemV3.Building_UID = (int?)Bld_Orig.ID;
                                    //                newDataItemV3.SParentHashKeyRow = Bld_Orig.SParentHashKeyRow;
                                    //            }
                                    //            //newDataItemV3.DataValue_old = dataItem.DataValue_old;
                                    //            newDataItemV3.TargetFilter = null;
                                    //            newDataItemV3.RowOperation = GetDataOperation(origRow.Action);
                                    //            newDataItemV3.ItemOperation = GetDataOperation(origRowValue.Action);
                                    //            newDataItemV3.UpdateType = !string.IsNullOrEmpty(origRowValue.UpdateType.GetTrimValueOrEmpty()) ? origRowValue.UpdateType.GetTrimValueOrEmpty() : origGroup.UpdateType.GetTrimValueOrEmpty();
                                    //            newDataItemV3.ModifiedBy = rtnRequestUploadV3.userName;
                                    //            newDataItemV3.ModifiedDate = origRowValue.UpdatedDate.HasValue ? origRowValue.UpdatedDate.Value : rtnRequestUploadV3.ModifiedDate;


                                    //            //added to fix when multiple new rows are inserted, each row to be treated like separete, empty RowPKFilter eleminates considering as duplicate row
                                    //            if (string.IsNullOrEmpty(newDataItemV3.RowPKFilter) && origRowValue != null && origRowValue.Action.GetTrimValueOrEmpty() == "1")
                                    //            {
                                    //                //if bld Building_UID is row id as duplicate buildings are added for sketch items
                                    //                if(newDataItemV3.TargetTable.ToLower() == "bld".ToLower())
                                    //                {
                                    //                    newDataItemV3.RowPKFilter = $@"NEW_ROW_ID={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                    //                } 
                                    //                else
                                    //                {
                                    //                    newDataItemV3.RowPKFilter = $@"NEW_ROW_ID={origRow.Row_Seq.GetValueOrDefault()} AND BNUM={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                    //                }
                                    //            }

                                    //            newDataItemV3.hashCode = newDataItemV3.Get8CharacterMD5Hash();

                                    //            dataItemsV3.Add(newDataItemV3);


                                    //            //CD
                                    //            newDataItemV3 = new UploadDatumV3();

                                    //            newDataItemV3.insertedID = null;
                                    //            newDataItemV3.statusID = 0;
                                    //            newDataItemV3.hashCode = "";
                                    //            newDataItemV3.TargetTable = origRowValue.SourceTableName;

                                    //            newDataItemV3.TargetColumn = "CD";
                                    //            newDataItemV3.TargetColumnType = "NUMBER(10)";
                                    //            newDataItemV3.DataValue = splitVals != null && splitVals.Count > 1 ? splitVals[1] : null;

                                    //            //MA_Property_Row_Value_Previous_V2 v_old = (origRowValue.List_Row_Values_Previous != null ?
                                    //            //                                            (from v in origRowValue.List_Row_Values_Previous
                                    //            //                                             where v != null && v.Version.GetValueOrDefault() == 0
                                    //            //                                             select v
                                    //            //                                            ).OrderBy(x => x.Version.GetValueOrDefault()).FirstOrDefault()
                                    //            //                                           : null);

                                    //            //newDataItemV3.DataValue_old = v_old != null ? v_old.dataValue_OLD : null;
                                    //            newDataItemV3.DataValue_old = splitOldVals != null && splitOldVals.Count > 1 ? splitOldVals[1] : null;

                                    //            newDataItemV3.List_Primary_Column_Values = origRowValue.List_Primary_Column_Values;
                                    //            //if building data and Primary Columns are missing then update from parent i.e. from building.
                                    //            if (Bld_Orig != null && !string.IsNullOrEmpty(Bld_Orig.SourceTableName.GetTrimValueOrEmpty()) && Bld_Orig.SourceTableName.GetTrimValueOrEmpty().ToLower() == origRowValue.SourceTableName.GetTrimValueOrEmpty().ToLower() && (newDataItemV3.List_Primary_Column_Values == null || newDataItemV3.List_Primary_Column_Values.Count <= 0))
                                    //            {
                                    //                newDataItemV3.List_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                                    //            }
                                    //            newDataItemV3.RowPKFilter = ConvertToStringRowPkFilter(newDataItemV3.List_Primary_Column_Values);

                                    //            //for IsBuilding=True tables/groups add building primary keys for using later when insert row
                                    //            if (Bld_Orig != null)
                                    //            {
                                    //                newDataItemV3.List_Building_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                                    //            }
                                    //            newDataItemV3.BuildingRowPKFilter = ConvertToStringRowPkFilter(newDataItemV3.List_Building_Primary_Column_Values);


                                    //            //added if row is inserted and after the column is updated row action changes from insert to update to fix that Iteamaction will change to old action and all columns are "I" row will be also "I" in the code 
                                    //            if (origRowValue.List_Primary_Column_Values == null || origRowValue.List_Primary_Column_Values.Count <= 0)
                                    //            {
                                    //                // if the column was "I" inserted when added new row, before made change to update
                                    //                if (v_old != null && v_old.Action.GetTrimValueOrEmpty() == "1")
                                    //                {
                                    //                    origRowValue.Action = "1";
                                    //                }
                                    //            }

                                    //            if (Bld_Orig != null)
                                    //            {
                                    //                newDataItemV3.Building_UID = (int?)Bld_Orig.ID;
                                    //                newDataItemV3.SParentHashKeyRow = Bld_Orig.SParentHashKeyRow;
                                    //            }
                                    //            //newDataItemV3.DataValue_old = dataItem.DataValue_old;
                                    //            newDataItemV3.TargetFilter = null;
                                    //            newDataItemV3.RowOperation = GetDataOperation(origRow.Action);
                                    //            newDataItemV3.ItemOperation = GetDataOperation(origRowValue.Action);
                                    //            newDataItemV3.UpdateType = !string.IsNullOrEmpty(origRowValue.UpdateType.GetTrimValueOrEmpty()) ? origRowValue.UpdateType.GetTrimValueOrEmpty() : origGroup.UpdateType.GetTrimValueOrEmpty();
                                    //            newDataItemV3.ModifiedBy = rtnRequestUploadV3.userName;
                                    //            newDataItemV3.ModifiedDate = origRowValue.UpdatedDate.HasValue ? origRowValue.UpdatedDate.Value : rtnRequestUploadV3.ModifiedDate;


                                    //            //added to fix when multiple new rows are inserted, each row to be treated like separete, empty RowPKFilter eleminates considering as duplicate row
                                    //            if (string.IsNullOrEmpty(newDataItemV3.RowPKFilter) && origRowValue != null && origRowValue.Action.GetTrimValueOrEmpty() == "1")
                                    //            {
                                    //                //if bld Building_UID is row id as duplicate buildings are added for sketch items
                                    //                if (newDataItemV3.TargetTable.ToLower() == "bld".ToLower())
                                    //                {
                                    //                    newDataItemV3.RowPKFilter = $@"NEW_ROW_ID={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                    //                }
                                    //                else
                                    //                {
                                    //                    newDataItemV3.RowPKFilter = $@"NEW_ROW_ID={origRow.Row_Seq.GetValueOrDefault()} AND BNUM={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                    //                }
                                    //            }

                                    //            newDataItemV3.hashCode = newDataItemV3.Get8CharacterMD5Hash();

                                    //            dataItemsV3.Add(newDataItemV3);

                                    //        }
                                    //    }
                                    //}

                                    if (false)
                                    {
                                    }
                                    else //all other cases
                                    {
                                        UploadDatumV3 newDataItemV3 = new UploadDatumV3();

                                        newDataItemV3.insertedID = null;
                                        newDataItemV3.statusID = 0;
                                        newDataItemV3.hashCode = "";
                                        newDataItemV3.TargetTable = origRowValue.SourceTableName;

                                        newDataItemV3.TargetColumn = origRowValue.Label;
                                        newDataItemV3.TargetColumnType = origRowValue.Schema_SourceColumnType;
                                        newDataItemV3.DataValue = origRowValue.dataValue;

                                        MA_Property_Row_Value_Previous_V2 v_old = (origRowValue.List_Row_Values_Previous != null ?
                                                                                    (from v in origRowValue.List_Row_Values_Previous
                                                                                     where v != null && v.Version.GetValueOrDefault() == 0
                                                                                     select v
                                                                                    ).OrderBy(x => x.Version.GetValueOrDefault()).FirstOrDefault()
                                                                                   : null);

                                        newDataItemV3.DataValue_old = v_old != null ? v_old.dataValue_OLD : null;

                                        //if numeric and the value is empty string replace it with 0
                                        string SourceGenericColumnType = GetGenericTargetDataType(newDataItemV3.TargetColumnType.GetTrimValueOrEmpty());
                                        if (!string.IsNullOrEmpty(SourceGenericColumnType.GetTrimValueOrEmpty()) && SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "numeric".ToLower()) {
                                            newDataItemV3.DataValue = newDataItemV3.DataValue == "" ? "0" : newDataItemV3.DataValue;
                                            newDataItemV3.DataValue_old = newDataItemV3.DataValue_old == "" ? "0" : newDataItemV3.DataValue_old;

                                            //if boolean value convert to bit value for sql server
                                            if (newDataItemV3.DataValue.GetTrimValueOrEmpty().ToLower() == "true" || newDataItemV3.DataValue.GetTrimValueOrEmpty().ToLower() == "false")
                                            {
                                                newDataItemV3.DataValue = ConvertBooeanValueToSqlBitValue(newDataItemV3.DataValue);
                                            }
                                            if (newDataItemV3.DataValue_old.GetTrimValueOrEmpty().ToLower() == "true" || newDataItemV3.DataValue_old.GetTrimValueOrEmpty().ToLower() == "false")
                                            {
                                                newDataItemV3.DataValue_old = ConvertBooeanValueToSqlBitValue(newDataItemV3.DataValue_old);
                                            }

                                        }

                                        newDataItemV3.List_Primary_Column_Values = origRowValue.List_Primary_Column_Values;
                                        //if building data and Primary Columns are missing then update from parent i.e. from building.
                                        if (Bld_Orig != null && !string.IsNullOrEmpty(Bld_Orig.SourceTableName.GetTrimValueOrEmpty()) && Bld_Orig.SourceTableName.GetTrimValueOrEmpty().ToLower() == origRowValue.SourceTableName.GetTrimValueOrEmpty().ToLower() && (newDataItemV3.List_Primary_Column_Values == null || newDataItemV3.List_Primary_Column_Values.Count <= 0))
                                        {
                                            newDataItemV3.List_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                                        }
                                        newDataItemV3.RowPKFilter = ConvertToStringRowPkFilter(newDataItemV3.List_Primary_Column_Values);

                                        //for IsBuilding=True tables/groups add building primary keys for using later when insert row
                                        if (Bld_Orig != null)
                                        {
                                            newDataItemV3.List_Building_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                                        }
                                        newDataItemV3.BuildingRowPKFilter = ConvertToStringRowPkFilter(newDataItemV3.List_Building_Primary_Column_Values);


                                        //added if row is inserted and after the column is updated row action changes from insert to update to fix that Itemaction will change to old action and all columns are "I" row will be also "I" in the code 
                                        if (origRowValue.List_Primary_Column_Values == null || origRowValue.List_Primary_Column_Values.Count <= 0)
                                        {
                                            // if the column was "I" inserted when added new row, before made change to update
                                            if (v_old != null && v_old.Action.GetTrimValueOrEmpty() == "1")
                                            {
                                                origRowValue.Action = "1";
                                            }
                                        }

                                        if (Bld_Orig != null)
                                        {
                                            newDataItemV3.Building_UID = (int?)Bld_Orig.ID;
                                            newDataItemV3.SParentHashKeyRow = Bld_Orig.SParentHashKeyRow;
                                        }
                                        //newDataItemV3.DataValue_old = dataItem.DataValue_old;
                                        newDataItemV3.TargetFilter = null;
                                        newDataItemV3.RowOperation = GetDataOperation(origRow.Action);
                                        newDataItemV3.ItemOperation = GetDataOperation(origRowValue.Action);
                                        newDataItemV3.UpdateType = !string.IsNullOrEmpty(origRowValue.UpdateType.GetTrimValueOrEmpty()) ? origRowValue.UpdateType.GetTrimValueOrEmpty() : origGroup.UpdateType.GetTrimValueOrEmpty();
                                        newDataItemV3.ModifiedBy = rtnRequestUploadV3.userName;
                                        newDataItemV3.ModifiedDate = origRowValue.UpdatedDate.HasValue ? origRowValue.UpdatedDate.Value : rtnRequestUploadV3.ModifiedDate;

                                        //if item operation is insert and primary keys are missing set row operation to Insert i.e. RowPKFilter indicates that operation is Update/Delete or Insert
                                        if (string.IsNullOrEmpty(newDataItemV3.RowPKFilter) && origRowValue != null && origRowValue.Action.GetTrimValueOrEmpty() == "1")
                                        {
                                            origRow.Action = origRow.Action.GetTrimValueOrEmpty() == "2" ? "1" : origRow.Action;
                                            //if Buildings and row operation is "I" insert then change update type to "new" for inserting building once instead of createing new for different update type
                                            if (newDataItemV3.TargetTable.ToLower() == "buildings".ToLower() && origRow.Action.GetTrimValueOrEmpty() == "1")
                                            {
                                                newDataItemV3.UpdateType = "new";
                                            }
                                        }

                                        //if updatetype was new and after it updated to maintenance etc. row will be inetered twice to avoid make updatetype to old type(orig type) for inserted rows
                                        if (origRowValue != null && origRowValue.Action.GetTrimValueOrEmpty() == "1"
                                            && v_old != null && v_old.Action.GetTrimValueOrEmpty() == "1"
                                            && !string.IsNullOrEmpty(v_old.UpdateType.GetTrimValueOrEmpty())
                                            && newDataItemV3.UpdateType.GetTrimValueOrEmpty() != v_old.UpdateType.GetTrimValueOrEmpty())
                                        {
                                            newDataItemV3.UpdateType = v_old.UpdateType;
                                        }

                                        //added to fix when multiple new rows are inserted, each row to be treated like separete, empty RowPKFilter eleminates considering as duplicate row
                                        if (string.IsNullOrEmpty(newDataItemV3.RowPKFilter) && origRowValue != null && origRowValue.Action.GetTrimValueOrEmpty() == "1")
                                        {
                                            //if bld Building_UID is row id as duplicate buildings are added for sketch items
                                            //if (newDataItemV3.TargetTable.ToLower() == "bld".ToLower())
                                            //for Monroe
                                            if (newDataItemV3.TargetTable.ToLower() == "buildings".ToLower())
                                            {
                                                //newDataItemV3.RowPKFilter = $@"NEW_ROW_ID={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                                newDataItemV3.RowPKFilter = $@"CAID={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                            }
                                            else
                                            {
                                                int? BuildingID = null;
                                                object strVal = GetRowPkColumnValue(newDataItemV3.List_Building_Primary_Column_Values, "BuildingID");
                                                if (strVal != null)
                                                    BuildingID = Convert.ToInt32(strVal);

                                                //newDataItemV3.RowPKFilter = $@"NEW_ROW_ID={origRow.Row_Seq.GetValueOrDefault()} AND BNUM={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                                //newDataItemV3.RowPKFilter = $@"CAID={origRow.Row_Seq.GetValueOrDefault()} AND PCAID={newDataItemV3.Building_UID.GetValueOrDefault()}";
                                                newDataItemV3.RowPKFilter = $@"CAID={origRow.Row_Seq.GetValueOrDefault()} AND PCAID={newDataItemV3.Building_UID.GetValueOrDefault()} AND BuildingID={BuildingID.GetValueOrDefault()}";
                                            }
                                        }

                                        //validate 
                                        //if (Bld_Orig != null && Bld_Orig.Action.GetTrimValueOrEmpty() != "1" && (Bld_Orig.List_Primary_Column_Values == null || Bld_Orig.List_Primary_Column_Values.Count <= 0))
                                        //{
                                        //    rtnMessages.Add($@"Primary keys not found for, Building: {Bld_Orig.ID.GetValueOrDefault()}.");
                                        //}
                                        if (origRow != null && origRowValue != null && origRowValue.Action.GetTrimValueOrEmpty() != "1" && (origRowValue.List_Primary_Column_Values == null || origRowValue.List_Primary_Column_Values.Count <= 0))
                                        {
                                            rtnMessages.Add($@"Primary keys not found for, Table: {origRowValue.SourceTableName.GetTrimValueOrEmpty()} Row: {origRow.Row_Seq.GetValueOrDefault()} Column:{origRowValue.Label.GetTrimValueOrEmpty()}.");
                                        }

                                        newDataItemV3.hashCode = newDataItemV3.Get8CharacterMD5Hash();

                                        dataItemsV3.Add(newDataItemV3);
                                    }


                                }
                            }
                        }
                    }
                }
            }
        }

        //public static void Get_Data_For_Building_Sketch(ilaUploadV3 rtnRequestUploadV3, List<UploadMediaV3> mediaItemsV3, MA_Property_Building_V2 Bld_Orig, IList<BuildingSketch_Data> List_Sketches)
        public static void Get_Data_For_Building_Sketch(List<string> rtnMessages, ilaUploadV3 rtnRequestUploadV3, List<UploadMediaV3> mediaItemsV3, MA_Property_Building_V2 Bld_Orig, IList<BuildingSketch_Data> List_Sketches)
        {
            if (List_Sketches != null && List_Sketches.Count > 0 && Bld_Orig != null && !string.IsNullOrEmpty(Bld_Orig.SourceTableName.GetTrimValueOrEmpty()))
            {
                foreach (var mediaItem in List_Sketches)
                {
                    if (mediaItem != null && (mediaItem.action.GetTrimValueOrEmpty() == "1" || mediaItem.action.GetTrimValueOrEmpty() == "2" || mediaItem.action.GetTrimValueOrEmpty() == "3"))
                    {
                        UploadMediaV3 newMediaItemV3 = new UploadMediaV3();

                        newMediaItemV3.insertedID = null;
                        newMediaItemV3.statusID = 0;
                        newMediaItemV3.hashCode = "";
                        //newMediaItemV3.TargetTable = Bld_Orig.SourceTableName;
                        newMediaItemV3.TargetTable = "Sketch";
                        //newMediaItemV3.TargetColumn = "Misc";
                        newMediaItemV3.TargetColumn = "SketchData";
                        //newMediaItemV3.TargetColumnType = "VARCHAR(1000)";
                        newMediaItemV3.TargetColumnType = "varbinary(max)";
                        //newMediaItemV3.DataValue = null;
                        newMediaItemV3.DataValue = mediaItem.sequenceNumber.GetValueOrDefault().ToString();
                        newMediaItemV3.DataValue_old = null;
                        newMediaItemV3.TargetFilter = null;

                        newMediaItemV3.ModifiedBy = rtnRequestUploadV3.userName;
                        newMediaItemV3.ModifiedDate = rtnRequestUploadV3.ModifiedDate;

                        if (Bld_Orig.Action.GetTrimValueOrEmpty() == "1")
                        {
                            newMediaItemV3.RowOperation = "I";
                            newMediaItemV3.ItemOperation = "I";
                            newMediaItemV3.UpdateType = "new";
                        }
                        else if (Bld_Orig.Action.GetTrimValueOrEmpty() == "3")
                        {
                            newMediaItemV3.RowOperation = "D";
                            newMediaItemV3.ItemOperation = "D";
                            newMediaItemV3.UpdateType = "maintenance";
                        }
                        else //Bld_Orig.Action.GetTrimValueOrEmpty() == "2"
                        {
                            newMediaItemV3.RowOperation = "U";
                            newMediaItemV3.ItemOperation = mediaItem.action.GetTrimValueOrEmpty() == "3" ? "D" : "I";
                            newMediaItemV3.UpdateType = "maintenance";
                        }

                        newMediaItemV3.DescType = mediaItem.mediaDescriptorTypeID.GetValueOrDefault().ToString();
                        newMediaItemV3.DescString = mediaItem.areaData.GetTrimValueOrEmpty();
                        newMediaItemV3.DescNote = mediaItem.mediaNotes.GetTrimValueOrEmpty();
                        newMediaItemV3.IsSketch = "1";
                        newMediaItemV3.ImageData = mediaItem.base64String;
                        newMediaItemV3.MediaIdStr = mediaItem.mediaId.GetTrimValueOrEmpty();

                        newMediaItemV3.List_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;

                        newMediaItemV3.RowPKFilter = ConvertToStringRowPkFilter(newMediaItemV3.List_Primary_Column_Values);

                        //for IsBuilding=True tables/groups add building primary keys for using later when insert row
                        if (Bld_Orig != null)
                        {
                            newMediaItemV3.List_Building_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                        }
                        newMediaItemV3.BuildingRowPKFilter = ConvertToStringRowPkFilter(newMediaItemV3.List_Building_Primary_Column_Values);

                        if (Bld_Orig != null)
                        {
                            newMediaItemV3.Building_UID = (int?)Bld_Orig.ID;
                            newMediaItemV3.SParentHashKeyRow = Bld_Orig.SParentHashKeyRow;
                        }

                        //added to fix when multiple new rows are inserted, each row to be treated like separete, empty RowPKFilter eleminates considering as duplicate row
                        if (string.IsNullOrEmpty(newMediaItemV3.RowPKFilter) && newMediaItemV3.ItemOperation.ToUpper() == "I".ToUpper())
                        {
                            //if bld Building_UID is row id as duplicate buildings are added for sketch items
                            //if (newMediaItemV3.TargetTable.ToLower() == "bld".ToLower())
                            //for Monroe
                            //updated for correcly adding sketch and media items for new building
                            if (string.IsNullOrEmpty(newMediaItemV3.BuildingRowPKFilter))
                            {
                                newMediaItemV3.RowOperation = newMediaItemV3.RowOperation == "U" ? "I" : newMediaItemV3.RowOperation;
                                newMediaItemV3.UpdateType = newMediaItemV3.RowOperation == "I" ? "new" : newMediaItemV3.UpdateType;
                            }

                            if (newMediaItemV3.TargetTable.ToLower() == "buildings".ToLower())
                            {
                                //newMediaItemV3.RowPKFilter = $@"NEW_ROW_ID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                                newMediaItemV3.RowPKFilter = $@"CAID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                            }
                            else
                            {
                                int? BuildingID = null;
                                object strVal = GetRowPkColumnValue(newMediaItemV3.List_Building_Primary_Column_Values, "BuildingID");
                                if (strVal != null)
                                    BuildingID = Convert.ToInt32(strVal);

                                //newMediaItemV3.RowPKFilter = $@"NEW_ROW_ID={mediaItem.sequenceNumber.GetValueOrDefault()} AND BNUM={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                                newMediaItemV3.RowPKFilter = $@"CAID={mediaItem.sequenceNumber.GetValueOrDefault()} AND PCAID={newMediaItemV3.Building_UID.GetValueOrDefault()} AND BuildingID={BuildingID.GetValueOrDefault()}";
                                //newMediaItemV3.RowPKFilter = $@"CAID={mediaItem.sequenceNumber.GetValueOrDefault()} AND PCAID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                            }
                        }

                        ////validate 
                        //if (Bld_Orig != null && Bld_Orig.Action.GetTrimValueOrEmpty() != "1" && (Bld_Orig.List_Primary_Column_Values == null || Bld_Orig.List_Primary_Column_Values.Count <= 0))
                        //{
                        //    rtnMessages.Add($@"Primary keys not found for, Building: {Bld_Orig.ID.GetValueOrDefault()}.");
                        //}

                        newMediaItemV3.hashCode = newMediaItemV3.Get8CharacterMD5Hash();

                        //skip emf for now.
                        //if (newMediaItemV3.DescString.GetTrimValueOrEmpty() == "ApexThumbnail" && newMediaItemV3.DescType.GetTrimValueOrEmpty() == "1" && newMediaItemV3.ImageData.IndexOf("emf") > -1)
                        if (newMediaItemV3.DescString.GetTrimValueOrEmpty() == "ApexThumbnail" && newMediaItemV3.DescType.GetTrimValueOrEmpty() == "1" && newMediaItemV3.ImageData.IndexOf("data:image/emf") > -1)
                        {
                            //emf 
                        }
                        else
                        {
                            mediaItemsV3.Add(newMediaItemV3);
                        }

                    }

                }
            }

        }

        //public static void Get_Data_For_Building_Image(ilaUploadV3 rtnRequestUploadV3, List<UploadMediaV3> mediaItemsV3, MA_Property_Building_V2 Bld_Orig, IList<BuildingImage_Data> List_Images)
        public static void Get_Data_For_Building_Image(List<string> rtnMessages, ilaUploadV3 rtnRequestUploadV3, List<UploadMediaV3> mediaItemsV3, MA_Property_Building_V2 Bld_Orig, IList<BuildingImage_Data> List_Images)
        {
            if (List_Images != null && List_Images.Count > 0 && Bld_Orig != null && !string.IsNullOrEmpty(Bld_Orig.SourceTableName.GetTrimValueOrEmpty()))
            {
                foreach (var mediaItem in List_Images)
                {
                    if (mediaItem != null && (mediaItem.action.GetTrimValueOrEmpty() == "1" || mediaItem.action.GetTrimValueOrEmpty() == "2" || mediaItem.action.GetTrimValueOrEmpty() == "3"))
                    {
                        UploadMediaV3 newMediaItemV3 = new UploadMediaV3();

                        newMediaItemV3.insertedID = null;
                        newMediaItemV3.statusID = 0;
                        newMediaItemV3.hashCode = "";
                        //newMediaItemV3.TargetTable = Bld_Orig.SourceTableName;
                        newMediaItemV3.TargetTable = "Image";
                        //newMediaItemV3.TargetColumn = "Misc";
                        newMediaItemV3.TargetColumn = "ImageData";
                        //newMediaItemV3.TargetColumnType = "VARCHAR(1000)";
                        newMediaItemV3.TargetColumnType = "varbinary(max)";
                        //newMediaItemV3.DataValue = null;
                        newMediaItemV3.DataValue = mediaItem.sequenceNumber.GetValueOrDefault().ToString();
                        newMediaItemV3.DataValue_old = null;
                        newMediaItemV3.TargetFilter = null;

                        newMediaItemV3.ModifiedBy = rtnRequestUploadV3.userName;
                        newMediaItemV3.ModifiedDate = rtnRequestUploadV3.ModifiedDate;

                        if (Bld_Orig.Action.GetTrimValueOrEmpty() == "1")
                        {
                            newMediaItemV3.RowOperation = "I";
                            newMediaItemV3.ItemOperation = "I";
                            newMediaItemV3.UpdateType = "new";
                        }
                        else if (Bld_Orig.Action.GetTrimValueOrEmpty() == "3")
                        {
                            newMediaItemV3.RowOperation = "D";
                            newMediaItemV3.ItemOperation = "D";
                            newMediaItemV3.UpdateType = "maintenance";
                        }
                        else //Bld_Orig.Action.GetTrimValueOrEmpty() == "2"
                        {
                            newMediaItemV3.RowOperation = "U";
                            newMediaItemV3.ItemOperation = mediaItem.action.GetTrimValueOrEmpty() == "3" ? "D" : "I";
                            newMediaItemV3.UpdateType = "maintenance";
                        }

                        newMediaItemV3.DescType = mediaItem.mediaDescriptorTypeID.GetValueOrDefault().ToString();
                        //newMediaItemV3.DescString = mediaItem.areaData;
                        newMediaItemV3.DescString = "";
                        newMediaItemV3.DescNote = mediaItem.mediaNotes.GetTrimValueOrEmpty();
                        newMediaItemV3.IsSketch = "0";
                        newMediaItemV3.ImageData = mediaItem.base64String;
                        // For image, resize the image
                        if (newMediaItemV3.IsSketch == "0" && newMediaItemV3.ImageData != null)
                        {
                            newMediaItemV3.ImageData = ResizeImageBase64String(newMediaItemV3.ImageData);
                        }
                        newMediaItemV3.MediaIdStr = mediaItem.mediaId.GetTrimValueOrEmpty();

                        newMediaItemV3.List_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;

                        newMediaItemV3.RowPKFilter = ConvertToStringRowPkFilter(newMediaItemV3.List_Primary_Column_Values);

                        //for IsBuilding=True tables/groups add building primary keys for using later when insert row
                        if (Bld_Orig != null)
                        {
                            newMediaItemV3.List_Building_Primary_Column_Values = Bld_Orig.List_Primary_Column_Values;
                        }
                        newMediaItemV3.BuildingRowPKFilter = ConvertToStringRowPkFilter(newMediaItemV3.List_Building_Primary_Column_Values);

                        if (Bld_Orig != null)
                        {
                            newMediaItemV3.Building_UID = (int?)Bld_Orig.ID;
                            newMediaItemV3.SParentHashKeyRow = Bld_Orig.SParentHashKeyRow;
                        }

                        //added to fix when multiple new rows are inserted, each row to be treated like separete, empty RowPKFilter eleminates considering as duplicate row
                        if (string.IsNullOrEmpty(newMediaItemV3.RowPKFilter) && newMediaItemV3.ItemOperation.ToUpper() == "I".ToUpper())
                        {
                            //if bld Building_UID is row id as duplicate buildings are added for sketch items
                            //if (newMediaItemV3.TargetTable.ToLower() == "bld".ToLower())
                            //for Monroe
                            //updated for correcly adding sketch and media items for new building
                            if (string.IsNullOrEmpty(newMediaItemV3.BuildingRowPKFilter))
                            {
                                newMediaItemV3.RowOperation = newMediaItemV3.RowOperation == "U" ? "I" : newMediaItemV3.RowOperation;
                                newMediaItemV3.UpdateType = newMediaItemV3.RowOperation == "I" ? "new" : newMediaItemV3.UpdateType;
                            }

                            if (newMediaItemV3.TargetTable.ToLower() == "buildings".ToLower())
                            {
                                //newMediaItemV3.RowPKFilter = $@"NEW_ROW_ID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                                newMediaItemV3.RowPKFilter = $@"CAID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                            }
                            else
                            {
                                int? BuildingID = null;
                                object strVal = GetRowPkColumnValue(newMediaItemV3.List_Building_Primary_Column_Values, "BuildingID");
                                if (strVal != null)
                                    BuildingID = Convert.ToInt32(strVal);

                                //newMediaItemV3.RowPKFilter = $@"NEW_ROW_ID={mediaItem.sequenceNumber.GetValueOrDefault()} AND BNUM={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                                newMediaItemV3.RowPKFilter = $@"CAID={mediaItem.sequenceNumber.GetValueOrDefault()} AND PCAID={newMediaItemV3.Building_UID.GetValueOrDefault()} AND BuildingID={BuildingID.GetValueOrDefault()}";
                                //newMediaItemV3.RowPKFilter = $@"CAID={mediaItem.sequenceNumber.GetValueOrDefault()} AND PCAID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                            }
                        }

                        ////validate 
                        //if (Bld_Orig != null && Bld_Orig.Action.GetTrimValueOrEmpty() != "1" && (Bld_Orig.List_Primary_Column_Values == null || Bld_Orig.List_Primary_Column_Values.Count <= 0))
                        //{
                        //    rtnMessages.Add($@"Primary keys not found for, Building: {Bld_Orig.ID.GetValueOrDefault()}.");
                        //}

                        newMediaItemV3.hashCode = newMediaItemV3.Get8CharacterMD5Hash();

                        mediaItemsV3.Add(newMediaItemV3);

                    }

                }
            }

        }

        //public static void Get_Data_For_Parcel_Image(ilaUploadV3 rtnRequestUploadV3, List<UploadMediaV3> mediaItemsV3, IList<Image_Data> List_Images)
        public static void Get_Data_For_Parcel_Image(List<string> rtnMessages, ilaUploadV3 rtnRequestUploadV3, List<UploadMediaV3> mediaItemsV3, IList<Image_Data> List_Images)
        {
            if (List_Images != null && List_Images.Count > 0)
            {
                foreach (var mediaItem in List_Images)
                {
                    if (mediaItem != null && (mediaItem.action.GetTrimValueOrEmpty() == "1" || mediaItem.action.GetTrimValueOrEmpty() == "2" || mediaItem.action.GetTrimValueOrEmpty() == "3"))
                    {
                        UploadMediaV3 newMediaItemV3 = new UploadMediaV3();

                        newMediaItemV3.insertedID = null;
                        newMediaItemV3.statusID = 0;
                        newMediaItemV3.hashCode = "";
                        //newMediaItemV3.TargetTable = "";
                        newMediaItemV3.TargetTable = "Image";
                        //newMediaItemV3.TargetColumn = "Misc";
                        newMediaItemV3.TargetColumn = "ImageData";
                        //newMediaItemV3.TargetColumnType = "VARCHAR(1000)";
                        newMediaItemV3.TargetColumnType = "varbinary(max)";
                        //newMediaItemV3.DataValue = null;
                        newMediaItemV3.DataValue = mediaItem.sequenceNumber.GetValueOrDefault().ToString();
                        newMediaItemV3.DataValue_old = null;
                        newMediaItemV3.TargetFilter = null;

                        newMediaItemV3.ModifiedBy = rtnRequestUploadV3.userName;
                        newMediaItemV3.ModifiedDate = rtnRequestUploadV3.ModifiedDate;

                        if (mediaItem.action.GetTrimValueOrEmpty() == "1")
                        {
                            newMediaItemV3.RowOperation = "U";
                            newMediaItemV3.ItemOperation = "I";
                            newMediaItemV3.UpdateType = "new";
                        }
                        else if (mediaItem.action.GetTrimValueOrEmpty() == "3")
                        {
                            newMediaItemV3.RowOperation = "U";
                            newMediaItemV3.ItemOperation = "D";
                            newMediaItemV3.UpdateType = "maintenance";
                        }
                        else
                        {
                            newMediaItemV3.RowOperation = "U";
                            newMediaItemV3.ItemOperation = "I";
                            newMediaItemV3.UpdateType = "maintenance";
                        }

                        newMediaItemV3.DescType = mediaItem.mediaDescriptorTypeID.GetValueOrDefault().ToString();
                        //newMediaItemV3.DescString = mediaItem.areaData;
                        newMediaItemV3.DescString = "";
                        newMediaItemV3.DescNote = mediaItem.mediaNotes.GetTrimValueOrEmpty();
                        newMediaItemV3.IsSketch = "0";
                        newMediaItemV3.ImageData = mediaItem.base64String;
                        // For image, resize the image
                        if (newMediaItemV3.IsSketch == "0" && newMediaItemV3.ImageData != null)
                        {
                            newMediaItemV3.ImageData = ResizeImageBase64String(newMediaItemV3.ImageData);
                        }
                        newMediaItemV3.MediaIdStr = mediaItem.mediaId.GetTrimValueOrEmpty();

                        newMediaItemV3.List_Primary_Column_Values = null;
                        newMediaItemV3.RowPKFilter = "";

                        newMediaItemV3.List_Building_Primary_Column_Values = null;
                        newMediaItemV3.BuildingRowPKFilter = "";

                        newMediaItemV3.Building_UID = null;
                        newMediaItemV3.SParentHashKeyRow = null;

                        //added to fix when multiple new rows are inserted, each row to be treated like separete, empty RowPKFilter eleminates considering as duplicate row
                        if (string.IsNullOrEmpty(newMediaItemV3.RowPKFilter) && newMediaItemV3.ItemOperation.ToUpper() == "I".ToUpper())
                        {
                            //if bld Building_UID is row id as duplicate buildings are added for sketch items
                            //if (newMediaItemV3.TargetTable.ToLower() == "bld".ToLower())
                            //for Monroe
                            if (newMediaItemV3.TargetTable.ToLower() == "buildings".ToLower())
                            {
                                //newMediaItemV3.RowPKFilter = $@"NEW_ROW_ID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                                newMediaItemV3.RowPKFilter = $@"CAID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                            }
                            else
                            {
                                //newMediaItemV3.RowPKFilter = $@"NEW_ROW_ID={mediaItem.sequenceNumber.GetValueOrDefault()} AND BNUM={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                                newMediaItemV3.RowPKFilter = $@"CAID={mediaItem.sequenceNumber.GetValueOrDefault()} AND PCAID={newMediaItemV3.Building_UID.GetValueOrDefault()}";
                            }
                        }

                        newMediaItemV3.hashCode = newMediaItemV3.Get8CharacterMD5Hash();

                        mediaItemsV3.Add(newMediaItemV3);

                    }

                }
            }

        }

        public static string ConvertToStringRowPkFilter(IList<Primary_Column_Values_V2> List_Primary_Column_Values)
        {
            string RowPkFilter = string.Empty;

            if (List_Primary_Column_Values != null)
            {
                List<string> RowPkCols = new List<string>();

                foreach (Primary_Column_Values_V2 pk in List_Primary_Column_Values)
                {
                    if (!string.IsNullOrEmpty(pk.SourceColumnName.GetTrimValueOrEmpty()))
                    {
                        RowPkCols.Add(pk.SourceColumnName);
                    }
                }
                RowPkCols = RowPkCols.OrderBy(x => x).ToList();

                foreach (var ColumnName in RowPkCols)
                {
                    Primary_Column_Values_V2 pk = (from c in List_Primary_Column_Values
                                                   where c != null && c.SourceColumnName.ToUpper() == ColumnName.ToUpper()
                                                   select c
                                                   ).FirstOrDefault();
                    if (pk != null)
                        RowPkFilter += (RowPkFilter.GetTrimValueOrEmpty().Length > 0 ? " AND " : "") + string.Concat(ColumnName, "=", ConvertToTargetDataType(pk));

                }

            }
            return RowPkFilter;
        }

        public static object GetRowPkColumnValue(IList<Primary_Column_Values_V2> List_Primary_Column_Values, string ColumnName)
        {
            object pkValue = null;

            if (List_Primary_Column_Values != null && !string.IsNullOrEmpty(ColumnName.GetTrimValueOrEmpty()))
            {
                Primary_Column_Values_V2 pk = (from c in List_Primary_Column_Values
                                               where c != null && c.SourceColumnName.ToUpper() == ColumnName.ToUpper()
                                               select c
                                               ).FirstOrDefault();
                if (pk != null)
                    pkValue = ConvertDataValueToTargetType(pk);
            }
            return pkValue;
        }

        public static string ConvertBooeanValueToSqlBitValue(string DataValue)
        {
            if (DataValue.GetTrimValueOrEmpty().ToLower() =="true".ToLower())
            {
                return "1";
            } else if (DataValue.GetTrimValueOrEmpty().ToLower() == "false".ToLower()) {
                return "0";
            }
            return DataValue;
        }

        public static string GetGenericTargetDataType(string SourceColumnType)
        {
            string SourceGenericColumnType = null;

            if (SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("VARCHAR")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("NVARCHAR")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("CHAR")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("NCHAR")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("TEXT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("NTEXT")
               )
            {
                SourceGenericColumnType = "string";
            }
            else if (SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("NUMBER")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("INT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("TINYINT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("SMALLINT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("BIGINT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("BIGINT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("DECIMAL")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("NUMERIC")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("MONEY")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("SMALLMONEY")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("FLOAT")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("REAL")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("BIT")
               )
            {
                SourceGenericColumnType = "numeric";
            }
            else if (SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("DATE")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("DATETIME")
                || SourceColumnType.GetTrimValueOrEmpty().ToUpper().StartsWith("SMALLDATETIME")
               )
            {
                SourceGenericColumnType = "datetime";
            }
            else
            {
                throw new Exception($@"Mapping type {SourceColumnType.GetTrimValueOrEmpty()} not valid.");
            }

            return SourceGenericColumnType;
        }

        public static object ConvertToTargetDataType(Primary_Column_Values_V2 pk)
        {
            object obj_value = null;

            string SourceGenericColumnType = GetGenericTargetDataType(pk.SourceColumnType.GetTrimValueOrEmpty());

            if (!string.IsNullOrEmpty(SourceGenericColumnType.GetTrimValueOrEmpty()))
            {
                if (SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "string".ToLower())
                {
                    obj_value = $@"'{pk.SourceColumnValue}'";
                }
                else if (SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "numeric".ToLower())
                {
                    double tmpV = 0;
                    pk.SourceColumnValue = pk.SourceColumnValue == "" ? "0" : pk.SourceColumnValue;
                    if (double.TryParse(pk.SourceColumnValue, out tmpV))
                    {
                        obj_value = tmpV;
                    }
                    else
                    {
                        throw new Exception($@"Can't convert to {pk.SourceColumnType.GetTrimValueOrEmpty()} type. Invalid Data Value.");
                    }
                }
                else if (SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "datetime".ToLower())
                {
                    DateTime tmpV;
                    if (DateTime.TryParse(pk.SourceColumnValue, out tmpV))
                    {
                        //obj_value = tmpV;
                        obj_value = $@"'{tmpV.ToString("yyyy-MM-dd HH:mm:ss")}'";
                    }
                    else
                    {
                        throw new Exception($@"Can't convert to {pk.SourceColumnType.GetTrimValueOrEmpty()} type. Invalid Data Value.");
                    }
                }
                else
                {
                    obj_value = pk.SourceColumnValue;
                }
            }
            else
            {
                throw new Exception($@"Invalid Data Type {pk.SourceColumnType.GetTrimValueOrEmpty()}.");
            }
            return obj_value;
        }

        public static object ConvertDataValueToTargetType(Primary_Column_Values_V2 pk)
        {
            object obj_value = null;

            string SourceGenericColumnType = GetGenericTargetDataType(pk.SourceColumnType.GetTrimValueOrEmpty());

            if (!string.IsNullOrEmpty(SourceGenericColumnType.GetTrimValueOrEmpty()))
            {
                if (SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "string".ToLower())
                {
                    obj_value = pk.SourceColumnValue;
                }
                else if (SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "numeric".ToLower())
                {
                    double tmpV = 0;
                    pk.SourceColumnValue = pk.SourceColumnValue == "" ? "0" : pk.SourceColumnValue;
                    if (double.TryParse(pk.SourceColumnValue, out tmpV))
                    {
                        obj_value = tmpV;
                    }
                    else
                    {
                        throw new Exception($@"Can't convert to {pk.SourceColumnType.GetTrimValueOrEmpty()} type. Invalid Data Value.");
                    }
                }
                else if (SourceGenericColumnType.GetTrimValueOrEmpty().ToLower() == "datetime".ToLower())
                {
                    DateTime tmpV;
                    if (DateTime.TryParse(pk.SourceColumnValue, out tmpV))
                    {
                        obj_value = $@"{tmpV.ToString("yyyy-MM-dd HH:mm:ss")}";
                    }
                    else
                    {
                        throw new Exception($@"Can't convert to {pk.SourceColumnType.GetTrimValueOrEmpty()} type. Invalid Data Value.");
                    }
                }
                else
                {
                    obj_value = pk.SourceColumnValue;
                }
            }
            else
            {
                throw new Exception($@"Invalid Data Type {pk.SourceColumnType.GetTrimValueOrEmpty()}.");
            }

            return obj_value;
        }

        public static string GetDataOperation(string Action)
        {
            string Operation = string.Empty;
            Action = !string.IsNullOrEmpty(Action.GetTrimValueOrEmpty()) ? Action.GetTrimValueOrEmpty() : "0";

            if (Action == "1")
            {
                Operation = "I";
            }
            else if (Action == "2")
            {
                Operation = "U";
            }
            else if (Action == "3")
            {
                Operation = "D";
            }
            return Operation;
        }

        public static ilaBuildingV3 GetMatchingBuildingSavedData(List<ilaBuildingV3> buildingsSaved, int? Building_UID)
        {
            ilaBuildingV3 bSaved = buildingsSaved != null && buildingsSaved.Count > 0 ?
                     (from b in buildingsSaved
                      where b != null && b.Building_UID.GetValueOrDefault() != 0 && b.Building_UID.GetValueOrDefault() == Building_UID.GetValueOrDefault()
                      select b
                     ).ToList().FirstOrDefault()
                    : null;

            return bSaved;
        }


        public static void GetNewSavedBuildings(List<ilaBuildingV3> buildingsSaved, ilaUploadV3 requestUploadV3)
        {

            if ((requestUploadV3.dataV3 != null && requestUploadV3.dataV3.Count > 0) || (requestUploadV3.mediaV3 != null && requestUploadV3.mediaV3.Count > 0))
            {

                //List<UploadDatumV3> buildingItems = requestUploadV3.dataV3.Where(item => item.TargetTable.ToLower() == "bld".ToLower() && item.RowPKFilter.Contains("NEW_ROW_ID") && item.statusID == 100).ToList();
                //List<UploadMediaV3> buildingSketchItems = requestUploadV3.mediaV3.Where(item => item.TargetTable.ToLower() == "bld".ToLower() && item.RowPKFilter.Contains("NEW_ROW_ID") && item.statusID == 100
                //                                                                && item.TargetColumn.ToLower() == "Misc".ToLower() && item.IsSketch == "1"
                //                                                                && (item.DescType == "1" || item.DescType == "4")  // 1	ApexThumbnail // 4 Apex file
                //                                                                && item.RowOperation != "D" && item.ItemOperation == "I").ToList();
                List<UploadDatumV3> buildingItems = requestUploadV3.dataV3.Where(item => item.TargetTable.ToLower() == "Buildings".ToLower() && item.RowPKFilter.Contains("CAID") && item.statusID == 100).ToList();
                List<UploadMediaV3> buildingSketchItems = requestUploadV3.mediaV3.Where(item => item.TargetTable.ToLower() == "Buildings".ToLower() && item.RowPKFilter.Contains("CAID") && item.statusID == 100
                                                                                && item.TargetColumn.ToLower() == "Misc".ToLower() && item.IsSketch == "1"
                                                                                && (item.DescType == "1" || item.DescType == "4")  // 1	ApexThumbnail // 4 Apex file
                                                                                && item.RowOperation != "D" && item.ItemOperation == "I").ToList();


                // Group XFob items by the "RowPKFilter" and get the distinct PKs
                string[] rowPKs = new string[0];
                if (buildingItems.Count > 0)
                {
                    string[] rowPK1 = buildingItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();
                    rowPKs = rowPKs.Concat(rowPK1).Distinct().ToArray();
                }
                if (buildingSketchItems.Count > 0)
                {
                    string[] rowPK2 = buildingSketchItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();
                    rowPKs = rowPKs.Concat(rowPK2).Distinct().ToArray();
                }

                //string capMode = "new";

                foreach (string pk in rowPKs)
                {
                    List<UploadDatumV3> rowBuildingItems = buildingItems.Where(item => item.RowPKFilter == pk).ToList();
                    List<UploadMediaV3> rowBuildingSketchItems = buildingSketchItems.Where(item => item.RowPKFilter == pk).ToList();

                    foreach (UploadDatumV3 dataItem in rowBuildingItems)
                    {
                        //only requires Building_UID and ret_num columns
                        ilaBuildingV3 requestBuilding = new ilaBuildingV3();
                        requestBuilding.Building_UID = dataItem.Building_UID;
                        requestBuilding.ret_num = dataItem.Bld_Saved_Ret_ID;
                        //requestBuilding.mode = capMode;

                        //for new inserted building 
                        ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, dataItem.Building_UID);
                        if (bSaved == null || bSaved.ret_num.GetValueOrDefault() <= 0)
                        {
                            if (bSaved != null)
                                buildingsSaved.Remove(bSaved);
                            buildingsSaved.Add(requestBuilding);
                        }
                    }

                    foreach (UploadMediaV3 mediaItem in rowBuildingSketchItems)
                    {
                        //only requires Building_UID and ret_num columns
                        ilaBuildingV3 requestBuilding = new ilaBuildingV3();
                        requestBuilding.Building_UID = mediaItem.Building_UID;
                        requestBuilding.ret_num = mediaItem.Bld_Saved_Ret_ID;
                        //requestBuilding.mode = capMode;

                        //for new inserted building 
                        ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, mediaItem.Building_UID);
                        if (bSaved == null || bSaved.ret_num.GetValueOrDefault() <= 0)
                        {
                            if (bSaved != null)
                                buildingsSaved.Remove(bSaved);
                            buildingsSaved.Add(requestBuilding);
                        }
                    }


                }

            }

        }

        public static Dictionary<string, string> UploadDataV3WithCapMode(int yearID, ilaUploadV3 requestUploadV3WithCap, string userName, string updateType)
        {
            Dictionary<string, string> rtnMessages = new Dictionary<string, string>();

            // Validate the cap items
            if (requestUploadV3WithCap.dataV3.Where(item => item.UpdateType == updateType).ToList().Count <= 0
                && requestUploadV3WithCap.mediaV3.Where(item => item.UpdateType == updateType).ToList().Count <= 0)
            {
                // No items for this updateType
                return rtnMessages;
            }

            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            // For the new constructions, we will need to make a snapshot of the property into the NC database first
            // 1. Check if the NC copy exists for the same year;
            // 2. If not, make a copy to the NC database first;
            ////////////////////////////////////////////////////////////////////////////////////////////////////////////
            if (updateType.ToLower() == "new" && (requestUploadV3WithCap.dataV3.Where(item => item.UpdateType == updateType).ToList().Count > 0
                || requestUploadV3WithCap.mediaV3.Where(item => item.UpdateType == updateType).ToList().Count > 0))
            {
                try
                {
                    CheckAndVerifyNewConstructionDatabaseEntry(requestUploadV3WithCap.propertyID, yearID);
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
            if ((requestUploadV3WithCap.dataV3 != null && requestUploadV3WithCap.dataV3.Count > 0)
                || (requestUploadV3WithCap.mediaV3 != null && requestUploadV3WithCap.mediaV3.Count > 0))
            {
                // 1. Update data and Media for all the tables
                List<UploadDatumV3> datesItems = requestUploadV3WithCap.dataV3.Where(item => (item.RowOperation == "U" && item.UpdateType == updateType)).ToList();
                List<UploadMediaV3> mediaItems = requestUploadV3WithCap.mediaV3.Where(item => (item.RowOperation == "U" && item.UpdateType == updateType)).ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        DataAccessV3.UpdateAllTablesV3_UpdateType(requestUploadV3WithCap.propertyID, yearID, userName, updateType);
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
                datesItems = requestUploadV3WithCap.dataV3.Where(item => (item.RowOperation == "I" && item.UpdateType == updateType)).ToList();
                mediaItems = requestUploadV3WithCap.mediaV3.Where(item => (item.RowOperation == "I" && item.UpdateType == updateType)).ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        DataAccessV3.InsertAllTablesV3_UpdateType(requestUploadV3WithCap.propertyID, yearID, userName, updateType);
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
                datesItems = requestUploadV3WithCap.dataV3.Where(item => (item.RowOperation == "D" && item.UpdateType == updateType)).ToList();
                mediaItems = requestUploadV3WithCap.mediaV3.Where(item => (item.RowOperation == "D" && item.UpdateType == updateType)).ToList();
                if (datesItems.Count > 0 || mediaItems.Count > 0)
                {
                    try
                    {
                        DataAccessV3.DeleteAllTablesV3_UpdateType(requestUploadV3WithCap.propertyID, yearID, userName, updateType);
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
                // Post Recal-
                DataAccessV3.ilaPostRecalc(requestUploadV3WithCap, userName);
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

        public static int CheckAndVerifyNewConstructionDatabaseEntry(string propertyID, int yearID)
        {
            int DBPropertyID = 0;
            try
            {
                DBPropertyID = DataAccessV3.ilaPropertyIDValidate(propertyID); //, yearID);
                // Check and verify
                if (DBPropertyID > 0)
                {
                    bool needToMakeACopy = false;
                    needToMakeACopy = DataAccessV3.GetPropertyNewConstruction_List(propertyID, yearID, DBPropertyID);

                    // Need to make a copy
                    if (needToMakeACopy == true)
                    {
                        DataAccessV3.NCDataTablesCopy(propertyID, yearID, DBPropertyID, needToMakeACopy);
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


        //Monroe
        public static void CheckAndRemoveDuplicatedItems(ilaUploadV3 requestUploadV3)
        {
            // Transfer non-finished data items
            List<UploadDatumV3> dataItemsV3 = new List<UploadDatumV3>();

            if (requestUploadV3.dataV3 != null)
            {
                foreach (UploadDatumV3 dataItem in requestUploadV3.dataV3)
                {
                    if (dataItem.statusID != 100)
                    {
                        dataItemsV3.Add(dataItem);
                    }
                }
            }

            // Transfer non-finished media items
            List<UploadMediaV3> mediaItemsV3 = new List<UploadMediaV3>();

            if (requestUploadV3.mediaV3 != null)
            {
                foreach (UploadMediaV3 mediaItem in requestUploadV3.mediaV3)
                {
                    if (mediaItem.statusID != 100)
                    {
                        mediaItemsV3.Add(mediaItem);
                    }
                }
            }

            requestUploadV3.dataV3 = dataItemsV3;    //.ToArray();
            requestUploadV3.mediaV3 = mediaItemsV3;  //.ToArray();
        }

        //Pinellas
        //public static void CheckAndRemoveDuplicatedItems(ilaUploadV3 requestUploadV3,
        //    ilaUploadV3 requestUploadV3DEMO, ilaUploadV3 requestUploadV3MAINTENANCE, ilaUploadV3 requestUploadV3NEW)
        //{
        //    // Init
        //    requestUploadV3DEMO.insertedID = requestUploadV3.insertedID;
        //    requestUploadV3DEMO.propertyID = requestUploadV3.propertyID;
        //    requestUploadV3DEMO.statusID = requestUploadV3.statusID;
        //    requestUploadV3DEMO.userName = requestUploadV3.userName;
        //    requestUploadV3DEMO.ModifiedDate = requestUploadV3.ModifiedDate;
        //    requestUploadV3DEMO.hashCode = "";

        //    requestUploadV3MAINTENANCE.insertedID = requestUploadV3.insertedID;
        //    requestUploadV3MAINTENANCE.propertyID = requestUploadV3.propertyID;
        //    requestUploadV3MAINTENANCE.statusID = requestUploadV3.statusID;
        //    requestUploadV3MAINTENANCE.userName = requestUploadV3.userName;
        //    requestUploadV3MAINTENANCE.ModifiedDate = requestUploadV3.ModifiedDate;
        //    requestUploadV3MAINTENANCE.hashCode = "";

        //    requestUploadV3NEW.insertedID = requestUploadV3.insertedID;
        //    requestUploadV3NEW.propertyID = requestUploadV3.propertyID;
        //    requestUploadV3NEW.statusID = requestUploadV3.statusID;
        //    requestUploadV3NEW.userName = requestUploadV3.userName;
        //    requestUploadV3NEW.ModifiedDate = requestUploadV3.ModifiedDate;
        //    requestUploadV3NEW.hashCode = "";

        //    // Transfer non-finished data items
        //    List<UploadDatumV3> dataItemsV3 = new List<UploadDatumV3>();
        //    List<UploadDatumV3> dataItemsV3DEMO = new List<UploadDatumV3>();
        //    List<UploadDatumV3> dataItemsV3MAINTENANCE = new List<UploadDatumV3>();
        //    List<UploadDatumV3> dataItemsV3NEW = new List<UploadDatumV3>();

        //    if (requestUploadV3.dataV3 != null)
        //    {
        //        foreach (UploadDatumV3 dataItem in requestUploadV3.dataV3)
        //        {
        //            if (dataItem.statusID != 100)
        //            {
        //                dataItemsV3.Add(dataItem);
        //                switch (dataItem.UpdateType.ToLower())
        //                {
        //                    case "demo":
        //                        dataItemsV3DEMO.Add(dataItem);
        //                        break;
        //                    case "maintenance":
        //                    case "none":
        //                    case "":
        //                        dataItemsV3MAINTENANCE.Add(dataItem);
        //                        break;
        //                    case "new":
        //                        dataItemsV3NEW.Add(dataItem);
        //                        break;
        //                }
        //            }
        //        }
        //    }

        //    // Transfer non-finished media items
        //    List<UploadMediaV3> mediaItemsV3 = new List<UploadMediaV3>();
        //    List<UploadMediaV3> mediaItemsV3DEMO = new List<UploadMediaV3>();
        //    List<UploadMediaV3> mediaItemsV3MAINTENANCE = new List<UploadMediaV3>();
        //    List<UploadMediaV3> mediaItemsV3NEW = new List<UploadMediaV3>();

        //    if (requestUploadV3.mediaV3 != null)
        //    {
        //        foreach (UploadMediaV3 mediaItem in requestUploadV3.mediaV3)
        //        {
        //            if (mediaItem.statusID != 100)
        //            {
        //                //
        //                mediaItemsV3.Add(mediaItem);

        //                // Apex AvX sketches are special
        //                // The updateType will be in the Apex Sketch itself, thus, the sketch media will be added to "Maintence" and "New"
        //                if (mediaItem.TargetTable.ToLower() == "bld".ToLower()
        //                    && mediaItem.TargetColumn.ToLower() == "Misc".ToLower()
        //                    && mediaItem.IsSketch == "1"
        //                    && (mediaItem.DescType == "1" || mediaItem.DescType == "4")  // 1	ApexThumbnail // 4 Apex file
        //                    && mediaItem.RowOperation != "D"
        //                    && mediaItem.ItemOperation == "I"
        //                    && (mediaItem.UpdateType.ToLower() == "maintenance" || mediaItem.UpdateType.ToLower() == "new"))
        //                {
        //                    mediaItemsV3DEMO.Add(mediaItem);
        //                    mediaItemsV3MAINTENANCE.Add(mediaItem);
        //                    mediaItemsV3NEW.Add(mediaItem);
        //                }
        //                else // Others
        //                {
        //                    switch (mediaItem.UpdateType.ToLower())
        //                    {
        //                        case "demo":
        //                            mediaItemsV3DEMO.Add(mediaItem);
        //                            break;
        //                        case "maintenance":
        //                        case "none":
        //                        case "":
        //                            mediaItemsV3MAINTENANCE.Add(mediaItem);
        //                            break;
        //                        case "new":
        //                            mediaItemsV3NEW.Add(mediaItem);
        //                            break;
        //                    }
        //                }
        //            }
        //        }
        //    }

        //    requestUploadV3.dataV3 = dataItemsV3;    //.ToArray();
        //    requestUploadV3.mediaV3 = mediaItemsV3;  //.ToArray();

        //    requestUploadV3DEMO.dataV3 = dataItemsV3DEMO;    //.ToArray();
        //    requestUploadV3DEMO.mediaV3 = mediaItemsV3DEMO;  //.ToArray();

        //    requestUploadV3MAINTENANCE.dataV3 = dataItemsV3MAINTENANCE;     //.ToArray();
        //    requestUploadV3MAINTENANCE.mediaV3 = mediaItemsV3MAINTENANCE;   //.ToArray();

        //    requestUploadV3NEW.dataV3 = dataItemsV3NEW;     //.ToArray();
        //    requestUploadV3NEW.mediaV3 = mediaItemsV3NEW;   //.ToArray();
        //}

        //public static Dictionary<string, string> UploadDataV3WithCapMode(List<ilaBuildingV3> buildingsSaved, ilaUploadV3 requestUploadV3WithCap, string capMode, string userName, int TaxYear)
        //{
        //    Dictionary<string, string> rtnMessages = new Dictionary<string, string>();

        //    ////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    // Upload Data
        //    // 
        //    ////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    //if (requestUploadV3WithCap.dataV3 != null && requestUploadV3WithCap.dataV3.Length > 0)
        //    if (requestUploadV3WithCap.dataV3 != null && requestUploadV3WithCap.dataV3.Count > 0)
        //    {
        //        // 1. Get Dates items and upload Dates rows
        //        List<UploadDatumV3> datesItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "dates".ToLower()).ToList();
        //        if (datesItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadDatesV3(datesItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload dates Failure", msg);
        //            }
        //        }

        //        // 2. Get Notes items and upload Notes rows
        //        List<UploadDatumV3> notesItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "t_note".ToLower()).ToList();
        //        if (notesItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadNotesV3(notesItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload t_note Failure", msg);

        //            }
        //        }

        //        // 3. Get XFob items and upload XFob rows
        //        List<UploadDatumV3> xfobItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "xfob".ToLower()).ToList();
        //        if (xfobItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadXFobV3(xfobItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload xfob Failure", msg);

        //            }
        //        }

        //        // 4. Get Permit items and upload Permit rows
        //        List<UploadDatumV3> permitItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "permit".ToLower()).ToList();
        //        if (permitItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadPermitV3(permitItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload permit Failure", msg);

        //            }
        //        }

        //        // 5. Get Permit items and upload Permit rows
        //        List<UploadDatumV3> permitNoteItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "permit_note".ToLower()).ToList();
        //        if (permitNoteItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadPermitNoteV3(permitNoteItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload permit_note Failure", msg);

        //            }
        //        }

        //        // 6. Get Land items and upload land rows
        //        //List<UploadDatumV3> landItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "Land".ToLower()).ToList();
        //        List<UploadDatumV3> landItems = requestUploadV3WithCap.dataV3.Where(item => (item.TargetTable.ToLower() == "Lnd_A".ToLower() || item.TargetTable.ToLower() == "Lnd_C".ToLower() || item.TargetTable.ToLower() == "Lnd_M".ToLower())).ToList();
        //        if (landItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadLandV3(landItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload Land Failure", msg);

        //            }
        //        }

        //        // 6A. Get Site items (addresses) and upload site rows
        //        List<UploadDatumV3> siteItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "site".ToLower()).ToList();
        //        if (siteItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadSiteV3(siteItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload Site Failure", msg);

        //            }
        //        }

        //        // 6B. Get Parcel items (dor_cd)
        //        List<UploadDatumV3> parcelItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "parcel".ToLower()).ToList();
        //        if (parcelItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadParcelV3(parcelItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload Parcel Failure", msg);

        //            }
        //        }

        //        // 6B. Get detail items (PropertyName)
        //        List<UploadDatumV3> detailItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "detail".ToLower()).ToList();
        //        if (detailItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadDetailV3(detailItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload Detail Failure", msg);

        //            }
        //        }

        //    }


        //    ////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    // Upload building data and building sketch Media
        //    // 
        //    ////////////////////////////////////////////////////////////////////////////////////////////////////////////

        //    //Move to top to fix issue with CAP Modes
        //    //List<ilaBuildingV3> buildingsSaved = new List<ilaBuildingV3>();

        //    //if ((requestUploadV3WithCap.dataV3 != null && requestUploadV3WithCap.dataV3.Length > 0) || (requestUploadV3WithCap.mediaV3 != null && requestUploadV3WithCap.mediaV3.Length > 0))
        //    if ((requestUploadV3WithCap.dataV3 != null && requestUploadV3WithCap.dataV3.Count > 0) || (requestUploadV3WithCap.mediaV3 != null && requestUploadV3WithCap.mediaV3.Count > 0))
        //    {
        //        // 7. Get Building items and upload Building rows
        //        // Get Building sketches
        //        // Traverse string to bld table
        //        // Sketch image to the attachment
        //        List<UploadDatumV3> buildingItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "bld".ToLower()).ToList();
        //        List<UploadMediaV3> buildingSketchItems = requestUploadV3WithCap.mediaV3.Where(item => item.TargetTable.ToLower() == "bld".ToLower() && item.TargetColumn.ToLower() == "Misc".ToLower() && item.IsSketch == "1"
        //                                                                        && (item.DescType == "1" || item.DescType == "4")  // 1	ApexThumbnail // 4 Apex file
        //                                                                        && item.RowOperation != "D" && item.ItemOperation == "I").ToList();
        //        if (buildingItems.Count > 0 || buildingSketchItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadBuildingV3(buildingsSaved, buildingItems, buildingSketchItems, requestUploadV3WithCap.propertyID, capMode, TaxYear);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload bld Failure", msg);

        //            }
        //        }

        //        // 8. Get BuildingCDSE items and upload BuildingCDSE rows
        //        List<UploadDatumV3> buildingCDSEItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "bld_cd_se".ToLower()).ToList();
        //        if (buildingCDSEItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadBuildingCDSEV3(buildingsSaved, buildingCDSEItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload bld_cd_se Failure", msg);

        //            }
        //        }

        //        // 9. Get BuildingUTSE items and upload BuildingUTSE rows
        //        List<UploadDatumV3> buildingUTSEItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "bld_ut_se".ToLower()).ToList();
        //        if (buildingUTSEItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadBuildingUTSEV3(buildingsSaved, buildingUTSEItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload bld_ut_se Failure", msg);

        //            }
        //        }

        //        // 10. Get BuildingIdx items and upload BuildingIDX rows
        //        List<UploadDatumV3> buildingIdxItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "bld_idx".ToLower()).ToList();
        //        if (buildingIdxItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadBuildingIdxV3(buildingsSaved, buildingIdxItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload bld_idx Failure", msg);

        //            }
        //        }

        //        // 11. Get BuildingDprAdj items and upload BuildingDprAdj rows
        //        List<UploadDatumV3> buildingDprAdjItems = requestUploadV3WithCap.dataV3.Where(item => item.TargetTable.ToLower() == "bld_dpr_adj".ToLower()).ToList();
        //        if (buildingDprAdjItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadBuildingDprAdjV3(buildingsSaved, buildingDprAdjItems, requestUploadV3WithCap.propertyID);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload bld_dpr_adj Failure", msg);

        //            }
        //        }
        //    }

        //    ////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    // Upload Images
        //    // 
        //    ////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    //if (requestUploadV3WithCap.mediaV3 != null && requestUploadV3WithCap.mediaV3.Length > 0)
        //    if (requestUploadV3WithCap.mediaV3 != null && requestUploadV3WithCap.mediaV3.Count > 0)
        //    {
        //        // 12. Upload Parcel images
        //        //List<UploadMediaV3> imageParcelItems = requestUploadV3WithCap.mediaV3.Where(item => (item.RowPKFilter == "" || item.RowPKFilter == null)
        //        //                                        && item.IsSketch == "0" && item.RowOperation != "D" && item.ItemOperation == "I").ToList();

        //        List<UploadMediaV3> imageParcelItems = requestUploadV3WithCap.mediaV3.Where(item => 
        //                                                (item.RowPKFilter == "" || item.RowPKFilter == null || item.RowPKFilter.Contains("NEW_ROW_ID")) 
        //                                                && item.Building_UID.GetValueOrDefault() == 0
        //                                                && item.IsSketch == "0" && item.RowOperation != "D" && item.ItemOperation == "I").ToList();

        //        if (imageParcelItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadParcelImageV3(imageParcelItems, requestUploadV3WithCap.propertyID, TaxYear);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload Parcel images Failure", msg);

        //            }
        //        }

        //        // 13. Upload Building images
        //        //List<UploadMediaV3> imageBuildingItems = requestUploadV3WithCap.mediaV3.Where(item => item.RowPKFilter != "" && item.RowPKFilter != null
        //        //                                            && item.IsSketch == "0" && item.RowOperation != "D" && item.ItemOperation == "I").ToList();

        //        List<UploadMediaV3> imageBuildingItems = requestUploadV3WithCap.mediaV3.Where(item => 
        //                                                    item.Building_UID.GetValueOrDefault() != 0
        //                                                    && item.IsSketch == "0" && item.RowOperation != "D" && item.ItemOperation == "I").ToList();
        //        if (imageBuildingItems.Count > 0)
        //        {
        //            try
        //            {
        //                UploadBuildingImageV3(buildingsSaved, imageBuildingItems, requestUploadV3WithCap.propertyID, TaxYear);
        //            }
        //            catch (Exception ex)
        //            {
        //                string msg = ex.Message != null ? ex.Message : "No details";
        //                if (ex.InnerException != null && ex.InnerException.Message != null)
        //                    msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //                rtnMessages.Add("Upload Building images Failure", msg);

        //            }
        //        }

        //    }

        //    //////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    //// 14. ilaPostRecalcTasks and Update the CAMA JSON status
        //    //// 
        //    //////////////////////////////////////////////////////////////////////////////////////////////////////////////
        //    /////
        //    //try
        //    //{
        //    //    // Post Recal-
        //    //    DataAccessV3.ilaPostRecalcTasks(capMode);
        //    //}
        //    //catch (Exception ex)
        //    //{
        //    //    string msg = ex.Message != null ? ex.Message : "No details";
        //    //    if (ex.InnerException != null && ex.InnerException.Message != null)
        //    //        msg += " (Inner Message-" + ex.InnerException.Message + ")";

        //    //    rtnMessages.Add("Post Recalculation Failure", msg);

        //    //}

        //    return rtnMessages;
        //}
        //public static void UploadDatesV3(List<UploadDatumV3> datesItems, string propertyID)
        //{
        //    try
        //    {
        //        // Assuming one date row in Dates table for each propertyID
        //        ilaDates requestDates = new ilaDates();

        //        // Convert to ilaDates
        //        requestDates.action = datesItems.First().RowOperation;
        //        requestDates.action = "M";  // Force to update only for now, it requires MA changes to deal with inserting
        //        //if (requestDates.action == "U")
        //        //    requestDates.action = "M";
        //        ////if (AllItemsNew(datesItems) == true)
        //        //    requestDates.action = "I";
        //        requestDates.strap = propertyID;
        //        requestDates.userName = datesItems.First().ModifiedBy;

        //        string dataStr = DataByName(datesItems, "main_dt");
        //        requestDates.main_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;

        //        dataStr = DataByName(datesItems, "la_dt"); requestDates.la_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "lg_dt"); requestDates.lg_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "sa_dt"); requestDates.sa_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "bt_dt"); requestDates.bt_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "xf_dt"); requestDates.xf_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "ex_dt"); requestDates.ex_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "pc_dt"); requestDates.pc_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "in_dt"); requestDates.in_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;

        //        dataStr = DataByName(datesItems, "si_dt"); requestDates.si_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "se_dt"); requestDates.se_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "vr_dt"); requestDates.vr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "pt_dt"); requestDates.pt_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "dn_dt"); requestDates.dn_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;

        //        dataStr = DataByName(datesItems, "rev_dt"); requestDates.rev_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "rev_by"); requestDates.rev_by = requestDates.userName;// dataStr;

        //        dataStr = DataByName(datesItems, "la_appr_dt"); requestDates.la_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "la_appr_by"); requestDates.la_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "xf_appr_dt"); requestDates.xf_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "xf_appr_by"); requestDates.xf_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "lg_appr_dt"); requestDates.lg_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "lg_appr_by"); requestDates.lg_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "in_appr_dt"); requestDates.in_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "in_appr_by"); requestDates.in_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "pt_appr_dt"); requestDates.pt_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "pt_appr_by"); requestDates.pt_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "vr_appr_dt"); requestDates.vr_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "vr_appr_by"); requestDates.vr_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "sh_appr_dt"); requestDates.sh_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "sh_appr_by"); requestDates.sh_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "new_own_dt"); requestDates.new_own_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "follow_up_dt"); requestDates.follow_up_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "follow_up_by"); requestDates.follow_up_by = dataStr != null ? requestDates.userName : null;
        //        dataStr = DataByName(datesItems, "insp_src_cd"); requestDates.insp_src_cd = dataStr;

        //        dataStr = DataByName(datesItems, "last_appr_dt"); requestDates.last_appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "last_appr_by"); requestDates.last_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "appr_dt"); requestDates.appr_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "notice_dt"); requestDates.notice_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "settle_dt"); requestDates.settle_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "certified_dt"); requestDates.certified_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "correction_dt"); requestDates.correction_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;

        //        dataStr = DataByName(datesItems, "ex_use_dt"); requestDates.ex_use_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "ex_use_appr_by"); requestDates.ex_use_appr_by = dataStr != null ? requestDates.userName : null;

        //        dataStr = DataByName(datesItems, "aerial_insp_dt"); requestDates.aerial_insp_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //        dataStr = DataByName(datesItems, "aerial_appr_by"); requestDates.aerial_appr_by = dataStr != null ? requestDates.userName : null;
        //        dataStr = DataByName(datesItems, "aerial_pht_dt"); requestDates.aerial_pht_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;

        //        dataStr = DataByName(datesItems, "rev_insp_src_cd"); requestDates.rev_insp_src_cd = dataStr;
        //        dataStr = DataByName(datesItems, "pt_appr_insp_src_cd"); requestDates.pt_appr_insp_src_cd = dataStr;
        //        dataStr = DataByName(datesItems, "vr_appr_insp_src_cd"); requestDates.vr_appr_insp_src_cd = dataStr;
        //        dataStr = DataByName(datesItems, "sh_appr_insp_src_cd"); requestDates.sh_appr_insp_src_cd = dataStr;


        //        DataAccessV3.sp_ilaDatesV3(requestDates);

        //        // Update the CAMA Data status
        //        MarkDataItemStatus(datesItems, 100);
        //        UpdateCAMADataItem(datesItems);

        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }

        //}

        //public static void UploadNotesV3(List<UploadDatumV3> notesItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group Notes items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = notesItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowNotesItems = notesItems.Where(item => item.RowPKFilter == pk).ToList();

        //            // Assuming one date row in Dates table for each propertyID
        //            ilaNotes requestNotes = new ilaNotes();

        //            // Convert to ilaNotes
        //            requestNotes.action = rowNotesItems.First().RowOperation;
        //            if (requestNotes.action == "U")
        //                requestNotes.action = "M";
        //            if (rowNotesItems.Count > 1 && AllItemsNew(rowNotesItems) == true)
        //                requestNotes.action = "I";
        //            requestNotes.strap = propertyID;
        //            requestNotes.userName = rowNotesItems.First().ModifiedBy;
        //            requestNotes.dt = rowNotesItems.First().ModifiedDate;

        //            //string dataStr = DataByName(rowNotesItems, "ln_num");
        //            //requestNotes.ln_num = dataStr != null ? short.Parse(dataStr) : (short?)null;
        //            //dataStr = DataByName(rowNotesItems, "pg_num"); requestNotes.pg_num = dataStr != null ? short.Parse(dataStr) : (short?)null;

        //            //// For the "M" and "D", we need the ln_num and pg_num, as they are part of the promary keys
        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            //if (requestNotes.ln_num == null && (requestNotes.action == "M" || requestNotes.action == "D"))
        //            //if (requestNotes.pg_num == null && (requestNotes.action == "M" || requestNotes.action == "D"))

        //            if (requestNotes.action == "M" || requestNotes.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowNotesItems.First().List_Primary_Column_Values, "ln_num");
        //                if (strVal != null)
        //                    requestNotes.ln_num = Convert.ToInt16(strVal);

        //                strVal = GetRowPkColumnValue(rowNotesItems.First().List_Primary_Column_Values, "pg_num");
        //                if (strVal != null)
        //                    requestNotes.pg_num = Convert.ToInt16(strVal);
        //            }

        //            string dataStr = null;
        //            if (requestNotes.ln_num == null)
        //            {
        //                dataStr = DataByName(rowNotesItems, "ln_num"); requestNotes.ln_num = dataStr != null ? short.Parse(dataStr) : (short?)null;
        //            }
        //            if (requestNotes.pg_num == null)
        //            {
        //                dataStr = DataByName(rowNotesItems, "pg_num"); requestNotes.pg_num = dataStr != null ? short.Parse(dataStr) : (short?)null;
        //            }
        //            requestNotes.cd = "";
        //            dataStr = DataByName(rowNotesItems, "dt"); requestNotes.dt = dataStr != null ? DateTime.Parse(dataStr) : requestNotes.dt;
        //            dataStr = DataByName(rowNotesItems, "flg"); requestNotes.flg = dataStr;
        //            dataStr = DataByName(rowNotesItems, "prc_flg"); requestNotes.prc_flg = dataStr != null ? dataStr : "Y";
        //            dataStr = DataByName(rowNotesItems, "note"); requestNotes.note = dataStr;
        //            dataStr = DataByName(rowNotesItems, "bld_num"); requestNotes.bld_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowNotesItems, "note_type"); requestNotes.note_type = dataStr;

        //            DataAccessV3.sp_ilaNotesV3(requestNotes);

        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowNotesItems, 100);
        //            UpdateCAMADataItem(rowNotesItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadPermitV3(List<UploadDatumV3> permitItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = permitItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowPermitItems = permitItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaPermitV3 requestPermit = new ilaPermitV3();
        //            requestPermit.mode = "NOCAP";
        //            if (rowPermitItems.Count > 0 && rowPermitItems.First() != null && rowPermitItems.First().UpdateType != null)
        //            {
        //                switch (rowPermitItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestPermit.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestPermit.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestPermit.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestPermit.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            requestPermit.action = rowPermitItems.First().RowOperation;
        //            if (requestPermit.action == "U")
        //                requestPermit.action = "M";
        //            if (rowPermitItems.Count > 1 && AllItemsNew(rowPermitItems) == true)
        //                requestPermit.action = "I";
        //            requestPermit.strap = propertyID;
        //            requestPermit.userName = rowPermitItems.First().ModifiedBy;

        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            if (requestPermit.action == "M" || requestPermit.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowPermitItems.First().List_Primary_Column_Values, "id");
        //                if (strVal != null)
        //                    requestPermit.ID = Convert.ToInt32(strVal);
        //            }

        //            string dataStr = null;
        //            if (requestPermit.ID.GetValueOrDefault() <= 0)
        //            {
        //                dataStr = DataByName(rowPermitItems, "id");
        //                requestPermit.ID = dataStr != null ? int.Parse(dataStr) : (Int32?)null;
        //            }

        //            dataStr = DataByName(rowPermitItems, "status"); requestPermit.status = dataStr;
        //            dataStr = DataByName(rowPermitItems, "yr"); requestPermit.yr = dataStr != null ? Int16.Parse(dataStr) : (Int16?)null;
        //            dataStr = DataByName(rowPermitItems, "issue_dt"); requestPermit.issue_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //            dataStr = DataByName(rowPermitItems, "final_dt"); requestPermit.final_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //            dataStr = DataByName(rowPermitItems, "co_dt"); requestPermit.co_dt = dataStr != null ? DateTime.Parse(dataStr) : (DateTime?)null;
        //            dataStr = DataByName(rowPermitItems, "permit_type"); requestPermit.permit_type = dataStr;
        //            dataStr = DataByName(rowPermitItems, "property_tp"); requestPermit.property_tp = dataStr;
        //            dataStr = DataByName(rowPermitItems, "permit_num"); requestPermit.permit_num = dataStr;
        //            dataStr = DataByName(rowPermitItems, "project_id"); requestPermit.project_id = dataStr;
        //            dataStr = DataByName(rowPermitItems, "dscr"); requestPermit.dscr = dataStr;
        //            dataStr = DataByName(rowPermitItems, "Action"); requestPermit.Permitln_Type = dataStr;


        //            DataAccessV3.sp_ilaPermitV3(requestPermit);

        //            //rowPermitItems 
        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowPermitItems, 100);
        //            UpdateCAMADataItem(rowPermitItems);

        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadPermitNoteV3(List<UploadDatumV3> permitNoteItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = permitNoteItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowPermitNoteItems = permitNoteItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaPermitNoteV3 requestPermitNote = new ilaPermitNoteV3();
        //            requestPermitNote.mode = "NOCAP";
        //            if (rowPermitNoteItems.Count > 0 && rowPermitNoteItems.First() != null && rowPermitNoteItems.First().UpdateType != null)
        //            {
        //                switch (rowPermitNoteItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestPermitNote.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestPermitNote.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestPermitNote.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestPermitNote.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            requestPermitNote.action = rowPermitNoteItems.First().RowOperation;
        //            if (requestPermitNote.action == "U")
        //                requestPermitNote.action = "M";
        //            if (rowPermitNoteItems.Count > 1 && AllItemsNew(rowPermitNoteItems) == true)
        //                requestPermitNote.action = "I";
        //            requestPermitNote.strap = propertyID;
        //            requestPermitNote.userName = rowPermitNoteItems.First().ModifiedBy;

        //            // Force to "Insert" if it is the "Update"
        //            // The fact in ILA system is combining all the separate notes into one line, it is impossible to update the note line
        //            if (requestPermitNote.action == "M")
        //                requestPermitNote.action = "I";

        //            // Only insert for now
        //            if (requestPermitNote.action == "I")
        //            {
        //                //// Extract PKs
        //                //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //                //string dataStr = DataByName(rowPermitNoteItems, "permit_id");
        //                //requestPermitNote.permit_id = dataStr != null ? int.Parse(dataStr) : 0;
        //                //if (requestPermitNote.permit_id <= 0)
        //                //{
        //                //    string strVal = pks.Where(i => i.key == "permit_id").ToList().First().value;
        //                //    requestPermitNote.permit_id = strVal == null ? 0 : int.Parse(strVal);
        //                //}

        //                //dataStr = DataByName(rowPermitNoteItems, "ln");
        //                //requestPermitNote.ln = dataStr != null ? int.Parse(dataStr) : 0;
        //                //if (requestPermitNote.ln <= 0 && pks.Where(i => i.key == "ln").Count() > 0)
        //                //{
        //                //    string strVal = pks.Where(i => i.key == "ln").ToList().First().value;
        //                //    requestPermitNote.ln = strVal == null ? 0 : int.Parse(strVal);
        //                //}

        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowPermitNoteItems.First().List_Primary_Column_Values, "permit_id");
        //                if (strVal != null)
        //                    requestPermitNote.permit_id = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowPermitNoteItems.First().List_Primary_Column_Values, "ln");
        //                if (strVal != null)
        //                    requestPermitNote.ln = Convert.ToInt32(strVal);

        //                string dataStr = null;
        //                if (requestPermitNote.permit_id == null)
        //                {
        //                    dataStr = DataByName(rowPermitNoteItems, "permit_id"); requestPermitNote.permit_id = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //                }
        //                if (requestPermitNote.ln == null)
        //                {
        //                    dataStr = DataByName(rowPermitNoteItems, "ln"); requestPermitNote.ln = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //                }
        //                if (requestPermitNote.permit_id.GetValueOrDefault() <= 0)
        //                {
        //                    throw new Exception("Valid Permit ID is required.");
        //                }

        //                //updated to fix insert error with the duplicate line number ( stored proc will add the max line number)
        //                if (requestPermitNote.action == "I" && requestPermitNote.ln.GetValueOrDefault() > 0)
        //                {
        //                    requestPermitNote.ln = null;
        //                }

        //                dataStr = DataByName(rowPermitNoteItems, "fld"); requestPermitNote.fld = dataStr;
        //                dataStr = DataByName(rowPermitNoteItems, "dscr"); requestPermitNote.dscr = dataStr;

        //                DataAccessV3.sp_ilaPermitNoteV3(requestPermitNote);

        //                //rowPermitNoteItems
        //                // Update the CAMA Data status
        //                MarkDataItemStatus(rowPermitNoteItems, 100);
        //                UpdateCAMADataItem(rowPermitNoteItems);
        //            }
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}

        //public static void UploadLandV3(List<UploadDatumV3> landItems, string propertyID)
        //{
        //    try
        //    {
        //        string[] aryLTable = { "Lnd_A", "Lnd_C", "Lnd_M" };
        //        for (int i = 0; i < aryLTable.Length; i++)
        //        {
        //            string LTable = aryLTable[i].ToString();

        //            // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //            //string[] rowPKs = landItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();
        //            string[] rowPKs = landItems.Where(iu => iu.TargetTable.ToLower() == LTable.ToLower()).Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //            // Upload a row a time
        //            foreach (string pk in rowPKs)
        //            {
        //                //List<UploadDatumV3> rowLandItems = landItems.Where(item => item.RowPKFilter == pk).ToList();
        //                List<UploadDatumV3> rowLandItems = landItems.Where(item => item.RowPKFilter == pk && item.TargetTable.ToLower() == LTable.ToLower()).ToList();

        //                if (rowLandItems.Count <= 0)
        //                    continue;

        //                ilaLandV3 requestLand = new ilaLandV3();
        //                requestLand.mode = "NOCAP";
        //                if (rowLandItems.Count > 0 && rowLandItems.First() != null && rowLandItems.First().UpdateType != null)
        //                {
        //                    switch (rowLandItems.First().UpdateType.ToLower())
        //                    {
        //                        case "maintenance":
        //                            requestLand.mode = "MAINTENANCE";
        //                            break;
        //                        case "new":
        //                            requestLand.mode = "NEW";
        //                            break;
        //                        case "demo":
        //                            requestLand.mode = "DEMO";
        //                            break;
        //                        case "none":
        //                            requestLand.mode = "NOCAP";
        //                            break;
        //                    }
        //                }

        //                requestLand.action = rowLandItems.First().RowOperation;
        //                if (requestLand.action == "U")
        //                    requestLand.action = "M";
        //                if (rowLandItems.Count > 1 && AllItemsNew(rowLandItems) == true)
        //                    requestLand.action = "I";
        //                requestLand.strap = propertyID;
        //                requestLand.userName = rowLandItems.First().ModifiedBy;

        //                //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //                //string dataStr = DataByName(rowLandItems, "lnd_id");
        //                //requestLand.lnd_id = dataStr != null ? int.Parse(dataStr) : 0;
        //                //if (requestLand.lnd_id <= 0 && (requestLand.action == "M" || requestLand.action == "D"))
        //                //{
        //                //    string strVal = pks.Where(i => i.key == "lnd_id").ToList().First().value;
        //                //    requestLand.lnd_id = strVal == null ? 0 : int.Parse(strVal);
        //                //}

        //                //dataStr = DataByName(rowLandItems, "LT");
        //                //requestLand.LandType = dataStr;
        //                //if (requestLand.LandType == null)
        //                //{
        //                //    string strVal = pks.Where(i => i.key == "LT").ToList().First().value;
        //                //    requestLand.LandType = strVal;
        //                //}

        //                if (requestLand.action == "M" || requestLand.action == "D")
        //                {
        //                    object strVal;
        //                    strVal = GetRowPkColumnValue(rowLandItems.First().List_Primary_Column_Values, "lnd_id");
        //                    if (strVal != null)
        //                        requestLand.lnd_id = Convert.ToInt32(strVal);

        //                    strVal = GetRowPkColumnValue(rowLandItems.First().List_Primary_Column_Values, "LT");
        //                    if (strVal != null)
        //                        requestLand.LandType = Convert.ToString(strVal);
        //                }

        //                string dataStr = null;
        //                if (requestLand.lnd_id == null)
        //                {
        //                    dataStr = DataByName(rowLandItems, "lnd_id"); requestLand.lnd_id = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //                }

        //                if (requestLand.LandType == null)
        //                {
        //                    dataStr = DataByName(rowLandItems, "LT"); requestLand.LandType = dataStr;
        //                }

        //                // added for getting landtype based on source table name
        //                if (rowLandItems.First().TargetTable.ToLower() == "Lnd_A".ToLower())
        //                {
        //                    requestLand.LandType = "A";
        //                }
        //                else if (rowLandItems.First().TargetTable.ToLower() == "Lnd_C".ToLower())
        //                {
        //                    requestLand.LandType = "C";
        //                }
        //                else if (rowLandItems.First().TargetTable.ToLower() == "Lnd_M".ToLower())
        //                {
        //                    requestLand.LandType = "M";
        //                }

        //                dataStr = DataByName(rowLandItems, "tp"); requestLand.tp = dataStr;
        //                dataStr = DataByName(rowLandItems, "num"); requestLand.num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //                dataStr = DataByName(rowLandItems, "use_cd"); requestLand.use_cd = dataStr;
        //                dataStr = DataByName(rowLandItems, "zone"); requestLand.zone = dataStr;
        //                dataStr = DataByName(rowLandItems, "frnt"); requestLand.frnt = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "dpth"); requestLand.dpth = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "acreage"); requestLand.acreage = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "cond"); requestLand.cond = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "unit_prc"); requestLand.unit_prc = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "uts"); requestLand.uts = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "tot_adj"); requestLand.tot_adj = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "lnd_note"); requestLand.lnd_note = dataStr;
        //                dataStr = DataByName(rowLandItems, "cap_pct_hx"); requestLand.cap_pct_hx = dataStr != null ? Decimal.Parse(dataStr) : (Decimal?)null;
        //                dataStr = DataByName(rowLandItems, "cap_yr_hx"); requestLand.cap_yr_hx = dataStr != null ? int.Parse(dataStr) : (int?)null;

        //                DataAccessV3.sp_ilaLndV3(requestLand);

        //                //rowLandItems
        //                // Update the CAMA Data status
        //                MarkDataItemStatus(rowLandItems, 100);
        //                UpdateCAMADataItem(rowLandItems);
        //            }


        //        }


        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadSiteV3(List<UploadDatumV3> siteItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = siteItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowSiteItems = siteItems.Where(item => item.RowPKFilter == pk).ToList();

        //            // Assuming one date row in Dates table for each propertyID
        //            ilaSite requestSite = new ilaSite();
        //            requestSite.mode = "NOCAP";
        //            if (rowSiteItems.Count > 0 && rowSiteItems.First() != null && rowSiteItems.First().UpdateType != null)
        //            {
        //                switch (rowSiteItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestSite.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestSite.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestSite.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestSite.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            // Convert to ilaNotes
        //            requestSite.action = rowSiteItems.First().RowOperation;
        //            if (requestSite.action == "U")
        //                requestSite.action = "M";
        //            if (rowSiteItems.Count > 1 && AllItemsNew(rowSiteItems) == true)
        //                requestSite.action = "I";
        //            requestSite.strap = propertyID;
        //            requestSite.userName = rowSiteItems.First().ModifiedBy;

        //            //string dataStr = DataByName(rowSiteItems, "ln_num");
        //            //requestSite.ln_num = dataStr != null ? int.Parse(dataStr) : (int?)null;

        //            //// For the "M" and "D", we need the ln_num as it is part of the promary keys
        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);
        //            //if (requestSite.ln_num == null && (requestSite.action == "M" || requestSite.action == "D"))
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "ln_num").ToList().First().value;
        //            //    short? ln_num = strVal == null ? (short?)null : short.Parse(strVal);
        //            //    requestSite.ln_num = ln_num;
        //            //}

        //            if (requestSite.action == "M" || requestSite.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowSiteItems.First().List_Primary_Column_Values, "ln_num");
        //                if (strVal != null)
        //                    requestSite.ln_num = Convert.ToInt32(strVal);
        //            }

        //            string dataStr = null;
        //            if (requestSite.ln_num == null)
        //            {
        //                dataStr = DataByName(rowSiteItems, "ln_num"); requestSite.ln_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            dataStr = DataByName(rowSiteItems, "str"); requestSite.str = dataStr;
        //            dataStr = DataByName(rowSiteItems, "str_pfx"); requestSite.str_pfx = dataStr;
        //            dataStr = DataByName(rowSiteItems, "str_num"); requestSite.str_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowSiteItems, "str_sfx"); requestSite.str_sfx = dataStr;
        //            dataStr = DataByName(rowSiteItems, "str_unit"); requestSite.str_unit = dataStr;
        //            dataStr = DataByName(rowSiteItems, "zip"); requestSite.zip = dataStr;
        //            dataStr = DataByName(rowSiteItems, "city"); requestSite.city = dataStr;

        //            DataAccessV3.sp_ilaSiteV3(requestSite);

        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowSiteItems, 100);
        //            UpdateCAMADataItem(rowSiteItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}

        //public static void UploadParcelV3(List<UploadDatumV3> parcelItems, string propertyID)
        //{
        //    try
        //    {
        //        // Assuming one date row in Dates table for each propertyID
        //        ilaParcel requestParcel = new ilaParcel();
        //        requestParcel.mode = "NOCAP";
        //        if (parcelItems.Count > 0 && parcelItems.First() != null && parcelItems.First().UpdateType != null)
        //        {
        //            switch (parcelItems.First().UpdateType.ToLower())
        //            {
        //                case "maintenance":
        //                    requestParcel.mode = "MAINTENANCE";
        //                    break;
        //                case "new":
        //                    requestParcel.mode = "NEW";
        //                    break;
        //                case "demo":
        //                    requestParcel.mode = "DEMO";
        //                    break;
        //                case "none":
        //                    requestParcel.mode = "NOCAP";
        //                    break;
        //            }
        //        }

        //        // Convert to ilaNotes
        //        requestParcel.action = parcelItems.First().RowOperation;
        //        if (requestParcel.action == "U")
        //            requestParcel.action = "M";
        //        if (parcelItems.Count > 1 && AllItemsNew(parcelItems) == true)
        //            requestParcel.action = "I";
        //        requestParcel.strap = propertyID;
        //        requestParcel.userName = parcelItems.First().ModifiedBy;

        //        if (requestParcel.action != "M")
        //        {
        //            throw new Exception("You can ONLY update the dor_cd!");
        //        }

        //        //if (requestParcel.action == "M" || requestParcel.action == "D")
        //        //{
        //        //    //object strVal;
        //        //    //strVal = GetRowPkColumnValue(parcelItems.First().List_Primary_Column_Values, "strap");
        //        //    //if (strVal != null)
        //        //    //    requestParcel.strap = Convert.ToString(strVal);

        //        //    //strVal = GetRowPkColumnValue(parcelItems.First().List_Primary_Column_Values, "dor_cd");
        //        //    //if (strVal != null)
        //        //    //    requestParcel.dor_cd = Convert.ToString(strVal);
        //        //}

        //        string dataStr = null;
        //        if (requestParcel.dor_cd == null)
        //        {
        //            dataStr = DataByName(parcelItems, "dor_cd"); requestParcel.dor_cd = dataStr;
        //        }

        //        //string dataStr = DataByName(parcelItems, "dor_cd");
        //        //requestParcel.dor_cd = dataStr;

        //        DataAccessV3.sp_ilaParcelV3(requestParcel);

        //        // Update the CAMA Data status
        //        MarkDataItemStatus(parcelItems, 100);
        //        UpdateCAMADataItem(parcelItems);

        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadDetailV3(List<UploadDatumV3> detailItems, string propertyID)
        //{
        //    try
        //    {
        //        // Assuming one date row in Dates table for each propertyID
        //        ilaDetail requestDetail = new ilaDetail();
        //        requestDetail.mode = "NOCAP";
        //        if (detailItems.Count > 0 && detailItems.First() != null && detailItems.First().UpdateType != null)
        //        {
        //            switch (detailItems.First().UpdateType.ToLower())
        //            {
        //                case "maintenance":
        //                    requestDetail.mode = "MAINTENANCE";
        //                    break;
        //                case "new":
        //                    requestDetail.mode = "NEW";
        //                    break;
        //                case "demo":
        //                    requestDetail.mode = "DEMO";
        //                    break;
        //                case "none":
        //                    requestDetail.mode = "NOCAP";
        //                    break;
        //            }
        //        }

        //        // Convert to ilaNotes
        //        requestDetail.action = detailItems.First().RowOperation;
        //        if (requestDetail.action == "U")
        //            requestDetail.action = "M";
        //        if (detailItems.Count > 1 && AllItemsNew(detailItems) == true)
        //            requestDetail.action = "I";
        //        requestDetail.strap = propertyID;
        //        requestDetail.userName = detailItems.First().ModifiedBy;

        //        if (requestDetail.action != "M")
        //        {
        //            throw new Exception("You can ONLY update the Property Name!");
        //        }


        //        string dataStr = DataByName(detailItems, "aka");
        //        requestDetail.aka = dataStr;

        //        DataAccessV3.sp_ilaDetailV3(requestDetail);

        //        // Update the CAMA Data status
        //        MarkDataItemStatus(detailItems, 100);
        //        UpdateCAMADataItem(detailItems);

        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}

        //public static void UploadXFobV3(List<UploadDatumV3> xfobItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = xfobItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowXFobItems = xfobItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaXFob requestXFob = new ilaXFob();
        //            requestXFob.mode = "NOCAP";
        //            if (rowXFobItems.Count > 0 && rowXFobItems.First() != null && rowXFobItems.First().UpdateType != null)
        //            {
        //                switch (rowXFobItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestXFob.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestXFob.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestXFob.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestXFob.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            requestXFob.action = rowXFobItems.First().RowOperation;
        //            if (requestXFob.action == "U")
        //                requestXFob.action = "M";
        //            if (rowXFobItems.Count > 1 && AllItemsNew(rowXFobItems) == true)
        //                requestXFob.action = "I";
        //            requestXFob.strap = propertyID;
        //            requestXFob.userName = rowXFobItems.First().ModifiedBy;

        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            //if (requestXFob.xf_id == null && (requestXFob.action == "M" || requestXFob.action == "D"))
        //            if (requestXFob.action == "M" || requestXFob.action == "D")
        //            {
        //                //string strVal = pks.Where(i => i.key == "xf_id").ToList().First().value;
        //                //requestXFob.xf_id = strVal == null ? (int?)null : int.Parse(strVal);

        //                object strVal = GetRowPkColumnValue(rowXFobItems.First().List_Primary_Column_Values, "xf_id");
        //                if (strVal != null)
        //                    requestXFob.xf_id = Convert.ToInt32(strVal);
        //            }

        //            string dataStr = null;
        //            if (requestXFob.xf_id == null)
        //            {
        //                dataStr = DataByName(rowXFobItems, "xf_id");
        //                requestXFob.xf_id = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            dataStr = DataByName(rowXFobItems, "ln_num"); requestXFob.ln_num = dataStr != null ? short.Parse(dataStr) : (short?)null;
        //            dataStr = DataByName(rowXFobItems, "bld_num"); requestXFob.bld_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "cd"); requestXFob.cd = dataStr;
        //            dataStr = DataByName(rowXFobItems, "ln"); requestXFob.ln = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "wd"); requestXFob.wd = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "ht"); requestXFob.ht = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "note"); requestXFob.note = dataStr;
        //            dataStr = DataByName(rowXFobItems, "orig_cond"); requestXFob.orig_cond = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowXFobItems, "ob_pct"); requestXFob.ob_pct = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowXFobItems, "yr_blt"); requestXFob.yr_blt = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "yr_eff"); requestXFob.yr_eff = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "yr_roll"); requestXFob.yr_roll = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "pct_cond"); requestXFob.pct_cond = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowXFobItems, "key_prc"); requestXFob.key_prc = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowXFobItems, "adj_key_prc"); requestXFob.adj_key_prc = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowXFobItems, "cap_pct_hx"); requestXFob.cap_pct_hx = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowXFobItems, "grade"); requestXFob.grade = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            dataStr = DataByName(rowXFobItems, "uts"); requestXFob.uts = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;


        //            DataAccessV3.sp_ilaxFobV3(requestXFob);

        //            //rowXFobItems
        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowXFobItems, 100);
        //            UpdateCAMADataItem(rowXFobItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }

        //}
        //public static void UploadBuildingV3(List<ilaBuildingV3> buildingsSaved, List<UploadDatumV3> buildingItems, List<UploadMediaV3> buildingSketchItems, string propertyID, string capMode, int TaxYear)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = new string[0];
        //        if (buildingItems.Count > 0)
        //        {
        //            string[] rowPK1 = buildingItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();
        //            rowPKs = rowPKs.Concat(rowPK1).Distinct().ToArray();
        //        }
        //        if (buildingSketchItems.Count > 0)
        //        {
        //            string[] rowPK2 = buildingSketchItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();
        //            rowPKs = rowPKs.Concat(rowPK2).Distinct().ToArray();
        //        }

        //        // Upload a row a time
        //        //string strapFromPK = string.Empty;
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowBuildingItems = buildingItems.Where(item => item.RowPKFilter == pk).ToList();
        //            List<UploadMediaV3> rowBuildingSketchItems = buildingSketchItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaBuildingV3 requestBuilding = new ilaBuildingV3();
        //            requestBuilding.mode = capMode;
        //            //string dataStr;
        //            string dataStr = null;
        //            if (rowBuildingItems != null && rowBuildingItems.Count > 0)
        //            {
        //                //add uid to identify each building when inserting other building=true items.
        //                requestBuilding.Building_UID = rowBuildingItems.First().Building_UID;

        //                requestBuilding.mode = capMode;

        //                requestBuilding.action = rowBuildingItems.First().RowOperation;
        //                if (requestBuilding.action == "U")
        //                    requestBuilding.action = "M";
        //                if (rowBuildingItems.Count > 1 && AllItemsNew(rowBuildingItems) == true)
        //                    requestBuilding.action = "I";
        //                requestBuilding.strap = propertyID;
        //                requestBuilding.userName = rowBuildingItems.First().ModifiedBy;

        //                //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //                //dataStr = DataByName(rowBuildingItems, "num");
        //                //requestBuilding.num = dataStr != null ? int.Parse(dataStr) : 0;
        //                //if (requestBuilding.num <= 0)
        //                //{
        //                //    string strVal = pks.Where(i => i.key == "num").ToList().First().value;
        //                //    requestBuilding.num = strVal == null ? 0 : int.Parse(strVal);
        //                //}

        //                //if (strapFromPK == String.Empty)
        //                //{
        //                //    strapFromPK = pks.Where(i => i.key == "strap").ToList().First().value;
        //                //}


        //                if (requestBuilding.num == null)
        //                {
        //                    object strVal;
        //                    strVal = GetRowPkColumnValue(rowBuildingItems.First().List_Primary_Column_Values, "num");
        //                    if (strVal != null)
        //                        requestBuilding.num = Convert.ToInt32(strVal);
        //                }

        //                if (requestBuilding.action == "I" && requestBuilding.num == null)
        //                {
        //                    object strVal;
        //                    strVal = GetRowPkColumnValue(rowBuildingItems.First().List_Building_Primary_Column_Values, "num");
        //                    if (strVal != null)
        //                        requestBuilding.num = Convert.ToInt32(strVal);
        //                }

        //                //if (string.IsNullOrEmpty(strapFromPK.GetTrimValueOrEmpty()))
        //                //{
        //                //    strVal = GetRowPkColumnValue(rowBuildingItems.First().List_Primary_Column_Values, "strap");
        //                //    strapFromPK = Convert.ToString(strVal);
        //                //}

        //                //following not required as insert will fail
        //                ////string dataStr = null;
        //                //if (requestBuilding.num == null)
        //                //{
        //                //    dataStr = DataByName(rowBuildingItems, "num");
        //                //    requestBuilding.num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //                //}

        //                //if (string.IsNullOrEmpty(strapFromPK.GetTrimValueOrEmpty()))
        //                //{
        //                //    dataStr = DataByName(rowBuildingItems, "strap");
        //                //    strapFromPK  = dataStr;
        //                //}

        //            }
        //            else if (rowBuildingSketchItems != null && rowBuildingSketchItems.Count > 0 && rowBuildingSketchItems.First() != null && rowBuildingSketchItems.First().UpdateType != null)
        //            {
        //                //add uid to identify each building when inserting other building=true items.
        //                requestBuilding.Building_UID = rowBuildingSketchItems.First().Building_UID;

        //                requestBuilding.mode = capMode;

        //                // Action
        //                UploadMediaV3 sketchItem = rowBuildingSketchItems.First();
        //                requestBuilding.action = sketchItem.RowOperation;
        //                if (requestBuilding.action == "U")
        //                    requestBuilding.action = "M";
        //                requestBuilding.strap = propertyID;
        //                requestBuilding.userName = sketchItem.ModifiedBy;

        //                //// Extract primary keys
        //                //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //                //requestBuilding.num = 0;
        //                //if (requestBuilding.num <= 0)
        //                //{
        //                //    string strVal = pks.Where(i => i.key == "num").ToList().First().value;
        //                //    requestBuilding.num = strVal == null ? 0 : int.Parse(strVal);
        //                //}

        //                //if (strapFromPK == String.Empty)
        //                //{
        //                //    strapFromPK = pks.Where(i => i.key == "strap").ToList().First().value;
        //                //}

        //                if (requestBuilding.num == null)
        //                {
        //                    object strVal;
        //                    strVal = GetRowPkColumnValue(rowBuildingSketchItems.First().List_Primary_Column_Values, "num");
        //                    if (strVal != null)
        //                        requestBuilding.num = Convert.ToInt32(strVal);
        //                }

        //                if (requestBuilding.action == "I" && requestBuilding.num == null)
        //                {
        //                    object strVal;
        //                    strVal = GetRowPkColumnValue(rowBuildingSketchItems.First().List_Building_Primary_Column_Values, "num");
        //                    if (strVal != null)
        //                        requestBuilding.num = Convert.ToInt32(strVal);
        //                }

        //                //if (string.IsNullOrEmpty(strapFromPK.GetTrimValueOrEmpty()))
        //                //{
        //                //    strVal = GetRowPkColumnValue(rowBuildingSketchItems.First().List_Primary_Column_Values, "strap");
        //                //    if (strVal != null)
        //                //        strapFromPK = Convert.ToString(strVal);
        //                //}


        //            }

        //            // Building attributes
        //            if (rowBuildingItems != null && rowBuildingItems.Count > 0)
        //            {
        //                requestBuilding.userName = rowBuildingItems.First().ModifiedBy;

        //                dataStr = DataByName(rowBuildingItems, "act"); requestBuilding.act = dataStr != null ? short.Parse(dataStr) : (short?)null;
        //                dataStr = DataByName(rowBuildingItems, "eff"); requestBuilding.eff = dataStr != null ? short.Parse(dataStr) : (short?)null;
        //                dataStr = DataByName(rowBuildingItems, "impr_tp"); requestBuilding.impr_tp = dataStr;
        //                dataStr = DataByName(rowBuildingItems, "impr_mdl_cd"); requestBuilding.impr_mdl_cd = dataStr;
        //                dataStr = DataByName(rowBuildingItems, "class"); requestBuilding.bld_class = dataStr;
        //                dataStr = DataByName(rowBuildingItems, "qa_cd"); requestBuilding.qa_cd = dataStr;
        //                dataStr = DataByName(rowBuildingItems, "note"); requestBuilding.note = dataStr;
        //                dataStr = DataByName(rowBuildingItems, "cap_pct_hx"); requestBuilding.cap_pct_hx = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //                dataStr = DataByName(rowBuildingItems, "cap_yr_hx"); requestBuilding.cap_yr_hx = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            //
        //            //original condition changed to make insert new building media work properly
        //            //if (requestBuilding.action == "I" && requestBuilding.mode.ToLower() != "new")
        //            //    continue;

        //            bool IsSaved = false;

        //            if (requestBuilding.action == "I" && requestBuilding.mode.ToLower() != "new")
        //            {
        //                //do nothing for Building in this case
        //            }
        //            else
        //            {
        //                // to get the traverse string
        //                if (rowBuildingSketchItems != null && rowBuildingSketchItems.Count > 0)
        //                {
        //                    foreach (UploadMediaV3 sketchItem in rowBuildingSketchItems)
        //                    {
        //                        //// username
        //                        //requestBuilding.userName = sketchItem.ModifiedBy;
        //                        // Get the area traverse string
        //                        if (sketchItem.DescType == "4")
        //                        {
        //                            requestBuilding.trav = GetAreaTraverseString(sketchItem, capMode);
        //                            if (TaxYear > 0)
        //                                requestBuilding.apex_year = TaxYear.ToString();
        //                            requestBuilding.apx_flg = "1".ToString();
        //                        }

        //                    }
        //                }

        //                DataAccessV3.sp_ilaBldV3(requestBuilding);

        //                //save buildings for using when building is inserted etc.
        //                //remove saved building if exists
        //                ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, requestBuilding.Building_UID);
        //                if (bSaved != null)
        //                    buildingsSaved.Remove(bSaved);

        //                buildingsSaved.Add(requestBuilding);

        //                IsSaved = true;
        //            }

        //            //Moved sketch (media) code below building insertion
        //            // Load first traverse string and sketch image
        //            if (rowBuildingSketchItems != null && rowBuildingSketchItems.Count > 0)
        //            {
        //                foreach (UploadMediaV3 sketchItem in rowBuildingSketchItems)
        //                {

        //                    // username
        //                    requestBuilding.userName = sketchItem.ModifiedBy;

        //                    //if building is just inserted in the previous step
        //                    if (requestBuilding.action == "I" && requestBuilding.ret_num.GetValueOrDefault() != 0)
        //                    {
        //                        requestBuilding.num = requestBuilding.ret_num.GetValueOrDefault();
        //                    }

        //                    // Get the area traverse string
        //                    if (sketchItem.DescType == "4")
        //                    {
        //                        requestBuilding.trav = GetAreaTraverseString(sketchItem, capMode);

        //                        if (TaxYear > 0)
        //                            requestBuilding.apex_year = TaxYear.ToString();
        //                        requestBuilding.apx_flg = "1".ToString();
        //                    }
        //                    //// Get the area traverse string
        //                    //if (sketchItem.DescType == "4")
        //                    //{
        //                    //    List<ApexAreaStringV3> apexAreaStringList = JsonConvert.DeserializeObject<ApexAreaStringV3[]>(sketchItem.DescString).ToList();
        //                    //    string areaString = "";
        //                    //    foreach (ApexAreaStringV3 apexstring in apexAreaStringList)
        //                    //    {
        //                    //        string polygonUpdateType = "none";
        //                    //        for (int i = 0; i < apexstring.Tags.Length; i++)
        //                    //        {
        //                    //            if (apexstring.Tags[i].Length >= 2 && apexstring.Tags[i][0].ToLower() == "updatetype")
        //                    //            {
        //                    //                polygonUpdateType = apexstring.Tags[i][1].ToLower();
        //                    //            }
        //                    //        }

        //                    //        switch (polygonUpdateType)
        //                    //        {
        //                    //            case "none":
        //                    //                areaString = areaString + apexstring.Code + "(" + apexstring.NetArea + " P" + apexstring.Perimeter + ")\n";
        //                    //                break;
        //                    //            case "maintenance":
        //                    //                if ((capMode.ToLower() == "new") || (capMode.ToLower() == "maintenance"))
        //                    //                    areaString = areaString + apexstring.Code + "(" + apexstring.NetArea + " P" + apexstring.Perimeter + ")\n";
        //                    //                break;
        //                    //            case "new":
        //                    //                if (capMode.ToLower() == "new")
        //                    //                    areaString = areaString + apexstring.Code + "(" + apexstring.NetArea + " P" + apexstring.Perimeter + ")\n";
        //                    //                break;
        //                    //        }

        //                    //    }
        //                    //    areaString = areaString + ".";

        //                    //    requestBuilding.trav = areaString;
        //                    //}

        //                    // Upload sketch image as the attachment
        //                    string sketchImageString = sketchItem.ImageData;
        //                    string imageType = string.Empty;
        //                    byte[] imageBlob = new byte[1];
        //                    GetBlobAndType(sketchImageString, ref imageBlob, ref imageType);

        //                    //string sn = requestBuilding.strap + "_" + (sketchItem.IsSketch == "1" ? "sketch" : "image") + "_" + sketchItem.ModifiedBy;
        //                    //sn += "_" + sketchItem.DataValue;
        //                    //sn += "_" + sketchItem.DescNote;
        //                    //string sn = "ILA" + sketchItem.DataValue; // Requested by Keith to simplify the attachment names, 2022-06-01
        //                    //can't use DataValue in new version
        //                    string sn = "ILA" + propertyID.GetTrimValueOrEmpty() + "_" + sketchItem.MediaIdStr.GetTrimValueOrEmpty() + "_" + TaxYear.ToString();
        //                    switch (imageType)
        //                    {
        //                        case "image/jpeg":
        //                        case "image/jpg":
        //                            if (sketchItem.DescType == "1" && sketchItem.DescString == "ApexThumbnail")
        //                            {
        //                                //sn = "_BLD\\" + strapFromPK;
        //                                sn = "_BLD\\" + propertyID.GetTrimValueOrEmpty();
        //                                if (requestBuilding.num.GetValueOrDefault() <= 0)
        //                                    sn += "_" + sketchItem.MediaIdStr.GetTrimValueOrEmpty();
        //                                if (requestBuilding.num.GetValueOrDefault() > 0)
        //                                    sn += "_" + requestBuilding.num.GetValueOrDefault().ToString("000") + "_01";
        //                                if (TaxYear > 0)
        //                                    sn += "_" + TaxYear.ToString();
        //                            }
        //                            //alredy has emf format received as sketch data
        //                            //imageBlob = ConvertJpgToEmf(imageBlob); // Convert to emf as customCAMA, Sarasota only accepts emf
        //                            //sn += ".emf";

        //                            sn += ".jpg";
        //                            break;
        //                        case "image/emf":       //new added
        //                            if (sketchItem.DescType == "1" && sketchItem.DescString == "ApexThumbnail")
        //                            {
        //                                //sn = "_BLD\\" + strapFromPK;
        //                                sn = "_BLD\\" + propertyID.GetTrimValueOrEmpty();
        //                                if (requestBuilding.num.GetValueOrDefault() <= 0)
        //                                    sn += "_" + sketchItem.MediaIdStr.GetTrimValueOrEmpty();
        //                                if (requestBuilding.num.GetValueOrDefault() > 0)
        //                                    sn += "_" + requestBuilding.num.GetValueOrDefault().ToString("000") + "_01";
        //                                if (TaxYear > 0)
        //                                    sn += "_" + TaxYear.ToString();
        //                            }
        //                            sn += ".emf";
        //                            break;
        //                        case "image/png":
        //                            imageBlob = ConvertPngToEmf(imageBlob); // Convert to emf as customCAMA, Sarasota only accepts emf
        //                            sn += ".emf";
        //                            break;
        //                        case "image/tiff":
        //                            sn += ".tiff";
        //                            break;
        //                        case "application/pdf":
        //                            sn += ".pdf";
        //                            break;
        //                        case "application/json":
        //                            sn += ".json";
        //                            break;
        //                        case "application/ax7":
        //                            //sn = "_BLD\\" + strapFromPK;
        //                            sn = "_BLD\\" + propertyID.GetTrimValueOrEmpty();
        //                            if (requestBuilding.num.GetValueOrDefault() <= 0)
        //                                sn += "_" + sketchItem.MediaIdStr.GetTrimValueOrEmpty();
        //                            if (requestBuilding.num.GetValueOrDefault() > 0)
        //                                sn += "_" + requestBuilding.num.GetValueOrDefault().ToString("000");
        //                            if (TaxYear > 0)
        //                                sn += "_" + TaxYear.ToString();

        //                            sn += ".ax7";
        //                            break;

        //                    }

        //                    int? buildingNum = null;
        //                    if (requestBuilding.num.GetValueOrDefault() > 0)
        //                        buildingNum = requestBuilding.num;

        //                    if ((sketchItem.DescType == "1" && sketchItem.DescString == "ApexThumbnail") || sketchItem.DescType == "4")
        //                        UploadApexMedia(requestBuilding.strap, sketchItem, sn, buildingNum, imageBlob);
        //                    else
        //                        UploadMediaAttachment(requestBuilding.strap, sketchItem, sn, buildingNum, imageBlob);

        //                }
        //            }
        //            //END: Sketch Media

        //            //if building is saved
        //            if (IsSaved)
        //            {
        //                // rowBuildingItems
        //                // Update the CAMA Data status

        //                if (rowBuildingItems != null && rowBuildingItems.Count > 0)
        //                {
        //                    MarkDataItemStatus(rowBuildingItems, 100);
        //                    UpdateCAMADataItem(rowBuildingItems);
        //                    UpdateCAMADataBldSavedID(buildingsSaved, rowBuildingItems);
        //                }

        //                // rowBuildingSketchItems
        //                // Update the CAMA Media status
        //                if (rowBuildingSketchItems != null && rowBuildingSketchItems.Count > 0)
        //                {
        //                    MarkMediaItemStatus(rowBuildingSketchItems, 100);
        //                    UpdateCAMAMediaItem(rowBuildingSketchItems);
        //                    UpdateCAMAMediaBldSavedID(buildingsSaved, rowBuildingSketchItems);
        //                }
        //            }


        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadBuildingCDSEV3(List<ilaBuildingV3> buildingsSaved, List<UploadDatumV3> buildingCDSEItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = buildingCDSEItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowBuildingCDSEItems = buildingCDSEItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaBuildingCDSEV3 requestBuildingCDSE = new ilaBuildingCDSEV3();
        //            requestBuildingCDSE.mode = "NOCAP";
        //            if (rowBuildingCDSEItems.Count > 0 && rowBuildingCDSEItems.First() != null && rowBuildingCDSEItems.First().UpdateType != null)
        //            {
        //                switch (rowBuildingCDSEItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestBuildingCDSE.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestBuildingCDSE.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestBuildingCDSE.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestBuildingCDSE.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            requestBuildingCDSE.action = rowBuildingCDSEItems.First().RowOperation;
        //            if (requestBuildingCDSE.action == "U")
        //                requestBuildingCDSE.action = "M";
        //            if (rowBuildingCDSEItems.Count > 1 && AllItemsNew(rowBuildingCDSEItems) == true)
        //                requestBuildingCDSE.action = "I";
        //            requestBuildingCDSE.strap = propertyID;
        //            requestBuildingCDSE.userName = rowBuildingCDSEItems.First().ModifiedBy;

        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            //string dataStr = DataByName(rowBuildingCDSEItems, "bld_num");
        //            //requestBuildingCDSE.bld_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingCDSE.bld_num <= 0)
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "bld_num").ToList().First().value;
        //            //    requestBuildingCDSE.bld_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}

        //            //dataStr = DataByName(rowBuildingCDSEItems, "id_num");
        //            //requestBuildingCDSE.id_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingCDSE.id_num <= 0 && (requestBuildingCDSE.action == "M" || requestBuildingCDSE.action == "D"))
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "id_num").ToList().First().value;
        //            //    requestBuildingCDSE.id_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}

        //            if (requestBuildingCDSE.action == "M" || requestBuildingCDSE.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingCDSEItems.First().List_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                requestBuildingCDSE.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingCDSEItems.First().List_Primary_Column_Values, "id_num");
        //                if (strVal != null)
        //                    requestBuildingCDSE.id_num = Convert.ToInt32(strVal);
        //            }

        //            if (requestBuildingCDSE.action == "I" && requestBuildingCDSE.bld_num == null)
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingCDSEItems.First().List_Building_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingCDSE.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingCDSEItems.First().List_Building_Primary_Column_Values, "num");
        //                if (strVal != null && requestBuildingCDSE.bld_num == null)
        //                    requestBuildingCDSE.bld_num = Convert.ToInt32(strVal);

        //                if (requestBuildingCDSE.bld_num == null)
        //                {
        //                    //for new inserted building 
        //                    ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, rowBuildingCDSEItems.First().Building_UID);
        //                    if (bSaved != null && bSaved.num.GetValueOrDefault() != 0)
        //                        requestBuildingCDSE.bld_num = bSaved.num;
        //                }
        //            }

        //            string dataStr = null;
        //            if (requestBuildingCDSE.bld_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingCDSEItems, "bld_num");
        //                requestBuildingCDSE.bld_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }
        //            if (requestBuildingCDSE.id_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingCDSEItems, "id_num");
        //                requestBuildingCDSE.id_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            dataStr = DataByName(rowBuildingCDSEItems, "tp"); requestBuildingCDSE.tp = dataStr;
        //            dataStr = DataByName(rowBuildingCDSEItems, "cd"); requestBuildingCDSE.cd = dataStr;
        //            dataStr = DataByName(rowBuildingCDSEItems, "pct"); requestBuildingCDSE.pct = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowBuildingCDSEItems, "ln_num"); requestBuildingCDSE.ln_num = dataStr != null ? int.Parse(dataStr) : (int?)null;

        //            DataAccessV3.sp_ilaBld_cd_seV3(requestBuildingCDSE);

        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowBuildingCDSEItems, 100);
        //            UpdateCAMADataItem(rowBuildingCDSEItems);

        //            // ReAdjust ln_num
        //            //ReAdjustBld_cd_se_LineNumber(propertyID, connection);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}

        //public static void UploadBuildingUTSEV3(List<ilaBuildingV3> buildingsSaved, List<UploadDatumV3> buildingUTSEItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = buildingUTSEItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowBuildingUTSEItems = buildingUTSEItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaBuildingUTSEV3 requestBuildingUTSE = new ilaBuildingUTSEV3();

        //            // Update type
        //            requestBuildingUTSE.mode = "NOCAP";
        //            if (rowBuildingUTSEItems.Count > 0 && rowBuildingUTSEItems.First() != null && rowBuildingUTSEItems.First().UpdateType != null)
        //            {
        //                switch (rowBuildingUTSEItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestBuildingUTSE.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestBuildingUTSE.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestBuildingUTSE.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestBuildingUTSE.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            // Action
        //            requestBuildingUTSE.action = rowBuildingUTSEItems.First().RowOperation;
        //            if (requestBuildingUTSE.action == "U")
        //                requestBuildingUTSE.action = "M";
        //            if (rowBuildingUTSEItems.Count > 1 && AllItemsNew(rowBuildingUTSEItems) == true)
        //                requestBuildingUTSE.action = "I";
        //            requestBuildingUTSE.strap = propertyID;
        //            requestBuildingUTSE.userName = rowBuildingUTSEItems.First().ModifiedBy;

        //            //// Get PKs
        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            //string dataStr = DataByName(rowBuildingUTSEItems, "bld_num");
        //            //requestBuildingUTSE.bld_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingUTSE.bld_num <= 0)
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "bld_num").ToList().First().value;
        //            //    requestBuildingUTSE.bld_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}

        //            //dataStr = DataByName(rowBuildingUTSEItems, "id_num");
        //            //requestBuildingUTSE.id_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingUTSE.id_num <= 0 && (requestBuildingUTSE.action == "M" || requestBuildingUTSE.action == "D"))
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "id_num").ToList().First().value;
        //            //    requestBuildingUTSE.id_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}

        //            if (requestBuildingUTSE.action == "M" || requestBuildingUTSE.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingUTSEItems.First().List_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingUTSE.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingUTSEItems.First().List_Primary_Column_Values, "id_num");
        //                if (strVal != null)
        //                    requestBuildingUTSE.id_num = Convert.ToInt32(strVal);
        //            }

        //            if (requestBuildingUTSE.action == "I" && requestBuildingUTSE.bld_num == null)
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingUTSEItems.First().List_Building_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingUTSE.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingUTSEItems.First().List_Building_Primary_Column_Values, "num");
        //                if (strVal != null && requestBuildingUTSE.bld_num == null)
        //                    requestBuildingUTSE.bld_num = Convert.ToInt32(strVal);

        //                if (requestBuildingUTSE.bld_num == null)
        //                {
        //                    //for new inserted building 
        //                    ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, rowBuildingUTSEItems.First().Building_UID);
        //                    if (bSaved != null && bSaved.num.GetValueOrDefault() != 0)
        //                        requestBuildingUTSE.bld_num = bSaved.num;
        //                }

        //            }


        //            string dataStr = null;
        //            if (requestBuildingUTSE.bld_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingUTSEItems, "bld_num");
        //                requestBuildingUTSE.bld_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }
        //            if (requestBuildingUTSE.id_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingUTSEItems, "id_num");
        //                requestBuildingUTSE.id_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            dataStr = DataByName(rowBuildingUTSEItems, "tp"); requestBuildingUTSE.tp = dataStr;
        //            dataStr = DataByName(rowBuildingUTSEItems, "cd"); requestBuildingUTSE.cd = dataStr;
        //            dataStr = DataByName(rowBuildingUTSEItems, "uts"); requestBuildingUTSE.uts = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;

        //            DataAccessV3.sp_ilaBld_ut_seV3(requestBuildingUTSE);

        //            // rowBuildingUTSEItems
        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowBuildingUTSEItems, 100);
        //            UpdateCAMADataItem(rowBuildingUTSEItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}

        //public static void UploadBuildingIdxV3(List<ilaBuildingV3> buildingsSaved, List<UploadDatumV3> buildingIdxItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = buildingIdxItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowBuildingIdxItems = buildingIdxItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaBuildingIdxV3 requestBuildingIdx = new ilaBuildingIdxV3();
        //            requestBuildingIdx.mode = "NOCAP";
        //            if (rowBuildingIdxItems.Count > 0 && rowBuildingIdxItems.First() != null && rowBuildingIdxItems.First().UpdateType != null)
        //            {
        //                switch (rowBuildingIdxItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestBuildingIdx.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestBuildingIdx.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestBuildingIdx.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestBuildingIdx.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            requestBuildingIdx.action = rowBuildingIdxItems.First().RowOperation;
        //            if (requestBuildingIdx.action == "U")
        //                requestBuildingIdx.action = "M";
        //            if (rowBuildingIdxItems.Count > 1 && AllItemsNew(rowBuildingIdxItems) == true)
        //                requestBuildingIdx.action = "I";
        //            requestBuildingIdx.strap = propertyID;
        //            requestBuildingIdx.userName = rowBuildingIdxItems.First().ModifiedBy;

        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            //string dataStr = DataByName(rowBuildingIdxItems, "bld_num");
        //            //requestBuildingIdx.bld_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingIdx.bld_num <= 0)
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "bld_num").ToList().First().value;
        //            //    requestBuildingIdx.bld_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}
        //            //dataStr = DataByName(rowBuildingIdxItems, "ln_num");
        //            //requestBuildingIdx.ln_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingIdx.ln_num <= 0 && (requestBuildingIdx.action == "M" || requestBuildingIdx.action == "D"))
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "ln_num").ToList().First().value;
        //            //    requestBuildingIdx.ln_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}

        //            if (requestBuildingIdx.action == "M" || requestBuildingIdx.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingIdxItems.First().List_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingIdx.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingIdxItems.First().List_Primary_Column_Values, "ln_num");
        //                if (strVal != null)
        //                    requestBuildingIdx.ln_num = Convert.ToInt32(strVal);
        //            }

        //            if (requestBuildingIdx.action == "I" && requestBuildingIdx.bld_num == null)
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingIdxItems.First().List_Building_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingIdx.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingIdxItems.First().List_Building_Primary_Column_Values, "num");
        //                if (strVal != null && requestBuildingIdx.bld_num == null)
        //                    requestBuildingIdx.bld_num = Convert.ToInt32(strVal);

        //                if (requestBuildingIdx.bld_num == null)
        //                {
        //                    //for new inserted building 
        //                    ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, rowBuildingIdxItems.First().Building_UID);
        //                    if (bSaved != null && bSaved.num.GetValueOrDefault() != 0)
        //                        requestBuildingIdx.bld_num = bSaved.num;
        //                }
        //            }

        //            string dataStr = null;
        //            if (requestBuildingIdx.bld_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingIdxItems, "bld_num");
        //                requestBuildingIdx.bld_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }
        //            if (requestBuildingIdx.ln_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingIdxItems, "ln_num");
        //                requestBuildingIdx.ln_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            dataStr = DataByName(rowBuildingIdxItems, "tp"); requestBuildingIdx.tp = dataStr;
        //            dataStr = DataByName(rowBuildingIdxItems, "adj"); requestBuildingIdx.adj = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;

        //            DataAccessV3.sp_ilaBld_idxV3(requestBuildingIdx);

        //            // rowBuildingIdxItems
        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowBuildingIdxItems, 100);
        //            UpdateCAMADataItem(rowBuildingIdxItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadBuildingDprAdjV3(List<ilaBuildingV3> buildingsSaved, List<UploadDatumV3> buildingDprAdjItems, string propertyID)
        //{
        //    try
        //    {
        //        // Group XFob items by the "RowPKFilter" and get the distinct PKs
        //        string[] rowPKs = buildingDprAdjItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadDatumV3> rowBuildingDprAdjItems = buildingDprAdjItems.Where(item => item.RowPKFilter == pk).ToList();

        //            ilaBuildingDprAdjV3 requestBuildingDprAdj = new ilaBuildingDprAdjV3();
        //            requestBuildingDprAdj.mode = "NOCAP";
        //            if (rowBuildingDprAdjItems.Count > 0 && rowBuildingDprAdjItems.First() != null && rowBuildingDprAdjItems.First().UpdateType != null)
        //            {
        //                switch (rowBuildingDprAdjItems.First().UpdateType.ToLower())
        //                {
        //                    case "maintenance":
        //                        requestBuildingDprAdj.mode = "MAINTENANCE";
        //                        break;
        //                    case "new":
        //                        requestBuildingDprAdj.mode = "NEW";
        //                        break;
        //                    case "demo":
        //                        requestBuildingDprAdj.mode = "DEMO";
        //                        break;
        //                    case "none":
        //                        requestBuildingDprAdj.mode = "NOCAP";
        //                        break;
        //                }
        //            }

        //            requestBuildingDprAdj.action = rowBuildingDprAdjItems.First().RowOperation;
        //            if (requestBuildingDprAdj.action == "U")
        //                requestBuildingDprAdj.action = "M";
        //            if (rowBuildingDprAdjItems.Count > 1 && AllItemsNew(rowBuildingDprAdjItems) == true)
        //                requestBuildingDprAdj.action = "I";
        //            requestBuildingDprAdj.strap = propertyID;
        //            requestBuildingDprAdj.userName = rowBuildingDprAdjItems.First().ModifiedBy;

        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);

        //            //string dataStr = DataByName(rowBuildingDprAdjItems, "bld_num");
        //            //requestBuildingDprAdj.bld_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingDprAdj.bld_num <= 0)
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "bld_num").ToList().First().value;
        //            //    requestBuildingDprAdj.bld_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}
        //            //dataStr = DataByName(rowBuildingDprAdjItems, "ln_num");
        //            //requestBuildingDprAdj.ln_num = dataStr != null ? int.Parse(dataStr) : 0;
        //            //if (requestBuildingDprAdj.ln_num <= 0 && (requestBuildingDprAdj.action == "M" || requestBuildingDprAdj.action == "D"))
        //            //{
        //            //    string strVal = pks.Where(i => i.key == "ln_num").ToList().First().value;
        //            //    requestBuildingDprAdj.ln_num = strVal == null ? 0 : int.Parse(strVal);
        //            //}

        //            if (requestBuildingDprAdj.action == "M" || requestBuildingDprAdj.action == "D")
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingDprAdjItems.First().List_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingDprAdj.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingDprAdjItems.First().List_Primary_Column_Values, "ln_num");
        //                if (strVal != null)
        //                    requestBuildingDprAdj.ln_num = Convert.ToInt32(strVal);
        //            }

        //            if (requestBuildingDprAdj.action == "I" && requestBuildingDprAdj.bld_num == null)
        //            {
        //                object strVal;
        //                strVal = GetRowPkColumnValue(rowBuildingDprAdjItems.First().List_Building_Primary_Column_Values, "bld_num");
        //                if (strVal != null)
        //                    requestBuildingDprAdj.bld_num = Convert.ToInt32(strVal);

        //                strVal = GetRowPkColumnValue(rowBuildingDprAdjItems.First().List_Building_Primary_Column_Values, "num");
        //                if (strVal != null && requestBuildingDprAdj.bld_num == null)
        //                    requestBuildingDprAdj.bld_num = Convert.ToInt32(strVal);

        //                if (requestBuildingDprAdj.bld_num == null)
        //                {
        //                    //for new inserted building 
        //                    ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, rowBuildingDprAdjItems.First().Building_UID);
        //                    if (bSaved != null && bSaved.num.GetValueOrDefault() != 0)
        //                        requestBuildingDprAdj.bld_num = bSaved.num;
        //                }
        //            }

        //            string dataStr = null;
        //            if (requestBuildingDprAdj.bld_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingDprAdjItems, "bld_num");
        //                requestBuildingDprAdj.bld_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }
        //            if (requestBuildingDprAdj.ln_num == null)
        //            {
        //                dataStr = DataByName(rowBuildingDprAdjItems, "ln_num");
        //                requestBuildingDprAdj.ln_num = dataStr != null ? int.Parse(dataStr) : (int?)null;
        //            }

        //            dataStr = DataByName(rowBuildingDprAdjItems, "tp"); requestBuildingDprAdj.tp = dataStr;
        //            dataStr = DataByName(rowBuildingDprAdjItems, "adj"); requestBuildingDprAdj.adj = dataStr != null ? decimal.Parse(dataStr) : (decimal?)null;
        //            dataStr = DataByName(rowBuildingDprAdjItems, "note"); requestBuildingDprAdj.note = dataStr;

        //            DataAccessV3.sp_ilabld_dpr_adjV3(requestBuildingDprAdj);

        //            // rowBuildingDprAdjItems
        //            // Update the CAMA Data status
        //            MarkDataItemStatus(rowBuildingDprAdjItems, 100);
        //            UpdateCAMADataItem(rowBuildingDprAdjItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadParcelImageV3(List<UploadMediaV3> imageItems, string propertyID, int TaxYear)
        //{
        //    try
        //    {
        //        // Group XFob items by the "DescNote" and get the distinct PKs
        //        string[] rowPKs = imageItems.Select(iu => iu.DescNote).Distinct().ToArray();

        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadMediaV3> rowImageItems = imageItems.Where(item => item.DescNote == pk).ToList();

        //            // Upload the images
        //            // Upload a row a time

        //            foreach (UploadMediaV3 imageItem in rowImageItems)
        //            {
        //                // Upload sketch image as the attachment
        //                string sketchImageString = imageItem.ImageData;
        //                string imageType = string.Empty;
        //                byte[] imageBlob = new byte[1];
        //                GetBlobAndType(sketchImageString, ref imageBlob, ref imageType);

        //                //string sn = propertyID + "_" + (imageItem.IsSketch == "1" ? "sketch" : "image") + "_" + imageItem.ModifiedBy;
        //                //sn += "_" + imageItem.DataValue;
        //                //sn += "_" + imageItem.DescNote;
        //                //string sn = "ILA" + imageItem.DataValue; // Requested by Keith to simplify the attachment names, 2022-06-01
        //                                                         //can't use DataValue in new version
        //                //string sn = "ILA" + propertyID.GetTrimValueOrEmpty() + "_" + imageItem.MediaIdStr.GetTrimValueOrEmpty();
        //                string sn = "ILA" + propertyID.GetTrimValueOrEmpty();
        //                sn += "_" + imageItem.MediaIdStr.GetTrimValueOrEmpty();
        //                if (TaxYear > 0)
        //                    sn += "_" + TaxYear.ToString();

        //                switch (imageType)
        //                {
        //                    case "image/jpeg":
        //                        sn += ".jpg";
        //                        imageBlob = Resize2Max250Kbytes(imageBlob);
        //                        imageBlob = AddWaterMark(imageBlob, imageItem.ModifiedDate.ToString("MMMM dd yyyy"));
        //                        break;
        //                    case "image/jpg":
        //                        sn += ".jpg";
        //                        imageBlob = Resize2Max250Kbytes(imageBlob);
        //                        imageBlob = AddWaterMark(imageBlob, imageItem.ModifiedDate.ToString("MMMM dd yyyy"));
        //                        break;
        //                    case "image/png":
        //                        imageBlob = ConvertPngToJpg(imageBlob); // Convert to jpg as customCAMA only accepts jpg
        //                        sn += ".jpg";
        //                        imageBlob = Resize2Max250Kbytes(imageBlob);
        //                        imageBlob = AddWaterMark(imageBlob, imageItem.ModifiedDate.ToString("MMMM dd yyyy"));
        //                        break;
        //                    case "image/tiff":
        //                        sn += ".tiff";
        //                        break;
        //                    case "application/pdf": // Resize to 250KB is not supported.
        //                        sn += ".pdf";
        //                        break;
        //                    case "application/json":
        //                        sn += ".json";
        //                        break;

        //                }

        //                UploadMediaAttachment(propertyID, imageItem, sn, null, imageBlob);

        //            }

        //            // rowImageItems
        //            // Update the CAMA Media status
        //            MarkMediaItemStatus(rowImageItems, 100);
        //            UpdateCAMAMediaItem(rowImageItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}
        //public static void UploadBuildingImageV3(List<ilaBuildingV3> buildingsSaved, List<UploadMediaV3> imageItems, string propertyID, int TaxYear)
        //{
        //    try
        //    {
        //        // Group RowPKFilter
        //        string[] rowPKs = imageItems.Select(iu => iu.RowPKFilter).Distinct().ToArray();

        //        // Upload a row a time
        //        foreach (string pk in rowPKs)
        //        {
        //            List<UploadMediaV3> rowImageItems = imageItems.Where(item => item.RowPKFilter == pk).ToList();

        //            //// Extract the building ID
        //            //List<ilaUploadPK> pks = ExtractRowPKs(pk);
        //            //int? buildingNum = null;
        //            //string strVal = pks.Where(i => i.key == "num").ToList().First().value;
        //            //buildingNum = strVal == null ? (int?)null : int.Parse(strVal);

        //            int? buildingNum = null;
        //            object strVal;
        //            strVal = GetRowPkColumnValue(imageItems.First().List_Primary_Column_Values, "num");
        //            if (strVal != null)
        //                buildingNum = Convert.ToInt32(strVal);

        //            if (buildingNum == null)
        //            {
        //                //for new inserted building 
        //                ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, imageItems.First().Building_UID);
        //                if (bSaved != null && bSaved.num.GetValueOrDefault() != 0)
        //                    buildingNum = bSaved.num;
        //            }

        //            // Upload the images

        //            foreach (UploadMediaV3 imageItem in rowImageItems)
        //            {
        //                // Upload sketch image as the attachment
        //                string sketchImageString = imageItem.ImageData;
        //                string imageType = string.Empty;
        //                byte[] imageBlob = new byte[1];
        //                GetBlobAndType(sketchImageString, ref imageBlob, ref imageType);

        //                //string sn = propertyID + "_" + (imageItem.IsSketch == "1" ? "sketch" : "image") + "_" + imageItem.ModifiedBy;
        //                //sn += "_" + imageItem.DataValue;
        //                //sn += "_" + imageItem.DescNote;
        //                //string sn = "ILA" + imageItem.DataValue;// Requested by Keith to simplify the attachment names, 2022-06-01
        //                //can't use DataValue with new Version
        //                //string sn = "ILA" + propertyID.GetTrimValueOrEmpty() + "_" + imageItem.MediaIdStr.GetTrimValueOrEmpty();
        //                string sn = "ILA" + propertyID.GetTrimValueOrEmpty();
        //                sn += "_" + imageItem.MediaIdStr.GetTrimValueOrEmpty();
        //                if (TaxYear > 0)
        //                    sn += "_" + TaxYear.ToString();

        //                switch (imageType)
        //                {
        //                    case "image/jpeg":
        //                        sn += ".jpg";
        //                        imageBlob = Resize2Max250Kbytes(imageBlob);
        //                        imageBlob = AddWaterMark(imageBlob, imageItem.ModifiedDate.ToString("MMMM dd yyyy"));
        //                        break;
        //                    case "image/jpg":
        //                        sn += ".jpg";
        //                        imageBlob = Resize2Max250Kbytes(imageBlob);
        //                        imageBlob = AddWaterMark(imageBlob, imageItem.ModifiedDate.ToString("MMMM dd yyyy"));
        //                        break;
        //                    case "image/png":
        //                        imageBlob = ConvertPngToJpg(imageBlob); // Convert to jpg as customCAMA only accepts jpg
        //                        sn += ".jpg";
        //                        imageBlob = Resize2Max250Kbytes(imageBlob);
        //                        imageBlob = AddWaterMark(imageBlob, imageItem.ModifiedDate.ToString("MMMM dd yyyy"));
        //                        break;
        //                    case "image/tiff":
        //                        sn += ".tiff";
        //                        break;
        //                    case "application/pdf":
        //                        sn += ".pdf"; // Resize to 250KB is not supported
        //                        break;
        //                    case "application/json":
        //                        sn += ".json";
        //                        break;

        //                }

        //                // Load to the database
        //                UploadMediaAttachment(propertyID, imageItem, sn, buildingNum, imageBlob);
        //            }

        //            // Update the CAMA Media status
        //            MarkMediaItemStatus(rowImageItems, 100);
        //            UpdateCAMAMediaItem(rowImageItems);
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}


        //public static string DataByName(List<UploadDatumV3> dataItems, string columnName)
        //{
        //    IEnumerable<UploadDatumV3> matchedItems = dataItems.Where(i => i.TargetColumn.ToUpper() == columnName.ToUpper());
        //    if (matchedItems == null || matchedItems.Count() <= 0)
        //        return null;

        //    string rtnString = matchedItems.ToArray().First().DataValue;
        //    if (rtnString == string.Empty && matchedItems.ToArray().First().TargetColumnType.ToLower().Contains("char") == false)
        //        rtnString = null; // only applicable to the None "varchar", "char", "nchar" type, since they could have valid empty string (notes deleted)

        //    // Special case for the grade column in xfob table
        //    if (rtnString == string.Empty && matchedItems.ToArray().First().TargetTable.ToLower() == "xfob".ToLower()
        //        && matchedItems.ToArray().First().TargetColumn.ToLower() == "grade".ToLower() && matchedItems.ToArray().First().TargetColumnType.ToLower().Contains("char") == true)
        //        rtnString = null; // In system_settings, it is "int_value", but in xfob, it is char(4)

        //    return rtnString;
        //}

        public static bool AllItemsNew(List<UploadDatumV3> dataItems)
        {
            bool rtnAllitemsNew = true;
            foreach (UploadDatumV3 i in dataItems)
            {
                if (i.ItemOperation != "I")
                {
                    rtnAllitemsNew = false;
                    break;
                }
            }

            return rtnAllitemsNew;
        }

        public static void LogUploadUpdatesV3(ilaUploadV3 requestUploadV3, string requestBody, string requestBodyBasic)
        {
            if (requestBody == null)
                return;

            try
            {
                // to ilaCAMAUpdates
                DataAccessV3.ilaInsertCAMAUpdatesV3(requestUploadV3, requestBody, requestBodyBasic);

                // to ilaCAMADataUpdates
                if (requestUploadV3.dataV3 != null)
                {
                    foreach (UploadDatumV3 dataItem in requestUploadV3.dataV3)
                    {
                        DataAccessV3.ilaInsertCAMADataUpdatesV3(requestUploadV3, dataItem, requestBody);
                    }
                }

                // to ilaCAMAMediaUpdates
                if (requestUploadV3.mediaV3 != null)
                {
                    foreach (UploadMediaV3 mediaItem in requestUploadV3.mediaV3)
                    {
                        DataAccessV3.ilaInsertCAMAMediaUpdatesV3(requestUploadV3, mediaItem, requestBody);
                    }
                }

            }
            catch (Exception ex)
            {
                throw ex;
            }

        }
        public static void MarkDataItemStatus(List<UploadDatumV3> dataItems, int statusID)
        {
            // Uploaded every item to the database sucessfully
            foreach (UploadDatumV3 dataItem in dataItems)
            {
                dataItem.statusID = statusID;
            }
        }
        public static void MarkMediaItemStatus(List<UploadMediaV3> mediaItems, int statusID)
        {
            // Uploaded every item to the database sucessfully
            foreach (UploadMediaV3 mediaItem in mediaItems)
            {
                mediaItem.statusID = statusID;
            }
        }

        //public static void UpdateCAMADataItem(List<UploadDatumV3> datesItems)
        //{
        //    // Update the CAMA Data status

        //    // Uploaded every item to the database sucessfully
        //    foreach (UploadDatumV3 dataItem in datesItems)
        //    {
        //        DataAccessV3.sp_ilaUpdateCAMADataStatusV3(dataItem);
        //    }
        //}
        //public static void UpdateCAMAMediaItem(List<UploadMediaV3> mediaItems)
        //{
        //    // Update the CAMA Data status

        //    // Uploaded every item to the database sucessfully
        //    foreach (UploadMediaV3 mediaItem in mediaItems)
        //    {
        //        DataAccessV3.sp_ilaUpdateCAMAMediaStatusV3(mediaItem);
        //    }
        //}

        //public static void UpdateCAMADataBldSavedID(List<ilaBuildingV3> buildingsSaved, List<UploadDatumV3> datesItems)
        //{
        //    foreach (UploadDatumV3 dataItem in datesItems)
        //    {
        //        //for new inserted building 
        //        ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, dataItem.Building_UID);
        //        if (bSaved != null)
        //            dataItem.Bld_Saved_Ret_ID = bSaved.num;

        //        DataAccessV3.sp_ilaUpdateCAMADataBldSavedIDV2(dataItem);
        //    }
        //}
        //public static void UpdateCAMAMediaBldSavedID(List<ilaBuildingV3> buildingsSaved, List<UploadMediaV3> mediaItems)
        //{
        //    foreach (UploadMediaV3 mediaItem in mediaItems)
        //    {
        //        //for new inserted building 
        //        ilaBuildingV3 bSaved = GetMatchingBuildingSavedData(buildingsSaved, mediaItem.Building_UID);
        //        if (bSaved != null)
        //            mediaItem.Bld_Saved_Ret_ID = bSaved.num;

        //        DataAccessV3.sp_ilaUpdateCAMAMediaBldSavedIDV2(mediaItem);
        //    }
        //}


        public static byte[] Resize2Max250Kbytes(byte[] byteImageIn)
        {
            byte[] currentByteImageArray = byteImageIn;
            double scale = 1f;

            MemoryStream inputMemoryStream = new MemoryStream(byteImageIn);
            Image fullsizeImage = Image.FromStream(inputMemoryStream);

            while (currentByteImageArray.Length > 250000)
            {
                Bitmap fullSizeBitmap = new Bitmap(fullsizeImage, new Size((int)(fullsizeImage.Width * scale), (int)(fullsizeImage.Height * scale)));
                MemoryStream resultStream = new MemoryStream();

                fullSizeBitmap.Save(resultStream, fullsizeImage.RawFormat);

                currentByteImageArray = resultStream.ToArray();
                resultStream.Dispose();
                resultStream.Close();

                scale *= 0.7f;
            }

            return currentByteImageArray;
        }
        public static byte[] AddWaterMark(byte[] byteImageIn, string watermarkText)
        {
            byte[] currentByteImageArray = byteImageIn;
            MemoryStream ms = new MemoryStream(byteImageIn);

            System.Drawing.Image img = System.Drawing.Image.FromStream(ms);
            Graphics gr = Graphics.FromImage(img);

            gr.FillRectangle(Brushes.Black, 0, img.Height - 20, img.Width, 20);
            gr.DrawString(watermarkText, new Font("Arial", 12f), Brushes.White, 2, img.Height - 18);

            MemoryStream outputStream = new MemoryStream();
            img.Save(outputStream, ImageFormat.Jpeg);

            currentByteImageArray = outputStream.ToArray();
            outputStream.Dispose();
            outputStream.Close();

            return currentByteImageArray;
        }

        //private static byte[] AddWaterMark(byte[] byteImageIn, string watermarkText )
        //{
        //    byte[] currentByteImageArray = byteImageIn;
        //    MemoryStream ms = new MemoryStream(byteImageIn);

        //    System.Drawing.Image img = System.Drawing.Image.FromStream(ms);
        //    Graphics gr = Graphics.FromImage(img);
        //    Font font = new Font("Tahoma", (float)20);
        //    Color color = Color.FromArgb(50, 241, 235, 105);
        //    double tangent = (double)img.Height / (double)img.Width;
        //    double angle = Math.Atan(tangent) * (180 / Math.PI);
        //    double halfHypotenuse = Math.Sqrt((img.Height * img.Height) + (img.Width * img.Width)) / 2;
        //    double sin, cos, opp1, adj1, opp2, adj2;

        //    for (int i = 100; i > 0; i--)
        //    {
        //        font = new Font("Tahoma", i, FontStyle.Bold);
        //        SizeF sizef = gr.MeasureString(watermarkText, font, int.MaxValue);

        //        sin = Math.Sin(angle * (Math.PI / 180));
        //        cos = Math.Cos(angle * (Math.PI / 180));
        //        opp1 = sin * sizef.Width;
        //        adj1 = cos * sizef.Height;
        //        opp2 = sin * sizef.Height;
        //        adj2 = cos * sizef.Width;

        //        if (opp1 + adj1 < img.Height && opp2 + adj2 < img.Width)
        //            break;
        //        //
        //    }

        //    StringFormat stringFormat = new StringFormat();
        //    stringFormat.Alignment = StringAlignment.Center;
        //    stringFormat.LineAlignment = StringAlignment.Center;

        //    gr.SmoothingMode = SmoothingMode.AntiAlias;
        //    gr.RotateTransform((float)angle);
        //    gr.DrawString(watermarkText, font, new SolidBrush(color), new Point((int)halfHypotenuse, 0), stringFormat);

        //    MemoryStream outputStream = new MemoryStream();
        //    img.Save(outputStream, ImageFormat.Jpeg);

        //    currentByteImageArray = outputStream.ToArray();
        //    outputStream.Dispose();
        //    outputStream.Close();

        //    return currentByteImageArray;
        //}

        public static byte[] ConvertPngToJpg(byte[] pngByteArray)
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

        public static byte[] ConvertPngToEmf(byte[] pngByteArray)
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
                        using (var img = new Metafile(outStream, g.GetHdc()))
                        {
                            using (var ig = Graphics.FromImage(img))
                                ig.DrawImageUnscaled(imageStream, 0, 0);
                        }
                    }

                    returnValue = outStream.ToArray();
                }
            }

            return returnValue;
        }
        public static byte[] ConvertJpgToEmf(byte[] jpgByteArray)
        {
            byte[] returnValue = null;
            using (var inStream = new MemoryStream(jpgByteArray))
            {
                using (var outStream = new MemoryStream())
                {
                    var imageStream = Image.FromStream(inStream);
                    Bitmap bmp = new Bitmap(imageStream.Width, imageStream.Height);
                    using (var g = Graphics.FromImage(bmp))
                    {
                        using (var img = new Metafile(outStream, g.GetHdc()))
                        {
                            using (var ig = Graphics.FromImage(img))
                                ig.DrawImageUnscaled(imageStream, 0, 0);
                        }
                    }

                    returnValue = outStream.ToArray();
                }
            }

            return returnValue;
        }

        // This Code is from http://stackoverflow.com/questions/1080442/how-to-convert-an-stream-into-a-byte-in-c
        public static byte[] StreamToByteArray(Stream stream)
        {
            long originalPosition = stream.Position;
            stream.Position = 0;

            try
            {
                byte[] readBuffer = new byte[4096];

                int totalBytesRead = 0;
                int bytesRead;

                while ((bytesRead = stream.Read(readBuffer, totalBytesRead, readBuffer.Length - totalBytesRead)) > 0)
                {
                    totalBytesRead += bytesRead;

                    if (totalBytesRead == readBuffer.Length)
                    {
                        int nextByte = stream.ReadByte();
                        if (nextByte != -1)
                        {
                            byte[] temp = new byte[readBuffer.Length * 2];
                            Buffer.BlockCopy(readBuffer, 0, temp, 0, readBuffer.Length);
                            Buffer.SetByte(temp, totalBytesRead, (byte)nextByte);
                            readBuffer = temp;
                            totalBytesRead++;
                        }
                    }
                }

                byte[] buffer = readBuffer;
                if (readBuffer.Length != totalBytesRead)
                {
                    buffer = new byte[totalBytesRead];
                    Buffer.BlockCopy(readBuffer, 0, buffer, 0, totalBytesRead);
                }
                return buffer;
            }
            finally
            {
                stream.Position = originalPosition;
            }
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

        public static string ResizeImageBase64String(string imageDataBase64String)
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

        // "data:image/png;base64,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"
        public static string GetBlobAndType(string base64String, ref byte[] blob, ref string imageType)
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

        public static string Base64Encode(string plainText)
        {
            var plainTextBytes = System.Text.Encoding.UTF8.GetBytes(plainText);
            return System.Convert.ToBase64String(plainTextBytes);
        }

        public static string Base64Decode(string base64EncodedData)
        {
            var base64EncodedBytes = System.Convert.FromBase64String(base64EncodedData);
            return System.Text.Encoding.UTF8.GetString(base64EncodedBytes);
        }
        public static string MediaByName(List<UploadMedia> mediaItems, string columnName)
        {
            IEnumerable<UploadMedia> matchedItems = mediaItems.Where(i => i.TargetColumn.ToLower() == columnName.ToLower());
            if (matchedItems == null || matchedItems.Count() <= 0)
                return null;

            string rtnString = matchedItems.ToArray().First().DataValue;
            if (rtnString == string.Empty)
                rtnString = null;

            return rtnString;
        }

        public static string GetAreaTraverseString(UploadMediaV3 sketchItem, string capMode)
        {
            string areaString = "";
            // Get the area traverse string
            if (sketchItem.DescType == "4")
            {
                List<ApexAreaStringV3> apexAreaStringList = JsonConvert.DeserializeObject<ApexAreaStringV3[]>(sketchItem.DescString).ToList();
                //string areaString = "";
                foreach (ApexAreaStringV3 apexstring in apexAreaStringList)
                {
                    string polygonUpdateType = "none";
                    for (int i = 0; i < apexstring.Tags.Length; i++)
                    {
                        if (apexstring.Tags[i].Length >= 2 && apexstring.Tags[i][0].ToLower() == "updatetype")
                        {
                            polygonUpdateType = apexstring.Tags[i][1].ToLower();
                        }
                    }

                    switch (polygonUpdateType)
                    {
                        case "none":
                            areaString = areaString + apexstring.Code + "(" + apexstring.NetArea + " P" + apexstring.Perimeter + ")\n";
                            break;
                        case "maintenance":
                            if ((capMode.ToLower() == "new") || (capMode.ToLower() == "maintenance"))
                                areaString = areaString + apexstring.Code + "(" + apexstring.NetArea + " P" + apexstring.Perimeter + ")\n";
                            break;
                        case "new":
                            if (capMode.ToLower() == "new")
                                areaString = areaString + apexstring.Code + "(" + apexstring.NetArea + " P" + apexstring.Perimeter + ")\n";
                            break;
                    }

                }
                areaString = areaString + ".";
                //requestBuilding.trav = areaString;
            }
            return areaString;
        }

        //public static void UploadApexMedia(string propertyID, UploadMediaV3 mediaItem, string fileName, int? buildingNum, byte[] imageBlob)
        //{
        //    string fileFullpath = "";

        //    try
        //    {
        //        // Get the file full path
        //        PathInfoV3 pi = DataAccessV3.sp_ilaGetPathInfoV3(propertyID);

        //        string pathInfo = pi.pathInfo;
        //        string rootPath = pi.rootPath;
        //        string strap = pi.strap;

        //        // Assemble file full path
        //        fileFullpath = "";

        //        // Example: pathInfo(5,6,\,3,4,\,1,2,\,7,8,9,\,10,11,12,13,14,15,\,16,17,18,19,20,21)
        //        //          rootPath(\\propdatacloud\g$\CAMAFoto)
        //        string[] pathInfoSegs = pathInfo.Split('\\');
        //        foreach (string ps in pathInfoSegs)
        //        {
        //            string subFolder = "";
        //            string[] psSegs = ps.Split(',');
        //            foreach (string s in psSegs)
        //            {
        //                if (s == string.Empty || s.Trim() == string.Empty)
        //                    continue;

        //                subFolder += strap.Substring((int.Parse(s) - 1), 1);
        //            }

        //            fileFullpath += "\\" + subFolder;
        //        }

        //        // (\\propdatacloud\g$\CAMAFoto\32\30\20\9U1\000000\000350\0772852240_image_Hillsborough Test1_22172398.pdf)
        //        fileFullpath = rootPath + fileFullpath + "\\" + fileName;

        //        // Save to file to the server
        //        string folder = Path.GetDirectoryName(fileFullpath);
        //        bool exists = System.IO.Directory.Exists(folder);
        //        if (!exists)
        //            System.IO.Directory.CreateDirectory(folder);
        //        File.WriteAllBytes(fileFullpath, imageBlob);
        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}

        //public static void UploadMediaAttachment(string propertyID, UploadMediaV3 mediaItem, string fileName, int? buildingNum, byte[] imageBlob)
        //{
        //    string fileFullpath = "";
        //    int fileSize = 0;

        //    try
        //    {
        //        // Get the file full path
        //        PathInfoV3 pi = DataAccessV3.sp_ilaGetPathInfoV3(propertyID);

        //        string pathInfo = pi.pathInfo;
        //        string rootPath = pi.rootPath;
        //        string strap = pi.strap;

        //        // Assemble file full path
        //        fileFullpath = "";

        //        // Example: pathInfo(5,6,\,3,4,\,1,2,\,7,8,9,\,10,11,12,13,14,15,\,16,17,18,19,20,21)
        //        //          rootPath(\\propdatacloud\g$\CAMAFoto)
        //        string[] pathInfoSegs = pathInfo.Split('\\');
        //        foreach (string ps in pathInfoSegs)
        //        {
        //            string subFolder = "";
        //            string[] psSegs = ps.Split(',');
        //            foreach (string s in psSegs)
        //            {
        //                if (s == string.Empty || s.Trim() == string.Empty)
        //                    continue;

        //                subFolder += strap.Substring((int.Parse(s) - 1), 1);
        //            }

        //            fileFullpath += "\\" + subFolder;
        //        }

        //        // (\\propdatacloud\g$\CAMAFoto\32\30\20\9U1\000000\000350\0772852240_image_Hillsborough Test1_22172398.pdf)
        //        fileFullpath = rootPath + fileFullpath + "\\" + fileName;

        //        // Save to file to the server
        //        string folder = Path.GetDirectoryName(fileFullpath);
        //        bool exists = System.IO.Directory.Exists(folder);
        //        if (!exists)
        //            System.IO.Directory.CreateDirectory(folder);
        //        File.WriteAllBytes(fileFullpath, imageBlob);

        //        // Get the media size from the imageBlob, it is the decoded from the Base64 data already
        //        fileSize = (int)((double)imageBlob.Length / 1024.0 + 0.5);

        //        // Load to the database
        //        DataAccessV3.sp_ilaAttachmentV3(mediaItem, propertyID, buildingNum, fileName, fileFullpath, fileSize);

        //    }
        //    catch (Exception ex)
        //    {
        //        throw ex;
        //    }
        //}


        public static string ConvertToBasicJson(ilaUploadV3 rtnRequestUploadV3)
        {
            JObject JO_Root = new JObject();
            try
            {
                JO_Root.Add(new JProperty("propertyID", rtnRequestUploadV3.propertyID));
                JO_Root.Add(new JProperty("userName", rtnRequestUploadV3.userName));
                JO_Root.Add(new JProperty("modifiedDate", rtnRequestUploadV3.ModifiedDate.ToString("yyyy-MM-dd HH:mm:ss")));

                if (rtnRequestUploadV3.dataV3 != null)
                {
                    JArray JA = new JArray();
                    foreach (UploadDatumV3 di in rtnRequestUploadV3.dataV3.OrderBy(x => x.TargetTable.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.TargetColumn.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.Building_UID.GetValueOrDefault())
                                                                          .ThenBy(x => x.BuildingRowPKFilter.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.SParentHashKeyRow.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.RowPKFilter.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.TargetFilter.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.RowOperation.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.ItemOperation.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.UpdateType.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.TargetColumnType.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.DataValue.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.DataValue_old.GetTrimValueOrEmpty())
                                                                        )
                    {

                        JObject JO = new JObject();

                        JO.Add(new JProperty("modifiedBy", di.ModifiedBy));
                        JO.Add(new JProperty("modifiedDate", di.ModifiedDate.ToString("yyyy-MM-dd HH:mm:ss")));
                        JO.Add(new JProperty("targetTable", di.TargetTable));
                        JO.Add(new JProperty("targetColumn", di.TargetColumn));
                        JO.Add(new JProperty("targetColumnType", di.TargetColumnType));
                        JO.Add(new JProperty("dataValue", di.DataValue));
                        JO.Add(new JProperty("dataValue_old", di.DataValue_old));
                        JO.Add(new JProperty("targetFilter", di.TargetFilter));
                        JO.Add(new JProperty("rowPKFilter", di.RowPKFilter));
                        JO.Add(new JProperty("rowOperation", di.RowOperation));
                        JO.Add(new JProperty("itemOperation", di.ItemOperation));
                        JO.Add(new JProperty("updateType", di.UpdateType));
                        JO.Add(new JProperty("buildingRowPKFilter", di.BuildingRowPKFilter));
                        JO.Add(new JProperty("building_UID", di.Building_UID));
                        JO.Add(new JProperty("sparentHashKeyRow", di.SParentHashKeyRow));

                        JA.Add(JO);
                    }
                    JO_Root.Add(new JProperty("data", JA));
                }

                if (rtnRequestUploadV3.mediaV3 != null)
                {
                    JArray JA = new JArray();
                    foreach (UploadMediaV3 mi in rtnRequestUploadV3.mediaV3.OrderBy(x => x.TargetTable.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.TargetColumn.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.Building_UID.GetValueOrDefault())
                                                                          .ThenBy(x => x.BuildingRowPKFilter.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.SParentHashKeyRow.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.RowPKFilter.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.TargetFilter.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.RowOperation.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.ItemOperation.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.UpdateType.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.TargetColumnType.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.DataValue.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.DataValue_old.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.DescType.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.DescNote.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.IsSketch.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.MediaIdStr.GetTrimValueOrEmpty())
                                                                          .ThenBy(x => x.ImageData.GetTrimValueOrEmpty())
                                                                        )
                    {

                        JObject JO = new JObject();

                        JO.Add(new JProperty("modifiedBy", mi.ModifiedBy));
                        JO.Add(new JProperty("modifiedDate", mi.ModifiedDate.ToString("yyyy-MM-dd HH:mm:ss")));
                        JO.Add(new JProperty("targetTable", mi.TargetTable));
                        JO.Add(new JProperty("targetColumn", mi.TargetColumn));
                        JO.Add(new JProperty("targetColumnType", mi.TargetColumnType));
                        JO.Add(new JProperty("dataValue", mi.DataValue));
                        JO.Add(new JProperty("dataValue_old", mi.DataValue_old));
                        JO.Add(new JProperty("targetFilter", mi.TargetFilter));
                        JO.Add(new JProperty("rowPKFilter", mi.RowPKFilter));
                        JO.Add(new JProperty("rowOperation", mi.RowOperation));
                        JO.Add(new JProperty("itemOperation", mi.ItemOperation));
                        JO.Add(new JProperty("updateType", mi.UpdateType));
                        JO.Add(new JProperty("buildingRowPKFilter", mi.BuildingRowPKFilter));
                        JO.Add(new JProperty("building_UID", mi.Building_UID));
                        JO.Add(new JProperty("sparentHashKeyRow", mi.SParentHashKeyRow));
                        JO.Add(new JProperty("descType", mi.DescType));
                        JO.Add(new JProperty("descString", mi.DescString));
                        JO.Add(new JProperty("descNote", mi.DescNote));
                        JO.Add(new JProperty("imageData", mi.ImageData));
                        JO.Add(new JProperty("ssSketch", mi.IsSketch));
                        JO.Add(new JProperty("mediaIdStr", mi.MediaIdStr));

                        JA.Add(JO);
                    }
                    JO_Root.Add(new JProperty("media", JA));
                }
            }
            catch (Exception ex)
            {
                throw new Exception(ex.InnerException != null ? ex.InnerException.Message : ex.Message);
            }
            return JO_Root.ToString(Formatting.None);
        }


    }
}
