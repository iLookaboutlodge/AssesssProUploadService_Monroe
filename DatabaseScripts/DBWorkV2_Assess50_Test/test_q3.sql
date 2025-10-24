	declare @ilaTempTableName varchar(100)='##tempTable1'

	IF OBJECT_ID('tempdb..'+@ilaTempTableName) IS NOT NULL 
		exec('drop table '+@ilaTempTableName)
	exec('select top 0 * into '+@ilaTempTableName+' from [dbo].[Get'+'SFYI'+'TableByPropertyID] ('+'1168483'+','+'2025'+',1)')

	--exec('SELECT * FROM '+@ilaTempTableName)

	----------------------------------------------------------------------------------------------------------------------------
	declare @ilaTempTableColumnNames varchar(100)='##tempTable2'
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

	-- Add the column for the default values
	exec('ALTER TABLE tempdb..'+@ilaTempTableColumnNames+' ADD nameDefault VARCHAR(max) NULL');

	-- Fill in the default values via types
	exec('update t set t.nameDefault=d.[DefaultValue] from '+@ilaTempTableColumnNames+' as t inner join [ila].[ilaTableDefaults] as d	on d.[TableName]='''+'SFYI'+''' and d.[ColumnName]=t.[name]');

	exec('select * from '+@ilaTempTableName)
	exec('select * from '+@ilaTempTableColumnNames)

	-- drop table TempTestData

	CREATE TABLE TempTestData(
		PropertyID varchar(100),
		DType int,
		Descr varchar(max)
	)
	
	select * from TempTestData
	--truncate table TempTestData
	--insert into TempTestData (PropertyID, DType, Descr) select '1', 1, 'tt'

