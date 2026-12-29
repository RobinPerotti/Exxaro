
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[Exxaro_Sales_Actuals]
create table [staging].[Exxaro_Sales_Actuals](
	[ExxaroSalesActID]										bigint identity(1,1) primary key,
	[SourceTransactionDate]									date					null,
	[DestinationTransactionDate]							date					null,
	[CargoMovementName]										nvarchar(255)		null,
	[ProductName]												nvarchar(100)		null,
	[IsDomestic]												bit					null,
	[CargoMovementType]										nvarchar(50)		null,
	[Customer]													nvarchar(255)		null,
	[NominalProductName]										nvarchar(100)		null,
	[DestinationStockpile] 									nvarchar(150)		null,
	[SourceTransactionQuantity]							decimal(18, 2)		null,
	[SourceTransactionDryTons]								decimal(18, 2)		null,
	[DestinationTransactionQuantity]						decimal(18, 2)		null,
	[DestinationTransactionDryTons]						decimal(18, 2)		null,
	[Scenario]													nvarchar(50)		null,
	[MarketSegmentation]										nvarchar(100)		null,
	[Trader]														nvarchar(100)		null,
	[Market]														nvarchar(50)		null,
	[Market_alias]												nvarchar(50)		null,
	[Siding]														int					null,
	[Port]														nvarchar(50)		null,
	[Market_segment_customer_alias]						nvarchar(50)		null,
	[Market_segmentation_by_trader]						nvarchar(255)		null,
	[Market_segmentation_by_customer_or_product]		nvarchar(255)		null,
	[Incoterms]													nvarchar(10)		null,
	[BU]															nvarchar(100)		null,
	[LoadDateTime]												datetime    		default getdate()
) on [PRIMARY]
go

create unique index idx_exxaro_sales_actuals_unique_exxarosalesactid
on [staging].[Exxaro_Sales_Actuals] ([ExxaroSalesActID])

create nonclustered index ncidx_exxaro_sales_actuals_sourcetransactiondate
on [staging].[Exxaro_Sales_Actuals] ([SourceTransactionDate])

create nonclustered index ncidx_exxaro_sales_actuals_destinationtransactiondate
on [staging].[Exxaro_Sales_Actuals] ([DestinationTransactionDate])

create nonclustered index ncidx_exxaro_sales_actuals_cargomovementname
on [staging].[Exxaro_Sales_Actuals] ([CargoMovementName])

create nonclustered index ncidx_exxaro_sales_actuals_productname
on [staging].[Exxaro_Sales_Actuals] ([ProductName])															

create nonclustered index ncidx_exxaro_sales_actuals_cargomovementtype
on [staging].[Exxaro_Sales_Actuals] ([CargoMovementType])						

create nonclustered index ncidx_exxaro_sales_actuals_customer
on [staging].[Exxaro_Sales_Actuals] ([Customer])									

create nonclustered index ncidx_exxaro_sales_actuals_nominalproductname
on [staging].[Exxaro_Sales_Actuals] ([NominalProductName])					

create nonclustered index ncidx_exxaro_sales_actuals_destinationstockpile
on [staging].[Exxaro_Sales_Actuals] ([DestinationStockpile]) 					

create nonclustered index ncidx_exxaro_sales_actuals_scenario
on [staging].[Exxaro_Sales_Actuals] ([Scenario])									

create nonclustered index ncidx_exxaro_sales_actuals_marketsegmentation
on [staging].[Exxaro_Sales_Actuals] ([MarketSegmentation])	

create nonclustered index ncidx_exxaro_sales_actuals_trader
on [staging].[Exxaro_Sales_Actuals] ([Trader])	

create nonclustered index ncidx_exxaro_sales_actuals_market
on [staging].[Exxaro_Sales_Actuals] ([Market])	

create nonclustered index ncidx_exxaro_sales_actuals_market_alias
on [staging].[Exxaro_Sales_Actuals] ([Market_alias])	

create nonclustered index ncidx_exxaro_sales_actuals_siding
on [staging].[Exxaro_Sales_Actuals] ([Siding])

create nonclustered index ncidx_exxaro_sales_actuals_port
on [staging].[Exxaro_Sales_Actuals] ([Port])			

create nonclustered index ncidx_exxaro_sales_actuals_market_segment_customer_alias
on [staging].[Exxaro_Sales_Actuals] ([Market_segment_customer_alias])	

create nonclustered index ncidx_exxaro_sales_actuals_incoterms
on [staging].[Exxaro_Sales_Actuals] ([Incoterms])		

create nonclustered index ncidx_exxaro_sales_actuals_bu
on [staging].[Exxaro_Sales_Actuals] ([BU])	

create nonclustered index ncidx_exxaro_sales_actuals_market_segmentation_by_trader
on [staging].[Exxaro_Sales_Actuals] ([Market_segmentation_by_trader])

create nonclustered index ncidx_exxaro_sales_actuals_market_segmentation_by_customer_or_product
on [staging].[Exxaro_Sales_Actuals] ([Market_segmentation_by_customer_or_product])

--SELECT [SourceTransactionDate]
--      ,[DestinationTransactionDate]
--      ,[CargoMovementName]
--      ,[ProductName]
--      ,[IsDomestic]
--      ,[CargoMovementType]
--      ,[Customer]
--      ,[NominalProductName]
--      ,[DestinationStockpile]
--      ,[SourceTransactionQuantity]
--      ,[SourceTransactionDryTons]
--      ,[DestinationTransactionQuantity]
--      ,[DestinationTransactionDryTons]
--      ,[Scenario]
--      ,[MarketSegmentation]
--      ,[Trader]
--      ,[Market]
--      ,[Market_alias]
--      ,[Siding]
--      ,[Port]
--      ,[Market_segment_customer_alias]
--      ,[Market_segmentation_by_trader]
--      ,[Market_segmentation_by_customer_or_product]
--      ,[Incoterms]
--      ,[BU]
--      ,[LoadDateTime]
--into #SA
--  FROM [staging].[Exxaro_Sales_Actuals]


--  INSERT INTO [staging].[Exxaro_Sales_Actuals]
--           ([SourceTransactionDate]
--           ,[DestinationTransactionDate]
--           ,[CargoMovementName]
--           ,[ProductName]
--           ,[IsDomestic]
--           ,[CargoMovementType]
--           ,[Customer]
--           ,[NominalProductName]
--           ,[DestinationStockpile]
--           ,[SourceTransactionQuantity]
--           ,[SourceTransactionDryTons]
--           ,[DestinationTransactionQuantity]
--           ,[DestinationTransactionDryTons]
--           ,[Scenario]
--           ,[MarketSegmentation]
--           ,[Trader]
--           ,[Market]
--           ,[Market_alias]
--           ,[Siding]
--           ,[Port]
--           ,[Market_segment_customer_alias]
--           ,[Market_segmentation_by_trader]
--           ,[Market_segmentation_by_customer_or_product]
--           ,[Incoterms]
--           ,[BU]
--           ,[LoadDateTime])
--SELECT [SourceTransactionDate]
--      ,[DestinationTransactionDate]
--      ,[CargoMovementName]
--      ,[ProductName]
--      ,[IsDomestic]
--      ,[CargoMovementType]
--      ,[Customer]
--      ,[NominalProductName]
--      ,[DestinationStockpile]
--      ,[SourceTransactionQuantity]
--      ,[SourceTransactionDryTons]
--      ,[DestinationTransactionQuantity]
--      ,[DestinationTransactionDryTons]
--      ,[Scenario]
--      ,[MarketSegmentation]
--      ,[Trader]
--      ,[Market]
--      ,[Market_alias]
--      ,[Siding]
--      ,[Port]
--      ,[Market_segment_customer_alias]
--      ,[Market_segmentation_by_trader]
--      ,[Market_segmentation_by_customer_or_product]
--      ,[Incoterms]
--      ,[BU]
--      ,[LoadDateTime]
--from #SA


