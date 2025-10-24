-- Needed for OPENROWSET
--sp_configure 'Show Advanced Options', 1
--RECONFIGURE
--GO
--sp_configure 'Ad Hoc Distributed Queries', 1
--RECONFIGURE
--GO
--SELECT top 0 * INTO ##tempTable FROM OPENROWSET('SQLNCLI', 'Server=Assessorsql;Trusted_Connection=yes;', 'EXEC Assess50.dbo.GetBuildings_List @PropertyID=2015,@YearID=2022,@ActiveFlag=1')

declare @parcelID varchar(100)='R120781040'
declare @targetTable varchar(100)='LivingUnits'
declare @targetColumn varchar(100)
declare @targetColumnType varchar(50)
declare @dataValue varchar(max)
declare @dataVAlue_old varchar(max)
declare @modifiedBy varchar(100)

declare @propertyID int
exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, @parcelID; 
select @propertyID

SELECT @modifiedBy=modifiedBy, @targetColumn=TargetColumn, @targetColumnType=TargetColumnType, @dataValue=DataValue, @dataValue_old=DataValue_old 
FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID=@parcelID and TargetTable=@targetTable;

declare @ilaTempTableName varchar(100)='##tempILATable_'+cast(@@SPID as varchar(10)); select @ilaTempTableName

IF OBJECT_ID('tempdb..'+@ilaTempTableName) IS NOT NULL 
	exec('drop table '+@ilaTempTableName)
exec('select * into '+@ilaTempTableName+' from [dbo].[Get'+@targetTable+'TableByPropertyID] ('+@propertyID+',2022,1)')

exec('SELECT * FROM '+@ilaTempTableName)

declare @sql nvarchar(max)
set @sql = 'update '+@ilaTempTableName+' set CreateDate=GETDATE(),CreateUser='''+@modifiedBy+''', '+@targetColumn+'='+'cast('+@dataValue+'  as '+ @targetColumnType+')';
--select @sql
EXEC sp_executesql @sql

select xrFoundationID, * from (select top 1 * from Assess50.dbo.Buildings where PropertyID=2015 order by versionid desc) as aa



----------------------------------------------------------------------------------------------------------------------------
declare @ilaTempTableColumnNames varchar(100)='##tempILATableColumnNames_'+cast(@@SPID as varchar(10)); select @ilaTempTableColumnNames
IF OBJECT_ID('tempdb..'+@ilaTempTableColumnNames) IS NOT NULL 
	exec('drop table '+@ilaTempTableColumnNames)

exec('Select cols.column_id, cols.[name],
	case ty.[name]   
		when ''binary'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''char'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''datetime2'' then cols.[name] + '' '' + ty.[name] + ''('' + CAST(ty.[precision] as nvarchar(max)) + '')''
		when ''datetimeoffset'' then cols.[name] + '' '' + ty.[name] + ''('' + CAST(ty.[precision] as nvarchar(max)) + '')''
		when ''decimal'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(cols.[precision] as nvarchar(max)) + '','' + cast(cols.[scale] as nvarchar(max)) + '')''
		when ''nchar'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''numeric'' then cols.[name] + '' '' + ''decimal'' + ''('' + cast(cols.[precision] as nvarchar(max)) + '','' + cast(cols.[scale] as nvarchar(max)) + '')''
		when ''nvarchar'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''time'' then cols.[name] + '' '' + ty.[name] + ''('' + CAST(ty.[precision] as nvarchar(max)) + '')''
		when ''varbinary'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		when ''varchar'' then cols.[name] + '' '' + ty.[name] + ''('' + cast(ty.[max_length] AS nvarchar(max)) + '')''
		-- Most standard data types follow the pattern in the other section.  
		-- Non-standard datatypes include: binary, char, datetime2, datetimeoffset, decimal, nvchar, numeric, nvarchar, time, varbinary, and varchar
		else cols.[name] + '' '' + ty.[name]
	end as nameWithType 
	into '+@ilaTempTableColumnNames+'
From  Tempdb.Sys.Columns as cols inner JOIN sys.types ty ON cols.user_type_id = ty.user_type_id 
Where Object_ID = Object_ID(''tempdb..'+@ilaTempTableName+''')
order by column_id')

exec('SELECT * FROM '+@ilaTempTableColumnNames)

--SELECT *
--FROM INFORMATION_SCHEMA.COLUMNS
--WHERE TABLE_NAME = 'Buildings' and COLUMN_NAME='PercentHeated'
--ORDER BY ORDINAL_POSITION

