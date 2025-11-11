select * from ila.ilaCAMAUpdates where propertyID = '1000876'
select * from ila.ilaCAMADataUpdates where propertyID = '1000876' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1000876' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1001970'
select * from ila.ilaCAMADataUpdates where propertyID = '1001970' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1001970' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1001261'
select * from ila.ilaCAMADataUpdates where propertyID = '1001261' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1001261' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1002372'
select * from ila.ilaCAMADataUpdates where propertyID = '1002372' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1002372' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1507351'
select * from ila.ilaCAMADataUpdates where propertyID = '1507351' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1507351' and statusid = 0

select * from Buildings where propertyid = '1000698'


select * from SketchedAreas where PropertyID = '1507351' and yearid = 2025
select * from Sketch where PropertyID = '1507351'
select * from [Image] where PropertyID = '1507351'
select * from [ImageData] where ImageDataID = 530214

select * from Employees where username like 'Apex%'


select * from ila.ilaCAMAUpdates where propertyID = '8770367'
select * from ila.ilaCAMADataUpdates where propertyID = '8770367' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '8770367' and statusid = 0

--delete from ila.ilaCAMADataUpdates where propertyID = '8770367' and id =4863


select * from ila.ilaCAMAUpdates where propertyID = '1168416'
select * from ila.ilaCAMADataUpdates where propertyID = '1168416' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168416' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1168408'
select * from ila.ilaCAMADataUpdates where propertyID = '1168408' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168408' and statusid = 0

select * from ila.ilaCAMADataUpdates where propertyID = '1168408' and RowPkFilter='CAID=2' 

select * from ila.ilaCAMAUpdates where propertyID = '1168521'
select * from ila.ilaCAMADataUpdates where propertyID = '1168521' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168521' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1090476'
select * from ila.ilaCAMADataUpdates where propertyID = '1090476' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1090476' and statusid = 0
select * from Buildings where propertyID = '1090476'
select AdditionalDescription,CreateUser,* from BuildPermits where propertyID = '1090476'
select CreateUser,* from GeneralNotes where propertyID = '1090476'
select * from SketchedAreas where PropertyID = '1090476' and yearid = 2025
select * from Sketch where PropertyID = '1090476'
select * from [Image] where PropertyID = '1090476'
select * from [ImageData] where ImageDataID = 520167


select * from Sfyi where propertyID = '1168530'

select * from Properties where propertyID = '8770367'
select * from xrImprovedStatus

select * from ila.ilaCAMAUpdates where propertyID = '1168301'
select * from ila.ilaCAMADataUpdates where propertyID = '1168301' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168301' and statusid = 0
select * from ila.ilaCAMADataUpdates where propertyID = '1168301' and TargetTable = 'Buildings'


select * from ila.ilaCAMAUpdates where propertyID = '1089915'
select * from ila.ilaCAMADataUpdates where propertyID = '1089915' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1089915' and statusid = 0
select * from ila.ilaCAMADataUpdates where propertyID = '1089915' and TargetTable = 'Buildings'

select * from ila.ilaCAMAUpdates where propertyID = '1168319'
select * from ila.ilaCAMADataUpdates where propertyID = '1168319' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168319' and statusid = 0
select * from ila.ilaCAMADataUpdates where propertyID = '1168319' and TargetTable = 'Buildings'

select * from ila.ilaCAMAUpdates where propertyID = '1168351'
select * from ila.ilaCAMADataUpdates where propertyID = '1168351' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168351' and statusid = 0
select * from ila.ilaCAMADataUpdates where propertyID = '1168351' and TargetTable = 'Buildings'
select * from ila.ilaCAMADataUpdates where propertyID = '1168351' and TargetColumnType like 'bit%' --and TargetColumn='UseBuildingQualityFlag'

--delete from ila.ilaCAMAMediaUpdates where propertyID = '1168351' and statusid = 0

select * from Buildings where propertyID = '1089915'
select UseBuildingQualityFlag, * from Sfyi where propertyID = '1168351' and isnull(activeflag,0) =1
select * from GeneralNotes where propertyID = '1168351'


