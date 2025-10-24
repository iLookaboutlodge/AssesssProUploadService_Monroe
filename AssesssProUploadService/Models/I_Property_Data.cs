using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    public interface I_ParcelHeader
    {
        string PropertyID { get; set; }
        //int? AssetID { get; set; }
        string PropertyClass { get; set; }
        double? Latitude { get; set; }
        double? Longitude { get; set; }
        string Neighborhood { get; set; }
        string DorCode { get; set; }
        string PC { get; set; }
        string Unit { get; set; }
        string StreetNumber { get; set; }
        string StreetName { get; set; }
        string StreetType { get; set; }
        string StreetDirection { get; set; }
        string City { get; set; }
        string Province { get; set; }
        string Country { get; set; }
        string PostalCode { get; set; }
        string OwnerName { get; set; }
        string OwnerUnit { get; set; }
        string OwnerStreetNumber { get; set; }
        string OwnerStreetName { get; set; }
        string OwnerStreetType { get; set; }
        string OwnerStreetDirection { get; set; }
        string OwnerCity { get; set; }
        string OwnerProvince { get; set; }
        string OwnerCountry { get; set; }
        string OwnerPostalCode { get; set; }
        string HomesteadPerc { get; set; }
        string Strap { get; set; }
        string UpdatedBy { get; set; }
        DateTime? UpdatedDate { get; set; }
        IList<string> ParcelID { get; set; }
    }

    public interface I_Category
    {
        Guid Category_GUID { get; set; }
        string Category_Name { get; set; }
        bool? Category_IsTable { get; set; }
        bool? Category_IsActive { get; set; }
        string Category_TabName { get; set; }
        //string Category_SourceTableName { get; set; }
        int? Category_GroupOrder { get; set; }
    }

    public interface I_Field
    {
        string Field_SourceColumnName { get; set; }
        bool? Field_Editable { get; set; }
        //int? Field_OptionFilterFieldId { get; set; }
        string Field_OptionFilterFieldId { get; set; }
        int? Field_MinLen { get; set; }
        int? Field_MaxLen { get; set; }
        Guid Field_SourceColumnGUID { get; set; }
        string Field_DataType { get; set; }
        int? Field_FieldOrder { get; set; }
        int? Field_Precision { get; set; }
        int? Field_Scale { get; set; }
        string Field_FieldType { get; set; }
        string Field_Description { get; set; }
        string Field_DefaultValue { get; set; }
        string Field_SourceTableName { get; set; }
    }

    public interface I_PrimaryColumns
    {
        Guid SourceColumn_GUID { get; set; }
        string SourceColumnName { get; set; }
    }

    public interface I_Value
    {
        string label { get; set; }
        string dataValue { get; set; }
        object dataValue_Obj { get; set; }
        string SHashKeyRow { get; set; }
        string SParentHashKeyRow { get; set; }
        string SForeignHashKeyRow { get; set; }
        bool? Is_Value_Found { get; set; }
    }

    public interface I_Property_Group
    {
        Guid? Group_GUID { get; set; }
        string Group_Label { get; set; }
        Boolean IsTable { get; set; }
        string UpdateType { get; set; }
        Boolean UnDelete { get; set; }
    }

    public interface I_Property_Row
    {
        int? Row_Seq { get; set; }
        string Action { get; set; }
    }

    public interface I_Property_Row_Value
    {
        string SHashKeyRow { get; set; }
        Guid? Column_GUID { get; set; }
        string SourceTableName { get; set; }
        string Label { get; set; }
        //string Label_For_MA { get; set; }
        string dataValue { get; set; }
        object dataValue_Obj { get; set; }
        string Action { get; set; }
        string UpdateType { get; set; }
        DateTime? UpdatedDate { get; set; }
    }

    public interface I_Property_Row_Value_Previous
    {
        int? Version { get; set; }
        string dataValue_OLD { get; set; }
        object dataValue_OLD_Obj { get; set; }
        DateTime? UpdatedDate { get; set; }
        string UpdateType { get; set; }
        string Action { get; set; }
        int? AccountID { get; set; }
    }

    ////Property Get Request is different
    //public interface I_Property_Group_GetR
    //{
    //    Guid? Group_GUID { get; set; }
    //    string Group_Label { get; set; }
    //}

    //public interface I_Property_Row_GetR
    //{
    //    int? Row_Seq { get; set; }
    //    //string SHashKeyRow { get; set; }
    //    string Action { get; set; }
    //}

    //public interface I_Property_Row_Value_GetR : I_Property_Row_Value_Previous
    //{
    //    string SHashKeyRow { get; set; }
    //    Guid? Column_GUID { get; set; }
    //    string SourceTableName { get; set; }
    //    string Label { get; set; }
    //    string dataValue { get; set; }
    //    //object dataValue_Obj { get; set; }
    //    string Action { get; set; }
    //    string UpdateType { get; set; }
    //}

}