
--exec GetNextID @FieldName=N'BuildingID',@Chunk=0
--exec GetFutureYear_List @PropertyID=2976,@YearID=2022,@ActiveFlag=1,@TableName=N'BuildingDepreciation',@FieldName=N'BuildingDepreciationID',@ListOfIDs=N'367035'
--exec AddBuildingDepreciation @VersionID=0,@PropertyID=2976,@YearID=2022,@BuildingID=367035,@SectionID=0,@ActiveFlag=1,@BuildingDepreciationID=367035,@xrPhysicalConditionID=0,@PhysicalPercent=NULL,@xrFunctionalID=0,@FunctionalPercent=NULL,@xrExternalObsID=0,@ExternalObsPercent=NULL,@xrSpecialID=0,@SpecialPercent=NULL,@xrOverrideID=0,@OverridePercent=NULL,@TotalDepreciation=NULL,@xrConstructionModifierID=0,@ConstructionModifierPercent=NULL,@xrLumpSumReasonID=0,@LumpSum=NULL,@RemodelExteriorYear=NULL,@RemodelInteriorYear=NULL,@RemodelExtensionsYear=NULL,@RemodelKitchenYear=NULL,@RemodelBathroomYear=NULL,@RemodelPlumbingYear=NULL,@RemodelHeatingYear=NULL,@RemodelGeneralYear=NULL,@RemodelElectricYear=NULL,@RemodelPercent=NULL,@xrRemodelRatingID=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-05-09 10:26:31'
--exec GetFutureYear_List @PropertyID=2976,@YearID=2022,@ActiveFlag=1,@TableName=N'Buildings',@FieldName=N'BuildingID',@ListOfIDs=N'367035'
--exec GetFutureYear_List @PropertyID=2976,@YearID=2022,@ActiveFlag=1,@TableName=N'BuildingDepreciation',@FieldName=N'BuildingDepreciationID',@ListOfIDs=N'367035'
--exec AddBuildings @VersionID=0,@PropertyID=2976,@YearID=2022,@ActiveFlag=1,@BuildingID=367035,@SectionID=0,@UserBuildingReference=N'Add new bild in AP5',@UserSectionReference=N'0',@BuildingSequence=2,@xrValuationOptionID=NULL,@xrBuildingTypeID=2,@AverageHeightFloor=NULL,@xrExteriorWallID=0,@xrExteriorWallID2=0,@SecondaryExteriorWallPercent=NULL,@xrPartitionID=0,@xrFloorCoverID=0,@xrFloorCoverID2=0,@SecondaryFloorsPercent=NULL,@xrBasementFloorID=0,@BasementGarage=NULL,@xrParkingID=0,@xrElectricID=0,@xrInsulationID=0,@xrPlumbingID=0,@xrHeatFuelID=0,@xrHeatID=0,@xrHeatID2=0,@NumberofHeatingSystems=NULL,@PercentHeated=NULL,@SecondaryPercentHeated=NULL,@PercentAirConditioned=NULL,@xrIntVsExtID=0,@xrStoryHeightID=1,@xrFoundationID=2,@xrSubFloorID=0,@CommercialUnits=NULL,@xrCommercialUOMID=0,@ResidentialUnits=5,@xrFrameID=0,@xrInteriorWallID=0,@xrInteriorWallID2=0,@SecondaryInteriorWallPercent=NULL,@xrRoofStructureID=4,@xrRoofCoverID=21,@Color=NULL,@xrViewCodeID=0,@xrQualityID=0,@YearBuilt=NULL,@EffectiveYearBuilt=NULL,@xrCondoLocationID=0,@xrCondoFloorLevelID=0,@CondoFloorsInBuilding=NULL,@CondoPercentOwner=NULL,@xrComplexID=0,@xrAltLandUseID=0,@AltLandUsePercent=NULL,@xrJurisdictionID=0,@FullBath=NULL,@xrFullBathRatingID=0,@AdditionalFullBath=NULL,@xrAdditionalFullBathRatingID=0,@ThreeQuarterBath=NULL,@xrThreeQuarterBathRatingID=0,@AdditionalThreeQuarterBath=NULL,@xrAdditionalThreeQuarterBathRatingID=0,@HalfBath=NULL,@xrHalfBathRatingID=0,@AdditionalHalfBath=NULL,@xrAdditionalHalfBathRatingID=0,@OtherFixtures=NULL,@xrOtherFixturesRatingID=0,@Kitchen=NULL,@xrKitchenRatingID=0,@AdditionalKitchen=NULL,@xrAdditionalKitchenRatingID=0,@FirePlaces=NULL,@xrFirePlaceRatingID=0,@WSFlues=NULL,@xrWSFluesRatingID=0,@SolarHotWaterPercent=NULL,@CentralVacuumPercent=NULL,@PercentCommonWall=NULL,@PercentSprinkled=NULL,@xrShapeID=0,@MobileHomeLength=NULL,@MobileHomeWidth=NULL,@Perimeter=NULL,@NetFactor=NULL,@xrDeveloperID=0,@BuildingName=NULL,@OverrideValue=NULL,@ElevatorsPercent=NULL,@SecondaryRoofStructurePercent=NULL,@SecondaryRoofCoverPercent=NULL,@xrRoofStructureID2=0,@xrRoofCoverID2=NULL,@xrCeilingCoverID=NULL,@xrCeilingCoverID2=NULL,@SecondaryCeilingCoverPercent=NULL,@xrFrameID2=NULL,@SecondaryFramePercent=NULL,@Quantity=NULL,@xrKitchenStyleID=NULL,@xrKitchenTypeID=NULL,@xrKitchenStyle2ID=NULL,@xrKitchenStyle3ID=NULL,@NumberParkingSpots=NULL,@xrHotWaterTypeID=NULL,@xrBathRoomStyle1ID=NULL,@xrBathRoomStyle2ID=NULL,@xrBathroomStyle3ID=NULL,@PentHouseUnitFlag=NULL,@IsInlawSuite=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-05-09 10:26:31'
--exec GetBuildingsForReference_List @xrCustomerID=1,@PropertyID=2976,@YearID=2022,@ActiveFlag=1

