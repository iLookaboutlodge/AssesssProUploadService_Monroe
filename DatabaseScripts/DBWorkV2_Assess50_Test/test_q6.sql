USE [Assess50MonroeTest]
GO

declare
	@parcelID varchar(100) = '1168211',
	@modifiedBy varchar(100) = 'APEX',
	@rowOperation varchar(5)='I',
	@updateType varchar(50)='maintenance', --'new',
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

	DECLARE	@return_value int

	----Existing building Other Tables insert rows (building related tables only)
	if exists 
	(
		SELECT distinct TargetTable
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID=@parcelID and RowOperation=@rowOperation --and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			and (isnull(RowPKFilter,'') like 'CAID%' and isnull(RowPKFilter,'') like '%PCAID=%' and isnull(RowPKFilter,'') like '%BuildingID=%')
			and UpdateType=@updateType
	)
	BEGIN
	--begin try

		DECLARE @targetTableNameBuildOther VARCHAR(100);
		declare @rowPKFilterBuildOther varchar(255)=null
		declare @CAIDBuildOther int
		declare @PCAIDBuildOther int
		--declare @CAIDtmp int 
		declare @Bld_Saved_Ret_ID int = null
		declare @exstBuildingID int = null;

		declare @dv varchar(1000)
		declare @r1 int

		DECLARE ilaBuildOtherTableInsertCAID_cursor CURSOR LOCAL FOR
		select distinct [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'CAID') as CAID, [ila].[KVParserWithKey] (replace(RowPKFilter,' and ',','),'PCAID') as PCAID, RowPKFilter, TargetTable
		FROM [Assess50MonroeTest].[ila].[ilaCAMADataUpdates] 
		where propertyID=@parcelID and RowOperation=@rowOperation --and statusID=0
			and isnull(TargetTable,'')<>'' and isnull(TargetColumn,'')<>'' and isnull(TargetColumnType,'')<>''
			and (isnull(RowPKFilter,'') like 'CAID%' and isnull(RowPKFilter,'') like '%PCAID=%' and isnull(RowPKFilter,'') like '%BuildingID=%')
			and UpdateType=@updateType
			--and isnull(TargetTable,'') = 'GeneralNotes'
		order by CAID
			
		OPEN ilaBuildOtherTableInsertCAID_cursor  
  
		FETCH NEXT FROM ilaBuildOtherTableInsertCAID_cursor   
		INTO @CAIDBuildOther, @PCAIDBuildOther, @rowPKFilterBuildOther, @targetTableNameBuildOther
  
		WHILE @@FETCH_STATUS = 0  
		begin 
			SET @exstBuildingID = 0
			SET @Bld_Saved_Ret_ID = 0

			SELECT @exstBuildingID=[ila].[KVParserWithKey] (replace(@rowPKFilterBuildOther,' and ',','),'BuildingID')
			if(isnull(@exstBuildingID,0) <= 0)
			begin
				EXEC @return_value=[ila].[sp_ilaTableGetSavedBuildingID] @parcelID, @targetTableNameBuildOther, 
				@CAIDBuildOther, @PCAIDBuildOther, @Bld_Saved_Ret_ID OUTPUT
				--select @Bld_Saved_Ret_ID as BuildingID_Saved, @return_value as retvalue
				SET @exstBuildingID = @Bld_Saved_Ret_ID
				--select 'T' as 'Desc',@return_value as retv,  @CAIDBuildOther caid, @PCAIDBuildOther as pcaid, @exstBuildingID as b_saved
			end

			select @targetTableNameBuildOther as targetTable, @exstBuildingID as saved_b_id, @rowPKFilterBuildOther as rowPKFilter, @CAIDBuildOther as caid, @PCAIDBuildOther as pcaid
			--if(isnull(@exstBuildingID,0)<>0) -- New Row of existing building
			--begin
			--	EXEC @return_value=[ila].[sp_ilaTableInsertV2_UpdateType] @parcelID = @parcelID,@targetTable=@targetTableNameBuildOther,@modifiedBy=@modifiedBy,@parentID=@exstBuildingID,
			--		@CAID=@CAIDBuildOther, @PCAID = @PCAIDBuildOther, @updateType=@updateType, @newTableID = @newTableID OUTPUT
			--end

			FETCH NEXT FROM ilaBuildOtherTableInsertCAID_cursor   
			INTO @CAIDBuildOther, @PCAIDBuildOther, @rowPKFilterBuildOther, @targetTableNameBuildOther
		END   
		CLOSE ilaBuildOtherTableInsertCAID_cursor;  
		DEALLOCATE ilaBuildOtherTableInsertCAID_cursor; 

	END
	--END TRY
	--BEGIN CATCH
	--	select @rtnCode = -500;
	--	select @allErrorMessages = @allErrorMessages + 'Inserting table existing building Returned error message: ' + ERROR_MESSAGE() + CHAR(13) + CHAR(10);
	--END CATCH


END