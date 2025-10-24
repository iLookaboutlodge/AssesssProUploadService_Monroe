use Assess50MonroeTest
GO

select @@SPID

select * from [dbo].[GetBuildingsTableByPropertyID] ('1048500',2025,1)

Select cols.column_id, cols.[name],
	case ty.[name]   
		when 'binary' then ty.[name] + '(' + cast(ty.[max_length] AS nvarchar(max)) + ')'
		when 'char' then ty.[name] + '(' + cast(ty.[max_length] AS nvarchar(max)) + ')'
		when 'datetime2' then ty.[name] + '(' + CAST(ty.[precision] as nvarchar(max)) + ')'
		when 'datetimeoffset' then ty.[name] + '(' + CAST(ty.[precision] as nvarchar(max)) + ')'
		when 'decimal' then ty.[name] + '(' + cast(cols.[precision] as nvarchar(max)) + ',' + cast(cols.[scale] as nvarchar(max)) + ')'
		when 'nchar' then ty.[name] + '(' + cast(ty.[max_length] AS nvarchar(max)) + ')'
		when 'numeric' then 'decimal' + '(' + cast(cols.[precision] as nvarchar(max)) + ',' + cast(cols.[scale] as nvarchar(max)) + ')'
		when 'nvarchar' then ty.[name] + '(' + cast(ty.[max_length] AS nvarchar(max)) + ')'
		when 'time' then ty.[name] + '(' + CAST(ty.[precision] as nvarchar(max)) + ')'
		when 'varbinary' then ty.[name] + '(' + cast(ty.[max_length] AS nvarchar(max)) + ')'
		when 'varchar' then ty.[name] + '(' + cast(ty.[max_length] AS nvarchar(max)) + ')'
		else ty.[name]
	end as nameType
From  Sys.Columns as cols inner JOIN sys.types ty ON cols.user_type_id = ty.user_type_id 
--where ty.name = 'Buildings'
Where Object_ID = 1609998901 --Object_ID('Buildings')
order by column_id

select Object_ID('Buildings')

select * from  Sys.Tables where name like '%Building%'


--select distinct [ila].[KVParserWithKey] ((replace(replace(RowPKFilter,' and ',','),'~',',')),'CAID') as CAID, RowPKFilter
select distinct [ila].[KVParserWithKey] ((replace(replace(RowPKFilter,' and ',','),'~',',')),'CAID') as CAID, RowPKFilter
from (
	select 'CAID=76654865~YearID = 2024 and ActiveFlag = 1' as RowPKFilter 
) a

select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, RowPKFilter
from (
	select 'CAID=2 AND PCAID = 1' as RowPKFilter 
) a

select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, RowPKFilter
from (
	select 'CAID=3' as RowPKFilter 
) a

select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, RowPKFilter
from (
	select 'YearID = 2024 and ActiveFlag = 1' as RowPKFilter 
) a


select * FROM [Assess50MonroeTest].[dbo].[Activities] where CreateUser like 'apex%'
select * FROM [Assess50MonroeTest].[dbo].[Buildings] where CreateUser like 'apex%'
select * FROM [Assess50MonroeTest].[dbo].Employees where username like '%apex%'
--apro
select * from [Assess50MonroeTest].INFORMATION_SCHEMA.TABLES where TABLE_NAME like '%employee%'

select * FROM [Assess50MonroeTest].[dbo].[BuildingDepreciation] where PropertyID = '1000876'


select * from ila.ilaCAMAUpdates where propertyID = '8565291'
select * from ila.ilaCAMADataUpdates where propertyID = '8565291'
select * from ila.ilaCAMAMediaUpdates where propertyID = '8565291'
select * from ila.ilaCAMADataUpdates where propertyID = '8565291' and statusID = 0

declare @json varchar(max)
select top 1 @json=uploadedJSON from ila.ilaCAMAUpdates where propertyID = '1000876'
print  @json


select * from ila.ilaCAMADataUpdates where RowOperation='I' and TargetTable = 'Activities'

select * from [dbo].[GetBuildingsTableByPropertyID]('1000434',2022,1)


select top 100 * From PropertyLookup where lookupyearid = 2025
select top 10 * from [PropertyNewConstruction]
select * from [ila].[LUT_TableID]

--insert into [ila].[LUT_TableID] select 'Land' TableName, 'LandID' TableIDName, NULL ParentIDName, NULL SequenctColumnName

