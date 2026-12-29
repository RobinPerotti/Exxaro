USE [RDM_Finance]
GO

/****** Object:  Table [staging].[CostCentre_Hierarchy]    Script Date: 2026/10/27 23:53:33 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[CostCentre_Hierarchy](
	[Client] [nvarchar](10) NOT NULL,
	[ControllingArea] [nvarchar](10) NOT NULL,
	[RootSetname] [nvarchar](10) NOT NULL,
	[LevelNode] [nvarchar](256) NOT NULL,
	[CC_L1] [nvarchar](20) NULL,
	[CC_L1_Name] [nvarchar](255) NULL,
	[CC_L2] [nvarchar](20) NULL,
	[CC_L2_Name] [nvarchar](255) NULL,
	[CC_L3] [nvarchar](20) NULL,
	[CC_L3_Name] [nvarchar](255) NULL,
	[CC_L4] [nvarchar](20) NULL,
	[CC_L4_Name] [nvarchar](255) NULL,
	[CC_L5] [nvarchar](20) NULL,
	[CC_L5_Name] [nvarchar](255) NULL,
	[CC_L6] [nvarchar](20) NULL,
	[CC_L6_Name] [nvarchar](255) NULL,
	[CC_L7] [nvarchar](20) NULL,
	[CC_L7_Name] [nvarchar](255) NULL,
	[CC_L8] [nvarchar](20) NULL,
	[CC_L8_Name] [nvarchar](255) NULL,
	[CC_L9] [nvarchar](20) NULL,
	[CC_L9_Name] [nvarchar](255) NULL,
	[CC_L10] [nvarchar](20) NULL,
	[CC_L10_Name] [nvarchar](255) NULL,
	[CC_L11] [nvarchar](20) NULL,
	[CC_L11_Name] [nvarchar](255) NULL,
	[LeafNode] [nvarchar](256) NULL,
	[LoadDateTime] [datetime] NOT NULL,
 CONSTRAINT [PK_CCFlat] PRIMARY KEY CLUSTERED 
(
	[Client] ASC,
	[ControllingArea] ASC,
	[RootSetname] ASC,
	[LevelNode] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [staging].[CostCentre_Hierarchy] ADD  DEFAULT (getdate()) FOR [LoadDateTime]
GO


