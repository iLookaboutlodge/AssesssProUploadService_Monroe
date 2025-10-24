
SELECT * FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
--update [Assess50].[ila].[ilaCAMAMediaUpdates] set TargetColumn='SketchData', TargetColumnType='varbinary(max)', RowPKFilter='VersionID=1172318'
where propertyID='R267089100' and TargetTable='Sketch' and ID=28

select * from [Assess50].[dbo].[Sketch] where PropertyID=1210
return;

---------------------------------------------------------------------------------------------------------------------------------------------
declare @imageData varchar(max)
SELECT @imageData=ImageData 
FROM [Assess50].[ila].[ilaCAMAMediaUpdates] 
where propertyID='R267089100' and TargetTable='Sketch' and RowPKFilter='VersionID=1172318'


select cast(cast(substring(@imageData,CHARINDEX('base64,', @imageData)+7,len(@imageData)-CHARINDEX('base64,', @imageData)-7+1) as nvarchar(max)) as varbinary(max))
select * from [Assess50].[dbo].[Sketch]
--update [Assess50].[dbo].[Sketch] set SketchData=cast(cast(substring(@imageData,CHARINDEX('base64,', @imageData)+7,len(@imageData)-CHARINDEX('base64,', @imageData)-7+1) as nvarchar(max)) as varbinary(max))
where PropertyID=1210 and VersionID=1172318

--data:application/ax7;base64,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







--EXEC SP_CONFIGURE 'show advanced options', '1';
--RECONFIGURE WITH OVERRIDE;
--EXEC SP_CONFIGURE 'Ole Automation Procedures';

--exec sp_configure 'show advanced options', 1;
--GO
--RECONFIGURE;
--GO
--sp_configure 'Ole Automation Procedures', 1;
--GO
--RECONFIGURE;
--GO







/*
-- Av7
DECLARE @IMG_PATH VARBINARY(MAX),
    @TIMESTAMP VARCHAR(MAX),
    @ObjectToken INT,
	@PropertyID int,
	@BuildingID int

DECLARE IMGPATH CURSOR FAST_FORWARD FOR 
SELECT PropertyID, BuildingID, SketchData
from [Assess50].[dbo].[sketch]
where PropertyID=1210 and VersionID=1172318

OPEN IMGPATH 

FETCH NEXT FROM IMGPATH INTO @PropertyID, @BuildingID, @IMG_PATH 

WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @TIMESTAMP = 'c:\Shared\OklahomaSketch\Stetch_' + cast(@PropertyID as varchar(20))+ '_' + cast(@BuildingID as varchar(20)) + '.ax7'

        PRINT @TIMESTAMP

		SELECT @IMG_PATH = cast( CONVERT
			(
				VARCHAR(MAX), 
				CAST('' AS XML).value('xs:base64Binary(sql:column("BASE64_COLUMN"))', 'VARBINARY(MAX)')
			) as varbinary(max))
		FROM
			(
				SELECT cast(@IMG_PATH as nvarchar(max)) AS BASE64_COLUMN
			) A

		--select cast(@IMG_PATH as varchar(max))

        EXEC sp_OACreate 'ADODB.Stream', @ObjectToken OUTPUT
        EXEC sp_OASetProperty @ObjectToken, 'Type', 1
        EXEC sp_OAMethod @ObjectToken, 'Open'
        EXEC sp_OAMethod @ObjectToken, 'Write', NULL, @IMG_PATH
        EXEC sp_OAMethod @ObjectToken, 'SaveToFile', NULL, @TIMESTAMP, 2
        EXEC sp_OAMethod @ObjectToken, 'Close'
        EXEC sp_OADestroy @ObjectToken

        FETCH NEXT FROM IMGPATH INTO @PropertyID, @BuildingID, @IMG_PATH
    END 

CLOSE IMGPATH
DEALLOCATE IMGPATH


*/

