USE [RDM_Finance]
GO

/****** Object:  Table [staging].[CostElement_Levels]    Script Date: 2026/10/27 23:52:20 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[CostElement_Levels](
	[CELevelsID] [bigint] IDENTITY(1,1) NOT NULL,
	[MANDT] [nvarchar](256) NULL,
	[CompanyCode] [nvarchar](100) NULL,
	[Parent] [nvarchar](256) NULL,
	[GroupNode] [nvarchar](256) NULL,
	[CostElement] [nvarchar](256) NULL,
	[Level] [nvarchar](256) NULL,
	[ControllingArea] [nvarchar](256) NULL,
	[LoadDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[CELevelsID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [staging].[CostElement_Levels] ADD  DEFAULT (getdate()) FOR [LoadDate]
GO


