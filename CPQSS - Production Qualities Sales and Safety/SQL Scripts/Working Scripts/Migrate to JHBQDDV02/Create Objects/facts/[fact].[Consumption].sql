
set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[Consumption](
	[ConsumptionID]					bigint IDENTITY(1,1) primary key,
	[BU]							nvarchar(4)			not null,
	[CompanyCode]					nvarchar(20) 		null,
	[CC_CE_ID]						nvarchar(120)		not null,
	[Name]							nvarchar(255)		null,
	[Document Number]				nvarchar(50)		null,
	[Amount]						decimal(18, 2)		default 0,
	[Total_Quantity]				decimal(18, 3)		default 0,
	[Currency_Key]					nvarchar(10) 		null,
	[Unit_of_Measure]				nvarchar(20) 		null,
	[Posted_Unit_of_Measure]		nvarchar(20) 		null,
	[Controlling Area]				nvarchar(20) 		null,
	[Department]					nvarchar(100)		null,
	[CostElement]					nvarchar(50) 		null,
	[CostElementName]				nvarchar(255)		null,
	[ConsumablesID]					int					null,
	[CostCentre]					nvarchar(50) 		null,
	[CostCentreName]				nvarchar(255)		null,
	[Material Number]				nvarchar(50) 		null,
	[Purchasing Document Number]	nvarchar(50) 		null,
	[Document Date]					date				null,
	[Posting Date]					date				null,
	[Year]							int					null,
	[YearTxt]						nvarchar(4)			null,
	[Month]							int					null,
	[MonthTxt]						nvarchar(2)			null,
	[MonthRef]						int					null,
	[MartLoadDate]					datetime			null,
	[MartUpdateDate]				datetime			null,
	[LoadDate]						datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_consumption_unique_consumptionid 
on [fact].[Consumption] ([ConsumptionID])



