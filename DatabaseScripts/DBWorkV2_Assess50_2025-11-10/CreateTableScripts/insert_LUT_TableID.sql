--select * from [ila].[LUT_TableID]

SET IDENTITY_INSERT [ila].[LUT_TableID] ON
GO
INSERT INTO [ila].[LUT_TableID] (
	   [ID]
      ,[TableName]
      ,[TableIDName]
      ,[ParentIDName]
      ,[SequenceColumnName]
)
SELECT [ID]
      ,[TableName]
      ,[TableIDName]
      ,[ParentIDName]
      ,[SequenceColumnName]
FROM [Assess50MonroeTest].[ila].[LUT_TableID]

GO
SET IDENTITY_INSERT [ila].[LUT_TableID] OFF