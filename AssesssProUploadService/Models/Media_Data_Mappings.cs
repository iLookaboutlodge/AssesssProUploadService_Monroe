using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace AssessProUploadService.Models
{
    public enum SketchType
    {
        None = 0,
        Image = 1,  //traverse.
        RapidSketch = 2,
        ApexSketchTWS = 3,
        ApexSketchAvX = 4,
        HBOGBP = 5,   //greenbelt 
        HBONTS = 6  //  HBO Note to self Picture
    }
    public class Image_Data
    {
        public int? customerID { get; set; }
        public string propertyID { get; set; }
        public int? sequenceNumber { get; set; }
        public string uri { get; set; }
        public int? mediaDescriptorTypeID { get; set; }     // 6: scribble images, 0: others
        public string mediaNotes { get; set; }
        public DateTime? dateAdded { get; set; }
        public int? isOverhead { get; set; }
        public string action { get; set; }
        //new added for integration
        public string base64String { get; set; }
        public string mediaId { get; set; }
        public Image_Data()
        {
            this.mediaDescriptorTypeID = 0;
        }
    }

    public class BuildingImage_Data
    {
        public int? customerID { get; set; }
        public string propertyID { get; set; }
        public string foreignHashKeyRow { get; set; }
        public int? sequenceNumber { get; set; }
        public string uri { get; set; }
        public int? mediaDescriptorTypeID { get; set; }      // 6: scribble images, 0: others
        public string mediaDescriptorString { get; set; }
        public string mediaNotes { get; set; }
        public string details { get; set; }
        public DateTime? dateAdded { get; set; }
        public string tag { get; set; }
        public bool? exterior { get; set; }
        public string action { get; set; }
        //new added for integration
        public string base64String { get; set; }
        public string mediaId { get; set; }
    }

    public class Sketch_Data
    {
        public int? customerID { get; set; }
        public string propertyID { get; set; }
        public int? sequenceNumber { get; set; }
        public string uri { get; set; }
        public int? mediaDescriptorTypeID { get; set; }     // '1. Traverse type', 2. 'Rapid Sketch', 3. 'Apex Sketch'
        public string mediaDescriptorString { get; set; }
        public string mediaNotes { get; set; }
        public string action { get; set; }
        //new added for integration
        public string base64String { get; set; }
        public string areaData { get; set; }
        public string mediaId { get; set; }
    }

    public class Greenbelt_Data
    {
        public int? customerID { get; set; }
        public string propertyID { get; set; }
        public int? sequenceNumber { get; set; }
        public string uri { get; set; }
        public int? mediaDescriptorTypeID { get; set; }     // 5 :  HBOGBP , hillsborough greenbelt
        public string mediaDescriptorString { get; set; }
        public string mediaNotes { get; set; }
        public DateTime? dateAdded { get; set; }
        public string action { get; set; }
        //new added for integration
        public string base64String { get; set; }
        public string mediaId { get; set; }

    }

    public class BuildingSketch_Data
    {
        public int? customerID { get; set; }
        public string propertyID { get; set; }
        public string foreignHashKeyRow { get; set; }
        public int? sequenceNumber { get; set; }
        public string uri { get; set; }
        public int? mediaDescriptorTypeID { get; set; }     // '1. Traverse type', 2. 'Rapid Sketch', 3. 'Apex Sketch'
        public string mediaDescriptorString { get; set; }
        public string mediaNotes { get; set; }
        public string action { get; set; }
        //new added for integration
        public string base64String { get; set; }
        public string areaData { get; set; }
        public string mediaId { get; set; }
    }


}