--exec GetFutureYear_List @PropertyID=2976,@YearID=2022,@ActiveFlag=1,@TableName=N'LivingUnits',@FieldName=N'LivingUnitID',@ListOfIDs=N'367035'
--exec AddLivingUnits @VersionID=0,@PropertyID=2976,@YearID=2022,@BuildingID=367035,@ActiveFlag=1,@LivingUnitID=308054,@Description=NULL,@Units=NULL,@Rooms=4,@BedRooms=3,@Baths=2,@xrFloorLevelID=0,@xrAlternateTypeID=NULL,@AverageUnitSize=NULL,@xrBedRoomTypeID=NULL,@PartialBedRooms=NULL,@xrUnitTypeDescriptionID=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-05-09 10:40:42'
--exec UpdateBuildings @VersionID=1580141,@PropertyID=2976,@YearID=2022,@ActiveFlag=1,@BuildingID=367035,@SectionID=0,@UserBuildingReference=N'Add new bild in AP5',@UserSectionReference=N'0',@BuildingSequence=2,@xrValuationOptionID=NULL,@xrBuildingTypeID=2,@AverageHeightFloor=NULL,@xrExteriorWallID=0,@xrExteriorWallID2=0,@SecondaryExteriorWallPercent=NULL,@xrPartitionID=0,@xrFloorCoverID=0,@xrFloorCoverID2=0,@SecondaryFloorsPercent=NULL,@xrBasementFloorID=0,@BasementGarage=NULL,@xrParkingID=0,@xrElectricID=0,@xrInsulationID=0,@xrPlumbingID=0,@xrHeatFuelID=0,@xrHeatID=0,@xrHeatID2=0,@NumberofHeatingSystems=NULL,@PercentHeated=NULL,@SecondaryPercentHeated=NULL,@PercentAirConditioned=NULL,@xrIntVsExtID=0,@xrStoryHeightID=1,@xrFoundationID=2,@xrSubFloorID=0,@CommercialUnits=NULL,@xrCommercialUOMID=0,@ResidentialUnits=5,@xrFrameID=0,@xrInteriorWallID=0,@xrInteriorWallID2=0,@SecondaryInteriorWallPercent=NULL,@xrRoofStructureID=4,@xrRoofCoverID=21,@Color=NULL,@xrViewCodeID=0,@xrQualityID=0,@YearBuilt=NULL,@EffectiveYearBuilt=NULL,@xrCondoLocationID=0,@xrCondoFloorLevelID=0,@CondoFloorsInBuilding=NULL,@CondoPercentOwner=NULL,@xrComplexID=0,@xrAltLandUseID=0,@AltLandUsePercent=NULL,@xrJurisdictionID=0,@FullBath=3,@xrFullBathRatingID=5,@AdditionalFullBath=NULL,@xrAdditionalFullBathRatingID=0,@ThreeQuarterBath=NULL,@xrThreeQuarterBathRatingID=0,@AdditionalThreeQuarterBath=NULL,@xrAdditionalThreeQuarterBathRatingID=0,@HalfBath=2,@xrHalfBathRatingID=0,@AdditionalHalfBath=NULL,@xrAdditionalHalfBathRatingID=0,@OtherFixtures=NULL,@xrOtherFixturesRatingID=0,@Kitchen=NULL,@xrKitchenRatingID=0,@AdditionalKitchen=NULL,@xrAdditionalKitchenRatingID=0,@FirePlaces=NULL,@xrFirePlaceRatingID=0,@WSFlues=NULL,@xrWSFluesRatingID=0,@SolarHotWaterPercent=NULL,@CentralVacuumPercent=NULL,@PercentCommonWall=NULL,@PercentSprinkled=NULL,@xrShapeID=0,@MobileHomeLength=NULL,@MobileHomeWidth=NULL,@Perimeter=NULL,@NetFactor=NULL,@xrDeveloperID=0,@BuildingName=NULL,@OverrideValue=NULL,@ElevatorsPercent=NULL,@SecondaryRoofStructurePercent=NULL,@SecondaryRoofCoverPercent=NULL,@xrRoofStructureID2=0,@xrRoofCoverID2=NULL,@xrCeilingCoverID=NULL,@xrCeilingCoverID2=NULL,@SecondaryCeilingCoverPercent=NULL,@xrFrameID2=NULL,@SecondaryFramePercent=NULL,@Quantity=NULL,@xrKitchenStyleID=NULL,@xrKitchenTypeID=NULL,@xrKitchenStyle2ID=NULL,@xrKitchenStyle3ID=NULL,@NumberParkingSpots=NULL,@xrHotWaterTypeID=NULL,@xrBathRoomStyle1ID=NULL,@xrBathRoomStyle2ID=NULL,@xrBathroomStyle3ID=NULL,@PentHouseUnitFlag=NULL,@IsInlawSuite=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-05-09 10:40:42'



