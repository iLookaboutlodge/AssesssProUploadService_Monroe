using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    public interface I_Primary_Column_Values_V2
    {
        Guid? SourceColumnGUID { get; set; }
        string SourceColumnName { get; set; }
        string SourceColumnValue { get; set; }
        string SourceColumnType { get; set; }
    }

    public interface I_SchemaColumn_V2
    {
        string Schema_SourceColumnType { get; set; }
    }

    public interface I_DataSchemaTable_V2
    {
        Guid Table_GUID { get; set; }
        string Table_Name { get; set; }
    }
    public interface I_DataSchemaColumn_V2
    {
        Guid Column_GUID { get; set; }
        string Column_Name { get; set; }
        string Source_Data_Type { get; set; }
    }
    public interface I_Action_Previous
    {
        int? Version { get; set; }
        string Action { get; set; }
    }

}