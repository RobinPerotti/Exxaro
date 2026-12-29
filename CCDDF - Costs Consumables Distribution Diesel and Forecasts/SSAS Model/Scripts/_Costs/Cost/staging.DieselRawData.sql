set ansi_nulls on
go

set quoted_identifier on
go

create table	[staging].[DieselRawData](
	[DieselRawDataID]					bigint identity(1,1) primary key,
	[SourceTransactionID]			bigint				null,
	[TransactionType]					nvarchar(50)		null,
	[Date]								date					not null,
	[TransactionStartDatetime]		datetime				null,
	[TransactionEndDatetime]		datetime				null,
	[BusinessUnit]						nvarchar(100)		null,
	[BowserCode]						nvarchar(100)		null,
	[BowserRegistrationNumber]		nvarchar(100)		null,
	[AssetFleetOwner]					nvarchar(100)		null,
	[FleetOwnerType]					nvarchar(50)		null,
	[AssetType]							nvarchar(100)		null,
	[AssetDecription]					nvarchar(255)		null,
	[AssetTag]							nvarchar(50)		null,
	[Location]							nvarchar(100)		null,
	[AssetFunction]					nvarchar(100)		null,
	[RegistrationNumber]				nvarchar(50)		null,
	[Manufacturer]						nvarchar(100)		null,
	[Controller]						nvarchar(100)		null,
	[Model]								nvarchar(100)		null,
	[CostCentre]						nvarchar(50)		null,
	[CostElement]						nvarchar(50)		null,
	[Operator]							nvarchar(100)		null,
	[PersonnelType]					nvarchar(50)		null,
	[UserTag]							nvarchar(50)		null,
	[UnitOfMeasure]					nvarchar(50)		null,
	[Scenario]							nvarchar(50)		null,
	[StartOdometer]					decimal(18, 2)		default 0,
	[EndOdometer]						decimal(18, 2)		default 0,
	[KilometersTravelled]			decimal(18, 2)		default 0,
	[HoursOperated]					decimal(18, 2)		default 0,
	[ReceiptVolume]					decimal(18, 2)		default 0,
	[DispenseVolume]					decimal(18, 2)		default 0,
	[FillingVolume]					decimal(18, 2)		default 0,
	[Litres]								decimal(18, 2)		default 0,
	[DieselBurnRatePerKm(l/km)]	decimal(18, 3)		default 0,
	[FuelEfficiency(km/l)]			decimal(18, 3)		default 0,
	[DieselBurnRate(L/hr)]			decimal(18, 3)		default 0,
	[FuelEfficiency(hr/L)]			decimal(18, 3)		default 0,
	[DieselPrice(R)]					decimal(18, 2)		default 0,
	[Total(R)]							decimal(18, 2)		default 0,
	[LastUpdatedDate]					datetime				default getdate(),
	[GroupStart]						datetime2(0)		null,
	[GroupEnd]							datetime2(0)		null,
	[TransactionCount] 				int					null,
	[LoadDate]							datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_dieselrawdata_unique_dieselrawdataid
on [staging].[DieselRawData] ([DieselRawDataID])

create nonclustered index incx_dieselrawdata_date
on [staging].[DieselRawData] ([Date])

create nonclustered index incx_dieselrawdata_businessunit
on [staging].[DieselRawData] ([BusinessUnit])

create nonclustered index incx_dieselrawdata_costcentre
on [staging].[DieselRawData] ([CostCentre])

create nonclustered index incx_dieselrawdata_costelement
on [staging].[DieselRawData] ([CostElement])

create nonclustered index incx_dieselrawdata_unitofmeasure
on [staging].[DieselRawData] ([UnitOfMeasure])

create nonclustered index incx_dieselrawdata_scenario
on [staging].[DieselRawData] ([Scenario])
