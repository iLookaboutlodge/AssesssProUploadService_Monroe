using AssessProUploadService.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    public class Primary_Column_Values_V2 : ICloneable, I_Primary_Column_Values_V2
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }

        [JsonProperty(PropertyName = "sourceColumnGUID")]
        public Guid? SourceColumnGUID { get; set; }
        [JsonProperty(PropertyName = "sourceColumnName")]
        public string SourceColumnName { get; set; }
        [JsonProperty(PropertyName = "sourceColumnValue")]
        public string SourceColumnValue { get; set; }
        [JsonProperty(PropertyName = "sourceColumnType")]
        public string SourceColumnType { get; set; }
    }

}