select * from ila.ilaCAMAUpdates where propertyID = '1168262'
select * from ila.ilaCAMADataUpdates where propertyID = '1168262' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168262' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '8565291'
select * from ila.ilaCAMADataUpdates where propertyID = '8565291' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '8565291'

select * from ila.ilaCAMAUpdates where propertyID = '1168327'
select * from ila.ilaCAMADataUpdates where propertyID = '1168327' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168327' and statusid = 0
select distinct TargetTable from ila.ilaCAMADataUpdates where propertyID = '1168246'

select * from ila.ilaCAMAUpdates where propertyID = '1168211'
select * from ila.ilaCAMADataUpdates where propertyID = '1168211' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168211' and statusid = 0
select distinct TargetTable from ila.ilaCAMADataUpdates where propertyID = '1168211' and RowOperation='I'
select * from ila.ilaCAMADataUpdates where propertyID = '1168211' and RowOperation='I' and TargetTable = 'GeneralNotes'

select * from ila.ilaCAMADataUpdates where propertyID = '1168211' and TargetColumn = 'xrAltLandUseID'

--delete from ila.ilaCAMAUpdates where propertyID = '1168211'
--delete from ila.ilaCAMADataUpdates where propertyID = '1168211' 
--delete from ila.ilaCAMAMediaUpdates where propertyID = '1168211' 

select * from ila.ilaCAMAUpdates where propertyID = '1168351'
select * from ila.ilaCAMADataUpdates where propertyID = '1168351' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168351' and statusid = 0

select * from ila.ilaCAMADataUpdates where propertyID = '1168491' order by TargetTable, TargetColumn, RowPKFilter
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168491' order by TargetTable, TargetColumn, RowPKFilter

select * from PropertyLookup where yearid = 2025 and UserAccount='1168491'

select BuildingID,* from BuildPermits where propertyID = '1168491'

select * from [ila].[ilaTableDefaults]

select * from ila.ilaCAMADataUpdates where propertyID = '1168254' and TargetTable = 'BuildingDepreciation'
select * from ila.ilaCAMADataUpdates where propertyID = '1168254' and TargetTable = 'SFYI'
select * from ila.ilaCAMADataUpdates where propertyID = '1168254' and TargetTable = 'GeneralNotes'

select * from GeneralNotes where propertyID = '1168254'
select * from BuildingDepreciation where propertyID = '1168254'
select * from Buildings where propertyID = '1168254'

select *, -- update cd set
statusid = 0
from ila.ilaCAMADataUpdates cd
where propertyID = '1168327' and TargetTable='Buildings' and RowOperation='I'

select * from Activities where propertyID = '1168327'
select * from BuildingDepreciation where propertyID = '1168327'
select * from Buildings where propertyID = '1168327'
select BuildingID,* from BuildPermits where propertyID = '1168327'
select * from GeneralNotes where propertyID = '1168327'
select * from Land where propertyID = '1168327'
select * from LivingUnits where propertyID = '1168327'
select * from Sfyi where propertyID = '1168327'

select * from xrZoning where (xrZoningID = 92 or xrZoningID = 0)
select * from xrGeneralNote

select * from Zoning where PropertyID = '1168262'
select * from GeneralNotes where PropertyID = '1168262'

select * from Activities where propertyID = '1168211' and CreateUser = 'APEX'
select * from BuildingDepreciation where propertyID = '1168211' and CreateUser = 'APEX'
select * from Buildings where propertyID = '1168319' and CreateUser = 'APEX'
select * from BuildPermits where propertyID = '1168211' and CreateUser = 'APEX'
select * from GeneralNotes where propertyID = '1168211' and CreateUser = 'APEX'
select * from Land where propertyID = '1168211' and CreateUser = 'APEX'
select * from LivingUnits where propertyID = '1168211' and CreateUser = 'APEX'
select * from Sfyi where propertyID = '1168211' and CreateUser = 'APEX'


