USE [Assess50MonroeTest]
GO

/****** Object:  UserDefinedFunction [ila].[ApexJSON_Section]    Script Date: 4/2/2023 6:13:44 PM ******/
DROP FUNCTION [ila].[ApexJSON_Section]
GO

/****** Object:  UserDefinedFunction [ila].[ApexJSON_Section]    Script Date: 4/2/2023 6:13:44 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Yanbo
-- Create date: 04/02/2023
-- Description: return the JSON section enclosed by { and }
-- =============================================
CREATE FUNCTION [ila].[ApexJSON_Section]
(
    @JSON NVARCHAR(max),
    @sectionStart int = 1
)
RETURNS NVARCHAR(max)
AS
BEGIN

	declare @value NVARCHAR(max);

	DECLARE @start INT;
	DECLARE @end INT;
	DECLARE @length INT;

	set @start = CHARINDEX( '{', @json, @sectionStart);
	set @end = CHARINDEX( '}', @json, @start+1);

	if( @start > 0)
		set @value = substring(@json, @start, @end - @start+1);

	RETURN @value
END


GO


