USE [Assess50Monroe]
GO

/****** Object:  UserDefinedFunction [ila].[ApexJSON_VALUE]    Script Date: 4/2/2023 6:10:32 PM ******/
DROP FUNCTION [ila].[ApexJSON_VALUE]
GO

/****** Object:  UserDefinedFunction [ila].[ApexJSON_VALUE]    Script Date: 4/2/2023 6:10:32 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Yanbo
-- Create date: 03/02/2023
-- Description: Give the JSON string and the name of the column from which you want the value
--				Assuming the input @JSON is standarded "{....}" format
-- =============================================
CREATE FUNCTION [ila].[ApexJSON_VALUE]
(
    @JSON NVARCHAR(max),
    @column NVARCHAR(max)
)
RETURNS NVARCHAR(max)
AS
BEGIN

	DECLARE @value NVARCHAR(max);
	DECLARE @trimmedJSON NVARCHAR(max);

	DECLARE @start INT;
	DECLARE @length INT;

	SET @start = PATINDEX('%"' + @column + '":%',@JSON) + LEN(@column) + 3;

	SET @trimmedJSON = SUBSTRING(@JSON, @start, LEN(@JSON));
	if (@column = 'Tags' and CHARINDEX('[[', @trimmedJSON) > 0)
	begin
		SET @trimmedJSON = replace(replace(replace(SUBSTRING(@trimmedJSON, CHARINDEX('[[', @trimmedJSON), CHARINDEX(']]', @trimmedJSON) - CHARINDEX('[[', @trimmedJSON) + 2), ',', ':'),'[[',''),']]','');
		--added following 2 lines for fotmatting correctly 2025-11-03
		SET @trimmedJSON = replace(@trimmedJSON,']:', ',')
		SET @trimmedJSON = replace(replace(@trimmedJSON,']',''),'[','');

		SET @trimmedJSON = @trimmedJSON +','
		--select @trimmedJSON

		SET @value = @trimmedJSON;
	end
	else
	begin
		SET @length = CHARINDEX(',', @trimmedJSON);
		SET @value = SUBSTRING(@trimmedJSON, 0, @length);
		SET @value = ltrim(rtrim(replace(@value, '"', '')))
	end

	RETURN @value
END

GO


