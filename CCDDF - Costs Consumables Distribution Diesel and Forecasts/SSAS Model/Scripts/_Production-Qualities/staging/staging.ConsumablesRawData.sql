set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ConsumablesRawData](
	[ConsumablesRowID]			bigint identity(1,1) primary key,
	[Name]							nvarchar(255)		NULL,
	[DocumentNumber]				nvarchar(50)		NULL,
	[Currency]						nvarchar(10)		NULL,
	[UnitOfMeasure]				nvarchar(20)		NULL,
	[PostedUnitOfMeasure]		nvarchar(20)		NULL,
	[ControllingArea]				nvarchar(20)		NULL,
	[CompanyCode]					nvarchar(20)		NULL,
	[Department]					nvarchar(100)		NULL,
	[CostElement]					nvarchar(50)		NULL,
	[CostElementName]				nvarchar(255)		NULL,
	[ConsumablesID]				int 					NULL,
	[CostCentre]					nvarchar(50)		NULL,
	[CostCentreName]				nvarchar(255)		NULL,
	[MaterialNumber]				nvarchar(50)		NULL,
	[PurchasingDocumentNumber] nvarchar(50)		NULL,
	[Year]							int					NULL,
	[Month]							int					NULL,
	[DocumentDate]					date					NULL,
	[PostingDate]					date					NULL,
	[Amount]							decimal(18, 2)		default 0,
	[TotalQuantity]				decimal(18, 3)		default 0,
	[MartLoadDate]					datetime				default getdate(),
	[MartUpdateDate]				datetime				NULL,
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