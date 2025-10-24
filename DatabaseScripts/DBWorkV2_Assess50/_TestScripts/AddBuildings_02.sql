sp_configure 'Show Advanced Options', 1
RECONFIGURE
GO
sp_configure 'Ad Hoc Distributed Queries', 1
RECONFIGURE
GO

declare @yearID smallint = 2022
declare @propertyID varchar(25)='R120781040'
declare @targetTable varchar(100)='Buildings'
declare @targetColumn varchar(100)
declare @targetColumnType varchar(50)
declare @dataValue varchar(max)
declare @dataVAlue_old varchar(max)
declare @modifiedBy varchar(100)

SELECT @modifiedBy=modifiedBy, @targetColumn=TargetColumn, @targetColumnType=TargetColumnType, @dataValue=DataValue, @dataValue_old=DataValue_old 
FROM [Assess50].[ila].[ilaCAMADataUpdates] where propertyID=@propertyID and TargetTable=@targetTable;

declare @SPID VARCHAR(MAX)
SELECT @SPID=CAST(@@SPID AS VARCHAR) EXEC('DROP TABLE IF EXISTS ##Tmp1_'+@SPID)
declare @sqlget nvarchar(max)
set @sqlget='SELECT * INTO ##Tmp1_'+@SPID+ ' FROM OPENROWSET(''SQLNCLI'', ''Server=Assessorsql;Trusted_Connection=yes;'', ''EXEC Assess50.dbo.GetBuildings_List @PropertyID=2015,@YearID=2022,@ActiveFlag=1'')';
select @sqlget
EXEC sp_executesql @sqlget
EXEC('SELECT xrFoundationID, * FROM ##Tmp1_'+@SPID)
EXEC('update ##Tmp1_'+@SPID+' set '+@targetColumn+'='+'cast('+@dataValue+'  as '+ @targetColumnType+')')
EXEC('select xrFoundationID, * from ##Tmp1_'+@SPID)

----------------------------------------------------------------------------------------------------------------------------
-- Extract the column names
EXEC('DROP TABLE IF EXISTS ##Tmp2_'+@SPID)

declare @sql varchar(max)
set @sql='Select column_id, name into ##Tmp2_'+@SPID+' From  Tempdb.Sys.Columns Where Object_ID = Object_ID(''##Tmp1_'+@SPID+''') and [name]<>''VersionID'' order by column_id'
/*	SELECT top 1 STUFF
	(
		(
		SELECT ',' + [name] 
		FROM #tempBuildingsColumnNames FOR XML PATH ('')), 1, 1, ''
		) AS NAMES
	FROM #tempBuildingsColumnNames 
	order by column_id

select * from #tempBuildingsColumnNames order by column_id
*/
select @sql
--EXEC('Select column_id, name into ##Tmp2_'+@SPID+' From  Tempdb.Sys.Columns Where Object_ID = Object_ID(''##Tmp1_'+@SPID+''') and [name]<>''VersionID'' order by column_id')
EXEC('Select column_id, name From  Tempdb.Sys.Columns Where Object_ID = Object_ID(''##Tmp1_71'') and [name]<>''VersionID'' order by column_id')
EXEC('select * from ##Tmp2_'+@SPID)

select xrFoundationID, * from (select top 1 * from Assess50.dbo.Buildings where PropertyID=2015 order by versionid desc) as aa

