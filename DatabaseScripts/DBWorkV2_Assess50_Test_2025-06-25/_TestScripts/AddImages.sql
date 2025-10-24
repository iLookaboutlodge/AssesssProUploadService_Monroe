
SELECT * FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
--update [Assess50].[ila].[ilaCAMAMediaUpdates] set TargetColumn='ImageData', TargetColumnType='varbinary(max)', RowPKFilter='VersionID=1491392'
where propertyID='R267089100' and TargetTable='Image' and ID=20

select * from [dbo].[Image] as i inner join [dbo].[ImageData] as id on id.ImageDataID=i.ImageDataID  where PropertyID=1210
return;

---------------------------------------------------------------------------------------------------------------------------------------------
declare @rowPKFilter varchar(255)=null;
SELECT @rowPKFilter=RowPKFilter -- select *
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
where propertyID='R267089100' and TargetTable='Image' and RowOperation='I' --and RowPKFilter like '%VersionID=0%'

SELECT [key] = LEFT(s.value, ca.pos - 1),
       [value] = SUBSTRING(s.value, ca.pos + 1, 8000)
	   into #tmpRowPKFilter
FROM STRING_SPLIT(@rowPKFilter, '&') s
CROSS APPLY (VALUES(CHARINDEX('=', s.value))) ca(pos);

declare @VersionID int = null;
declare @BuildingID int = null;
select @VersionID=[value] from #tmpRowPKFilter where [key]='VersionID'
select @BuildingID=[value] from #tmpRowPKFilter where [key]='BuildingID'

select @VersionID, @BuildingID

	-- Get the new ID for the TargetTable
	declare @newImageID bigint=null
	declare @tableIDName nvarchar(50);

	declare @sql1 nvarchar(max)='Declare @tablevar table(Fieldname nvarchar(50), FieldValue bigint); insert into @tablevar(Fieldname, FieldValue) exec GetNextID @FieldName=@tableIDName,@Chunk=0';
	set @sql1 = @sql1+'select @newID=FieldValue from @tablevar; ' 

	select @tableIDName=TableIDName from [ila].[LUT_TableID] where TableName='Image';
	EXECUTE sp_executesql @sql1, N'@tableIDName nvarchar(50), @newID bigint OUTPUT', @tableIDName=@tableIDName, @newID = @newImageID OUTPUT
	select @tableIDName as[tableIDName], @newImageID as [newID]

	declare @newImageDataID bigint=null
	select @tableIDName=TableIDName from [ila].[LUT_TableID] where TableName='ImageData';
	EXECUTE sp_executesql @sql1, N'@tableIDName nvarchar(50), @newID bigint OUTPUT', @tableIDName=@tableIDName, @newID = @newImageDataID OUTPUT
	select @tableIDName as[tableIDName], @newImageDataID as [newID]

	exec AddImage @VersionID=@VersionID,@PropertyID=1210,@BuildingID=@BuildingID,@YearID=2022,@ActiveFlag=1,@ImageID=@newImageID,@UserNumber=1,@xrImageID=1,@ImageDate='2022-05-31 00:00:00',@Comment='2022',
		@IsPrivateFlag=0,@ImageDataID=@newImageDataID,@FileName=NULL,@CreateUser=N'OKLAHOMA_COUNTY\arlookabout',@CreateDate='2022-05-31 10:27:28'

declare @imageData varchar(max)
SELECT @imageData=ImageData -- select *
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
where propertyID='R267089100' and TargetTable='Image' and RowOperation='I' --and RowPKFilter like '%VersionID=0%'

select @imageData
select substring(@imageData,CHARINDEX('base64,', @imageData)+7,len(@imageData)-CHARINDEX('base64,', @imageData)-7+1)

declare @newMediaData varbinary(max)=null
SELECT @newMediaData=
        CAST('' AS XML).value('xs:base64Binary(sql:column("BASE64_COLUMN"))', 'VARBINARY(MAX)')
FROM
    (
        SELECT substring(@imageData,CHARINDEX('base64,', @imageData)+7,len(@imageData)-CHARINDEX('base64,', @imageData)-7+1) AS BASE64_COLUMN
    ) A

select @newMediaData

--insert into dbo.ImageData(ImageDataID,ImageData,CreateUser,CreateDate)
--values(@newImageDataID,@newMediaData,N'OKLAHOMA_COUNTY\arlookabout','2022-05-31 10:27:28')


select GETDATE()


