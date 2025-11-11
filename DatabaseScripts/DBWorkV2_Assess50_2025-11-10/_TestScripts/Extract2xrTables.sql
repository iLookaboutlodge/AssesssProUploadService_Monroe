USE [Assess50]
GO
/****** Object:  Table [dbo].[xrLandUnit]    Script Date: 7/29/2022 12:33:27 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[xrLandUnit](
	[VersionID] [int] IDENTITY(1,1) NOT NULL,
	[xrCustomerID] [int] NOT NULL,
	[YearID] [smallint] NOT NULL,
	[ActiveFlag] [bit] NOT NULL,
	[xrLandUnitID] [int] NOT NULL,
	[LandUnit] [varchar](10) NOT NULL,
	[ShortDescription] [varchar](50) NULL,
	[FullDescription] [varchar](100) NULL,
	[xrUOMID] [int] NOT NULL,
	[RealFlag] [bit] NOT NULL,
	[PersonalFlag] [bit] NOT NULL,
	[CollectFlag] [bit] NOT NULL,
	[PermitFlag] [bit] NOT NULL,
	[CreateUser] [varchar](255) NOT NULL,
	[CreateDate] [datetime] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[xrSalesValidity]    Script Date: 7/29/2022 12:33:27 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[xrSalesValidity](
	[VersionID] [int] IDENTITY(1,1) NOT NULL,
	[xrCustomerID] [int] NOT NULL,
	[YearID] [smallint] NOT NULL,
	[ActiveFlag] [bit] NOT NULL,
	[xrSalesValidityID] [int] NOT NULL,
	[SalesValidity] [varchar](10) NOT NULL,
	[ShortDescription] [varchar](50) NULL,
	[FullDescription] [varchar](100) NULL,
	[AssessableTransferFlag] [bit] NOT NULL,
	[NalFlag] [bit] NOT NULL,
	[RealFlag] [bit] NOT NULL,
	[PersonalFlag] [bit] NOT NULL,
	[CollectFlag] [bit] NOT NULL,
	[PermitFlag] [bit] NOT NULL,
	[CreateUser] [varchar](255) NOT NULL,
	[CreateDate] [datetime] NOT NULL
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[xrLandUnit] ON 
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (1, 1, 1900, 1, 0, N' ', N' ', N' ', 0, 1, 0, 0, 0, N'apro', CAST(N'2017-06-21T07:02:09.387' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (2, 1, 2011, 1, 1, N'AC', N'Acres', N'Acres', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (3, 1, 2011, 1, 2, N'BEA-C', N'BEA-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (4, 1, 2011, 1, 3, N'BEA-I', N'BEA-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (5, 1, 2011, 1, 4, N'BEA-P', N'BEA-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (6, 1, 2011, 1, 5, N'BEA-T', N'BEA-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (7, 1, 2011, 1, 6, N'BEA-W', N'BEA-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (8, 1, 2011, 1, 7, N'BK-C', N'BK-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (9, 1, 2011, 1, 8, N'BK-I', N'BK-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (10, 1, 2011, 1, 9, N'BK-P', N'BK-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (11, 1, 2011, 1, 10, N'BK-T', N'BK-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (12, 1, 2011, 1, 11, N'BK-W', N'BK-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (13, 1, 2011, 1, 12, N'BR-C', N'BR-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (14, 1, 2011, 1, 13, N'BR-I', N'BR-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (15, 1, 2011, 1, 14, N'BR-P', N'BR-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (16, 1, 2011, 1, 15, N'BR-T', N'BR-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (17, 1, 2011, 1, 16, N'BR-W', N'BR-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (18, 1, 2011, 1, 17, N'CA-C', N'CA-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (19, 1, 2011, 1, 18, N'CA-I', N'CA-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (20, 1, 2011, 1, 19, N'CA-P', N'CA-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (21, 1, 2011, 1, 20, N'CA-T', N'CA-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (22, 1, 2011, 1, 21, N'CA-W', N'CA-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (23, 1, 2011, 1, 22, N'CDB-C', N'CDB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (24, 1, 2011, 1, 23, N'CDB-I', N'CDB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (25, 1, 2011, 1, 24, N'CDB-P', N'CDB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (26, 1, 2011, 1, 25, N'CDB-T', N'CDB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (27, 1, 2011, 1, 26, N'CDB-W', N'CDB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (28, 1, 2011, 1, 27, N'CHB-C', N'CHB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (29, 1, 2011, 1, 28, N'CHB-I', N'CHB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (30, 1, 2011, 1, 29, N'CHB-P', N'CHB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (31, 1, 2011, 1, 30, N'CHB-T', N'CHB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (32, 1, 2011, 1, 31, N'CHB-W', N'CHB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (33, 1, 2011, 1, 32, N'CR-C', N'CR-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (34, 1, 2011, 1, 33, N'CR-I', N'CR-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (35, 1, 2011, 1, 34, N'CR-P', N'CR-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (36, 1, 2011, 1, 35, N'CR-T', N'CR-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (37, 1, 2011, 1, 36, N'CR-W', N'CR-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (38, 1, 2011, 1, 37, N'CV-C', N'CV-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (39, 1, 2011, 1, 38, N'CV-I', N'CV-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (40, 1, 2011, 1, 39, N'CV-P', N'CV-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (41, 1, 2011, 1, 40, N'CV-T', N'CV-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (42, 1, 2011, 1, 41, N'CV-W', N'CV-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (43, 1, 2011, 1, 42, N'DL-C', N'DL-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (44, 1, 2011, 1, 43, N'DL-I', N'DL-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (45, 1, 2011, 1, 44, N'DL-P', N'DL-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (46, 1, 2011, 1, 45, N'DL-T', N'DL-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (47, 1, 2011, 1, 46, N'DL-W', N'DL-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (48, 1, 2011, 1, 47, N'DSE-C', N'DSE-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (49, 1, 2011, 1, 48, N'DSE-I', N'DSE-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (50, 1, 2011, 1, 49, N'DSE-P', N'DSE-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (51, 1, 2011, 1, 50, N'DSE-T', N'DSE-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (52, 1, 2011, 1, 51, N'DSE-W', N'DSE-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (53, 1, 2011, 1, 52, N'DTE3-C', N'DTE3-C     Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (54, 1, 2011, 1, 53, N'DTE3-I', N'DTE3-I     ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (55, 1, 2011, 1, 54, N'DTE3-P', N'DTE3-P     Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (56, 1, 2011, 1, 55, N'DTE3-T', N'DTE3-T     Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (57, 1, 2011, 1, 56, N'DTE3-W', N'DTE3-W     Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (58, 1, 2011, 1, 57, N'DUC-C', N'DUC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (59, 1, 2011, 1, 58, N'DUC-I', N'DUC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (60, 1, 2011, 1, 59, N'DUC-P', N'DUC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (61, 1, 2011, 1, 60, N'DUC-T', N'DUC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (62, 1, 2011, 1, 61, N'DUC-W', N'DUC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (63, 1, 2011, 1, 62, N'ES-C', N'ES-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (64, 1, 2011, 1, 63, N'ES-I', N'ES-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (65, 1, 2011, 1, 64, N'ES-P', N'ES-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (66, 1, 2011, 1, 65, N'ES-T', N'ES-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (67, 1, 2011, 1, 66, N'ES-W', N'ES-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (68, 1, 2011, 1, 67, N'ET-C', N'ET-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (69, 1, 2011, 1, 68, N'ET-I', N'ET-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (70, 1, 2011, 1, 69, N'ET-P', N'ET-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (71, 1, 2011, 1, 70, N'ET-T', N'ET-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (72, 1, 2011, 1, 71, N'ET-W', N'ET-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (73, 1, 2011, 1, 72, N'FF', N'Front Feet', N'Front Feet', 2, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (74, 1, 2011, 1, 73, N'GRB-C', N'GRB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (75, 1, 2011, 1, 74, N'GRB-I', N'GRB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (76, 1, 2011, 1, 75, N'GRB-P', N'GRB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (77, 1, 2011, 1, 76, N'GRB-T', N'GRB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (78, 1, 2011, 1, 77, N'GRB-W', N'GRB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (79, 1, 2011, 1, 78, N'HOME-01', N'', N'-01', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (80, 1, 2011, 1, 79, N'HOME-05', N'', N'-05', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (81, 1, 2011, 1, 80, N'HOME-09', N'', N'-09', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (82, 1, 2011, 1, 81, N'HOME-13', N'', N'-13', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (83, 1, 2011, 1, 82, N'HOME-17', N'', N'-17', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (84, 1, 2011, 1, 83, N'HOME-21', N'', N'-21', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (85, 1, 2011, 1, 84, N'HOME-25', N'', N'-25', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (86, 1, 2011, 1, 85, N'HOME-29', N'', N'-29', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (87, 1, 2011, 1, 86, N'HOME-33', N'', N'-33', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (88, 1, 2011, 1, 87, N'HOME-37', N'', N'-37', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (89, 1, 2011, 1, 88, N'HOME-41', N'', N'-41', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (90, 1, 2011, 1, 89, N'HOME-45', N'', N'-45', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (91, 1, 2011, 1, 90, N'HOME-49', N'', N'-49', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (92, 1, 2011, 1, 91, N'HOME-50', N'', N'-50', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (93, 1, 2011, 1, 92, N'HOME-53', N'', N'-53', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (94, 1, 2011, 1, 93, N'HOME-54', N'', N'-54', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (95, 1, 2011, 1, 94, N'HOME-57', N'', N'-57', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (96, 1, 2011, 1, 95, N'HOME-61', N'', N'-61', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (97, 1, 2011, 1, 96, N'HOME-65', N'', N'-65', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (98, 1, 2011, 1, 97, N'HOME-69', N'', N'-69', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (99, 1, 2011, 1, 98, N'HOME-73', N'', N'-73', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (100, 1, 2011, 1, 99, N'HOME-77', N'', N'-77', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (101, 1, 2011, 1, 100, N'KOB-C', N'KOB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (102, 1, 2011, 1, 101, N'KOB-I', N'KOB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (103, 1, 2011, 1, 102, N'KOB-P', N'KOB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (104, 1, 2011, 1, 103, N'KOB-T', N'KOB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (105, 1, 2011, 1, 104, N'KOB-W', N'KOB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (106, 1, 2011, 1, 105, N'LAKE-T', N'LAKE-T     Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (107, 1, 2011, 1, 106, N'LAKE-W', N'LAKE-W     Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (108, 1, 2011, 1, 107, N'LC-C', N'LC-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (109, 1, 2011, 1, 108, N'LC-I', N'LC-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (110, 1, 2011, 1, 109, N'LC-P', N'LC-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (111, 1, 2011, 1, 110, N'LC-T', N'LC-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (112, 1, 2011, 1, 111, N'LC-W', N'LC-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (113, 1, 2011, 1, 112, N'MC-C', N'MC-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (114, 1, 2011, 1, 113, N'MC-I', N'MC-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (115, 1, 2011, 1, 114, N'MC-P', N'MC-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (116, 1, 2011, 1, 115, N'MC-T', N'MC-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (117, 1, 2011, 1, 116, N'MC-W', N'MC-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (118, 1, 2011, 1, 117, N'MS-C', N'MS-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (119, 1, 2011, 1, 118, N'MS-I', N'MS-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (120, 1, 2011, 1, 119, N'MS-P', N'MS-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (121, 1, 2011, 1, 120, N'MS-T', N'MS-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (122, 1, 2011, 1, 121, N'MS-W', N'MS-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (123, 1, 2011, 1, 122, N'NAC2-C', N'NAC2-C     Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (124, 1, 2011, 1, 123, N'NAC2-I', N'NAC2-I     ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (125, 1, 2011, 1, 124, N'NAC2-P', N'NAC2-P     Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (126, 1, 2011, 1, 125, N'NAC2-T', N'NAC2-T     Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (127, 1, 2011, 1, 126, N'NAC2-W', N'NAC2-W     Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (128, 1, 2011, 1, 127, N'NBC-C', N'NBC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (129, 1, 2011, 1, 128, N'NBC-I', N'NBC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (130, 1, 2011, 1, 129, N'NBC-P', N'NBC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (131, 1, 2011, 1, 130, N'NBC-T', N'NBC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (132, 1, 2011, 1, 131, N'NBC-W', N'NBC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (133, 1, 2011, 1, 132, N'NOB-C', N'NOB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (134, 1, 2011, 1, 133, N'NOB-I', N'NOB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (135, 1, 2011, 1, 134, N'NOB-P', N'NOB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (136, 1, 2011, 1, 135, N'NOB-T', N'NOB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (137, 1, 2011, 1, 136, N'NOB-W', N'NOB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (138, 1, 2011, 1, 137, N'NOC-C', N'NOC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (139, 1, 2011, 1, 138, N'NOC-I', N'NOC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (140, 1, 2011, 1, 139, N'NOC-P', N'NOC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (141, 1, 2011, 1, 140, N'NOC-T', N'NOC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (142, 1, 2011, 1, 141, N'NOC-W', N'NOC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (143, 1, 2011, 1, 142, N'NOC2-C', N'NOC2-C     Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (144, 1, 2011, 1, 143, N'NOC2-I', N'NOC2-I     ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (145, 1, 2011, 1, 144, N'NOC2-P', N'NOC2-P     Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (146, 1, 2011, 1, 145, N'NOC2-T', N'NOC2-T     Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (147, 1, 2011, 1, 146, N'NOC2-W', N'NOC2-W     Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (148, 1, 2011, 1, 147, N'NSB-C', N'NSB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (149, 1, 2011, 1, 148, N'NSB-I', N'NSB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (150, 1, 2011, 1, 149, N'NSB-P', N'NSB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (151, 1, 2011, 1, 150, N'NSB-T', N'NSB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (152, 1, 2011, 1, 151, N'NSB-W', N'NSB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (153, 1, 2011, 1, 152, N'PC-C', N'PC-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (154, 1, 2011, 1, 153, N'PC-I', N'PC-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (155, 1, 2011, 1, 154, N'PC-P', N'PC-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (156, 1, 2011, 1, 155, N'PC-T', N'PC-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (157, 1, 2011, 1, 156, N'PC-W', N'PC-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (158, 1, 2011, 1, 157, N'PO-C', N'PO-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (159, 1, 2011, 1, 158, N'PO-I', N'PO-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (160, 1, 2011, 1, 159, N'PO-P', N'PO-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (161, 1, 2011, 1, 160, N'PO-T', N'PO-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (162, 1, 2011, 1, 161, N'PO-W', N'PO-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (163, 1, 2011, 1, 162, N'PS-C', N'PS-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (164, 1, 2011, 1, 163, N'PS-I', N'PS-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (165, 1, 2011, 1, 164, N'PS-P', N'PS-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (166, 1, 2011, 1, 165, N'PS-T', N'PS-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (167, 1, 2011, 1, 166, N'PS-W', N'PS-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (168, 1, 2011, 1, 167, N'PW-C', N'PW-C       Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (169, 1, 2011, 1, 168, N'PW-I', N'PW-I       ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (170, 1, 2011, 1, 169, N'PW-P', N'PW-P       Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (171, 1, 2011, 1, 170, N'PW-T', N'PW-T       Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (172, 1, 2011, 1, 171, N'PW-W', N'PW-W       Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (173, 1, 2011, 1, 172, N'RFB-C', N'RFB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (174, 1, 2011, 1, 173, N'RFB-I', N'RFB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (175, 1, 2011, 1, 174, N'RFB-P', N'RFB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (176, 1, 2011, 1, 175, N'RFB-T', N'RFB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (177, 1, 2011, 1, 176, N'RFB-W', N'RFB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (178, 1, 2011, 1, 177, N'RSB2-C', N'RSB2-C     Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (179, 1, 2011, 1, 178, N'RSB2-I', N'RSB2-I     ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (180, 1, 2011, 1, 179, N'RSB2-P', N'RSB2-P     Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (181, 1, 2011, 1, 180, N'RSB2-T', N'RSB2-T     Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (182, 1, 2011, 1, 181, N'RSB2-W', N'RSB2-W     Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (183, 1, 2011, 1, 182, N'S', N'Site', N'Site', 17, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (184, 1, 2011, 1, 183, N'SF', N'Square Feet', N'Square Feet', 2, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (185, 1, 2011, 1, 184, N'STB-C', N'STB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (186, 1, 2011, 1, 185, N'STB-I', N'STB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (187, 1, 2011, 1, 186, N'STB-P', N'STB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (188, 1, 2011, 1, 187, N'STB-T', N'STB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (189, 1, 2011, 1, 188, N'STB-W', N'STB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (190, 1, 2011, 1, 189, N'STC-C', N'STC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (191, 1, 2011, 1, 190, N'STC-I', N'STC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (192, 1, 2011, 1, 191, N'STC-P', N'STC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (193, 1, 2011, 1, 192, N'STC-T', N'STC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (194, 1, 2011, 1, 193, N'STC-W', N'STC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (195, 1, 2011, 1, 194, N'STC2-C', N'STC2-C     Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (196, 1, 2011, 1, 195, N'STC2-I', N'STC2-I     ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (197, 1, 2011, 1, 196, N'STC2-P', N'STC2-P     Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (198, 1, 2011, 1, 197, N'STC2-T', N'STC2-T     Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (199, 1, 2011, 1, 198, N'STC2-W', N'STC2-W     Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (200, 1, 2011, 1, 199, N'TFB-C', N'TFB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (201, 1, 2011, 1, 200, N'TFB-I', N'TFB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (202, 1, 2011, 1, 201, N'TFB-P', N'TFB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (203, 1, 2011, 1, 202, N'TFB-T', N'TFB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (204, 1, 2011, 1, 203, N'TFB-W', N'TFB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (205, 1, 2011, 1, 204, N'TFC-C', N'TFC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (206, 1, 2011, 1, 205, N'TFC-I', N'TFC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (207, 1, 2011, 1, 206, N'TFC-P', N'TFC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (208, 1, 2011, 1, 207, N'TFC-T', N'TFC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (209, 1, 2011, 1, 208, N'TFC-W', N'TFC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (210, 1, 2011, 1, 209, N'U', N'Units', N'Units', 0, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (211, 1, 2011, 1, 210, N'VAA-C', N'VAA-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (212, 1, 2011, 1, 211, N'VAA-I', N'VAA-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (213, 1, 2011, 1, 212, N'VAA-P', N'VAA-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (214, 1, 2011, 1, 213, N'VAA-T', N'VAA-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (215, 1, 2011, 1, 214, N'VAA-W', N'VAA-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (216, 1, 2011, 1, 215, N'VLE-C', N'VLE-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (217, 1, 2011, 1, 216, N'VLE-I', N'VLE-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (218, 1, 2011, 1, 217, N'VLE-P', N'VLE-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (219, 1, 2011, 1, 218, N'VLE-T', N'VLE-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (220, 1, 2011, 1, 219, N'VLE-W', N'VLE-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (221, 1, 2011, 1, 220, N'VZC-C', N'VZC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (222, 1, 2011, 1, 221, N'VZC-I', N'VZC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (223, 1, 2011, 1, 222, N'VZC-P', N'VZC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (224, 1, 2011, 1, 223, N'VZC-T', N'VZC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (225, 1, 2011, 1, 224, N'VZC-W', N'VZC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (226, 1, 2011, 1, 225, N'ZAB-C', N'ZAB-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (227, 1, 2011, 1, 226, N'ZAB-I', N'ZAB-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (228, 1, 2011, 1, 227, N'ZAB-P', N'ZAB-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (229, 1, 2011, 1, 228, N'ZAB-T', N'ZAB-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (230, 1, 2011, 1, 229, N'ZAB-W', N'ZAB-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (231, 1, 2011, 1, 230, N'ZAC-C', N'ZAC-C      Crop', N'-C', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (232, 1, 2011, 1, 231, N'ZAC-I', N'ZAC-I      ', N'-I', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (233, 1, 2011, 1, 232, N'ZAC-P', N'ZAC-P      Pasture', N'-P', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (234, 1, 2011, 1, 233, N'ZAC-T', N'ZAC-T      Timber', N'-T', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
INSERT [dbo].[xrLandUnit] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrLandUnitID], [LandUnit], [ShortDescription], [FullDescription], [xrUOMID], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (235, 1, 2011, 1, 234, N'ZAC-W', N'ZAC-W      Waste', N'-W', 1, 1, 0, 0, 0, N'apro', CAST(N'2017-06-16T17:24:00.000' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[xrLandUnit] OFF
GO
SET IDENTITY_INSERT [dbo].[xrSalesValidity] ON 
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (1, 1, 1900, 1, 0, N' ', N' ', N' ', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:02:40.797' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (46, 1, 2011, 0, 44, N'V-AG', N' Ag Value', N' Ag Value', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (47, 1, 2011, 0, 45, N'V-CD', N' Correction Deeds', N' Correction Deeds', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (48, 1, 2011, 0, 46, N'V-CR', N' Involves Char/Relig Inst', N' Involves Char/Relig Inst', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (49, 1, 2011, 0, 47, N'V-CT', N' Corporate Transfers', N' Corporate Transfers', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (50, 1, 2011, 0, 48, N'V-DB', N' Developer/Builder', N' Developer/Builder', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (51, 1, 2011, 0, 49, N'V-DS', N' Distress', N' Distress', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (52, 1, 2011, 0, 50, N'V-EM', N' Exceeds Rsnbl Mkt Paramt', N' Exceeds Rsnbl Mkt Paramt', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (53, 1, 2011, 0, 51, N'V-FI', N' Involves Financial Inst', N' Involves Financial Inst', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (54, 1, 2011, 0, 52, N'V-GA', N' Involves Gov''t Agency', N' Involves Gov''t Agency', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (55, 1, 2011, 0, 53, N'V-ID', N' Improvement Demolished', N' Improvement Demolished', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (56, 1, 2011, 0, 54, N'V-IM', N' Inventory Modification', N' Inventory Modification', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (57, 1, 2011, 0, 55, N'V-MP', N' Involves Multiple Props', N' Involves Multiple Props', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (58, 1, 2011, 0, 56, N'V-NI', N' New Improvements', N' New Improvements', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (59, 1, 2011, 0, 57, N'V-NO', N' OK as Comp, Ratio Invali', N' OK as Comp, Ratio Invali', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (60, 1, 2011, 0, 58, N'V-OA', N' Owner Adjacent Prop', N' Owner Adjacent Prop', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (61, 1, 2011, 0, 59, N'V-OD', N' Other Than Warranty Deed', N' Other Than Warranty Deed', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (62, 1, 2011, 0, 60, N'V-OF', N' Owner Financing Involved', N' Owner Financing Involved', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (63, 1, 2011, 0, 61, N'V-PI', N' Partial Interest', N' Partial Interest', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (64, 1, 2011, 0, 62, N'V-PP', N' Sale Involves Personal P', N' Sale Involves Personal P', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (65, 1, 2011, 0, 63, N'V-QD', N' Quit Claim Deed', N' Quit Claim Deed', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (66, 1, 2011, 0, 64, N'V-RA', N' Remodeled/Addtl Structur', N' Remodeled/Addtl Structur', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (67, 1, 2011, 0, 65, N'V-RE', N' Repossession', N' Repossession', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (68, 1, 2011, 0, 66, N'V-RP', N' Between Related Parties', N' Between Related Parties', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (69, 1, 2011, 0, 67, N'V-SC', N' Splits and Combinations', N' Splits and Combinations', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (70, 1, 2011, 0, 68, N'V-SE', N' To Settle Estate', N' To Settle Estate', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (71, 1, 2011, 0, 69, N'V-SN', N' See Notes', N' See Notes', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (72, 1, 2011, 0, 70, N'V-SS', N' Subsequent Sale Used Val', N' Subsequent Sale Used Val', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (73, 1, 2011, 0, 71, N'V-TR', N' Involves Trades', N' Involves Trades', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (74, 1, 2011, 0, 72, N'V-US', N' Sale Was Unverifiable', N' Sale Was Unverifiable', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (2, 1, 2011, 1, 0, N'', N' ', N' ', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:02:40.827' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (3, 1, 2011, 1, 1, N'I', N'Invalid', N'Invalid', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (4, 1, 2011, 1, 2, N'I-AG', N' Ag Value', N' Ag Value', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (5, 1, 2011, 1, 3, N'I-BD', N' Value Involves BOE Decis', N' Value Involves BOE Decis', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (6, 1, 2011, 1, 4, N'I-CD', N' Correction Deeds', N' Correction Deeds', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (7, 1, 2011, 1, 5, N'I-CM', N' Cemetery', N' Cemetery', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (8, 1, 2011, 1, 6, N'I-CN', N' Contract for Deed', N' Contract for Deed', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (9, 1, 2011, 1, 7, N'I-CR', N' Involves Char/Relig Inst', N' Involves Char/Relig Inst', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (10, 1, 2011, 1, 8, N'I-CT', N' Corporate Transfers', N' Corporate Transfers', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (11, 1, 2011, 1, 9, N'I-DB', N' Developer/Builder', N' Developer/Builder', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (12, 1, 2011, 1, 10, N'I-DR', N' Deed Restricted', N' Deed Restricted', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (13, 1, 2011, 1, 11, N'I-DS', N' Distress', N' Distress', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (14, 1, 2011, 1, 12, N'I-ED', N' Sale Involves Educate In', N' Sale Involves Educate In', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (15, 1, 2011, 1, 13, N'I-EM', N' Exceeds Rsnbl Mkt Paramt', N' Exceeds Rsnbl Mkt Paramt', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (16, 1, 2011, 1, 14, N'I-FI', N' Involves Financial Inst', N' Involves Financial Inst', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (17, 1, 2011, 1, 15, N'I-GA', N' Involves Gov''t Agency', N' Involves Gov''t Agency', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (18, 1, 2011, 1, 16, N'I-ID', N' Improvement Demolished', N' Improvement Demolished', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (19, 1, 2011, 1, 17, N'I-IM', N' Inventory Modification', N' Inventory Modification', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (20, 1, 2011, 1, 18, N'I-LK', N' Like Kind Exchange', N' Like Kind Exchange', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (21, 1, 2011, 1, 19, N'I-MP', N' Involves Multiple Props', N' Involves Multiple Props', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (22, 1, 2011, 1, 20, N'I-MU', N' Multiple Uses', N' Multiple Uses', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (23, 1, 2011, 1, 21, N'I-NI', N' New Improvements', N' New Improvements', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (24, 1, 2011, 1, 22, N'I-NO', N' OK as Comp, Ratio Invali', N' OK as Comp, Ratio Invali', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (25, 1, 2011, 1, 23, N'I-OA', N' Owner Adjacent Prop', N' Owner Adjacent Prop', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (26, 1, 2011, 1, 24, N'I-OD', N' Other Than Warranty Deed', N' Other Than Warranty Deed', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (27, 1, 2011, 1, 25, N'I-OF', N' Owner Financing Involved', N' Owner Financing Involved', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (28, 1, 2011, 1, 26, N'I-PI', N' Partial Interest', N' Partial Interest', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (29, 1, 2011, 1, 27, N'I-PP', N' Sale Involves Personal P', N' Sale Involves Personal P', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (30, 1, 2011, 1, 28, N'I-PU', N' Sale Involves a Public U', N' Sale Involves a Public U', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (31, 1, 2011, 1, 29, N'I-QD', N' Quit Claim Deed', N' Quit Claim Deed', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (32, 1, 2011, 1, 30, N'I-RA', N' Remodeled/Addtl Structur', N' Remodeled/Addtl Structur', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (33, 1, 2011, 1, 31, N'I-RE', N' Repossession', N' Repossession', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (34, 1, 2011, 1, 32, N'I-RP', N' Between Related Parties', N' Between Related Parties', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (35, 1, 2011, 1, 33, N'I-SB', N' Subdivision Discount', N' Subdivision Discount', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (36, 1, 2011, 1, 34, N'I-SC', N' Splits and Combinations', N' Splits and Combinations', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (37, 1, 2011, 1, 35, N'I-SD', N' Sheriff Deed', N' Sheriff Deed', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (38, 1, 2011, 1, 36, N'I-SE', N' To Settle Estate', N' To Settle Estate', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (39, 1, 2011, 1, 37, N'I-SL', N' Sale Leaseback', N' Sale Leaseback', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (40, 1, 2011, 1, 38, N'I-SN', N' See Notes', N' See Notes', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (41, 1, 2011, 1, 39, N'I-SS', N' Subsequent Sale Used Val', N' Subsequent Sale Used Val', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (42, 1, 2011, 1, 40, N'I-TD', N' Treasurers Deed', N' Treasurers Deed', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (43, 1, 2011, 1, 41, N'I-TR', N' Involves Trades', N' Involves Trades', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (44, 1, 2011, 1, 42, N'I-US', N' Sale Was Unverifiable', N' Sale Was Unverifiable', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (45, 1, 2011, 1, 43, N'V', N'Valid', N'Valid', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:03:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (75, 1, 2012, 1, 73, N'I-TN', N' Triple Net Lease', N' Triple Net Lease', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:04:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (77, 1, 2013, 0, 75, N'V-LK', N' Like Kind Exchange', N' Like Kind Exchange', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:05:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (76, 1, 2013, 1, 74, N'I-CU', N' Change in use or zoning', N' Change in use or zoning', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:05:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (519, 1, 2013, 1, 105, N'I-16', N'ExOffCapOn', N'ExOffCapOn', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2019-11-27T14:41:34.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (520, 1, 2013, 1, 105, N'I-16', N'ExOffCapOn', N'ExemptionsOffCapOn', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2019-11-27T14:46:25.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (521, 1, 2013, 1, 107, N'I-OT', N'RemoveAll', N'Remove Cap & Exemptions ', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2019-11-27T14:50:25.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (78, 1, 2014, 1, 76, N'I-HV', N' Hearing Value', N' Hearing Value', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:06:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (79, 1, 2014, 1, 77, N'I-WM', N'', N'', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:06:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (82, 1, 2015, 0, 80, N'V-.', N'', N'', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:07:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (80, 1, 2015, 1, 78, N'I-PE', N' Partial Exempt', N' Partial Exempt', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:07:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (81, 1, 2015, 1, 79, N'I-PO', N'RTION OF COMMON AREA', N'RTION OF COMMON AREA', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:07:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (83, 1, 2016, 0, 80, N'V-.', N'', N'', 0, 1, 1, 1, 0, 0, N'Conversion', CAST(N'2017-06-21T07:07:41.013' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (84, 1, 2016, 0, 81, N'V-t', N'', N'', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-06-21T07:08:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (158, 1, 2018, 0, 44, N'V-AG', N' Ag Value', N' Ag Value', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (393, 1, 2018, 0, 44, N'V-AG', N'Ag Value', N' Ag Value', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (159, 1, 2018, 0, 45, N'V-CD', N' Correction Deeds', N' Correction Deeds', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (394, 1, 2018, 0, 45, N'V-CD', N'Correction Deeds', N' Correction Deeds', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (160, 1, 2018, 0, 46, N'V-CR', N' Involves Char/Relig Inst', N' Involves Char/Relig Inst', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (395, 1, 2018, 0, 46, N'V-CR', N'Involves Char/Relig Inst', N' Involves Char/Relig Inst', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (161, 1, 2018, 0, 47, N'V-CT', N' Corporate Transfers', N' Corporate Transfers', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (396, 1, 2018, 0, 47, N'V-CT', N'Corporate Transfers', N' Corporate Transfers', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (162, 1, 2018, 0, 48, N'V-DB', N' Developer/Builder', N' Developer/Builder', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (397, 1, 2018, 0, 48, N'V-DB', N'Developer/Builder', N' Developer/Builder', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (163, 1, 2018, 0, 49, N'V-DS', N' Distress', N' Distress', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (398, 1, 2018, 0, 49, N'V-DS', N'Distress', N' Distress', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (164, 1, 2018, 0, 50, N'V-EM', N' Exceeds Rsnbl Mkt Paramt', N' Exceeds Rsnbl Mkt Paramt', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (399, 1, 2018, 0, 50, N'V-EM', N'Exceeds Rsnbl Mkt Paramt', N' Exceeds Rsnbl Mkt Paramt', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (165, 1, 2018, 0, 51, N'V-FI', N' Involves Financial Inst', N' Involves Financial Inst', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (400, 1, 2018, 0, 51, N'V-FI', N'Involves Financial Inst', N' Involves Financial Inst', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (166, 1, 2018, 0, 52, N'V-GA', N' Involves Gov''t Agency', N' Involves Gov''t Agency', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (401, 1, 2018, 0, 52, N'V-GA', N'Involves Gov''t Agency', N' Involves Gov''t Agency', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (167, 1, 2018, 0, 53, N'V-ID', N' Improvement Demolished', N' Improvement Demolished', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (402, 1, 2018, 0, 53, N'V-ID', N'Improvement Demolished', N' Improvement Demolished', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (168, 1, 2018, 0, 54, N'V-IM', N' Inventory Modification', N' Inventory Modification', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (403, 1, 2018, 0, 54, N'V-IM', N'Inventory Modification', N' Inventory Modification', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (169, 1, 2018, 0, 55, N'V-MP', N' Involves Multiple Props', N' Involves Multiple Props', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (404, 1, 2018, 0, 55, N'V-MP', N'Involves Multiple Props', N' Involves Multiple Props', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (170, 1, 2018, 0, 56, N'V-NI', N' New Improvements', N' New Improvements', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (405, 1, 2018, 0, 56, N'V-NI', N'New Improvements', N' New Improvements', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (171, 1, 2018, 0, 57, N'V-NO', N' OK as Comp, Ratio Invali', N' OK as Comp, Ratio Invali', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (406, 1, 2018, 0, 57, N'V-NO', N'OK as Comp, Ratio Invali', N' OK as Comp, Ratio Invali', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (172, 1, 2018, 0, 58, N'V-OA', N' Owner Adjacent Prop', N' Owner Adjacent Prop', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (407, 1, 2018, 0, 58, N'V-OA', N'Owner Adjacent Prop', N' Owner Adjacent Prop', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (173, 1, 2018, 0, 59, N'V-OD', N' Other Than Warranty Deed', N' Other Than Warranty Deed', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (408, 1, 2018, 0, 59, N'V-OD', N'Other Than Warranty Deed', N' Other Than Warranty Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (174, 1, 2018, 0, 60, N'V-OF', N' Owner Financing Involved', N' Owner Financing Involved', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (409, 1, 2018, 0, 60, N'V-OF', N'Owner Financing Involved', N' Owner Financing Involved', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (175, 1, 2018, 0, 61, N'V-PI', N' Partial Interest', N' Partial Interest', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (410, 1, 2018, 0, 61, N'V-PI', N'Partial Interest', N' Partial Interest', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (176, 1, 2018, 0, 62, N'V-PP', N' Sale Involves Personal P', N' Sale Involves Personal P', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (411, 1, 2018, 0, 62, N'V-PP', N'Sale Involves Personal P', N' Sale Involves Personal P', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (177, 1, 2018, 0, 63, N'V-QD', N' Quit Claim Deed', N' Quit Claim Deed', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (412, 1, 2018, 0, 63, N'V-QD', N'Quit Claim Deed', N' Quit Claim Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (178, 1, 2018, 0, 64, N'V-RA', N' Remodeled/Addtl Structur', N' Remodeled/Addtl Structur', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (200, 1, 2018, 0, 64, N'V-RA', N' Remodeled/Addtl Structur', N' Remodeled/Addtl Structur', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:29:11.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (179, 1, 2018, 0, 65, N'V-RE', N' Repossession', N' Repossession', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (413, 1, 2018, 0, 65, N'V-RE', N'Repossession', N' Repossession', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (180, 1, 2018, 0, 66, N'V-RP', N' Between Related Parties', N' Between Related Parties', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (414, 1, 2018, 0, 66, N'V-RP', N'Between Related Parties', N' Between Related Parties', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (181, 1, 2018, 0, 67, N'V-SC', N' Splits and Combinations', N' Splits and Combinations', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (415, 1, 2018, 0, 67, N'V-SC', N'Splits and Combinations', N' Splits and Combinations', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (182, 1, 2018, 0, 68, N'V-SE', N' To Settle Estate', N' To Settle Estate', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (416, 1, 2018, 0, 68, N'V-SE', N'To Settle Estate', N' To Settle Estate', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (157, 1, 2018, 0, 69, N'V-SN', N' See Notes', N' See Notes', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:09:42.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (417, 1, 2018, 0, 69, N'V-SN', N'See Notes', N' See Notes', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (183, 1, 2018, 0, 70, N'V-SS', N' Subsequent Sale Used Val', N' Subsequent Sale Used Val', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (418, 1, 2018, 0, 70, N'V-SS', N'Subsequent Sale Used Val', N' Subsequent Sale Used Val', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (184, 1, 2018, 0, 71, N'V-TR', N' Involves Trades', N' Involves Trades', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (419, 1, 2018, 0, 71, N'V-TR', N'Involves Trades', N' Involves Trades', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (185, 1, 2018, 0, 72, N'V-US', N' Sale Was Unverifiable', N' Sale Was Unverifiable', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (420, 1, 2018, 0, 72, N'V-US', N'Sale Was Unverifiable', N' Sale Was Unverifiable', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (186, 1, 2018, 0, 75, N'V-LK', N' Like Kind Exchange', N' Like Kind Exchange', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (421, 1, 2018, 0, 75, N'V-LK', N'Like Kind Exchange', N' Like Kind Exchange', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (187, 1, 2018, 0, 81, N'V-t', NULL, NULL, 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (422, 1, 2018, 0, 81, N'V-t', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (139, 1, 2018, 0, 88, N'V-.', N'', N'', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (188, 1, 2018, 0, 88, N'V-.', NULL, NULL, 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (423, 1, 2018, 0, 88, N'V-.', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (140, 1, 2018, 0, 89, N'V-1', N'', N'', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (189, 1, 2018, 0, 89, N'V-1', NULL, NULL, 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (424, 1, 2018, 0, 89, N'V-1', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (141, 1, 2018, 0, 90, N'V-BD', N' Value Involves BOE Decis', N' Value Involves BOE Decis', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (190, 1, 2018, 0, 90, N'V-BD', N' Value Involves BOE Decis', N' Value Involves BOE Decis', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (425, 1, 2018, 0, 90, N'V-BD', N'Value Involves BOE Decis', N' Value Involves BOE Decis', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (142, 1, 2018, 0, 91, N'V-II', N' Imps Incomplete January ', N' Imps Incomplete January ', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (191, 1, 2018, 0, 91, N'V-II', N' Imps Incomplete January ', N' Imps Incomplete January ', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (426, 1, 2018, 0, 91, N'V-II', N'Imps Incomplete January ', N' Imps Incomplete January ', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (143, 1, 2018, 0, 92, N'V-MU', N' Multiple Uses', N' Multiple Uses', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (192, 1, 2018, 0, 92, N'V-MU', N' Multiple Uses', N' Multiple Uses', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (427, 1, 2018, 0, 92, N'V-MU', N'Multiple Uses', N' Multiple Uses', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (144, 1, 2018, 0, 93, N'V-PU', N' Sale Involves a Public U', N' Sale Involves a Public U', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (193, 1, 2018, 0, 93, N'V-PU', N' Sale Involves a Public U', N' Sale Involves a Public U', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (428, 1, 2018, 0, 93, N'V-PU', N'Sale Involves a Public U', N' Sale Involves a Public U', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (145, 1, 2018, 0, 94, N'V-R0', N'85032600', N'85032600', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (194, 1, 2018, 0, 94, N'V-R0', N'85032600', N'85032600', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (146, 1, 2018, 0, 95, N'V-SD', N' Sheriff Deed', N' Sheriff Deed', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (195, 1, 2018, 0, 95, N'V-SD', N' Sheriff Deed', N' Sheriff Deed', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (429, 1, 2018, 0, 95, N'V-SD', N'Sheriff Deed', N' Sheriff Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (147, 1, 2018, 0, 96, N'V-SL', N' Sale Leaseback', N' Sale Leaseback', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (196, 1, 2018, 0, 96, N'V-SL', N' Sale Leaseback', N' Sale Leaseback', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (430, 1, 2018, 0, 96, N'V-SL', N'Sale Leaseback', N' Sale Leaseback', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (148, 1, 2018, 0, 97, N'V-v', N'', N'', 0, 1, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (197, 1, 2018, 0, 97, N'V-v', NULL, NULL, 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (431, 1, 2018, 0, 97, N'V-v', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (149, 1, 2018, 0, 99, N'V-L1', N'Letter Sent 1', N'Letter Sent 1', 0, 1, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2018-02-01T12:53:20.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (198, 1, 2018, 0, 99, N'V-L1', N'Letter Sent 1', N'Letter Sent 1', 1, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (432, 1, 2018, 0, 99, N'V-L1', N'Letter Sent 1', N'Letter Sent 1', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (151, 1, 2018, 0, 101, N'V-L2', N'Letter Sent 2', N'Letter Sent 2', 0, 1, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2018-02-01T12:53:20.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (199, 1, 2018, 0, 101, N'V-L2', N'Letter Sent 2', N'Letter Sent 2', 1, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-03-30T12:16:39.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (433, 1, 2018, 0, 101, N'V-L2', N'Letter Sent 2', N'Letter Sent 2', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (153, 1, 2018, 1, 1, N'I', N'Invalid', N'Invalid', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-02-08T11:57:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (154, 1, 2018, 1, 1, N'I', N'Invalid', N'Invalid', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-02-08T11:57:57.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (223, 1, 2018, 1, 1, N'I', N'Invalid', N'Invalid', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (222, 1, 2018, 1, 2, N'I-AG', N' Ag Value', N' Ag Value', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:56:40.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (254, 1, 2018, 1, 2, N'I-AG', N'Ag Value', N' Ag Value', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (255, 1, 2018, 1, 3, N'I-BD', N'Value Involves BOE Decis', N' Value Involves BOE Decis', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (256, 1, 2018, 1, 4, N'I-CD', N'Correction Deeds', N' Correction Deeds', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (257, 1, 2018, 1, 5, N'I-CM', N'Cemetery', N' Cemetery', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (224, 1, 2018, 1, 6, N'I-CN', N' Contract for Deed', N' Contract for Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (258, 1, 2018, 1, 6, N'I-CN', N'Contract for Deed', N' Contract for Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (221, 1, 2018, 1, 7, N'I-CR', N' Involves Char/Relig Inst', N' Involves Char/Relig Inst', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:56:25.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (259, 1, 2018, 1, 7, N'I-CR', N'Involves Char/Relig Inst', N' Involves Char/Relig Inst', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (220, 1, 2018, 1, 8, N'I-CT', N' Corporate Transfers', N' Corporate Transfers', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:55:47.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (260, 1, 2018, 1, 8, N'I-CT', N'Corporate Transfers', N' Corporate Transfers', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (225, 1, 2018, 1, 9, N'I-DB', N' Developer/Builder', N' Developer/Builder', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (261, 1, 2018, 1, 9, N'I-DB', N'Developer/Builder', N' Developer/Builder', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (262, 1, 2018, 1, 10, N'I-DR', N'Deed Restricted', N' Deed Restricted', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (209, 1, 2018, 1, 11, N'I-DS', N' Distress', N' Distress', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:36:19.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (263, 1, 2018, 1, 11, N'I-DS', N'Distress', N' Distress', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (226, 1, 2018, 1, 12, N'I-ED', N' Sale Involves Educate In', N' Sale Involves Educate In', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (264, 1, 2018, 1, 12, N'I-ED', N'Sale Involves Educate In', N' Sale Involves Educate In', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (203, 1, 2018, 1, 13, N'I-EM', N' Exceeds Rsnbl Mkt Paramt', N' Exceeds Rsnbl Mkt Paramt', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:51:47.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (265, 1, 2018, 1, 13, N'I-EM', N'Exceeds Rsnbl Mkt Paramt', N' Exceeds Rsnbl Mkt Paramt', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (219, 1, 2018, 1, 14, N'I-FI', N' Involves Financial Inst', N' Involves Financial Inst', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:52:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (266, 1, 2018, 1, 14, N'I-FI', N'Involves Financial Inst', N' Involves Financial Inst', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (218, 1, 2018, 1, 15, N'I-GA', N' Involves Gov''t Agency', N' Involves Gov''t Agency', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:51:11.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (267, 1, 2018, 1, 15, N'I-GA', N'Involves Gov''t Agency', N' Involves Gov''t Agency', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (227, 1, 2018, 1, 16, N'I-ID', N' Improvement Demolished', N' Improvement Demolished', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (268, 1, 2018, 1, 16, N'I-ID', N'Improvement Demolished', N' Improvement Demolished', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (228, 1, 2018, 1, 17, N'I-IM', N' Inventory Modification', N' Inventory Modification', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (269, 1, 2018, 1, 17, N'I-IM', N'Inventory Modification', N' Inventory Modification', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (229, 1, 2018, 1, 18, N'I-LK', N' Like Kind Exchange', N' Like Kind Exchange', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (270, 1, 2018, 1, 18, N'I-LK', N'Like Kind Exchange', N' Like Kind Exchange', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (156, 1, 2018, 1, 19, N'I-MP', N' Involves Multiple Props', N' Involves Multiple Props', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T11:59:36.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (271, 1, 2018, 1, 19, N'I-MP', N'Involves Multiple Props', N' Involves Multiple Props', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (230, 1, 2018, 1, 20, N'I-MU', N' Multiple Uses', N' Multiple Uses', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (272, 1, 2018, 1, 20, N'I-MU', N'Multiple Uses', N' Multiple Uses', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (231, 1, 2018, 1, 21, N'I-NI', N' New Improvements', N' New Improvements', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (273, 1, 2018, 1, 21, N'I-NI', N'New Improvements', N' New Improvements', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (214, 1, 2018, 1, 22, N'I-NO', N' OK as Comp, Ratio Invali', N' OK as Comp, Ratio Invali', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:47:59.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (274, 1, 2018, 1, 22, N'I-NO', N'OK as Comp, Ratio Invali', N' OK as Comp, Ratio Invali', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (213, 1, 2018, 1, 23, N'I-OA', N' Owner Adjacent Prop', N' Owner Adjacent Prop', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:47:03.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (275, 1, 2018, 1, 23, N'I-OA', N'Owner Adjacent Prop', N' Owner Adjacent Prop', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (212, 1, 2018, 1, 24, N'I-OD', N' Other Than Warranty Deed', N' Other Than Warranty Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (232, 1, 2018, 1, 25, N'I-OF', N' Owner Financing Involved', N' Owner Financing Involved', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (276, 1, 2018, 1, 25, N'I-OF', N'Owner Financing Involved', N' Owner Financing Involved', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (211, 1, 2018, 1, 26, N'I-PI', N' Partial Interest', N' Partial Interest', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:42:53.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (277, 1, 2018, 1, 26, N'I-PI', N'Partial Interest', N' Partial Interest', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (233, 1, 2018, 1, 27, N'I-PP', N' Sale Involves Personal P', N' Sale Involves Personal P', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (278, 1, 2018, 1, 27, N'I-PP', N'Sale Involves Personal P', N' Sale Involves Personal P', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (234, 1, 2018, 1, 28, N'I-PU', N' Sale Involves a Public U', N' Sale Involves a Public U', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (279, 1, 2018, 1, 28, N'I-PU', N'Sale Involves a Public U', N' Sale Involves a Public U', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (210, 1, 2018, 1, 29, N'I-QD', N' Quit Claim Deed', N' Quit Claim Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:37:47.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (280, 1, 2018, 1, 29, N'I-QD', N'Quit Claim Deed', N' Quit Claim Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (235, 1, 2018, 1, 30, N'I-RA', N' Remodeled/Addtl Structur', N' Remodeled/Addtl Structur', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (281, 1, 2018, 1, 30, N'I-RA', N'Remodeled/Addtl Structur', N' Remodeled/Addtl Structur', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (208, 1, 2018, 1, 31, N'I-RE', N' Repossession', N' Repossession', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:32:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (282, 1, 2018, 1, 31, N'I-RE', N'Repossession', N' Repossession', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (207, 1, 2018, 1, 32, N'I-RP', N' Between Related Parties', N' Between Related Parties', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:26:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (283, 1, 2018, 1, 32, N'I-RP', N'Between Related Parties', N' Between Related Parties', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (236, 1, 2018, 1, 33, N'I-SB', N' Subdivision Discount', N' Subdivision Discount', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (284, 1, 2018, 1, 33, N'I-SB', N'Subdivision Discount', N' Subdivision Discount', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (237, 1, 2018, 1, 34, N'I-SC', N' Splits and Combinations', N' Splits and Combinations', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (285, 1, 2018, 1, 34, N'I-SC', N'Splits and Combinations', N' Splits and Combinations', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (205, 1, 2018, 1, 35, N'I-SD', N' Sheriff Deed', N' Sheriff Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:55:31.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (286, 1, 2018, 1, 35, N'I-SD', N'Sheriff Deed', N' Sheriff Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (204, 1, 2018, 1, 36, N'I-SE', N' To Settle Estate', N' To Settle Estate', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:55:01.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (287, 1, 2018, 1, 36, N'I-SE', N'To Settle Estate', N' To Settle Estate', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (238, 1, 2018, 1, 37, N'I-SL', N' Sale Leaseback', N' Sale Leaseback', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (288, 1, 2018, 1, 37, N'I-SL', N'Sale Leaseback', N' Sale Leaseback', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (202, 1, 2018, 1, 38, N'I-SN', N' See Notes', N' See Notes', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:43:01.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (289, 1, 2018, 1, 38, N'I-SN', N'See Notes', N' See Notes', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (201, 1, 2018, 1, 39, N'I-SS', N' Subsequent Sale Used Val', N' Subsequent Sale Used Val', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T12:38:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (290, 1, 2018, 1, 39, N'I-SS', N'Subsequent Sale Used Val', N' Subsequent Sale Used Val', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (239, 1, 2018, 1, 40, N'I-TD', N' Treasurers Deed', N' Treasurers Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (291, 1, 2018, 1, 40, N'I-TD', N'Treasurers Deed', N' Treasurers Deed', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (240, 1, 2018, 1, 41, N'I-TR', N' Involves Trades', N' Involves Trades', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (292, 1, 2018, 1, 41, N'I-TR', N'Involves Trades', N' Involves Trades', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (241, 1, 2018, 1, 42, N'I-US', N' Sale Was Unverifiable', N' Sale Was Unverifiable', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (293, 1, 2018, 1, 42, N'I-US', N'Sale Was Unverifiable', N' Sale Was Unverifiable', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (155, 1, 2018, 1, 43, N'V', N'Valid', N'Valid', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-03-28T09:10:03.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (392, 1, 2018, 1, 43, N'V', N'Valid', N'Valid', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T15:16:22.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (438, 1, 2018, 1, 43, N'V', N'Valid', N'Valid', 1, 1, 1, 1, 0, 0, N'apro', CAST(N'2018-04-13T09:19:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (242, 1, 2018, 1, 73, N'I-TN', N' Triple Net Lease', N' Triple Net Lease', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (294, 1, 2018, 1, 73, N'I-TN', N'Triple Net Lease', N' Triple Net Lease', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (243, 1, 2018, 1, 74, N'I-CU', N' Change in use or zoning', N' Change in use or zoning', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (295, 1, 2018, 1, 74, N'I-CU', N'Change in use or zoning', N' Change in use or zoning', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (244, 1, 2018, 1, 76, N'I-HV', N' Hearing Value', N' Hearing Value', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (296, 1, 2018, 1, 76, N'I-HV', N'Hearing Value', N' Hearing Value', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (245, 1, 2018, 1, 77, N'I-WM', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (246, 1, 2018, 1, 78, N'I-PE', N' Partial Exempt', N' Partial Exempt', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (297, 1, 2018, 1, 78, N'I-PE', N'Partial Exempt', N' Partial Exempt', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (247, 1, 2018, 1, 79, N'I-PO', N'Portion of COMM', N'Portion of Common Area', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (133, 1, 2018, 1, 82, N'I-IN', N'CORRECT DOC. STAMPS', N'CORRECT DOC. STAMPS', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (248, 1, 2018, 1, 82, N'I-IN', N'CORRECT DOC. STAMPS', N'CORRECT DOC. STAMPS', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (134, 1, 2018, 1, 83, N'I-MB', N' Multiple Ancil Bldgs', N' Multiple Ancil Bldgs', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (215, 1, 2018, 1, 83, N'I-MB', N' Multiple Ancil Bldgs', N' Multiple Ancil Bldgs', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T13:49:44.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (298, 1, 2018, 1, 83, N'I-MB', N'Multiple Ancil Bldgs', N' Multiple Ancil Bldgs', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (135, 1, 2018, 1, 84, N'I-QC', N'', N'', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (249, 1, 2018, 1, 84, N'I-QC', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (136, 1, 2018, 1, 85, N'I-R', N'', N'', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (250, 1, 2018, 1, 85, N'I-R', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (137, 1, 2018, 1, 86, N'I-s', N'n', N'n', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (251, 1, 2018, 1, 86, N'I-s', N'n', N'n', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (138, 1, 2018, 1, 87, N'I-SH', N'ORT SALE PER MLS', N'ORT SALE PER MLS', 0, 0, 1, 1, 0, 0, N'apro', CAST(N'2017-09-16T14:46:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (252, 1, 2018, 1, 87, N'I-SH', N'Short Sale MLS', N'Short Sale MLS', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2018-03-30T14:13:07.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (150, 1, 2018, 1, 100, N'I-L1', N'Letter Sent 1', N'Letter Sent 1', 0, 1, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2018-02-01T12:53:20.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (216, 1, 2018, 1, 100, N'I-L1', N'Letter Sent 1', N'Letter Sent 1', 1, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-03-30T13:50:40.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (439, 1, 2018, 1, 100, N'I-L1', N'Letter Sent 1', N'Letter Sent 1', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-13T09:19:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (152, 1, 2018, 1, 102, N'I-L2', N'Letter Sent 2', N'Letter Sent 2', 0, 1, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2018-02-01T12:53:20.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (217, 1, 2018, 1, 102, N'I-L2', N'Letter Sent 2', N'Letter Sent 2', 1, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-03-30T13:50:40.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (440, 1, 2018, 1, 102, N'I-L2', N'Letter Sent 2', N'Letter Sent 2', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-13T09:19:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (206, 1, 2018, 1, 103, N'I-TRST', N'Involves Trust', NULL, 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-03-30T13:22:46.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (299, 1, 2018, 1, 103, N'I-TRST', N'Involves Trust', NULL, 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T14:50:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (253, 1, 2018, 1, 104, N'I-NC', N'No Code', NULL, 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-03-30T14:17:34.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (434, 1, 2018, 1, 104, N'I-NC', N'No Code', N'Check These', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T17:48:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (435, 1, 2018, 1, 105, N'I-16', N'ExOffCapOn', N'ExemptionsOffCapOn', 0, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T17:48:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (442, 1, 2018, 1, 105, N'I-16', N'ExOffCapOn', N'ExemptionsOffCapOn', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-13T09:20:23.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (436, 1, 2018, 1, 106, N'I-13', N'RetainAll', N'Retain Cap & Exemptions', 0, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T17:48:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (443, 1, 2018, 1, 106, N'I-13', N'RetainAll', N'Retain Cap & Exemptions', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-13T09:20:23.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (437, 1, 2018, 1, 107, N'I-OT', N'RemoveAll', N'Remove Cap & Exemptions', 1, 1, 1, 0, 0, 0, N'apro', CAST(N'2018-04-01T17:48:50.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (441, 1, 2018, 1, 107, N'I-OT', N'RemoveAll', N'Remove Cap & Exemptions', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2018-04-13T09:19:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (444, 1, 2019, 0, 77, N'I-WM', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2019-02-07T17:21:24.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (445, 1, 2019, 0, 85, N'I-R', NULL, NULL, 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2019-02-07T17:21:24.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (446, 1, 2019, 0, 86, N'I-s', N'n', N'n', 1, 0, 1, 1, 0, 0, N'apro', CAST(N'2019-02-07T17:21:24.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (447, 1, 2019, 1, 104, N'I-NC', N'No Code', N'Check These', 1, 0, 1, 0, 0, 0, N'apro', CAST(N'2019-03-04T11:15:00.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (497, 1, 2020, 0, 84, N'I-QC', NULL, NULL, 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:43:15.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (452, 1, 2020, 1, 2, N'I-AG', N'Ag Value', N'Ag Value', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T08:59:04.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (453, 1, 2020, 1, 3, N'I-BD', N'Value Involves BOE Decis', N'Value Involves BOE Decis', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T08:59:57.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (454, 1, 2020, 1, 4, N'I-CD', N'Correction Deeds', N'Correction Deeds', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:00:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (455, 1, 2020, 1, 5, N'I-CM', N'Cemetery', N'Cemetery', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (448, 1, 2020, 1, 6, N'I-CFD', N'Contract for Deed', N' Contract for Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-10T16:35:51.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (456, 1, 2020, 1, 6, N'I-CFD', N'Contract for Deed', N'Contract for Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (457, 1, 2020, 1, 7, N'I-CR', N'Involves Char/Relig Inst', N'Involves Char/Relig Inst', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (458, 1, 2020, 1, 8, N'I-CT', N'Corporate Transfers', N'Corporate Transfers', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (459, 1, 2020, 1, 9, N'I-DB', N'Developer/Builder', N'Developer/Builder', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (460, 1, 2020, 1, 10, N'I-DR', N'Deed Restricted', N'Deed Restricted', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (461, 1, 2020, 1, 11, N'I-DS', N'Distress', N'Distress', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (462, 1, 2020, 1, 12, N'I-ED', N'Sale Involves Educate In', N'Sale Involves Educate In', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (515, 1, 2020, 1, 12, N'I-ED', N'Sale Involves Educate Inst', N'Sale Involves Educate Inst', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:20:23.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (463, 1, 2020, 1, 13, N'I-EM', N'Exceeds Rsnbl Mkt Paramt', N'Exceeds Rsnbl Mkt Paramt', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (464, 1, 2020, 1, 14, N'I-FI', N'Involves Financial Inst', N'Involves Financial Inst', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (465, 1, 2020, 1, 15, N'I-GA', N'Involves Gov''t Agency', N'Involves Gov''t Agency', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (466, 1, 2020, 1, 16, N'I-ID', N'Improvement Demolished', N'Improvement Demolished', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (467, 1, 2020, 1, 17, N'I-IM', N'Inventory Modification', N'Inventory Modification', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (450, 1, 2020, 1, 18, N'I-LK', N'Like Kind Exchange', N'Like Kind Exchange', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T08:56:56.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (511, 1, 2020, 1, 18, N'I-LKE', N'Like Kind Exchange', N'Like Kind Exchange', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:05:57.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (468, 1, 2020, 1, 19, N'I-MP', N'Involves Multiple Props', N'Involves Multiple Props', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (469, 1, 2020, 1, 20, N'I-MU', N'Multiple Uses', N'Multiple Uses', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (470, 1, 2020, 1, 21, N'I-NI', N'New Improvements', N'New Improvements', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (471, 1, 2020, 1, 22, N'I-NO', N'OK as Comp, Ratio Invali', N'OK as Comp, Ratio Invali', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (496, 1, 2020, 1, 22, N'I-NO', N'OK as Comp, Ratio Invalid', N'OK as Comp, Ratio Invalid', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:20:54.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (472, 1, 2020, 1, 23, N'I-OA', N'Owner Adjacent Prop', N'Owner Adjacent Prop', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (473, 1, 2020, 1, 24, N'I-OD', N' Other Than Warranty Deed', N'Other Than Warranty Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (513, 1, 2020, 1, 24, N'I-OWD', N' Other Than Warranty Deed', N'Other Than Warranty Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:10:49.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (474, 1, 2020, 1, 25, N'I-OF', N'Owner Financing Involved', N'Owner Financing Involved', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (475, 1, 2020, 1, 26, N'I-PI', N'Partial Interest', N'Partial Interest', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (476, 1, 2020, 1, 27, N'I-PP', N'Sale Involves Personal P', N'Sale Involves Personal P', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (516, 1, 2020, 1, 27, N'I-PP', N'Involves Personal Property', N'Involves Personal Property', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:23:17.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (477, 1, 2020, 1, 28, N'I-PU', N'Sale Involves a Public U', N'Sale Involves a Public U', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (517, 1, 2020, 1, 28, N'I-PU', N'Involves a Public Utility', N'Involves a Public Utility', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:24:46.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (478, 1, 2020, 1, 29, N'I-QD', N'Quit Claim Deed', N'Quit Claim Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (498, 1, 2020, 1, 29, N'I-QCD', N'Quit Claim Deed', N'Quit Claim Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:43:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (479, 1, 2020, 1, 30, N'I-RA', N'Remodeled/Addtl Structur', N'Remodeled/Addtl Structur', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (512, 1, 2020, 1, 30, N'I-RAS', N'Remodeled/Addtl Structur', N'Remodeled/Addtl Structur', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:08:59.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (480, 1, 2020, 1, 31, N'I-RE', N'Repossession', N'Repossession', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (481, 1, 2020, 1, 32, N'I-RP', N'Between Related Parties', N'Between Related Parties', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (482, 1, 2020, 1, 33, N'I-SB', N'Subdivision Discount', N'Subdivision Discount', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (483, 1, 2020, 1, 34, N'I-SC', N'Splits and Combinations', N'Splits and Combinations', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (484, 1, 2020, 1, 35, N'I-SD', N'Sheriff Deed', N'Sheriff Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (485, 1, 2020, 1, 36, N'I-SE', N'To Settle Estate', N'To Settle Estate', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (486, 1, 2020, 1, 37, N'I-SL', N'Sale Leaseback', N'Sale Leaseback', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (487, 1, 2020, 1, 38, N'I-SN', N'See Notes', N'See Notes', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (488, 1, 2020, 1, 39, N'I-SS', N'Subsequent Sale Used Val', N'Subsequent Sale Used Val', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (506, 1, 2020, 1, 39, N'I-SS', N'Subsequent Sale Used Valid', N'Subsequent Sale Used Valid', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:39:34.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (518, 1, 2020, 1, 39, N'I-SS', N'Subsequent Sale Valid', N'Subsequent Sale Valid', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:26:02.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (489, 1, 2020, 1, 40, N'I-TD', N'Treasurers Deed', N'Treasurers Deed', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (494, 1, 2020, 1, 41, N'I-TR', N'Involves Trades', N'Involves Trades', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:54.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (495, 1, 2020, 1, 42, N'I-US', N'Sale Was Unverifiable', N'Sale Was Unverifiable', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:54.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (490, 1, 2020, 1, 73, N'I-TN', N'Triple Net Lease', N'Triple Net Lease', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (449, 1, 2020, 1, 74, N'I-CUZ', N'Change in use or zoning', N' Change in use or zoning', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-10T16:40:47.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (491, 1, 2020, 1, 74, N'I-CUZ', N'Change in use or zoning', N'Change in use or zoning', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (492, 1, 2020, 1, 76, N'I-HV', N'Hearing Value', N'Hearing Value', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (493, 1, 2020, 1, 78, N'I-PE', N'Partial Exempt', N'Partial Exempt', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T09:05:14.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (504, 1, 2020, 1, 79, N'I-PO', N'Portion of Common Area', N'Portion of Common Area', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:34:13.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (505, 1, 2020, 1, 79, N'I-PCA', N'Portion of Common Area', N'Portion of Common Area', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:35:09.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (502, 1, 2020, 1, 82, N'I-IDS', N'Incorrect Doc Stamps', N'Incorrect Doc Stamps', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:28:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (451, 1, 2020, 1, 83, N'I-MB', N'Multiple Ancil Bldgs', N'Multiple Ancil Bldgs', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T08:57:58.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (514, 1, 2020, 1, 87, N'I-SHS', N'Short Sale MLS', N'Short Sale MLS', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T12:12:52.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (501, 1, 2020, 1, 103, N'I-TRST', N'Involves Trust', N'Involves Trust', 1, 0, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:22:11.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (499, 1, 2020, 1, 108, N'I-II', N'Imps Incomplete January 1', N'Imps Incomplete January 1', 0, 0, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:17:29.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (500, 1, 2020, 1, 108, N'I-II', N'Imps Incomplete January 1', N'Imps Incomplete January 1', 1, 0, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:19:15.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (507, 1, 2020, 1, 108, N'I-LQ', N'Liquidation', N'Liquidation', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:41:54.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (509, 1, 2020, 1, 108, N'I-II', N'Imps Incomplete January 1', N'Imps Incomplete January 1', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:46:02.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (503, 1, 2020, 1, 109, N'I-MH', N'MH Reclassified as Real', N'MH Reclassified as Real', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:31:02.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (508, 1, 2020, 1, 110, N'I-LQ', N'Liquidation', N'Liquidation', 1, 0, 1, 1, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:44:19.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (510, 1, 2020, 1, 111, N'I-PF', N'Portfolio', N'Portfolio', 1, 0, 1, 0, 0, 0, N'OKLAHOMA_COUNTY\ARJERWOO', CAST(N'2019-07-11T11:48:12.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (522, 1, 2022, 1, 112, N'916', N'OTC 936 ', N'OTC 936 ', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2021-09-24T16:29:08.000' AS DateTime))
GO
INSERT [dbo].[xrSalesValidity] ([VersionID], [xrCustomerID], [YearID], [ActiveFlag], [xrSalesValidityID], [SalesValidity], [ShortDescription], [FullDescription], [AssessableTransferFlag], [NalFlag], [RealFlag], [PersonalFlag], [CollectFlag], [PermitFlag], [CreateUser], [CreateDate]) VALUES (523, 1, 2022, 1, 112, N'936', N'OTC 936 ', N'OTC 936 ', 0, 0, 1, 0, 0, 0, N'apro', CAST(N'2021-10-28T09:20:12.000' AS DateTime))
GO
SET IDENTITY_INSERT [dbo].[xrSalesValidity] OFF
GO
/****** Object:  Index [PK_XRLANDUNIT]    Script Date: 7/29/2022 12:33:28 PM ******/
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [PK_XRLANDUNIT] PRIMARY KEY NONCLUSTERED 
(
	[VersionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
/****** Object:  Index [PK_XRSALESVALIDITY]    Script Date: 7/29/2022 12:33:28 PM ******/
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [PK_XRSALESVALIDITY] PRIMARY KEY NONCLUSTERED 
(
	[VersionID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_xrCustomerID]  DEFAULT ((1)) FOR [xrCustomerID]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_ActiveFlag]  DEFAULT ((1)) FOR [ActiveFlag]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_xrLandUnitID]  DEFAULT ((0)) FOR [xrLandUnitID]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_LandUnit]  DEFAULT ('N/A') FOR [LandUnit]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_xrUOMID]  DEFAULT ((0)) FOR [xrUOMID]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_RealFlag]  DEFAULT ((1)) FOR [RealFlag]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_PersonalFlag]  DEFAULT ((1)) FOR [PersonalFlag]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_CollectFlag]  DEFAULT ((1)) FOR [CollectFlag]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_PermitFlag]  DEFAULT ((1)) FOR [PermitFlag]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_CreateUser]  DEFAULT (suser_sname()) FOR [CreateUser]
