
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[SalesTranACT]
create table [fact].[SalesTranACT](
	[SalesTranACTID]									bigint	identity(1,1) primary key,
	[TranDate]											datetime				not null,
	[SourceTransactionDate]							datetime				not null,
	[DestinationTransactionDate]					datetime				not null,
	[CompanyID]											bigint				not null,	
	[BusinessUnitID]									bigint				not null,
	[ScenarioID]										bigint				null,
	[Trader]												nvarchar(100)		null,
	[Market]												nvarchar(50)		null,
	[MarketAlias]										nvarchar(50)		null,
	[MarketSegmentation]								nvarchar(100)		null,
	[MarketSegmentCustomerAlias]					nvarchar(50)		null,
	[MarketSegmentationByTrader]					nvarchar(255)		null,
	[MarketSegmentationByCustomerOrProduct]	nvarchar(255)		null,
	[Customer]											nvarchar(255)		null,
	[CargoMovementType]								nvarchar(50)		null,
	[CargoMovementName]								nvarchar(255)		null,
	[ProductName]										nvarchar(100)		null,
	[NominalProductName]								nvarchar(100)		null,
	[IsDomestic]										bit					null,
	[Siding]												int					null,
	[Port]												nvarchar(50)		null,
	[Incoterms]											nvarchar(10)		null,
	[DestinationStockpile] 							nvarchar(150)		null,
	[SourceTransactionQuantity]					decimal(18, 2)		default 0,
	[SourceTransactionDryTons]						decimal(18, 2)		default 0,
	[DestinationTransactionQuantity]				decimal(18, 2)		default 0,
	[DestinationTransactionDryTons]				decimal(18, 2)		default 0,
	[SourceLoadDateTime]								datetime    		null,
	[LoadDate]											datetime    		default getdate()
) on [PRIMARY]
go

create unique index idx_salestranact_unique_salestranactid
on [fact].[SalesTranACT] ([SalesTranACTID])

create nonclustered index incx_salestranact_trandate
on [fact].[SalesTranACT] ([TranDate])

create nonclustered index incx_salestranact_sourcetransactiondate
on [fact].[SalesTranACT] ([SourceTransactionDate])

create nonclustered index incx_salestranact_businessunitid
on [fact].[SalesTranACT] ([BusinessUnitID])

create nonclustered index incx_salestranact_companyid
on [fact].[SalesTranACT] ([CompanyID])

create nonclustered index incx_salestranact_market
on [fact].[SalesTranACT] ([Market])

create nonclustered index incx_salestranact_customer
on [fact].[SalesTranACT] ([Customer])

create nonclustered index incx_salestranact_productname
on [fact].[SalesTranACT] ([ProductName])

create nonclustered index incx_salestranact_nominalproductname
on [fact].[SalesTranACT] ([NominalProductName])

create nonclustered index incx_salestranact_market_segment_customer_alias
on [fact].[SalesTranACT] ([MarketSegmentCustomerAlias])

create nonclustered index incx_salestranact_marketsegmentationbytrader
on [fact].[SalesTranACT] ([MarketSegmentationByTrader])

create nonclustered index incx_salestranact_marketsegmentationbycustomerorproduct
on [fact].[SalesTranACT] ([MarketSegmentationByCustomerOrProduct])

--select [SourceTransactionDate] [TranDate]								,
--	[SourceTransactionDate]					,
--	[DestinationTransactionDate]			,
--	[BusinessUnitID]							,
--	[CompanyID]									,
--	[ScenarioID]								,
--	[Trader]										,
--	[Market]										,
--	[Marketalias]								,
--	[MarketSegmentation]						,
--	[Marketsegmentcustomeralias]		,
--	[Customer]									,
--	[CargoMovementType]						,
--	[CargoMovementName]						,
--	[ProductName]								,
--	[NominalProductName]						,
--	[IsDomestic]								,
--	[Siding]										,
--	[Port]										,
--	[Incoterms]									,
--	[DestinationStockpile] 					,
--	[SourceTransactionQuantity]			,
--	[SourceTransactionDryTons]				,
--	[DestinationTransactionQuantity]		,
--	[DestinationTransactionDryTons]		,
--	[SourceLoadDateTime]						,
--	[LoadDate]									,
--[Marketsegmentationbytrader],
--[Marketsegmentationbycustomerorproduct]
--into #FF
--from [fact].[SalesTranACT]


--insert into [fact].[SalesTranACT] (
--						[TranDate]								,
--	[SourceTransactionDate]					,
--	[DestinationTransactionDate]			,
--	[BusinessUnitID]							,
--	[CompanyID]									,
--	[ScenarioID]								,
--	[Trader]										,
--	[Market]										,
--	[Marketalias]								,
--	[MarketSegmentation]						,
--	[Marketsegmentcustomeralias]		,
--	[Customer]									,
--	[CargoMovementType]						,
--	[CargoMovementName]						,
--	[ProductName]								,
--	[NominalProductName]						,
--	[IsDomestic]								,
--	[Siding]										,
--	[Port]										,
--	[Incoterms]									,
--	[DestinationStockpile] 					,
--	[SourceTransactionQuantity]			,
--	[SourceTransactionDryTons]				,
--	[DestinationTransactionQuantity]		,
--	[DestinationTransactionDryTons]		,
--	[SourceLoadDateTime]						,
--	[LoadDate]									,
--[Marketsegmentationbytrader],
--[Marketsegmentationbycustomerorproduct])
--select		[TranDate]								,
--	[SourceTransactionDate]					,
--	[DestinationTransactionDate]			,
--	[BusinessUnitID]							,
--	[CompanyID]									,
--	[ScenarioID]								,
--	[Trader]										,
--	[Market]										,
--	[Marketalias]								,
--	[MarketSegmentation]						,
--	[Marketsegmentcustomeralias]		,
--	[Customer]									,
--	[CargoMovementType]						,
--	[CargoMovementName]						,
--	[ProductName]								,
--	[NominalProductName]						,
--	[IsDomestic]								,
--	[Siding]										,
--	[Port]										,
--	[Incoterms]									,
--	[DestinationStockpile] 					,
--	[SourceTransactionQuantity]			,
--	[SourceTransactionDryTons]				,
--	[DestinationTransactionQuantity]		,
--	[DestinationTransactionDryTons]		,
--	[SourceLoadDateTime]						,
--	[LoadDate]									,
--[Marketsegmentationbytrader],
--[Marketsegmentationbycustomerorproduct]
--from #FF

