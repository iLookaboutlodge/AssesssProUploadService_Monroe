USE [Assess50MonroeTest]
GO

/****** Object:  Table [ila].[ilaCAMAUpdates]    Script Date: 10/26/2022 12:47:37 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [ila].[ilaCAMAUpdates](
	[ID] [int] IDENTITY(1,1) NOT NULL,
	[propertyID] [varchar](100) NULL,
	[userName] [varchar](100) NULL,
    [modifiedDate] [datetime] NULL,
	[uploadedJSON] [nvarchar](max) NULL,
	[uploadedBasicJSON] [nvarchar](max) NULL,
	[statusID] [int] NOT NULL,
	[createdDateTime] [datetime] NULL,
	[lastUpdatedDateTime] [datetime] NULL,
	[hashCode] [varchar](16) NULL,
 CONSTRAINT [PK_ilaCAMAUpdates] PRIMARY KEY CLUSTERED 
(
	[ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

ALTER TABLE [ila].[ilaCAMAUpdates] ADD  CONSTRAINT [DF_ilaCAMAUpdates_statusID]  DEFAULT ((0)) FOR [statusID]
GO