GO
ALTER TABLE [dbo].[xrLandUnit] ADD  CONSTRAINT [DF_xrLandUnit_CreateDate]  DEFAULT (getdate()) FOR [CreateDate]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_xrCustomerID]  DEFAULT ((1)) FOR [xrCustomerID]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_ActiveFlag]  DEFAULT ((1)) FOR [ActiveFlag]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_xrSalesValidityID]  DEFAULT ((0)) FOR [xrSalesValidityID]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_SalesValidity]  DEFAULT ('N/A') FOR [SalesValidity]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_RealFlag]  DEFAULT ((1)) FOR [RealFlag]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_PersonalFlag]  DEFAULT ((1)) FOR [PersonalFlag]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_CollectFlag]  DEFAULT ((1)) FOR [CollectFlag]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_PermitFlag]  DEFAULT ((1)) FOR [PermitFlag]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_CreateUser]  DEFAULT (suser_sname()) FOR [CreateUser]
GO
ALTER TABLE [dbo].[xrSalesValidity] ADD  CONSTRAINT [DF_xrSalesValidity_CreateDate]  DEFAULT (getdate()) FOR [CreateDate]
GO
EXEC sys.sp_addextendedproperty @name=N'MS_Description', @value=N'Classic AssessPro - 
   TableLandUnit' , @level0type=N'SCHEMA',@level0name=N'dbo', @level1type=N'TABLE',@level1name=N'xrLandUnit'
GO
