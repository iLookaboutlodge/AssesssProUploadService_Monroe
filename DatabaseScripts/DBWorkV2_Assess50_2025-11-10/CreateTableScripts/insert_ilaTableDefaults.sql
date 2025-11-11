--select * from [ila].[ilaTableDefaults]

SET IDENTITY_INSERT [ila].[ilaTableDefaults] ON
GO
INSERT INTO [ila].[ilaTableDefaults] (
	   [ID]
      ,[TableName]
      ,[ColumnName]
      ,[DefaultValue]
)
SELECT [ID]
      ,[TableName]
      ,[ColumnName]
      ,[DefaultValue]
FROM [Assess50MonroeTest].[ila].[ilaTableDefaults]

GO
SET IDENTITY_INSERT [ila].[ilaTableDefaults] OFF