declare @sql2 varchar(max)
set @sql2 = 'declare @ilaVariableList varchar(max); '
set @sql2 = @sql2 + 'select @ilaVariableList=STUFF((SELECT '',@ila'' + [name] FROM tempdb..'+@ilaTempTableColumnNames+' order by column_id FOR XML PATH ('''')), 1, 1, ''''); ';
set @sql2 = @sql2 + 'declare @ilaVariableDeclare varchar(max); '
set @sql2 = @sql2 + 'select @ilaVariableDeclare=STUFF((SELECT '',@ila'' + nameWithType FROM '+@ilaTempTableColumnNames+' order by column_id FOR XML PATH ('''')), 1, 1, ''''); '
set @sql2 = @sql2 + 'declare @ilaVariableAssignment varchar(max); '
set @sql2 = @sql2 + 'select @ilaVariableAssignment=STUFF((select '',@ila''+ [name] + ''='' + [name] from '+@ilaTempTableColumnNames+' order by column_id for xml path('''')), 1, 1, ''''); '
set @sql2 = @sql2 + 'declare @ilaVariableSPCall varchar(max); '
set @sql2 = @sql2 + 'select @ilaVariableSPCall=STUFF((select '',@''+ [name] + ''=@ila'' + [name] from '+@ilaTempTableColumnNames+' order by column_id for xml path('''')), 1, 1, ''''); '
set @sql2 = @sql2 + 'select @ilaVariableList, @ilaVariableDeclare, @ilaVariableAssignment, @ilaVariableSPCall; '
set @sql2 = @sql2 + 'exec(''declare ''+@ilaVariableDeclare+''; select ''+@ilaVariableAssignment+'' from '+@ilaTempTableName+'; EXECUTE [dbo].[Update'+@targetTable+'] ''+@ilaVariableSPCall); '
--set @sql2 = @sql2 + 'exec(''select ''+@ilaVariableAssignment+'' from '+@ilaTempTableName+'''); '
--set @sql2 = @sql2 + 'EXECUTE [dbo].[Update'+@targetTable+'] @ilaVariableSPCall'
select @sql2 as '@sql2'
exec(@sql2)

--declare @sql2 varchar(max) = 'declare '+@ilaVariableDeclare+';'+'select '+@ilaVariableAssignment+' from '+@ilaTempTableName+';'
--	+'EXECUTE [dbo].[Update'+@targetTable+'] '+@ilaVariableSPCall+''  
--select @sql2 as '@sql2'
--exec (@sql2);

--select column_id as "@ColumnID", [name] as "@ColumnName" from ##tempILATableColumnNames order by column_id for xml path('Column'), ROOT('Columns')
--select ','+ [name] from ##tempILATableColumnNames order by column_id for xml path('')
--select ',@'+ [name] + '=' + [name] from ##tempILATableColumnNames order by column_id for xml path('')


--PropertyID,YearID,ActiveFlag,BuildingID,SectionID,UserBuildingReference,UserSectionReference,BuildingSequence,xrValuationOptionID,xrBuildingTypeID,AverageHeightFloor,xrExteriorWallID,xrExteriorWallID2,SecondaryExteriorWallPercent,xrPartitionID,xrFloorCoverID,xrFloorCoverID2,SecondaryFloorsPercent,xrBasementFloorID,BasementGarage,xrParkingID,xrElectricID,xrInsulationID,xrPlumbingID,xrHeatFuelID,xrHeatID,xrHeatID2,NumberofHeatingSystems,PercentHeated,SecondaryPercentHeated,PercentAirConditioned,xrIntVsExtID,xrStoryHeightID,xrFoundationID,xrSubFloorID,CommercialUnits,xrCommercialUOMID,ResidentialUnits,xrFrameID,xrInteriorWallID,xrInteriorWallID2,SecondaryInteriorWallPercent,xrRoofStructureID,xrRoofCoverID,Color,xrViewCodeID,xrQualityID,YearBuilt,EffectiveYearBuilt,xrCondoLocationID,xrCondoFloorLevelID,CondoFloorsInBuilding,CondoPercentOwner,xrComplexID,xrAltLandUseID,AltLandUsePercent,xrJurisdictionID,FullBath,xrFullBathRatingID,AdditionalFullBath,xrAdditionalFullBathRatingID,ThreeQuarterBath,xrThreeQuarterBathRatingID,AdditionalThreeQuarterBath,xrAdditionalThreeQuarterBathRatingID,HalfBath,xrHalfBathRatingID,AdditionalHalfBath,xrAdditionalHalfBathRatingID,OtherFixtures,xrOtherFixturesRatingID,Kitchen,xrKitchenRatingID,AdditionalKitchen,xrAdditionalKitchenRatingID,FirePlaces,xrFirePlaceRatingID,WSFlues,xrWSFluesRatingID,SolarHotWaterPercent,CentralVacuumPercent,PercentCommonWall,PercentSprinkled,xrShapeID,MobileHomeLength,MobileHomeWidth,Perimeter,NetFactor,xrDeveloperID,BuildingName,OverrideValue,ElevatorsPercent,SecondaryRoofStructurePercent,SecondaryRoofCoverPercent,xrRoofStructureID2,xrRoofCoverID2,xrCeilingCoverID,xrCeilingCoverID2,SecondaryCeilingCoverPercent,xrFrameID2,SecondaryFramePercent,Quantity,xrKitchenStyleID,xrKitchenTypeID,xrKitchenStyle2ID,xrKitchenStyle3ID,NumberParkingSpots,xrHotWaterTypeID,xrBathRoomStyle1ID,xrBathRoomStyle2ID,xrBathroomStyle3ID,PentHouseUnitFlag,IsInlawSuite,CreateUser,CreateDate