declare @parcelID varchar(100)='R144072510'
declare @targetTable varchar(100)='Buildings'
declare @targetColumn varchar(100)
declare @targetColumnType varchar(50)
declare @dataValue varchar(max)
declare @dataVAlue_old varchar(max)
declare @modifiedBy varchar(100)
declare @yearID smallInt=2022
declare @parentID bigint = 367139 -- BuildingID in this case

declare @propertyID int
exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, @parcelID; 
--select @propertyID

SELECT @modifiedBy=modifiedBy, @targetColumn=TargetColumn, @targetColumnType=TargetColumnType, @dataValue=DataValue, @dataValue_old=DataValue_old 
FROM [Assess50].[ila].[ilaCAMADataUpdates] 
where propertyID=@parcelID and TargetTable=@targetTable and statusID=0 and RowOperation='I'
	and TargetColumn in ('xrFoundationID','Rooms');

-- Get the new ID for the TargetTable
declare @tableIDName nvarchar(50);
select @tableIDName=TableIDName from [ila].[LUT_TableID] where TableName=@targetTable;
declare @newTableID bigint; 
declare @sql1 nvarchar(max)='Declare @tablevar table(Fieldname nvarchar(50), FieldValue bigint); insert into @tablevar(Fieldname, FieldValue) exec GetNextID @FieldName=@tableIDName,@Chunk=0';
set @sql1 = @sql1+'select @newID=FieldValue from @tablevar; ' 
EXECUTE sp_executesql @sql1, N'@tableIDName nvarchar(50), @newID bigint OUTPUT', @tableIDName=@tableIDName, @newID = @newTableID OUTPUT

select @tableIDName as[tableIDName], @newTableID as [newID]


-- Get the parent ID name for the TargetTable
declare @tableParentIDName nvarchar(50)=null;
select @tableParentIDName=ParentIDName from [ila].[LUT_TableID] where TableName=@targetTable;

select @tableParentIDName as '@tableParentIDName'

-- Get the get sequence column name for the TargetTable
declare @tableSequenceColumnName nvarchar(50)=null;
declare @tableNextSequceID int = null
select @tableSequenceColumnName=SequenceColumnName from [ila].[LUT_TableID] where TableName=@targetTable;
if(@tableSequenceColumnName is not null)
begin
	declare @sql4 nvarchar(max) = N'select @tableNextSequceID=max('+@tableSequenceColumnName+')+1 from '+@targetTable+' where propertyID=@propertyID';
	select @sql4;
	EXECUTE sp_executesql @sql4, 
		N'@propertyID int, @tableNextSequceID int OUTPUT', 
		@propertyID=@propertyID, @tableNextSequceID = @tableNextSequceID OUTPUT
end

select @tableSequenceColumnName as '@tableSequenceColumnName', @tableNextSequceID as '@tableNextSequceID'

--------------------------------------------------------------------------------------------------------------------------
declare @ilaTempTableName varchar(100)='##tempILATable_'+cast(@@SPID as varchar(10)); --select @ilaTempTableName

IF OBJECT_ID('tempdb..'+@ilaTempTableName) IS NOT NULL 
	exec('drop table '+@ilaTempTableName)
exec('select top 0 * into '+@ilaTempTableName+' from [dbo].[Get'+@targetTable+'TableByPropertyID] ('+@propertyID+','+@yearID+',1)')

