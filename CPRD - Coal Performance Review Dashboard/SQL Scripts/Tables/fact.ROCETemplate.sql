USE [ManualCapture]
GO

/****** Object:  Table [fact].[CPDTemplate]    Script Date: 2026/08/24 07:22:52 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [fact].[ROCETemplate](
	[ROCETemplateID] [int] IDENTITY(1,1) NOT NULL,
	[TemplateCode] [nvarchar](50) NOT NULL,
	[RowNumber] [int] NULL,
	[Header] [nvarchar](255) NULL,
	[KPI] [nvarchar](255) NULL,
	[KPI_Sub] [nvarchar](255) NULL,
	[KPI_Sub2] [nvarchar](255) NULL,
	[KPI_Sub3] [nvarchar](255) NULL,
	[KPI_Sub4] [nvarchar](255) NULL,
	[KPI_Sub5] [nvarchar](255) NULL,
	[Year] [nvarchar](255) NULL,
	[Scenario] [nvarchar](255) NULL,
	[ScenarioSub] [nvarchar](255) NULL,
	[SheetDetail] [nvarchar](255) NULL,
	[Jan] [nvarchar](255) NULL,
	[Feb] [nvarchar](255) NULL,
	[Mar] [nvarchar](255) NULL,
	[Apr] [nvarchar](255) NULL,
	[May] [nvarchar](255) NULL,
	[Jun] [nvarchar](255) NULL,
	[Jul] [nvarchar](255) NULL,
	[Aug] [nvarchar](255) NULL,
	[Sep] [nvarchar](255) NULL,
	[Oct] [nvarchar](255) NULL,
	[Nov] [nvarchar](255) NULL,
	[Dec] [nvarchar](255) NULL,
	[Q1toDate] [nvarchar](255) NULL,
	[Q2toDate] [nvarchar](255) NULL,
	[Q3toDate] [nvarchar](255) NULL,
	[Q4toDate] [nvarchar](255) NULL,
	[JantoJun] [nvarchar](255) NULL,
	[JultoDec] [nvarchar](255) NULL,
	[CurrentMonthYTD] [nvarchar](255) NULL,
	[WholeYearYTD] [nvarchar](255) NULL,
	[Blank] [nvarchar](255) NULL,
	[DecCalc] [nvarchar](255) NULL,
	[NullColumn] [nvarchar](255) NULL,
	[BusUnit] [nvarchar](255) NULL,
	[AccountCategory] [nvarchar](255) NULL,
	[Core] [nvarchar](255) NULL,
	[AccountCategory1] [nvarchar](255) NULL,
	[AccountCategory2] [nvarchar](255) NULL,
	[AccountCategory3] [nvarchar](255) NULL,
	[InterCoPtnr] [nvarchar](255) NULL,
	[Category1] [nvarchar](255) NULL,
	[Category2] [nvarchar](255) NULL,
	[Category3] [nvarchar](255) NULL,
	[Category4] [nvarchar](255) NULL,
	[Category5] [nvarchar](255) NULL,
	[Category6] [nvarchar](255) NULL,
	[Category7] [nvarchar](255) NULL,
	[Category8] [nvarchar](255) NULL,
	[Category9] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[CPDTemplateID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO


