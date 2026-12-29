USE [RDM_Finance]
GO

/****** Object:  Table [fact].[ConsumablesTran]    Script Date: 2026/10/21 00:54:39 ******/
set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [fact].[ConsumablesTran]
create table [fact].[ConsumablesTran](
	[ConsumablesTranID]			bigint identity(1,1) primary key,
	[Name]							nvarchar(50)	null,
	[DocumentNumber]				nvarchar(20)	null,
	[CurrencyID]					bigint			null,
	[UnitOfMeasureID]				bigint			null,
	[PostedUnitOfMeasureID]		bigint			null,
	[ControllingArea]				nvarchar(4)		null,
	[CompanyID]						bigint			null,
	[BusinessUnitID]				bigint			null,
	[DepartmentID]					bigint			null,
	[CostCentreID]					bigint			null,
	[CostElementID]				bigint			null,
	[CC_CE_ID]						bigint			null,
	[ScenarioID]					bigint			null,
	[ConsumableItemID]			bigint			null,
	[MaterialNumber]				nvarchar(20)	null,
	[PurchasingDocumentNumber] nvarchar(10)	null,
	[Year]							int				null,
	[Month]							int				null,
	[DocumentDate]					date				null,
	[PostingDate]					date				null,
	[Amount]							decimal(28, 2)	default 0,
	[TotalQuantity]				decimal(28, 2)	default 0,
	[MartLoadDate]					datetime			default getdate(),
	[MartUpdateDate]				datetime			null,
	[LoadDate]						datetime			default getdate(),
) ON [PRIMARY]
GO



CREATE UNIQUE NONCLUSTERED INDEX [idx_consumablestran_unique_consumablestranid] ON [fact].[ConsumablesTran]
(
	[ConsumablesTranID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumablestran_documentdate] ON [fact].[ConsumablesTran]
(
	[DocumentDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO

CREATE NONCLUSTERED INDEX [incx_consumablestran_documentnumber] ON [fact].[ConsumablesTran]
(
	[DocumentNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumablestran_postingdate] ON [fact].[ConsumablesTran]
(
	[PostingDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO

CREATE NONCLUSTERED INDEX [incx_consumablestran_purchasingdocumentnumber] ON [fact].[ConsumablesTran]
(
	[PurchasingDocumentNumber] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_businessunitid] ON [fact].[ConsumablesTran]
(
	[BusinessUnitID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_cc_ce_id] ON [fact].[ConsumablesTran]
(
	[CC_CE_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_companyid] ON [fact].[ConsumablesTran]
(
	[CompanyID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_consumableitemid] ON [fact].[ConsumablesTran]
(
	[ConsumableItemID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

SET ANSI_PADDING ON
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_controllingarea] ON [fact].[ConsumablesTran]
(
	[ControllingArea] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_costcentreid] ON [fact].[ConsumablesTran]
(
	[CostCentreID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO

CREATE NONCLUSTERED INDEX [incx_consumptiontran_costelementid] ON [fact].[ConsumablesTran]
(
	[CostElementID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO


