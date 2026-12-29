USE [RDM_Finance]
GO

/****** Object:  Table [staging].[DistributionRawData]    Script Date: 2026/11/18 13:01:09 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [staging].[DistributionRawData](
	[DistributionRowID]	bigint identity(1,1) primary key,
	[Name]					nvarchar(255)		null,
	[DocumentNumber]		nvarchar(50)		null,
	[ObjectNumber]			nvarchar(50)		null,
	[CurrencyCode]			nvarchar(10)		null,
	[ControllingArea]		nvarchar(20)		null,
	[CompanyCode]			nvarchar(20)		null,
	[Department]			nvarchar(100)		null,
	[CostElementCode]		nvarchar(50)		null,
	[CostCentreCode]		nvarchar(50)		null,
	[CC_CE_Code]			nvarchar(100)		null,
	[Scenario]				nvarchar(20)		null,
	[FinancialYear]		int					null,
	[FinancialPeriod]		int					null,
	[DocumentDate]			date					null,
	[PostingDate]			date					null,
	[AmountZAR]				decimal(28, 2)		default 0,
	[AmountObjCur]			decimal(28, 2)		default 0,
	[AmountTrxCur]			decimal(28, 2)		default 0,
	[MartLoadDate]			datetime				null,
	[MartUpdateDate]		datetime				null,
	[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go



