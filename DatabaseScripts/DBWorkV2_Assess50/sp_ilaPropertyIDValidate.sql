USE [Assess50Monroe]
GO

/****** Object:  StoredProcedure [ila].[sp_ilaMediaTableUpdateV2]    Script Date: 6/1/2022 12:08:59 PM ******/
DROP PROCEDURE [ila].[sp_ilaPropertyIDValidate]
GO
 
 /*
 
	select * from dbo.Properties where UserAccount='R120781040' order by VersionID desc
	
	declare @propertyID int
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, '1048-12-078-1040'; select @propertyID
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, 'R120781040'; select @propertyID
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, null, '1048-12-078-1040'; select @propertyID
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, null, 'R120781040'; select @propertyID

	declare @parcelID varchar(100) = '1048-12-078-1040'
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, @parcelID
	select @propertyID
	declare @userAccount varchar(50) = 'R120781040'
	exec [ila].[sp_ilaPropertyIDValidate] @propertyID out, null, @userAccount
	select @propertyID
 */

CREATE PROCEDURE [ila].[sp_ilaPropertyIDValidate] 
 	@propertyID int = null output,
	@parcelID varchar(100) = null,
	@userAccount varchar(50) = null,
	@yearID smallint = 2026, --2025,
	@activeFlag bit = 1
AS
BEGIN

	set @propertyID = null;

	if( @parcelID is not null)
		--select top 1 @propertyID=propertyID from dbo.Properties where (ParcelID=@parcelID or userAccount=@parcelID) and ActiveFlag=@activeFlag order by VersionID desc
		Set @PropertyID = (Select Top 1 PropertyID From PropertyLookup Where LookupYearID = @YearID AND (ParcelID=@parcelID or userAccount=@parcelID))
	
	if( @propertyID is null and @userAccount is not null)
		--select top 1 @propertyID=propertyID from dbo.Properties where (userAccount=@userAccount or ParcelID=@userAccount) and ActiveFlag=@activeFlag order by VersionID desc
		Set @PropertyID = (Select Top 1 PropertyID From PropertyLookup Where LookupYearID = @YearID AND (userAccount=@userAccount or ParcelID=@userAccount))

END 