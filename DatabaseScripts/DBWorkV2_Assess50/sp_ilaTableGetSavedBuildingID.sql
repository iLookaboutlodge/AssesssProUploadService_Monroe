USE [Assess50Monroe]
GO

DROP PROCEDURE [ila].[sp_ilaTableGetSavedBuildingID]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO
 
CREATE PROCEDURE [ila].[sp_ilaTableGetSavedBuildingID] 
	@parcelID varchar(100) = null,
	@targetTable varchar(100)='Buildings',
	@CAID int = null,
	@PCAID int = null,
	@Bld_Saved_Ret_ID int output
AS
BEGIN

/*
	declare
		@parcelID varchar(100) = '1168246',
		@targetTable varchar(100)='GeneralNotes',
		@CAID int = 29,
		@PCAID int = 0,
		@Bld_Saved_Ret_ID int 

--*/

/*
	declare
		@parcelID varchar(100) = '1168483',
		@targetTable varchar(100)='SFYI',
		@CAID int = 9,
		@PCAID int = 0,
		@Bld_Saved_Ret_ID int 

--*/

/*
	declare
		@parcelID varchar(100) = '136O A 005',
		@targetTable varchar(100)='SFYI',
		@CAID int = 7,
		@PCAID int = 0,
		@Bld_Saved_Ret_ID int 

--*/


	declare @rtnCode int =200;

	declare @propertyID int
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, @parcelID; 

	if  @propertyID is null
	BEGIN
		raiserror('INVALID ParcelID or UserAccount', 16, 1)
		return -404;
	END 

	declare @CAIDCondition varchar(255) = 'CAID='+cast(@CAID as varchar(100))+'%';
	declare @PCAIDCondition varchar(255) = '%PCAID='+cast(@PCAID as varchar(100))+'%';

	select TOP 1 @Bld_Saved_Ret_ID = cd.Bld_Saved_Ret_ID 
	--select cd.Bld_Saved_Ret_ID, cd.*
	from ila.ilaCAMADataUpdates cd
	where cd.propertyID = @parcelID --@propertyID
	and cd.TargetTable = 'Buildings' and cd.TargetColumn = 'BuildingID'
	--and cd.RowOperation=@rowOperation
	and isnull(cd.Bld_Saved_Ret_ID,0) <> 0
	and exists (
		select cdi.*
		from ila.ilaCAMADataUpdates cdi
		where cdi.propertyID = cd.propertyID
		and cdi.TargetTable = @targetTable and cdi.TargetColumn = cd.TargetColumn
		and isnull(cdi.RowPKFilter,'') like @CAIDCondition	
		and isnull(cdi.RowPKFilter,'') like (CASE WHEN TargetTable = 'Buildings' THEN @CAIDCondition ELSE @PCAIDCondition END)
		--and cdi.RowOperation=cd.RowOperation
		and cdi.DataValue = cd.DataValue
	)

	if isnull(@Bld_Saved_Ret_ID,0) <= 0
	begin

		select TOP 1 @Bld_Saved_Ret_ID = b.BuildingID 
		--select top 1 b.BuildingID, b.*
		from [Assess50Monroe].[dbo].Buildings b
		where b.propertyID = @propertyID
		and exists (
			select cdi.*
			from ila.ilaCAMADataUpdates cdi
			where cdi.propertyID = @parcelID --b.propertyID
			and cdi.TargetTable = @targetTable and cdi.TargetColumn = 'BuildingID'
			and isnull(cdi.RowPKFilter,'') like @CAIDCondition	
			and isnull(cdi.RowPKFilter,'') like (CASE WHEN TargetTable = 'Buildings' THEN @CAIDCondition ELSE @PCAIDCondition END)
			--and cdi.RowOperation=cd.RowOperation
			and cdi.DataValue = cast(b.BuildingID as varchar(100))
		)

	end

	--select * from [Assess50Monroe].[dbo].Buildings b where PropertyID = '1168246'
	--select @Bld_Saved_Ret_ID

	return @rtnCode;

END 

GO



