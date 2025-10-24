using AssessProUploadService.Models;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    public class MA_ParcelHeaders
    {
        [JsonProperty(PropertyName = "parcelHeaders")]
        public MA_ParcelHeaderN ParcelHeader { get; set; }
    }

    public class MA_ParcelHeaderN : I_MA_ParcelHeader
    {
        [JsonProperty(PropertyName = "propertyID")]
        public string PropertyID { get; set; }
        //[JsonProperty(PropertyName = "assetID")]
        //public int? AssetID { get; set; }
        [JsonProperty(PropertyName = "propertyClass")]
        public string PropertyClass { get; set; }
        [JsonProperty(PropertyName = "latitude")]
        public double? Latitude { get; set; }
        [JsonProperty(PropertyName = "longitude")]
        public double? Longitude { get; set; }
        [JsonProperty(PropertyName = "neighborhood")]
        public string Neighborhood { get; set; }
        [JsonProperty(PropertyName = "dorCode")]
        public string DorCode { get; set; }
        [JsonProperty(PropertyName = "pc")]
        public string PC { get; set; }
        [JsonProperty(PropertyName = "unit")]
        public string Unit { get; set; }
        [JsonProperty(PropertyName = "streetNumber")]
        public string StreetNumber { get; set; }
        [JsonProperty(PropertyName = "streetName")]
        public string StreetName { get; set; }
        [JsonProperty(PropertyName = "streetType")]
        public string StreetType { get; set; }
        [JsonProperty(PropertyName = "streetDirection")]
        public string StreetDirection { get; set; }
        [JsonProperty(PropertyName = "city")]
        public string City { get; set; }
        [JsonProperty(PropertyName = "province")]
        public string Province { get; set; }
        [JsonProperty(PropertyName = "country")]
        public string Country { get; set; }
        [JsonProperty(PropertyName = "postalCode")]
        public string PostalCode { get; set; }
        [JsonProperty(PropertyName = "ownerName")]
        public string OwnerName { get; set; }
        [JsonProperty(PropertyName = "ownerUnit")]
        public string OwnerUnit { get; set; }
        [JsonProperty(PropertyName = "ownerStreetNumber")]
        public string OwnerStreetNumber { get; set; }
        [JsonProperty(PropertyName = "ownerStreetName")]
        public string OwnerStreetName { get; set; }
        [JsonProperty(PropertyName = "ownerStreetType")]
        public string OwnerStreetType { get; set; }
        [JsonProperty(PropertyName = "ownerStreetDirection")]
        public string OwnerStreetDirection { get; set; }
        [JsonProperty(PropertyName = "ownerCity")]
        public string OwnerCity { get; set; }
        [JsonProperty(PropertyName = "ownerProvince")]
        public string OwnerProvince { get; set; }
        [JsonProperty(PropertyName = "ownerCountry")]
        public string OwnerCountry { get; set; }
        [JsonProperty(PropertyName = "ownerPostalCode")]
        public string OwnerPostalCode { get; set; }
        [JsonProperty(PropertyName = "homesteadPerc")]
        public string HomesteadPerc { get; set; }
        [JsonProperty(PropertyName = "strap")]
        public string Strap { get; set; }
        [JsonProperty(PropertyName = "UpdatedBy")]
        public string UpdatedBy { get; set; }
        [JsonProperty(PropertyName = "UpdatedDate")]
        public DateTime? UpdatedDate { get; set; }
        [JsonProperty(PropertyName = "ParcelID")]
        public IList<string> ParcelID { get; set; }
    }

}