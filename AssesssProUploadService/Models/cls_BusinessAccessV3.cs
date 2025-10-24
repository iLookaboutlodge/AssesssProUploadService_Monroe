using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Web;
using System.Security.Cryptography;
//using System.Data.Entity.Core.Metadata.Edm;

namespace AssessProUploadService.Models
{
    public partial class pr_bld_ut_se_Result
    {
        public string strap { get; set; }
        public long? bld_num { get; set; }
        public long? ln_num { get; set; }
        public string tp { get; set; }
    }

    public class ilaMediaAttachmentV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string user_ID { get; set; }
        public string strap { get; set; }
        public int? ln_num { get; set; }
        public int? bld_num { get; set; }
        public string tp { get; set; }
        public string file_name { get; set; }
        public string full_path { get; set; }
        public int? file_size { get; set; }
        public string note { get; set; }
        public DateTime? taken_dt { get; set; }
        public int? priority { get; set; }
        public string add_by { get; set; }
        public DateTime? add_dt { get; set; }
    }
    public class ilaBuildingDprAdjV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int bld_num { get; set; }
        public int? bld_num { get; set; }
        //public int ln_num { get; set; }
        public int? ln_num { get; set; }

        public string tp { get; set; }
        public decimal? adj { get; set; }
        public string note { get; set; }

        public ilaBuildingDprAdjV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";

            strap = "172701001000000000011U";
            //bld_num = 1;
            bld_num = null;
            //ln_num = 1;
            ln_num = null;

            tp = null;
            adj = null;
            note = null;
        }
    }

    public class ilaBuildingIdxV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int bld_num { get; set; }
        public int? bld_num { get; set; }
        //public int ln_num { get; set; }
        public int? ln_num { get; set; }

        public string tp { get; set; }
        public decimal? adj { get; set; }

        public ilaBuildingIdxV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";

            strap = "172701001000000000011U";
            //bld_num = 1;
            bld_num = null;
            //ln_num = 1;
            ln_num = null;

            tp = null;
            adj = null;
        }
    }

    public class ilaBuildingUTSEV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int bld_num { get; set; }
        public int? bld_num { get; set; }
        //public int id_num { get; set; }
        public int? id_num { get; set; }

        public string tp { get; set; }
        public string cd { get; set; }
        public decimal? uts { get; set; }
        public int? ln_num { get; set; }

        public ilaBuildingUTSEV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";

            strap = "172701001000000000011U";
            //bld_num = 0;
            bld_num = null;
            //id_num = 0;
            id_num = null;

            tp = null;
            cd = null;
            uts = null;
            ln_num = null;
        }
    }
    public class ilaBuildingCDSEV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int bld_num { get; set; }
        public int? bld_num { get; set; }
        //public int id_num { get; set; }
        public int? id_num { get; set; }

        public string tp { get; set; }
        public string cd { get; set; }
        public decimal? pct { get; set; }
        public int? ln_num { get; set; }

        public ilaBuildingCDSEV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";

            strap = "172701001000000000011U";
            //bld_num = 1;
            //id_num = 1;
            bld_num = null;
            id_num = null;

            tp = null;
            cd = null;
            pct = null;
            ln_num = null;

        }
    }

    public class ilaBuildingV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int num { get; set; }
        public int? num { get; set; }
        public Int16? act { get; set; }
        public Int16? eff { get; set; }
        public string impr_tp { get; set; }
        public string impr_mdl_cd { get; set; }
        public string bld_class { get; set; }
        public string qa_cd { get; set; }
        public string note { get; set; }
        public string trav { get; set; }
        public decimal? cap_pct_hx { get; set; }
        public int? cap_yr_hx { get; set; }

        public int? ret_num { get; set; }   //when inserting a new building sp returned new num will be saved
        public int? Building_UID { get; set; } // from json data for building

        public string apx_flg { get; set; }
        public string apex_year { get; set; }

        public ilaBuildingV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";
            strap = "172701001000000000011U";
            //num = 1;
            num = null;

            act = null;
            eff = null;
            impr_tp = null;
            impr_mdl_cd = null;
            bld_class = null;
            qa_cd = null;
            note = null;
            trav = null;
            apx_flg = null;
            apex_year = null;
            cap_pct_hx = null;
            cap_yr_hx = null;
        }
    }

    public class ilaLandV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int lnd_id { get; set; }
        public int? lnd_id { get; set; }
        public string LandType { get; set; }
        public string tp { get; set; }
        public int? num { get; set; }
        public string use_cd { get; set; }
        public string zone { get; set; }
        public decimal? frnt { get; set; }
        public decimal? dpth { get; set; }
        public decimal? acreage { get; set; }
        public decimal? cond { get; set; }
        public decimal? unit_prc { get; set; }
        public decimal? uts { get; set; }
        public decimal? tot_adj { get; set; }
        public string lnd_note { get; set; }
        public decimal? cap_pct_hx { get; set; }
        public int? cap_yr_hx { get; set; }
        public ilaLandV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";
            strap = "222804ZZZ000004624100U";
            //lnd_id = 0;
            lnd_id = null;
            LandType = "C";

            tp = null;
            num = null;
            use_cd = null;
            zone = null;
            frnt = null;
            dpth = null;
            acreage = null;
            cond = null;
            unit_prc = null;
            uts = null;
            tot_adj = null;
            lnd_note = null;
            cap_pct_hx = null;
            cap_yr_hx = null;
        }
    }

    public class ilaPermitNoteV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int permit_id { get; set; }
        public int? permit_id { get; set; }
        //public int ln { get; set; }
        public int? ln { get; set; }

        public string fld { get; set; }
        public string dscr { get; set; }

        public ilaPermitNoteV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";
            strap = "222804ZZZ000004624100U";
            //permit_id = 0;
            //ln = 0;
            permit_id = null;
            ln = null;

            fld = null;
            dscr = null;
        }
    }
    public class ilaPermitV3
    {
        public string mode { get; set; }
        public string action { get; set; }
        public string userName { get; set; }

        public string strap { get; set; }
        //public int ID { get; set; }
        public int? ID { get; set; }
        public string status { get; set; }
        public Int16? yr { get; set; }
        public DateTime? issue_dt { get; set; }
        public DateTime? final_dt { get; set; }
        public DateTime? co_dt { get; set; }
        public string permit_type { get; set; }
        public string property_tp { get; set; }
        public string permit_num { get; set; }
        public string project_id { get; set; }
        public string dscr { get; set; }
        public string Permitln_Type { get; set; }
        public ilaPermitV3()
        {
            mode = "NONE";
            action = "M";
            userName = "shane";
            strap = "222804ZZZ000004624100U";
            //ID = 705714;
            ID = null;
            status = "O";
            yr = null;
            issue_dt = null;
            final_dt = null;
            co_dt = null;
            permit_type = null;
            property_tp = null;
            permit_num = null;
            project_id = null;
            dscr = null;
            Permitln_Type = null;
        }
    }

    public class PathInfoV3
    {
        public string pathInfo { get; set; }
        public string rootPath { get; set; }
        public string strap { get; set; }
    }
    public class ApexAreaStringV3
    {
        public int AverageWallHeight { get; set; }
        public float BaseArea { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public int Multiplier { get; set; }
        public string Name { get; set; }
        public float NetArea { get; set; }
        public int PageIndex { get; set; }
        public float Perimeter { get; set; }
        public int Sign { get; set; }
        public object SubtractedAreaIds { get; set; }
        public int SubtractedFromAreaId { get; set; }
        public string[][] Tags { get; set; }
        public int UniqueId { get; set; }
        public int WallArea { get; set; }
    }

    public class UploadDatumV3 : ICloneable
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }
        public int? insertedID { get; set; }
        public int statusID { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime ModifiedDate { get; set; }
        public string hashCode { get; set; }
        public string TargetTable { get; set; }
        public string TargetColumn { get; set; }
        public string TargetColumnType { get; set; }
        public string DataValue { get; set; }
        public string DataValue_old { get; set; }
        public string TargetFilter { get; set; }
        public string RowPKFilter { get; set; }
        public string RowOperation { get; set; }
        public string ItemOperation { get; set; }
        public string UpdateType { get; set; }
        public IList<Primary_Column_Values_V2> List_Primary_Column_Values { get; set; }
        public string BuildingRowPKFilter { get; set; }
        public IList<Primary_Column_Values_V2> List_Building_Primary_Column_Values { get; set; }
        public int? Building_UID { get; set; }
        public int? Bld_Saved_Ret_ID { get; set; }
        public string SParentHashKeyRow { get; set; }

        public UploadDatumV3()
        {
            insertedID = null;
            statusID = 0;
            hashCode = "";
        }
        public string Get8CharacterMD5Hash()
        {
            string rtnHash = "";

            string val = "";
            if (TargetTable != null && TargetTable != "")
                val += TargetTable;
            if (TargetColumn != null && TargetColumn != "")
                val += TargetColumn;
            if (TargetColumnType != null && TargetColumnType != "")
                val += TargetColumnType;
            if (DataValue != null && DataValue != "")
                val += DataValue;
            if (DataValue_old != null && DataValue_old != "")
                val += DataValue_old;
            if (TargetFilter != null && TargetFilter != "")
                val += TargetFilter;
            if (RowPKFilter != null && RowPKFilter != "")
                val += RowPKFilter;
            if (RowOperation != null && RowOperation != "")
                val += RowOperation;
            if (ItemOperation != null && ItemOperation != "")
                val += ItemOperation;
            if (UpdateType != null && UpdateType != "")
                val += UpdateType;

            val += Building_UID.GetValueOrDefault().ToString();

            if (BuildingRowPKFilter != null && BuildingRowPKFilter != "")
                val += BuildingRowPKFilter;

            if (SParentHashKeyRow != null && SParentHashKeyRow != "")
                val += SParentHashKeyRow;


            using (var md5 = MD5.Create())
            {
                Byte[] encodedBytes = md5.ComputeHash(ASCIIEncoding.Default.GetBytes(val));
                rtnHash = BitConverter.ToString(encodedBytes, 0, 8).Replace("-", "");
            }

            return rtnHash;
        }
    }

    public class UploadMediaV3 : ICloneable
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }

        public int? insertedID { get; set; }
        public int statusID { get; set; }
        public string ModifiedBy { get; set; }
        public DateTime ModifiedDate { get; set; }
        public string hashCode { get; set; }
        public string TargetTable { get; set; }
        public string TargetColumn { get; set; }
        public string TargetColumnType { get; set; }
        public string DataValue { get; set; }
        public string DataValue_old { get; set; }
        public string TargetFilter { get; set; }
        public string RowPKFilter { get; set; }
        public string RowOperation { get; set; }
        public string ItemOperation { get; set; }
        public string UpdateType { get; set; }
        public IList<Primary_Column_Values_V2> List_Primary_Column_Values { get; set; }
        public string BuildingRowPKFilter { get; set; }
        public IList<Primary_Column_Values_V2> List_Building_Primary_Column_Values { get; set; }
        public int? Building_UID { get; set; }
        public int? Bld_Saved_Ret_ID { get; set; }
        public string SParentHashKeyRow { get; set; }

        // 5 extra fields for media
        public string DescType { get; set; }
        public string DescString { get; set; }
        public string DescNote { get; set; }
        public string ImageData { get; set; }
        public string IsSketch { get; set; }
        public string MediaIdStr { get; set; }

        public UploadMediaV3()
        {
            insertedID = null;
            statusID = 0;
            hashCode = "";
        }
        public string Get8CharacterMD5Hash()
        {
            string rtnHash = "";

            string val = "";
            if (TargetTable != null && TargetTable != "")
                val += TargetTable;
            if (TargetColumn != null && TargetColumn != "")
                val += TargetColumn;
            if (TargetColumnType != null && TargetColumnType != "")
                val += TargetColumnType;
            if (DataValue != null && DataValue != "")
                val += DataValue;
            if (DataValue_old != null && DataValue_old != "")
                val += DataValue_old;
            if (TargetFilter != null && TargetFilter != "")
                val += TargetFilter;
            if (RowPKFilter != null && RowPKFilter != "")
                val += RowPKFilter;
            if (RowOperation != null && RowOperation != "")
                val += RowOperation;
            if (ItemOperation != null && ItemOperation != "")
                val += ItemOperation;
            if (UpdateType != null && UpdateType != "")
                val += UpdateType;

            val += Building_UID.GetValueOrDefault().ToString();

            if (BuildingRowPKFilter != null && BuildingRowPKFilter != "")
                val += BuildingRowPKFilter;

            if (SParentHashKeyRow != null && SParentHashKeyRow != "")
                val += SParentHashKeyRow;


            // 5 Extra for media
            if (DescType != null && DescType != "")
                val += DescType;
            if (DescString != null && DescString != "")
                val += DescString;
            if (DescNote != null && DescNote != "")
                val += DescNote;
            if (ImageData != null && ImageData != "")
                val += ImageData;
            if (IsSketch != null && IsSketch != "")
                val += IsSketch;

            using (var md5 = MD5.Create())
            {
                Byte[] encodedBytes = md5.ComputeHash(ASCIIEncoding.Default.GetBytes(val));
                rtnHash = BitConverter.ToString(encodedBytes, 0, 8).Replace("-", "");
            }

            return rtnHash;
        }
    }

    public class ilaUploadV3 : ICloneable
    {
        public object Clone()
        {
            return this.MemberwiseClone();
        }

        public int? insertedID { get; set; }
        public int statusID { get; set; }
        public string hashCode { get; set; }
        public string propertyID { get; set; }
        public string userName { get; set; }
        public DateTime ModifiedDate { get; set; }

        //public UploadDatumV3[] dataV3 { get; set; }
        //public UploadMediaV3[] mediaV3 { get; set; }
        public IList<UploadDatumV3> dataV3 { get; set; }
        public IList<UploadMediaV3> mediaV3 { get; set; }

        public ilaUploadV3()
        {
            propertyID = "1830103Z4000012000070A";
            userName = "shane";
            ModifiedDate = DateTime.Now;
            insertedID = null;
            statusID = 0;
            hashCode = "";
        }

        public string Get8CharacterMD5Hash()
        {
            string rtnHash = "";

            string val = "";
            if (propertyID != null && propertyID != "")
                val += propertyID;
            if (userName != null && userName != "")
                val += userName;

            // Data items
            if (dataV3 != null)
            {
                foreach (UploadDatumV3 di in dataV3)
                {
                    val += di.Get8CharacterMD5Hash();
                }
            }

            // Media items
            if (mediaV3 != null)
            {
                foreach (UploadMediaV3 mi in mediaV3)
                {
                    val += mi.Get8CharacterMD5Hash();
                }
            }

            using (var md5 = MD5.Create())
            {
                Byte[] encodedBytes = md5.ComputeHash(ASCIIEncoding.Default.GetBytes(val));
                rtnHash = BitConverter.ToString(encodedBytes, 0, 8).Replace("-", "");
            }

            return rtnHash;
        }
    }


}