
SELECT * FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
--update [Assess50].[ila].[ilaCAMAMediaUpdates] set TargetColumn='ImageData', TargetColumnType='varbinary(max)', RowPKFilter='VersionID=1491392'
where propertyID='R267089100' and TargetTable='Image' and ID=20

select * from [dbo].[Image] as i inner join [dbo].[ImageData] as id on id.ImageDataID=i.ImageDataID  where PropertyID=1210
return;

---------------------------------------------------------------------------------------------------------------------------------------------
declare @imageData varchar(max)
SELECT @imageData=ImageData 
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
where propertyID='R267089100' and TargetTable='Image' and RowPKFilter='VersionID=1491392'

select @imageData
select substring(@imageData,CHARINDEX('base64,', @imageData)+7,len(@imageData)-CHARINDEX('base64,', @imageData)-7+1)

declare @newMediaData varbinary(max)=null
SELECT @newMediaData=
        CAST('' AS XML).value('xs:base64Binary(sql:column("BASE64_COLUMN"))', 'VARBINARY(MAX)')
FROM
    (
        SELECT substring(@imageData,CHARINDEX('base64,', @imageData)+7,len(@imageData)-CHARINDEX('base64,', @imageData)-7+1) AS BASE64_COLUMN
    ) A

select *
--update id set id.ImageData=@newMediaData
FROM [dbo].[Image] as i inner join [dbo].[ImageData] as id on id.ImageDataID=i.ImageDataID 
where i.PropertyID=1210 and i.VersionID=1491392

select *		
--update i set i.CreateUser='@modifiedBy', i.CreateDate=GETDATE()
FROM [dbo].[Image] as i inner join [dbo].[ImageData] as id on id.ImageDataID=i.ImageDataID 
where i.PropertyID=1210 and i.VersionID=1491392


SELECT 
    CONVERT
    (
        VARCHAR(MAX), 
        CAST('' AS XML).value('xs:base64Binary(sql:column("BASE64_COLUMN"))', 'VARBINARY(MAX)')
    ) AS RESULT
FROM
    (
        SELECT @imageData AS BASE64_COLUMN
    ) A