select *		
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1000876' and RowOperation='U' and statusID=0
and TargetTable = 'BuildingDepreciation'

		SELECT distinct TargetTable
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID='1000876' and RowOperation='I' and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			and TargetTable='Buildings'
			and UpdateType='maintenance'

		SELECT distinct TargetTable
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID='1000434' and RowOperation='I' and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			--and (isnull(RowPKFilter,'')='' or RowPKFilter like '%BuildingID=0%')
			and (isnull(RowPKFilter,'') like 'CAID%' or RowPKFilter like '%PCAID=0%')
			and TargetTable='BuildPermits'
			and UpdateType='maintenance'

		SELECT distinct TargetTable
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID='1000434' and RowOperation='I' and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			and isnull(RowPKFilter,'') like 'CAID%'
			and UpdateType='maintenance'
		order by TargetTable


			select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, RowPKFilter
			FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
			where propertyID='1000434' and RowOperation='I' and statusID=0
				and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
				and isnull(RowPKFilter,'') like 'CAID%'
				and TargetTable='Activities'
				and UpdateType='maintenance'
			order by CAID

	SELECT *
	FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
	where propertyID='1000434' and TargetTable='Activities' and statusID=0 and RowOperation='I'
		and RowPKFilter like 'CAID='+cast(3 as varchar(100))+'%'
		and UpdateType='maintenance'

/*
declare
	@return_value int 

--declare	@newTableID bigint 

--EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '1000434',@targetTable ='Activities',@modifiedBy='APEX',@parentID=null,
--	@CAID=3, @updateType='maintenance', @newTableID = @newTableID OUTPUT

--select @newTableID


EXEC @return_value=[ila].[sp_ilaTableUpdateV2_UpdateType] @parcelID = '1000876', @targetTable ='BuildingDepreciation', @versionID=516394,@updateType='maintenance',@modifiedBy='APEX'
*/


select * FROM [Assess50MonroeTest].[dbo].[Activities] where PropertyID = '1000434'
select * FROM [Assess50MonroeTest].[dbo].[Activities] where BuildPermitID is not null

select * FROM [Assess50MonroeTest].[dbo].[SketchedAreas] where PropertyID = '1000434'

/*
select *		
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1000876' and RowOperation='I' and statusID=0
and TargetTable = 'Activities'


declare
	@return_value int 

declare	@newTableID bigint 

	EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '1000876',@targetTable ='Activities',@modifiedBy='APEX',@parentID=null,
		@CAID=8, @updateType='maintenance', @newTableID = @newTableID OUTPUT

select @newTableID

*/

/*
select *		
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1000876' and RowOperation='I' and statusID=0
and TargetTable = 'BuildingDepreciation'


declare
	@return_value int 

declare	@newTableID bigint 

	EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '1000876',@targetTable ='Activities',@modifiedBy='APEX',@parentID=null,
		@CAID=8, @updateType='maintenance', @newTableID = @newTableID OUTPUT

select @newTableID
*/

select *,		-- update d set 
statusID = 100
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] d
where propertyID='1000876' --and RowOperation='I' --and statusID=0
and TargetTable = 'Properties'


select *		
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1000876' --and RowOperation='I' --and statusID=0
and TargetTable = 'GeneralNotes'

				EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = @parcelID,@targetTable =@targetTableName,@modifiedBy=@modifiedBy,@parentID=null,
					@CAID=@CAID, @updateType=@updateType, @newTableID = @newTableID OUTPUT


--/*
select *		
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1000876' and RowOperation='I' and statusID=0
and TargetTable = 'Land'


declare
	@return_value int 

declare	@newTableID bigint 

	EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '1000876',@targetTable ='GeneralNotes',@modifiedBy='APEX',@parentID=null,
		@CAID=53, @updateType='maintenance', @newTableID = @newTableID OUTPUT

select @newTableID
--*/

select * -- select distinct TargetTable
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] d
where propertyID='1000876' --and RowOperation='I' --and statusID=0
and TargetTable = 'Image'

select *
FROM [Assess50MonroeTest].[ila].[ilaCAMAMediaUpdates] d
where propertyID='1000876' --and RowOperation='I' --and statusID=0
and TargetTable = 'Image'

SELECT ID  
FROM [Assess50MonroeTest].[ila].[ilaCAMAMediaUpdates] 
where propertyID='1000876' and RowOperation='I' and statusID=0
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
	--and (isnull(RowPKFilter,'')='' or RowPKFilter like '%VersionID=0%')
	and (isnull(RowPKFilter,'') like 'CAID%')
	and TargetTable='Sketch'
ORDER BY ID

--ActiveFlag=1 AND BuildingID=10 AND PropertyID=1000876 AND SectionID=0 AND VersionID=376361 AND YearID=2021


select * -- delete d 
FROM [Assess50MonroeTest].[ila].[ilaCAMAMediaUpdates] d 
where  propertyID='8565291'


select * -- delete d 
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] d 
where  propertyID='8565291'
and statusID = 0

	SELECT distinct TargetTable, RowPKFilter, [ItemOperation], ID
	FROM [Assess50MonroeTest].[ila].[ilaCAMAMediaUpdates] 
	where propertyID='8565291' and RowOperation='U' and statusID=0
		and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
		and DescString<>'ApexThumbnail'
		and DescNote not like '%PRIMARY%'
	order by TargetTable, RowPKFilter


select * from Sketch where PropertyId = '1168343'
select * from Image where PropertyId = '1168343'
select * from Buildings where PropertyId = '1168343'

DECLARE	@return_value int
EXEC @return_value=[ila].[sp_ila_AllTablesUpdateV2_UpdateType] @parcelID = '8565291', @modifiedBy = 'APEX'
SELECT	'Return Value' = @return_value


