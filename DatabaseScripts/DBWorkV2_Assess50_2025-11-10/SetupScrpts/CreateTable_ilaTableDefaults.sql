USE [Assess50MonroeTest]
GO
/****** Object:  Table [ila].[ilaTableDefaults]    Script Date: 10/26/2022 12:44:49 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [ila].[ilaTableDefaults](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[TableName] [varchar](200) NOT NULL,
	[ColumnName] [nvarchar](50) NOT NULL,
	[DefaultValue] [nvarchar](max) NOT NULL,
 CONSTRAINT [PK_ilaTableDefaults] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET IDENTITY_INSERT [ila].[ilaTableDefaults] ON 
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (1, N'SFYI', N'Quantity', N'1')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (2, N'SFYI', N'SubjectToCapFlag', N'1')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (3, N'SFYI', N'YardItemSpFeatureFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (4, N'GeneralNotes', N'PersonalFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (5, N'GeneralNotes', N'CollectFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (6, N'SFYI', N'xrAttachedID', N'2')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (7, N'GeneralNotes', N'PermitFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (8, N'SFYI', N'IncludeInIncomeApproachFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (9, N'GeneralNotes', N'PrivateFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (10, N'SFYI', N'xrJurisdictionID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (11, N'GeneralNotes', N'GeneralNoteID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (12, N'GeneralNotes', N'xrGeneralNoteID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (13, N'GeneralNotes', N'RealFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (14, N'GeneralNotes', N'DocketNoteFlag', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (15, N'SFYI', N'xrJurisdictionID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (16, N'SFYI', N'xrJurisdictionID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (17, N'SFYI', N'xrJurisdictionID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (18, N'SFYI', N'xrJurisdictionID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (19, N'SFYI', N'SfyiID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (20, N'SFYI', N'xrSFYIID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (21, N'SFYI', N'BuildingID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (22, N'SFYI', N'xrSFYIQualityID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (23, N'SFYI', N'xrPhysicalConditionID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (24, N'SFYI', N'xrLandUseID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (25, N'SFYI', N'xrAltLandUseID', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (26, N'SFYI', N'xrSfyiAdjustmentID1', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (27, N'SFYI', N'xrSfyiAdjustmentID2', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (28, N'SFYI', N'xrSfyiAdjustmentID3', N'0')
GO
INSERT [ila].[ilaTableDefaults] ([ID], [TableName], [ColumnName], [DefaultValue]) VALUES (29, N'SFYI', N'xrSfyiAdjustmentID4', N'0')
GO
SET IDENTITY_INSERT [ila].[ilaTableDefaults] OFF
GO
