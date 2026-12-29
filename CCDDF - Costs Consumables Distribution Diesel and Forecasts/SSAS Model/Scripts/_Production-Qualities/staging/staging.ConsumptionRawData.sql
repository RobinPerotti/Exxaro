set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ConsumptionRawData](
	[ConsRawDataID]				bigint identity(1,1) primary key,
	[Name]							nvarchar(255)		NULL,
	[DocumentNumber]				nvarchar(50)		NULL,
	[Amount]							decimal(18, 2)		default 0,
	[Total_Quantity]				decimal(18, 2)		default 0,
	[Currency_Key]					nvarchar(10)		NULL,
	[Unit_of_Measure]				nvarchar(20)		NULL,
	[Posted_Unit_of_Measure]	nvarchar(20)		NULL,
	[ControllingArea]				nvarchar(20)		NULL,
	[CompanyCode]					nvarchar(20)		NULL,
	[Department]					nvarchar(100)		NULL,
	[CostElement]					nvarchar(20)		NULL,
	[CostElementName]				nvarchar(50)		NULL,
	[ConsumablesID]				int					NULL,
	[CostCentre]					nvarchar(20)		NULL,
	[CostCentreName]				nvarchar(50)		NULL,
	[MaterialNumber]				nvarchar(50)		NULL,
	[PurchasingDocNumber]		nvarchar(50)		NULL,
	[DocDate]						date					NULL,
	[DatePosted]					date					NULL,
	[Year]							int					NULL,
	[Month]							int					NULL,
	[MartLoadDate]					datetime				NULL,
	[MartUpdateDate]				datetime				NULL,
	[LoadDate]						datetime				default getdate()
) on [PRIMARY]
go
