
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAUpdates] where propertyID='R267011010' 
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID='R267011010' order by TargetTable
SELECT * -- delete
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] where propertyID='R267011010' 
return;


--------------------------------------------------------------------------------------------------------------------
SET NOCOUNT ON;  
  
DECLARE @targetTableName VARCHAR(100);  
declare @parcelID varchar(25) ='R120411100';
declare @modifiedBy varchar(50)='OKLAHOMA_COUNTY\ARLOOKABOUT';
declare @rowOperation varchar(5)='I';
declare @rowPKFilter varchar(255)=null;
  
  
if exists 
(
	SELECT distinct TargetTable
	FROM [Assess50].[ila].[ilaCAMADataUpdates] 
	where propertyID=@parcelID and modifiedBy=@modifiedBy and RowOperation=@rowOperation and statusID<>100
		and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
		and TargetTable='Buildings'
)
begin

	-- insert building first and get the new buildingID
	DECLARE	@return_value int, @newTableID bigint = null, @newBuildingID bigint = null;
	EXEC @return_value=[ila].[sp_ilaTableInsertV2] @parcelID = @parcelID,@targetTable ='Buildings',@modifiedBy = @modifiedBy, @newTableID = @newTableID OUTPUT
	select @newBuildingID = @newTableID;
	--SELECT @return_value as 'return_value',	@newBuildingID as 'New BuildingID'

	if(@return_value=200 and @newBuildingID>0)
	begin
		-- Insert the LivingUnits with the new buildingID if the building inserted sucessfully
		if exists 
		(
			SELECT distinct TargetTable
			FROM [Assess50].[ila].[ilaCAMADataUpdates] 
			where propertyID=@parcelID and modifiedBy=@modifiedBy and RowOperation=@rowOperation and statusID<>100
				and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
				and (isnull(RowPKFilter,'')='' or RowPKFilter like '%VersionID=0%')
				and TargetTable='LivingUnits'
		)
		begin
			EXEC @return_value=[ila].[sp_ilaTableInsertV2] @parcelID = @parcelID,@targetTable ='LivingUnits',@modifiedBy = @modifiedBy,@parentID=@newBuildingID,@newTableID = @newTableID OUTPUT
			--SELECT @return_value as 'return_value',	@newTableID as 'New LivingUnitID'
		end

		-- Insert the Sketch with the new buildingID if the building inserted sucessfully
		if exists 
		(
			SELECT distinct TargetTable
			FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
			where propertyID=@parcelID and modifiedBy=@modifiedBy and RowOperation=@rowOperation and statusID<>100
				and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
				and (isnull(RowPKFilter,'')='' or RowPKFilter like '%VersionID=0%')
				and TargetTable='Sketch'
		)
		begin
			EXEC @return_value=[ila].[sp_ilaMediaTableInsertV2] @parcelID = @parcelID, @targetTable ='Sketch', @yearID=2023, @versionID=0, @BuildingID=@newBuildingID, @modifiedBy = @modifiedBy
			--SELECT	'Return Value' = @return_value
		end
	end

end


  



select HalfBath, FullBath, * --delete
from Assess50.dbo.Buildings where PropertyID=15 and VersionID>1452331

select * -- delete
from Assess50.dbo.LivingUnits 
where PropertyID=1945 and VersionID>1451


select *, DATALENGTH(SketchImage) -- 5477 from the GVP5 service -- 18775 with Av7-- delete
from Assess50.dbo.Sketch 
where PropertyID=1945 and VersionID>1162568

select * from xrphysicalcondition