--exec('SELECT * FROM '+@ilaTempTableName)

----------------------------------------------------------------------------------------------------------------------------
declare @ilaTempTableColumnNames varchar(100)='##tempILATableColumnNames_'+cast(@@SPID as varchar(10)); --select @ilaTempTableColumnNames
IF OBJECT_ID('tempdb..'+@ilaTempTableColumnNames) IS NOT NULL 
	exec('drop table '+@ilaTempTableColumnNames)

exec('Select cols.column_id, cols.[name],
	case ty.[name]   
		when ''binary'' then ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''char'' then ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''datetime2'' then ty.[name] + ''('' + CAST(ty.[precision] as nvarchar(max)) + '')''
		when ''datetimeoffset'' then ty.[name] + ''('' + CAST(ty.[precision] as nvarchar(max)) + '')''
		when ''decimal'' then ty.[name] + ''('' + cast(cols.[precision] as nvarchar(max)) + '','' + cast(cols.[scale] as nvarchar(max)) + '')''
		when ''nchar'' then ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''numeric'' then ''decimal'' + ''('' + cast(cols.[precision] as nvarchar(max)) + '','' + cast(cols.[scale] as nvarchar(max)) + '')''
		when ''nvarchar'' then ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''time'' then ty.[name] + ''('' + CAST(ty.[precision] as nvarchar(max)) + '')''
		when ''varbinary'' then ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''varchar'' then ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		else ty.[name]
	end as nameType
	into '+@ilaTempTableColumnNames+'
From  Tempdb.Sys.Columns as cols inner JOIN sys.types ty ON cols.user_type_id = ty.user_type_id 
Where Object_ID = Object_ID(''tempdb..'+@ilaTempTableName+''')
order by column_id')

exec('ALTER TABLE tempdb..'+@ilaTempTableColumnNames+' ADD nameDefault VARCHAR(max) NULL');
exec('update '+@ilaTempTableColumnNames+' set nameDefault=''0'' where nameType like ''%int%''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault=''0'' where nameType like ''%decimal%''');

exec('update '+@ilaTempTableColumnNames+' set nameDefault=''0'' where name=''VersionID''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault='+@propertyID+' where name=''PropertyID''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault='+@yearID+' where name=''YearID''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault=1 where name=''ActiveFlag''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault='+@newTableID+' where name='''+@tableIDName+'''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault='+@dataValue+' where name='''+@targetColumn+'''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault='+@parentID+' where name='''+@tableParentIDName+'''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault=''0'' where name=''SectionID''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault=''UserBuildingReference by ILA CAMA Upload Service'' where name=''UserBuildingReference''');--@UserBuildingReference
exec('update '+@ilaTempTableColumnNames+' set nameDefault=''UserSectionReference by ILA CAMA Upload Service'' where name=''UserSectionReference''');--@UserSectionReference
exec('update '+@ilaTempTableColumnNames+' set nameDefault='''+@modifiedBy+''' where name=''CreateUser''');
exec('update '+@ilaTempTableColumnNames+' set nameDefault=GETDATE() where name=''CreateDate''');
exec('SELECT * FROM '+@ilaTempTableColumnNames)






-------------------------------------------------------------------------------------------------------------------------------
declare @ilaVariableList varchar(max); 
declare @ilaVariableDeclare varchar(max); 
declare @ilaVariableAssignment varchar(max);
declare @ilaVariableSPCall varchar(max); 


-------------------------------------------------------------------------------------------------------------------------------
declare @sql3 nvarchar(max)='DECLARE @id INT;
 
	DECLARE ila_cursor CURSOR FOR   
	SELECT column_id FROM tempdb..'+@ilaTempTableColumnNames+'  ORDER BY column_id 
  
	OPEN ila_cursor  
  
	FETCH NEXT FROM ila_cursor   
	INTO @id 
	
	set @sqlila = ''''
	
	WHILE @@FETCH_STATUS = 0  
	BEGIN  
		declare @name varchar(max), @nameType varchar(max), @nameDefault varchar(max)
		select @name=name, @nameType=nameType, @nameDefault=nameDefault 
		from tempdb..'+@ilaTempTableColumnNames+'
		where column_id=@id

		set @sqlila=@sqlila+'',@ila''+@name+''='';
		if(@nameType like ''%char%'') set @sqlila=@sqlila+'''''''';
		if(@nameType like ''%datetime%'') set @sqlila=@sqlila+'''''''';
		set @sqlila=@sqlila+isnull(@nameDefault,''null'');
		if(@nameType like ''%datetime%'') set @sqlila=@sqlila+'''''''';
		if(@nameType like ''%char%'') set @sqlila=@sqlila+'''''''';

		FETCH NEXT FROM ila_cursor   
		INTO @id 
	END   
	CLOSE ila_cursor;  
	DEALLOCATE ila_cursor;
	set @sqlila=RIGHT(@sqlila, LEN(@sqlila) - 1)' 
select @sql3

declare @sql2 nvarchar(max)
set @sql2 = 'select @ilaVariableList=STUFF((SELECT '',@ila'' + [name] FROM tempdb..'+@ilaTempTableColumnNames+' order by column_id FOR XML PATH ('''')), 1, 1, ''''); ';
set @sql2 = @sql2 + 'select @ilaVariableDeclare=STUFF((SELECT '',@ila'' + name + '' '' + nameType FROM '+@ilaTempTableColumnNames+' order by column_id FOR XML PATH ('''')), 1, 1, ''''); '
EXECUTE sp_executesql @sql3, N'@sqlila varchar(max) OUTPUT', @sqlila = @ilaVariableAssignment OUTPUT
set @sql2 = @sql2 + 'select @ilaVariableSPCall=STUFF((select '',@''+ [name] + ''=@ila'' + [name] from '+@ilaTempTableColumnNames+' order by column_id for xml path('''')), 1, 1, ''''); '

--select @sql2 as '@sql2'
EXECUTE sp_executesql @sql2, N'@ilaVariableList varchar(max) OUTPUT,@ilaVariableDeclare varchar(max) OUTPUT,@ilaVariableAssignment varchar(max) OUTPUT,@ilaVariableSPCall varchar(max) OUTPUT', 
	@ilaVariableList=@ilaVariableList OUTPUT,@ilaVariableDeclare=@ilaVariableDeclare OUTPUT,@ilaVariableAssignment=@ilaVariableAssignment OUTPUT,@ilaVariableSPCall=@ilaVariableSPCall OUTPUT

select @ilaVariableList as '@ilaVariableList', @ilaVariableDeclare as '@ilaVariableDeclare', @ilaVariableAssignment as '@ilaVariableAssignment', @ilaVariableSPCall as '@ilaVariableSPCall'; 


declare @sql4 nvarchar(max)
set @sql4 = 'declare '+@ilaVariableDeclare+'; select '+@ilaVariableAssignment+'; EXECUTE [dbo].[Add'+@targetTable+'] '+@ilaVariableSPCall+'; '
exec(@sql4)


--declare @ilaVersionID int,@ilaPropertyID int,@ilaYearID smallint,@ilaActiveFlag bit,@ilaBuildingID int,@ilaSectionID int,@ilaUserBuildingReference varchar(8000),@ilaUserSectionReference varchar(8000),@ilaBuildingSequence int,@ilaxrValuationOptionID int,@ilaxrBuildingTypeID int,@ilaAverageHeightFloor int,@ilaxrExteriorWallID int,@ilaxrExteriorWallID2 int,@ilaSecondaryExteriorWallPercent decimal(4,0),@ilaxrPartitionID int,@ilaxrFloorCoverID int,@ilaxrFloorCoverID2 int,@ilaSecondaryFloorsPercent decimal(4,0),@ilaxrBasementFloorID int,@ilaBasementGarage int,@ilaxrParkingID int,@ilaxrElectricID int,@ilaxrInsulationID int,@ilaxrPlumbingID int,@ilaxrHeatFuelID int,@ilaxrHeatID int,@ilaxrHeatID2 int,@ilaNumberofHeatingSystems decimal(8,2),@ilaPercentHeated decimal(5,2),@ilaSecondaryPercentHeated decimal(5,2),@ilaPercentAirConditioned decimal(5,2),@ilaxrIntVsExtID int,@ilaxrStoryHeightID int,@ilaxrFoundationID int,@ilaxrSubFloorID int,@ilaCommercialUnits int,@ilaxrCommercialUOMID int,@ilaResidentialUnits int,@ilaxrFrameID int,@ilaxrInteriorWallID int,@ilaxrInteriorWallID2 int,@ilaSecondaryInteriorWallPercent decimal(4,0),@ilaxrRoofStructureID int,@ilaxrRoofCoverID int,@ilaColor varchar(8000),@ilaxrViewCodeID int,@ilaxrQualityID int,@ilaYearBuilt smallint,@ilaEffectiveYearBuilt smallint,@ilaxrCondoLocationID int,@ilaxrCondoFloorLevelID int,@ilaCondoFloorsInBuilding int,@ilaCondoPercentOwner decimal(8,5),@ilaxrComplexID int,@ilaxrAltLandUseID int,@ilaAltLandUsePercent decimal(4,0),@ilaxrJurisdictionID int,@ilaFullBath smallint,@ilaxrFullBathRatingID int,@ilaAdditionalFullBath int,@ilaxrAdditionalFullBathRatingID int,@ilaThreeQuarterBath int,@ilaxrThreeQuarterBathRatingID int,@ilaAdditionalThreeQuarterBath int,@ilaxrAdditionalThreeQuarterBathRatingID int,@ilaHalfBath smallint,@ilaxrHalfBathRatingID int,@ilaAdditionalHalfBath int,@ilaxrAdditionalHalfBathRatingID int,@ilaOtherFixtures int,@ilaxrOtherFixturesRatingID int,@ilaKitchen smallint,@ilaxrKitchenRatingID int,@ilaAdditionalKitchen int,@ilaxrAdditionalKitchenRatingID int,@ilaFirePlaces int,@ilaxrFirePlaceRatingID int,@ilaWSFlues int,@ilaxrWSFluesRatingID int,@ilaSolarHotWaterPercent decimal(5,2),@ilaCentralVacuumPercent decimal(5,2),@ilaPercentCommonWall decimal(4,0),@ilaPercentSprinkled decimal(4,0),@ilaxrShapeID int,@ilaMobileHomeLength decimal(20,2),@ilaMobileHomeWidth decimal(20,2),@ilaPerimeter decimal(8,2),@ilaNetFactor decimal(12,2),@ilaxrDeveloperID int,@ilaBuildingName varchar(8000),@ilaOverrideValue decimal(20,0),@ilaElevatorsPercent decimal(5,2),@ilaSecondaryRoofStructurePercent decimal(5,2),@ilaSecondaryRoofCoverPercent decimal(5,2),@ilaxrRoofStructureID2 int,@ilaxrRoofCoverID2 int,@ilaxrCeilingCoverID int,@ilaxrCeilingCoverID2 int,@ilaSecondaryCeilingCoverPercent decimal(5,2),@ilaxrFrameID2 int,@ilaSecondaryFramePercent decimal(5,2),@ilaQuantity smallint,@ilaxrKitchenStyleID int,@ilaxrKitchenTypeID int,@ilaxrKitchenStyle2ID int,@ilaxrKitchenStyle3ID int,@ilaNumberParkingSpots smallint,@ilaxrHotWaterTypeID int,@ilaxrBathRoomStyle1ID int,@ilaxrBathRoomStyle2ID int,@ilaxrBathRoomStyle3ID int,@ilaPentHouseUnitFlag bit,@ilaIsInlawSuite bit,@ilaCreateUser varchar(8000),@ilaCreateDate datetime; select @ilaVersionID=0,@ilaPropertyID=2976,@ilaYearID=2022,@ilaActiveFlag=1,@ilaBuildingID=367138,@ilaSectionID=0,@ilaUserBuildingReference='UserBuildingReference by ILA CAMA Upload Service',@ilaUserSectionReference='UserSectionReference by ILA CAMA Upload Service',@ilaBuildingSequence=0,@ilaxrValuationOptionID=0,@ilaxrBuildingTypeID=0,@ilaAverageHeightFloor=0,@ilaxrExteriorWallID=0,@ilaxrExteriorWallID2=0,@ilaSecondaryExteriorWallPercent=0,@ilaxrPartitionID=0,@ilaxrFloorCoverID=0,@ilaxrFloorCoverID2=0,@ilaSecondaryFloorsPercent=0,@ilaxrBasementFloorID=0,@ilaBasementGarage=0,@ilaxrParkingID=0,@ilaxrElectricID=0,@ilaxrInsulationID=0,@ilaxrPlumbingID=0,@ilaxrHeatFuelID=0,@ilaxrHeatID=0,@ilaxrHeatID2=0,@ilaNumberofHeatingSystems=0,@ilaPercentHeated=0,@ilaSecondaryPercentHeated=0,@ilaPercentAirConditioned=0,@ilaxrIntVsExtID=0,@ilaxrStoryHeightID=0,@ilaxrFoundationID=2,@ilaxrSubFloorID=0,@ilaCommercialUnits=0,@ilaxrCommercialUOMID=0,@ilaResidentialUnits=0,@ilaxrFrameID=0,@ilaxrInteriorWallID=0,@ilaxrInteriorWallID2=0,@ilaSecondaryInteriorWallPercent=0,@ilaxrRoofStructureID=0,@ilaxrRoofCoverID=0,@ilaColor='null',@ilaxrViewCodeID=0,@ilaxrQualityID=0,@ilaYearBuilt=0,@ilaEffectiveYearBuilt=0,@ilaxrCondoLocationID=0,@ilaxrCondoFloorLevelID=0,@ilaCondoFloorsInBuilding=0,@ilaCondoPercentOwner=0,@ilaxrComplexID=0,@ilaxrAltLandUseID=0,@ilaAltLandUsePercent=0,@ilaxrJurisdictionID=0,@ilaFullBath=0,@ilaxrFullBathRatingID=0,@ilaAdditionalFullBath=0,@ilaxrAdditionalFullBathRatingID=0,@ilaThreeQuarterBath=0,@ilaxrThreeQuarterBathRatingID=0,@ilaAdditionalThreeQuarterBath=0,@ilaxrAdditionalThreeQuarterBathRatingID=0,@ilaHalfBath=0,@ilaxrHalfBathRatingID=0,@ilaAdditionalHalfBath=0,@ilaxrAdditionalHalfBathRatingID=0,@ilaOtherFixtures=0,@ilaxrOtherFixturesRatingID=0,@ilaKitchen=0,@ilaxrKitchenRatingID=0,@ilaAdditionalKitchen=0,@ilaxrAdditionalKitchenRatingID=0,@ilaFirePlaces=0,@ilaxrFirePlaceRatingID=0,@ilaWSFlues=0,@ilaxrWSFluesRatingID=0,@ilaSolarHotWaterPercent=0,@ilaCentralVacuumPercent=0,@ilaPercentCommonWall=0,@ilaPercentSprinkled=0,@ilaxrShapeID=0,@ilaMobileHomeLength=0,@ilaMobileHomeWidth=0,@ilaPerimeter=0,@ilaNetFactor=0,@ilaxrDeveloperID=0,@ilaBuildingName='null',@ilaOverrideValue=0,@ilaElevatorsPercent=0,@ilaSecondaryRoofStructurePercent=0,@ilaSecondaryRoofCoverPercent=0,@ilaxrRoofStructureID2=0,@ilaxrRoofCoverID2=0,@ilaxrCeilingCoverID=0,@ilaxrCeilingCoverID2=0,@ilaSecondaryCeilingCoverPercent=0,@ilaxrFrameID2=0,@ilaSecondaryFramePercent=0,@ilaQuantity=0,@ilaxrKitchenStyleID=0,@ilaxrKitchenTypeID=0,@ilaxrKitchenStyle2ID=0,@ilaxrKitchenStyle3ID=0,@ilaNumberParkingSpots=0,@ilaxrHotWaterTypeID=0,@ilaxrBathRoomStyle1ID=0,@ilaxrBathRoomStyle2ID=0,@ilaxrBathRoomStyle3ID=0,@ilaPentHouseUnitFlag=null,@ilaIsInlawSuite=null,@ilaCreateUser='OKLAHOMA_COUNTY\ARLOOKABOUT',@ilaCreateDate='May 10 2022  1:07PM'; EXECUTE [dbo].[AddBuildings] @VersionID=@ilaVersionID,@PropertyID=@ilaPropertyID,@YearID=@ilaYearID,@ActiveFlag=@ilaActiveFlag,@BuildingID=@ilaBuildingID,@SectionID=@ilaSectionID,@UserBuildingReference=@ilaUserBuildingReference,@UserSectionReference=@ilaUserSectionReference,@BuildingSequence=@ilaBuildingSequence,@xrValuationOptionID=@ilaxrValuationOptionID,@xrBuildingTypeID=@ilaxrBuildingTypeID,@AverageHeightFloor=@ilaAverageHeightFloor,@xrExteriorWallID=@ilaxrExteriorWallID,@xrExteriorWallID2=@ilaxrExteriorWallID2,@SecondaryExteriorWallPercent=@ilaSecondaryExteriorWallPercent,@xrPartitionID=@ilaxrPartitionID,@xrFloorCoverID=@ilaxrFloorCoverID,@xrFloorCoverID2=@ilaxrFloorCoverID2,@SecondaryFloorsPercent=@ilaSecondaryFloorsPercent,@xrBasementFloorID=@ilaxrBasementFloorID,@BasementGarage=@ilaBasementGarage,@xrParkingID=@ilaxrParkingID,@xrElectricID=@ilaxrElectricID,@xrInsulationID=@ilaxrInsulationID,@xrPlumbingID=@ilaxrPlumbingID,@xrHeatFuelID=@ilaxrHeatFuelID,@xrHeatID=@ilaxrHeatID,@xrHeatID2=@ilaxrHeatID2,@NumberofHeatingSystems=@ilaNumberofHeatingSystems,@PercentHeated=@ilaPercentHeated,@SecondaryPercentHeated=@ilaSecondaryPercentHeated,@PercentAirConditioned=@ilaPercentAirConditioned,@xrIntVsExtID=@ilaxrIntVsExtID,@xrStoryHeightID=@ilaxrStoryHeightID,@xrFoundationID=@ilaxrFoundationID,@xrSubFloorID=@ilaxrSubFloorID,@CommercialUnits=@ilaCommercialUnits,@xrCommercialUOMID=@ilaxrCommercialUOMID,@ResidentialUnits=@ilaResidentialUnits,@xrFrameID=@ilaxrFrameID,@xrInteriorWallID=@ilaxrInteriorWallID,@xrInteriorWallID2=@ilaxrInteriorWallID2,@SecondaryInteriorWallPercent=@ilaSecondaryInteriorWallPercent,@xrRoofStructureID=@ilaxrRoofStructureID,@xrRoofCoverID=@ilaxrRoofCoverID,@Color=@ilaColor,@xrViewCodeID=@ilaxrViewCodeID,@xrQualityID=@ilaxrQualityID,@YearBuilt=@ilaYearBuilt,@EffectiveYearBuilt=@ilaEffectiveYearBuilt,@xrCondoLocationID=@ilaxrCondoLocationID,@xrCondoFloorLevelID=@ilaxrCondoFloorLevelID,@CondoFloorsInBuilding=@ilaCondoFloorsInBuilding,@CondoPercentOwner=@ilaCondoPercentOwner,@xrComplexID=@ilaxrComplexID,@xrAltLandUseID=@ilaxrAltLandUseID,@AltLandUsePercent=@ilaAltLandUsePercent,@xrJurisdictionID=@ilaxrJurisdictionID,@FullBath=@ilaFullBath,@xrFullBathRatingID=@ilaxrFullBathRatingID,@AdditionalFullBath=@ilaAdditionalFullBath,@xrAdditionalFullBathRatingID=@ilaxrAdditionalFullBathRatingID,@ThreeQuarterBath=@ilaThreeQuarterBath,@xrThreeQuarterBathRatingID=@ilaxrThreeQuarterBathRatingID,@AdditionalThreeQuarterBath=@ilaAdditionalThreeQuarterBath,@xrAdditionalThreeQuarterBathRatingID=@ilaxrAdditionalThreeQuarterBathRatingID,@HalfBath=@ilaHalfBath,@xrHalfBathRatingID=@ilaxrHalfBathRatingID,@AdditionalHalfBath=@ilaAdditionalHalfBath,@xrAdditionalHalfBathRatingID=@ilaxrAdditionalHalfBathRatingID,@OtherFixtures=@ilaOtherFixtures,@xrOtherFixturesRatingID=@ilaxrOtherFixturesRatingID,@Kitchen=@ilaKitchen,@xrKitchenRatingID=@ilaxrKitchenRatingID,@AdditionalKitchen=@ilaAdditionalKitchen,@xrAdditionalKitchenRatingID=@ilaxrAdditionalKitchenRatingID,@FirePlaces=@ilaFirePlaces,@xrFirePlaceRatingID=@ilaxrFirePlaceRatingID,@WSFlues=@ilaWSFlues,@xrWSFluesRatingID=@ilaxrWSFluesRatingID,@SolarHotWaterPercent=@ilaSolarHotWaterPercent,@CentralVacuumPercent=@ilaCentralVacuumPercent,@PercentCommonWall=@ilaPercentCommonWall,@PercentSprinkled=@ilaPercentSprinkled,@xrShapeID=@ilaxrShapeID,@MobileHomeLength=@ilaMobileHomeLength,@MobileHomeWidth=@ilaMobileHomeWidth,@Perimeter=@ilaPerimeter,@NetFactor=@ilaNetFactor,@xrDeveloperID=@ilaxrDeveloperID,@BuildingName=@ilaBuildingName,@OverrideValue=@ilaOverrideValue,@ElevatorsPercent=@ilaElevatorsPercent,@SecondaryRoofStructurePercent=@ilaSecondaryRoofStructurePercent,@SecondaryRoofCoverPercent=@ilaSecondaryRoofCoverPercent,@xrRoofStructureID2=@ilaxrRoofStructureID2,@xrRoofCoverID2=@ilaxrRoofCoverID2,@xrCeilingCoverID=@ilaxrCeilingCoverID,@xrCeilingCoverID2=@ilaxrCeilingCoverID2,@SecondaryCeilingCoverPercent=@ilaSecondaryCeilingCoverPercent,@xrFrameID2=@ilaxrFrameID2,@SecondaryFramePercent=@ilaSecondaryFramePercent,@Quantity=@ilaQuantity,@xrKitchenStyleID=@ilaxrKitchenStyleID,@xrKitchenTypeID=@ilaxrKitchenTypeID,@xrKitchenStyle2ID=@ilaxrKitchenStyle2ID,@xrKitchenStyle3ID=@ilaxrKitchenStyle3ID,@NumberParkingSpots=@ilaNumberParkingSpots,@xrHotWaterTypeID=@ilaxrHotWaterTypeID,@xrBathRoomStyle1ID=@ilaxrBathRoomStyle1ID,@xrBathRoomStyle2ID=@ilaxrBathRoomStyle2ID,@xrBathRoomStyle3ID=@ilaxrBathRoomStyle3ID,@PentHouseUnitFlag=@ilaPentHouseUnitFlag,@IsInlawSuite=@ilaIsInlawSuite,@CreateUser=@ilaCreateUser,@CreateDate=@ilaCreateDate; 



