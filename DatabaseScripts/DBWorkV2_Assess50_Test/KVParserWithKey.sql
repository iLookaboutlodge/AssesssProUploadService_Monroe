USE [Assess50MonroeTest]
GO

/****** Object:  UserDefinedFunction [ila].[KVParserWithKey]    Script Date: 6/27/2022 10:49:14 AM ******/
DROP FUNCTION [ila].[KVParserWithKey]
GO

/****** Object:  UserDefinedFunction [ila].[KVParserWithKey]    Script Date: 6/27/2022 10:49:14 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE FUNCTION [ila].[KVParserWithKey]( @inputStr VARCHAR(MAX), @keyName VARCHAR(MAX)) 
RETURNS VARCHAR(MAX) 
AS
BEGIN
	declare @keyValue varchar(max)=null;
	select top 1 @keyValue=KeyValue from [ila].[KVParser] (@inputStr) where KeyName=@keyName

	RETURN @keyValue
END
GO