select * from ila.ilaCAMADataUpdates where propertyID = '1168246' AND TargetTable='Buildings' and RowOperation='I'


select * from ila.ilaCAMADataUpdates where propertyID = '1168246' AND TargetTable='GeneralNotes'

select * from GeneralNotes where PropertyID = '1168246'
select * from BuildPermits where PropertyID = '1168246'

--1
select * from xrLandUnit
select * from xrSpecial
select * from xrOverride


SELECT distinct TargetTable, RowPKFilter
FROM [Assess50Monroe].[ila].[ilaCAMADataUpdates] 
where propertyID='8565291' and RowOperation='U' and statusID=0
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
	and UpdateType='maintenance'
order by TargetTable, RowPKFilter

select * from BuildingDepreciation where VersionID=544417
--ActiveFlag=1 AND BuildingDepreciationID=32052 AND BuildingID=32052 AND PropertyID=8565291 AND SectionID=0 AND VersionID=544417 AND YearID=2025


SELECT [TableIDName],[ParentIDName]
FROM [Assess50Monroe].[ila].[LUT_TableID]
where TableName='BuildingDepreciation'

declare @tableID int = null
declare @parentID int = null
select @tableID = BuildingDepreciationID, @parentID = BuildingID from BuildingDepreciation where VersionID= 544417
select @tableID, @parentID

--select max(VersionID)
select * from BuildingDepreciation where BuildingDepreciationID = 32052 and BuildingID = 32052 

select * from BuildingDepreciation where PropertyID = '1168343'

select * from Buildings where PropertyID = '1168343'

declare @return_value int,
		@newTableID int

EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '1168343',@targetTable ='BuildingDepreciation',@modifiedBy='APEX',@parentID=67001, 
	@CAID=1, @PCAID=2, @updateType='new', @newTableID=@newTableID OUTPUT

select * -- update 
from [ila].[LUT_TableID] u

select *, -- update s set
BuildingID = 67002
from SFYI s
where PropertyID = '1168394' --and Sfyiid = 322510

select * from Buildings where PropertyID = '1168335'

select * from SFYI where PropertyID = '1168335'

select * from Activities where PropertyID = '1168335'

select * from ila.ilaCAMADataUpdates 
where propertyID = '1168335' and TargetTable = 'Sfyi'
and RowOperation = 'I'


select * from Buildings where PropertyID = '1168483'
select * from SFYI where PropertyID = '1168483'

select * from ila.ilaCAMAUpdates where propertyID = '1168483'
select * from ila.ilaCAMADataUpdates where propertyID = '1168483' and TargetTable = 'SFYI' 
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168483'


select * from Buildings where PropertyID = '1089028'
select * from SFYI where PropertyID = '1089028'

select * from ila.ilaCAMAUpdates where propertyID = '1089028'
select * from ila.ilaCAMADataUpdates where propertyID = '1089028' --and TargetTable = 'SFYI' 
select * from ila.ilaCAMAMediaUpdates where propertyID = '1089028'

--delete from Buildings where PropertyID = '1089028' -- and BuildingID = 
--delete from SFYI where PropertyID = '1089028'

--delete from ila.ilaCAMAUpdates where propertyID = '1089028'
--delete from ila.ilaCAMADataUpdates where propertyID = '1089028'
--delete from ila.ilaCAMAMediaUpdates where propertyID = '1089028'

-- truncate table TempTestData
select * from TempTestData

select DataValue, Bld_Saved_Ret_ID from ila.ilaCAMADataUpdates where propertyID = '1089028' and TargetTable = 'Buildings' and TargetColumn = 'BuildingID'

declare @n1 as bigint = 2323

select ' set nameDefault='+cast(@n1 as varchar(100))


select * from SketchedAreas where PropertyID = '1168211' and yearid = 2025
select * from BuildPermits where PropertyID = '1168211' and yearid = 2025
select * from xrBuildPermit
select * from xrDeveloper
select * from xrLandUse --where LandUse = '01EC'
select * from xrExternalObs --where LandUse = '01EC'

