
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAUpdates] where propertyID='R120131060' 
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID='R120131060' order by TargetTable
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] where propertyID='R120131060' 
return;


--------------------------------------------------------------------------------------------------------------------
SET NOCOUNT ON;  
  
DECLARE @targetTableName VARCHAR(100);  
declare @parcelID varchar(25) ='R120131060';
declare @modifiedBy varchar(50)='OKLAHOMA_COUNTY\ARLOOKABOUT';
declare @rowOperation varchar(5)='U';
declare @rowPKFilter varchar(255)=null;
  
DECLARE ilaTable_cursor CURSOR FOR   
SELECT distinct TargetTable, RowPKFilter
FROM [Assess50].[ila].[ilaCAMADataUpdates] 
where propertyID=@parcelID and modifiedBy=@modifiedBy and RowOperation=@rowOperation and statusID<>100
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
order by TargetTable, RowPKFilter
  
OPEN ilaTable_cursor  
  
FETCH NEXT FROM ilaTable_cursor   
INTO @targetTableName, @rowPKFilter 
  
WHILE @@FETCH_STATUS = 0  
begin  

	if(( @rowPKFilter is not null) and CHARINDEX('VersionID=', @rowPKFilter) > 0)
	begin
		declare @versionID int = null;
		set @versionID = cast(Substring(@rowPKFilter,11,len(@rowPKFilter)-10) as int);

		DECLARE	@return_value int = null
		EXEC @return_value=[ila].[sp_ilaTableUpdateV2] @parcelID = @parcelID, @targetTable =@targetTableName, @versionID=@versionID, @modifiedBy = @modifiedBy
		SELECT @targetTableName as '@targetTableName', @versionID as '@versionID','Return Value' = @return_value
	end

    FETCH NEXT FROM ilaTable_cursor   
    INTO @targetTableName, @rowPKFilter  
END   
CLOSE ilaTable_cursor;  
DEALLOCATE ilaTable_cursor; 


select * --delete
from Assess50.dbo.Buildings where PropertyID=171972 and VersionID>1453130

select * -- delete
from Assess50.dbo.BuildPermits 
where PropertyID=4293 
	--and VersionID in (388556,388557,388558)
	and VersionID>388558

select * -- delete
from Assess50.dbo.GeneralNotes 
where PropertyID=4293 
	--and VersionID=22568367
	and VersionID>22568367

select * -- delete
from Assess50.dbo.LivingUnits 
where PropertyID=4293 
	--and VersionID=3123
	and VersionID>3123

select * -- delete
from Assess50.dbo.Properties 
where PropertyID=4293 
	--and VersionID=6364289
	and VersionID>6364289

