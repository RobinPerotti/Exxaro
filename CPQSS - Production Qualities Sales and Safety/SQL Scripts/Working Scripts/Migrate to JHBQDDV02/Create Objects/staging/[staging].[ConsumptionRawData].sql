set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ConsumptionRawData](
	[ConsRawDataID]				bigint identity(1,1)	not null,
	[Name]						nvarchar(255)			null,
	[DocumentNumber]			nvarchar(50)			null,
	[Amount]					decimal(18, 2)			default 0,
	[Total_Quantity]			decimal(18, 2)			default 0,
	[Currency_Key]				nvarchar(10)			null,
	[Unit_of_Measure]			nvarchar(20)			null,
	[Posted_Unit_of_Measure]	nvarchar(20)			null,
	[ControllingArea]			nvarchar(20)			null,
	[CompanyCode]				nvarchar(20)			null,
	[Department]				nvarchar(100)			null,
	[CostElement]				nvarchar(20)			null,
	[CostElementName]			nvarchar(50)			null,
	[ConsumablesID]				int						null,
	[CostCentre]				nvarchar(20)			null,
	[CostCentreName]			nvarchar(50)			null,
	[MaterialNumber]			nvarchar(50)			null,
	[PurchasingDocNumber]		nvarchar(50)			null,
	[DocDate]					date					null,
	[DatePosted]				date					null,
	[Year]						int						null,
	[Month]						int						null,
	[MartLoadDate]				datetime				null,
	[MartUpdateDate]			datetime				null,
	[LoadDate]					datetime				default getdate()
) on [PRIMARY]
GO