select distinct LandUse,ShortDescription from xrLandUse l
inner join (
	select xrPrimaryLandUseID as xrLandUseID from Properties where PropertyID = '1168211'
	union
	select xrAltLandUseID as xrLandUseID  from Land where PropertyID = '1168211' 
	union
	select xrAltLandUse2ID as xrLandUseID  from Land where PropertyID = '1168211'
) t on l.xrLandUseID = t.xrLandUseID
and l.ActiveFlag = 1 and YearID = 2017

exec GetxrLandUseListByPropertyID @xrCustomerID=1,@YearID=2025,@ActiveFlag=1,@propertyID=1168211

SELECT Distinct A.*
FROM GetxrLandUseTable(1, 2025, 1) A

--SELECT * FROM Assess50Monroe..GetxrExternalObsTable(1,2025,1)



--declare @return_value int,
--		@newTableID int,
--	@parcelID varchar(100),
--	@modifiedBy varchar(100),
--	@rowOperation varchar(5),
--	@updateType varchar(50),
--	@yearID smallint


----EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '1168343',@targetTable ='BuildingDepreciation',@modifiedBy='APEX',@parentID=67001, 
----	@CAID=1, @PCAID=2, @updateType='new', @newTableID=@newTableID OUTPUT

--EXEC @return_value=[ila].[sp_ila_AllTablesInsertV2_UpdateType] 
--	@parcelID = @parcelID,
--	@modifiedBy = @modifiedBy
--	@rowOperation =@rowOperation
--	@updateType = ,
--	@yearID = 2025
--AS


--sELECT t.name AS TableName, s.name AS SchemaName, c.name AS ColumnName
--	FROM sys.columns c
--	JOIN sys.tables t ON c.object_id = t.object_id
--	JOIN sys.schemas s ON t.schema_id = s.schema_id
--	WHERE c.name like  '%SourceID%' 

exec GetOriginalCode @xrCustomerID=1,@fieldname=N'DepreciationSource',@fieldvalue=N'1'

SELECT name, object_id, type_desc, create_date, modify_date
FROM sys.procedures
WHERE name LIKE '%depre%';


------------------------------------------

declare
@xrCustomerID as int =1,
@YearId as int = 2025,
@ActiveFlag as int=1,
@Fill as int=1 --Set to 1 to fill, 0 to only get changes since yesterday


--drop table ilookabout..xrExternalObs
select * into ilookabout..xrExternalObs from Assess50Monroe..GetxrExternalObsTable(@xrCustomerID,@Yearid,@ActiveFlag)

--drop table ilookabout..xrFunctional
select * into ilookabout..xrFunctional from Assess50Monroe..GetxrFunctionalTable(@xrCustomerID,@Yearid,@ActiveFlag)


--select * from Assess50Monroe..xrFunctional
--select * from Assess50Monroe..GetxrFunctionalTable(@xrCustomerID,@Yearid,@ActiveFlag)

--select * from Assess50Monroe..SFYI where PropertyID = '8565291'

--select * from Assess50Monroe..xrDepreciationSource

--exec Assess50Monroe..spc_xrDepreciationSource

select * from ilookabout..xrExternalObs
select * from ilookabout..xrFunctional

select * from Buildings where propertyid = '1089991' and buildingid = 40566

select * from Buildings where propertyid = '1089028'
select * from BuildingDepreciation where propertyid = '1089028'

select * from LivingUnits where propertyid = '1089028'

select * from GeneralNotes where PropertyID = '1168246'

select * from Land where propertyid = '1168246'

--1168246

/*

declare @return_value int

declare
	@parcelID varchar(100) = '1168327',
	@modifiedBy varchar(100) = 'APEX',
	@rowOperation varchar(5)='I',
	@updateType varchar(50)='new',
	@yearID smallint = 2025

EXEC @return_value=[ila].[sp_ila_AllTablesInsertV2_UpdateType]
	@parcelID = @parcelID,
	@modifiedBy = @modifiedBy,
	@rowOperation =@rowOperation,
	@updateType = @updateType,
	@yearID = @yearID

--*/