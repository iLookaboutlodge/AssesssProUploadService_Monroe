using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    //public class MA_Property_Data_PostR_V2
    //{
    //    [JsonProperty(PropertyName = "updated")]
    //    public MA_Property_Data_Update_V2 updatedProperty { get; set; }
    //    [JsonProperty(PropertyName = "original")]
    //    public MA_Property_Data_All_GetR_V2 originalProperty_All { get; set; }
    //}

    public class MA_Property_Data_All_GetR_V2
    {
        [JsonProperty(PropertyName = "status")]
        public string Status { get; set; }
        [JsonProperty(PropertyName = "properties")]
        public IList<MA_Property_Data_GetR_V2> List_Properties { get; set; }
    }

    public class MA_Property_Data_GetR_V2
    {
        [JsonProperty(PropertyName = "parcelHeaders")]
        public MA_ParcelHeaderN ParcelHeader { get; set; }
        [JsonProperty(PropertyName = "importedDate")]
        public DateTime? ImportedDate { get; set; }
        [JsonProperty(PropertyName = "groups")]
        public IList<MA_Property_Group_V2> List_Groups { get; set; }
        [JsonProperty(PropertyName = "images")]
        public IList<Image_Data> List_Images { get; set; }
        [JsonProperty(PropertyName = "sketches")]
        public IList<Sketch_Data> List_Sketches { get; set; }
        [JsonProperty(PropertyName = "greenbelts")]
        public IList<Greenbelt_Data> List_Green_Belts { get; set; }
        [JsonProperty(PropertyName = "buildings")]
        public IList<MA_Property_Building_V2> List_Buildings { get; set; }
        [JsonProperty(PropertyName = "error")]
        public string Error { get; set; }
    }


    public class MA_Property_Group_V2 : ICloneable, I_MA_Property_Group
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }
        [JsonProperty(PropertyName = "groupGUID")]
        public Guid? Group_GUID { get; set; }
        [JsonProperty(PropertyName = "groupLabel")]
        public string Group_Label { get; set; }
        [JsonProperty(PropertyName = "rows")]
        public IList<MA_Property_Row_V2> List_Rows { get; set; }
        [JsonProperty(PropertyName = "isTable")]
        public Boolean IsTable { get; set; }
        [JsonProperty(PropertyName = "updateType")]
        public string UpdateType { get; set; }
        [JsonProperty(PropertyName = "undelete")]
        public Boolean UnDelete { get; set; }
    }

    public class MA_Property_Row_V2 : ICloneable, I_MA_Property_Row
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }
        [JsonProperty(PropertyName = "rowSeq")]
        public int? Row_Seq { get; set; }
        [JsonProperty(PropertyName = "action")]
        public string Action { get; set; }
        [JsonProperty(PropertyName = "action_OLD")]
        public IList<Action_Previous_V2> List_Action_Previous { get; set; }
        [JsonProperty(PropertyName = "rowValue")]
        public IList<MA_Property_Row_Value_V2> List_Row_Values { get; set; }
    }

    public class MA_Property_Row_Value_V2 : ICloneable, I_MA_Property_Row_Value, I_SchemaColumn_V2
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }
        [JsonProperty(PropertyName = "hashkeyRow")]
        public string SHashKeyRow { get; set; }
        [JsonProperty(PropertyName = "primaryColumnValues")]
        public IList<Primary_Column_Values_V2> List_Primary_Column_Values { get; set; }
        [JsonProperty(PropertyName = "columnID")]
        public Guid? Column_GUID { get; set; }
        [JsonProperty(PropertyName = "sourceTableName")]
        public string SourceTableName { get; set; }
        [JsonProperty(PropertyName = "label")]
        public string Label { get; set; }
        [JsonProperty(PropertyName = "LabelforMA")]
        public string Label_For_MA { get; set; }
        [JsonProperty(PropertyName = "sourceColumnType")]
        public string Schema_SourceColumnType { get; set; }
        [JsonProperty(PropertyName = "value")]
        public string dataValue { get; set; }
        [JsonIgnore]
        public object dataValue_Obj { get; set; }
        [JsonProperty(PropertyName = "value_OLD")]
        public IList<MA_Property_Row_Value_Previous_V2> List_Row_Values_Previous { get; set; }
        [JsonProperty(PropertyName = "action")]
        public string Action { get; set; }
        [JsonProperty(PropertyName = "updateType")]
        public string UpdateType { get; set; }
        [JsonProperty(PropertyName = "updatedDate")]
        public DateTime? UpdatedDate { get; set; }
    }

    public class MA_Property_Row_Value_Previous_V2 : ICloneable, I_MA_Property_Row_Value_Previous
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }

        [JsonProperty(PropertyName = "version")]
        public int? Version { get; set; }
        [JsonProperty(PropertyName = "value")]
        public string dataValue_OLD { get; set; }
        [JsonIgnore]
        public object dataValue_OLD_Obj { get; set; }
        [JsonProperty(PropertyName = "updatedDate")]
        public DateTime? UpdatedDate { get; set; }
        [JsonProperty(PropertyName = "updateType")]
        public string UpdateType { get; set; }
        [JsonProperty(PropertyName = "action")]
        public string Action { get; set; }
        [JsonProperty(PropertyName = "accountID")]
        public int? AccountID { get; set; }
    }

    public class Action_Previous_V2 : ICloneable, I_Action_Previous
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }

        [JsonProperty(PropertyName = "version")]
        public int? Version { get; set; }
        [JsonProperty(PropertyName = "action")]
        public string Action { get; set; }
    }

    public class MA_Property_Building_V2 : ICloneable, I_MA_Property_Building
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }

        [JsonProperty(PropertyName = "ID")]
        public long? ID { get; set; }
        [JsonProperty(PropertyName = "action")]
        public string Action { get; set; }
        [JsonProperty(PropertyName = "action_OLD")]
        public IList<Action_Previous_V2> List_Action_Previous { get; set; }
        [JsonProperty(PropertyName = "parentHashKeyRow")]
        public string SParentHashKeyRow { get; set; }
        [JsonProperty(PropertyName = "primaryColumnValues")]
        public IList<Primary_Column_Values_V2> List_Primary_Column_Values { get; set; }
        [JsonProperty(PropertyName = "sourceTableName")]
        public string SourceTableName { get; set; }
        [JsonProperty(PropertyName = "groups")]
        public IList<MA_Property_Group_V2> List_Groups { get; set; }
        [JsonProperty(PropertyName = "images")]
        public IList<BuildingImage_Data> List_Images { get; set; }
        [JsonProperty(PropertyName = "sketches")]
        public IList<BuildingSketch_Data> List_Sketches { get; set; }
    }

}