
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[Exxaro_Sales_Actuals](
	[SourceTransactionDate]					date					null,
	[DestinationTransactionDate]			date					null,
	[CargoMovementName]						nvarchar(255)		null,
	[ProductName]								nvarchar(100)		null,
	[IsDomestic]								bit					null,
	[CargoMovementType]						nvarchar(50)		null,
	[Customer]									nvarchar(255)		null,
	[NominalProductName]						nvarchar(100)		null,
	[DestinationStockpile] 					nvarchar(150)		null,
	[SourceTransactionQuantity]			decimal(18, 2)		null,
	[SourceTransactionDryTons]				decimal(18, 2)		null,
	[DestinationTransactionQuantity]		decimal(18, 2)		null,
	[DestinationTransactionDryTons]		decimal(18, 2)		null,
	[Scenario]									nvarchar(50)		null,
	[MarketSegmentation]						nvarchar(100)		null,
	[Trader]										nvarchar(100)		null,
	[Market]										nvarchar(50)		null,
	[Market_alias]								nvarchar(50)		null,
	[Siding]										int					null,
	[Port]										nvarchar(50)		null,
	[Market_segment_customer_alias]		nvarchar(50)		null,
	[Incoterms]									nvarchar(10)		null,
	[BU]											nvarchar(100)		null,
	[LoadDateTime]								datetime    		default getdate()
) on [PRIMARY]
go


