USE [Assess50MonroeTest]
GO

declare
	@parcelID varchar(100) = '1168327',
	@modifiedBy varchar(100) = 'APEX',
	@rowOperation varchar(5)='I',
	@updateType varchar(50)='new',
	@yearID smallint = 2025

BEGIN

	declare @rtnCode int =200;
	declare @allErrorMessages varchar(max)='';

	declare @propertyID int
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, @parcelID; 
	--select @propertyID

	if  @propertyID is null
	BEGIN
		raiserror('INVALID ParcelID or UserAccount', 16, 1)
		--return -404;
	END 

	-- If there is a new building added  
	if exists 
	(
		SELECT distinct TargetTable
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID=@parcelID and RowOperation=@rowOperation and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			and TargetTable='Buildings'
			and UpdateType=@updateType
	)
	begin

		declare @rowPKFilterBuildings varchar(255)=null
		declare @CAIDBuildings int

		DECLARE ilaBuildingsInsertCAID_cursor CURSOR LOCAL FOR
		--select distinct [ila].[KVParserWithKey] ((replace(replace(RowPKFilter,' and ',','),'~',',')),'CAID') as CAID, RowPKFilter
		select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, RowPKFilter
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID=@parcelID and RowOperation=@rowOperation and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			and TargetTable='Buildings'
			and UpdateType=@updateType
		order by CAID

		OPEN ilaBuildingsInsertCAID_cursor  
  
		FETCH NEXT FROM ilaBuildingsInsertCAID_cursor   
		INTO @CAIDBuildings, @rowPKFilterBuildings
  
		WHILE @@FETCH_STATUS = 0  
		begin 

			select @CAIDBuildings, @rowPKFilterBuildings
			select @parcelID ,@modifiedBy, 
					@CAIDBuildings, @updateType

			--begin try
				-- insert building first and get the new buildingID
				DECLARE	@return_value int, @newTableID bigint = null, @newBuildingID bigint = null;
				EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = @parcelID,@targetTable ='Buildings', @modifiedBy=@modifiedBy, 
					@CAID=@CAIDBuildings, @PCAID = 0, @updateType=@updateType, @newTableID = @newTableID OUTPUT
				select @newBuildingID = @newTableID;
				--SELECT @return_value as 'return_value',	@newBuildingID as 'New BuildingID'
			--END TRY
			--BEGIN CATCH
			--	select @rtnCode = -500;
			--	select @allErrorMessages = @allErrorMessages + 'Inserting table (Buildings) Returned error message: ' + ERROR_MESSAGE() + CHAR(13) + CHAR(10);
			--END CATCH

			FETCH NEXT FROM ilaBuildingsInsertCAID_cursor   
			INTO @CAIDBuildings, @rowPKFilterBuildings
		END   
		CLOSE ilaBuildingsInsertCAID_cursor;  
		DEALLOCATE ilaBuildingsInsertCAID_cursor;
		
	end

END