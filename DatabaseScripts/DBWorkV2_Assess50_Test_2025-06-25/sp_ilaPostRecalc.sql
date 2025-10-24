USE [Assess50MonroeTest]
GO

/****** Object:  StoredProcedure [ila].[sp_ilaMediaTableUpdateV2]    Script Date: 6/1/2022 12:08:59 PM ******/
DROP PROCEDURE [ila].[sp_ilaPostRecalc]
GO

/****** Object:  StoredProcedure [ila].[sp_ilaMediaTableUpdateV2]    Script Date: 6/1/2022 12:08:59 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


/*

DECLARE	@return_value int
EXEC @return_value=[ila].[sp_ilaPostRecalc] @parcelID = 'R120411100', @yearID=2023, @modifiedBy = 'OKLAHOMA_COUNTY\ARLOOKABOUT'
SELECT	'Return Value' = @return_value

*/

 
CREATE PROCEDURE [ila].[sp_ilaPostRecalc] 
	@parcelID varchar(100) = null,
	@yearID smallint = 2023,
	@modifiedBy varchar(100)
AS
BEGIN
	declare @rtnCode int =200;

	declare @propertyID int
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, @parcelID; 
	--select @propertyID

	if  @propertyID is null
	BEGIN
		raiserror('INVALID ParcelID or UserAccount', 16, 1)
		return -404;
	END 


DECLARE @TranName VARCHAR(40);  
SELECT @TranName = 'sp_ilaPostRecalc';  

BEGIN TRY
	BEGIN TRANSACTION @TranName;


	-- Re-calc
	exec CalcHandlerMain 
		@xrCustomerID=1,
		@YearID=@yearID,
		@PARAccount=@propertyID,
		@PARTo=@propertyID,
		@FilterString=N'',
		@SubsetOptions=N'',
		@ParUserID=@modifiedBy,
		@ParReason=N'SketchedAreas',
		@ActiveFlag=1,
		@xrSaveCategoryID=0,
		@ListOfValuationOptions=N' Select 1 '

	--declare @now datetime=GETDATE();
	--exec UpdateCalcHistory 
	--	@VersionID=29923910,
	--	@PropertyID=1210,
	--	@YearID=2023,
	--	@ActiveFlag=1,
	--	@CalcHistoryID=28303383,
	--	@xrLandUseOldID=25,
	--	@xrLandUseNewID=25,
	--	@OldValue=198000.00000,
	--	@NewValue=198000.00000,
	--	@DifferenceValue=0.00000,
	--	@xrChangeReasonID=0,
	--	@BatchReason=N'SketchedAreas',
	--	@CreateUser=@modifiedBy,
	--	@CreateDate=@now



	COMMIT TRANSACTION @TranName;
END TRY
BEGIN CATCH
	set @rtnCode = -500;

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION @TranName;

    -- you can Raise ERROR with RAISEERROR() Statement including the details of the exception
    DECLARE @ErrorMessage NVARCHAR(4000);  
    DECLARE @ErrorSeverity INT;  
    DECLARE @ErrorState INT;  
  
    SELECT   
        @ErrorMessage = ERROR_MESSAGE(),  
        @ErrorSeverity = ERROR_SEVERITY(),  
        @ErrorState = ERROR_STATE();  
  
    -- Use RAISERROR inside the CATCH block to return error  
    -- information about the original error that caused  
    -- execution to jump to the CATCH block.  
    RAISERROR (@ErrorMessage, -- Message text.  
               @ErrorSeverity, -- Severity.  
               @ErrorState -- State.  
               );  

END CATCH

return @rtnCode;

END
GO
