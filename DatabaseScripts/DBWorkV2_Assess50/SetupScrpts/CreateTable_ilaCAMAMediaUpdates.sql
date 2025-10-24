USE [Assess50MonroeTest]
GO

/****** Object:  Table [ila].[ilaCAMAMediaUpdates]    Script Date: 10/26/2022 12:47:20 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [ila].[ilaCAMAMediaUpdates](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[propertyID] [varchar](100) NULL,
	[modifiedBy] [varchar](100) NULL,
	[modifiedDate] [datetime] NULL,
	[TargetTable] [varchar](100) NULL,
	[TargetColumn] [varchar](100) NULL,
	[TargetColumnType] [varchar](50) NULL,
	[DataValue] [varchar](max) NULL,
	[DataValue_old] [varchar](max) NULL,
	[TargetFilter] [varchar](512) NULL,
	[RowPKFilter] [varchar](255) NULL,
	[BuildingRowPKFilter] [varchar](255) NULL,
	[Building_UID] [int] NULL,
	[Bld_Saved_Ret_ID] [int] NULL,
	[SParentHashKeyRow] [varchar](500) NULL,
	[RowOperation] [varchar](5) NULL,
	[ItemOperation] [varchar](5) NULL,
	[UpdateType] [varchar](50) NULL,
	[DescType] [varchar](10) NULL,
	[DescString] [varchar](max) NULL,
	[DescNote] [varchar](max) NULL,
	[ImageData] [varchar](max) NULL,
	[IsSketch] [varchar](5) NULL,
	[statusID] [int] NOT NULL,
	[createdDateTime] [datetime] NULL,
	[lastUpdatedDateTime] [datetime] NULL,
	[hashCode] [varchar](16) NULL,
 CONSTRAINT [PK_ilaCAMAMediaUpdates] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [ila].[ilaCAMAMediaUpdates] ADD  CONSTRAINT [DF_ilaCAMAMediaUpdates_statusID]  DEFAULT ((0)) FOR [statusID]
GO