SELECT * --distinct TargetTable, RowPKFilter
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='8565291' and RowOperation='I' and statusID=100
and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
and TargetTable='Buildings'

SELECT *
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='8565291' and RowOperation='I' and statusID=0
and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
--and (isnull(RowPKFilter,'')='' or RowPKFilter like '%VersionID=0%')
and (isnull(RowPKFilter,'') like 'CAID%')
and RowPKFilter like '%PCAID='+cast(2 as varchar(20))+'%'
and TargetTable='BuildingDepreciation'
and UpdateType='new'

DECLARE	@return_value int, @newTableID bigint = null

EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = '8565291',@targetTable ='BuildingDepreciation',@modifiedBy='APEX',@parentID=66999, 
@CAID=2, @updateType='new', @newTableID=@newTableID OUTPUT

SELECT @return_value as 'return_value'


SELECT * -- delete
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1168343' and TargetTable='BuildingDepreciation' and statusID=0 and RowOperation='I'

--update u set statusid = 100 from ila.ilaCAMADataUpdates u where propertyID = '8565291' and statusid = 0

select * from ila.ilaCAMAUpdates where propertyID = '1168483'
select * from ila.ilaCAMADataUpdates where propertyID = '1168483' and statusid = 0
select * from ila.ilaCAMAMediaUpdates where propertyID = '1168483' and statusid = 0

select * from ila.ilaCAMADataUpdates where propertyID = '1168220' and TargetTable = 'Buildings'
select * from ila.ilaCAMADataUpdates where propertyID = '1168220' and TargetTable = 'Sfyi'

SELECT distinct TargetTable
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1168220' and RowOperation='I' --and statusID=0
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
	and (isnull(RowPKFilter,'') like 'CAID%' and RowPKFilter like '%PCAID=%' and RowPKFilter like '%BuildingID=%')
	and UpdateType='maintenance'

select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'PCAID') as PCAID, RowPKFilter, TargetTable
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1168220' and RowOperation='I' --and statusID=0
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
	and (isnull(RowPKFilter,'') like 'CAID%' and RowPKFilter like '%PCAID=%' and RowPKFilter like '%BuildingID=%')
	and UpdateType='maintenance'
order by CAID


select * from Buildings where propertyID = '1087084'
select * from Sfyi where propertyID = '1087084'
select * from Land where propertyID = '1087084'


DECLARE	@return_value1 int
declare @Bld_Saved_Ret_ID int = null
EXEC @return_value1=[ila].[sp_ilaTableGetSavedBuildingID] @parcelID = '1168220', @targetTable = 'Sfyi', 
@CAID=13, @PCAID=0, @Bld_Saved_Ret_ID=@Bld_Saved_Ret_ID OUTPUT
select @Bld_Saved_Ret_ID as BuildingID_Saved, @return_value1 as retvalue



select cd.Bld_Saved_Ret_ID 
from ila.ilaCAMADataUpdates cd
where cd.propertyID = '1168220' 
and cd.TargetTable = 'Buildings' and cd.TargetColumn = 'BuildingID'
--and cd.RowOperation='I' 
and exists (
	select cdi.*
	from ila.ilaCAMADataUpdates cdi
	where cdi.propertyID = cd.propertyID
	and cdi.TargetTable = 'Sfyi' and cdi.TargetColumn = cd.TargetColumn
	and cdi.RowOperation=cd.RowOperation
	and cdi.DataValue = cd.DataValue
)

select *
from ila.ilaCAMADataUpdates cd
where cd.propertyID = '1168220' 
and cd.TargetTable = 'Sfyi' and cd.TargetColumn = 'BuildingID'
and cd.RowOperation='I' 


DECLARE	@return_value int, @Bld_Saved_Ret_ID int = null
EXEC @return_value=[ila].[sp_ilaTableGetSavedBuildingID] @parcelID = '1168335',@targetTable ='Sfyi', @Bld_Saved_Ret_ID=@Bld_Saved_Ret_ID OUTPUT
select @Bld_Saved_Ret_ID as BuildingID_Saved, @return_value as retvalue



select top 20 * from ImageData order by imagedataid desc

select * from Image where propertyID = '1168271'

SELECT * --distinct TargetTable, RowPKFilter, [ItemOperation], ID
FROM [Assess50MonroeTest].[ila].[ilaCAMAMediaUpdates] 
where propertyID='1168271' and RowOperation='U' --and statusID=0
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
	and isnull(DescString,'') <> 'ApexThumbnail'
	and DescNote not like '%PRIMARY%'
order by TargetTable, RowPKFilter

SELECT distinct TargetTable
FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
where propertyID='1168343' and RowOperation='I' and statusID=0
	and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
	--and (isnull(RowPKFilter,'')='' or RowPKFilter like '%VersionID=0%')
	and (isnull(RowPKFilter,'') like 'CAID%')
	and RowPKFilter like '%PCAID='+cast(2 as varchar(20))+'%'
	and TargetTable='BuildingDepreciation'
	and UpdateType='new'


