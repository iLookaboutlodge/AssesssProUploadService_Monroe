
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAUpdates] where propertyID='R120781020' 
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID='R120781020' order by TargetTable
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] where propertyID='R120781020' 
return;


--------------------------------------------------------------------------------------------------------------------
SET NOCOUNT ON;  
  

declare @parcelID varchar(25) ='R120781020';
declare @modifiedBy varchar(50)='OKLAHOMA_COUNTY\ARLOOKABOUT';
declare @rowOperation varchar(5)='D';
declare @transID int = 21;
declare @yearID smallint = 2023;

  
	DECLARE @targetTableName VARCHAR(100);  
	declare @rowPKFilter varchar(255)=null;
  
	DECLARE ilaTable_cursor CURSOR LOCAL FOR   
	SELECT distinct TargetTable, RowPKFilter
	FROM [Assess50].[ila].[ilaCAMADataUpdates] 
	where propertyID=@parcelID and TransID=@transID and RowOperation=@rowOperation and statusID=0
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

			-- Show the sql
			--select @targetTableName as '@targetTableName', @rowPKFilter as '@rowPKFilter',  @versionID as '@versionID'

			declare @sql nvarchar(max) = null;
			declare @now datetime = getdate();
			select @sql = 'exec Delete'+@targetTableName+' @VersionID=@versionID,@YearID=@yearID,@CreateUser=@modifiedBy,@CreateDate=@now'
			select @sql as '@sql'
			EXECUTE sp_executesql @sql, N'@versionID int, @yearID smallint, @modifiedBy varchar(255), @now datetime', @versionID=@versionID,@yearID=@yearID,@modifiedBy=@modifiedBy,@now=@now;  

		end

		FETCH NEXT FROM ilaTable_cursor   
		INTO @targetTableName, @rowPKFilter  
	END   
	CLOSE ilaTable_cursor;  
	DEALLOCATE ilaTable_cursor; 








select * --delete
from Assess50.dbo.Buildings 
where PropertyID=2013 and VersionID>1452334

select * -- delete
from Assess50.dbo.BuildingDepreciation 
where PropertyID=2013 and VersionID>2870499

select * -- delete
from Assess50.dbo.SketchedAreas 
where PropertyID=2013 and VersionID>5740

select * -- delete
from Assess50.dbo.LivingUnits 
where PropertyID=2013 and VersionID>1501


