set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[ConsumablesRawData]
create table [staging].[ConsumablesRawData](
	[ConsumablesRowID]			bigint identity(1,1) primary key,
	[Name]							nvarchar(255)		null,
	[DocumentNumber]				nvarchar(50)		null,
	[Currency]						nvarchar(10)		null,
	[UnitOfMeasure]				nvarchar(20)		null,
	[PostedUnitOfMeasure]		nvarchar(20)		null,
	[ControllingArea]				nvarchar(20)		null,
	[CompanyCode]					nvarchar(20)		null,
	[Department]					nvarchar(100)		null,
	[CostElement]					nvarchar(50)		null,
	[CostElementName]				nvarchar(255)		null,
	[ConsumablesID]				int 					null,
	[CostCentre]					nvarchar(50)		null,
	[CostCentreName]				nvarchar(255)		null,
	[Scenario]						nvarchar(20)		null,
	[MaterialNumber]				nvarchar(50)		null,
	[PurchasingDocumentNumber] nvarchar(50)		null,
	[Year]							int					null,
	[Month]							int					null,
	[DocumentDate]					date					null,
	[PostingDate]					date					null,
	[Amount]							decimal(18, 2)		default 0,
	[TotalQuantity]				decimal(18, 3)		default 0,
	[MartLoadDate]					datetime				default getdate(),
	[MartUpdateDate]				datetime				null,
	[LoadDate]						datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_consumablesrawdata_unique_consumablesrowid
on [staging].[ConsumablesRawData] ([ConsumablesRowID])

create nonclustered index incx_consumablesrawdata_name
on [staging].[ConsumablesRawData] ([Name])

create nonclustered index incx_consumablesrawdata_documentnumber
on [staging].[ConsumablesRawData] ([DocumentNumber])

create nonclustered index incx_consumablesrawdata_currency
on [staging].[ConsumablesRawData] ([Currency])

create nonclustered index incx_consumablesrawdata_unitofmeasure
on [staging].[ConsumablesRawData] ([UnitOfMeasure])

create nonclustered index incx_consumablesrawdata_costelement
on [staging].[ConsumablesRawData] ([CostElement])

create nonclustered index incx_consumablesrawdata_costcentre
on [staging].[ConsumablesRawData] ([CostCentre])

create nonclustered index incx_consumablesrawdata_materialnumber
on [staging].[ConsumablesRawData] ([MaterialNumber])

create nonclustered index incx_consumablesrawdata_scenario
on [staging].[ConsumablesRawData] ([Scenario])