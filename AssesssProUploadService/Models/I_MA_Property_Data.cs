using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    public interface I_MA_ParcelHeader : I_ParcelHeader
    {
    }
    public interface I_MA_Category : I_Category
    {
        bool? Category_OnOverview { get; set; }
        bool? Category_OnOverviewTop { get; set; }
        bool? Category_Condensed { get; set; }
        bool? Category_IsBuilding { get; set; }
        bool? Category_IsInsertOnly { get; set; }
        bool? Category_IsUpdateOnly { get; set; }
        string Category_PropertyType { get; set; }
        string Category_BldDefaultsJSON { get; set; }
        string Category_InputGroupConfig { get; set; }
    }

    public interface I_MA_Field : I_Field
    {
        string Field_LabelforMA { get; set; }
        bool? Field_ShowOnEdit { get; set; }
        bool? Field_MustConfirm { get; set; }
        int? Field_Dependency { get; set; }
        int? Field_GroupPopupOrder { get; set; }
    }

    public interface I_MA_PrimaryColumns : I_PrimaryColumns
    {
    }

    //public interface I_MA_buildingForeignKeyTableName
    //{
    //    string ParentTableName { get; set; }
    //    string ForeignTableName { get; set; }
    //}

    public interface I_MA_Value : I_Value
    {
        string labelforMA { get; set; }
    }

    //for MA post request
    public interface I_MA_Property_Update
    {
        Guid? Guid { get; set; }
        bool? Is_Changes { get; set; }
        string ProblemDescription { get; set; }
        string Status { get; set; }
        int? TaskID { get; set; }
        int? ApplicationID { get; set; }
        DateTime? Start_Date_Time { get; set; }
        DateTime? Finish_Date_Time { get; set; }
    }

    public interface I_MA_Property_Row_Value_Update
    {
        string SHashKeyRow { get; set; }
        Guid? Column_GUID { get; set; }
        string SourceTableName { get; set; }
        string Label { get; set; }
        string Label_For_MA { get; set; }
        string dataValue { get; set; }
        string dataValue_OLD { get; set; }
        string Action { get; set; }
        string UpdateType { get; set; }
    }


    public interface I_MA_Property_Group : I_Property_Group
    {
    }
    public interface I_MA_Property_Row : I_Property_Row
    {
    }
    public interface I_MA_Property_Row_Value : I_Property_Row_Value
    {
        string Label_For_MA { get; set; }
    }
    public interface I_MA_Property_Row_Value_Previous : I_Property_Row_Value_Previous
    {
    }

    public interface I_MA_Property_Building
    {
        long? ID { get; set; }
        string Action { get; set; }
        string SParentHashKeyRow { get; set; }
        string SourceTableName { get; set; }
        //long? Building_ID { get; set; }
    }

    ////for MA get request
    //public interface I_MA_Property_Group_GetR : I_Property_Group_GetR
    //{
    //}
    //public interface I_MA_Property_Row_GetR : I_Property_Row_GetR
    //{
    //}
    //public interface I_MA_Property_Row_Value_GetR : I_Property_Row_Value_GetR
    //{
    //    string Label_For_MA { get; set; }
    //}
    //public interface I_MA_Property_Building_GetR
    //{
    //    long? ID { get; set; }
    //    string Action { get; set; }
    //    string SParentHashKeyRow { get; set; }
    //    string SourceTableName { get; set; }
    //}


}