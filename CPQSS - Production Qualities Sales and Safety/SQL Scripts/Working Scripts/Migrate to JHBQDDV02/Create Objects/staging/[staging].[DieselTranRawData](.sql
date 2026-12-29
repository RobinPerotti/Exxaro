
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[DieselTranRawData](
	[DieselTranRawDataID]		bigint identity(1,1) not null,
	[Date]						date			not null,
	[TransactionStartDatetime]	datetime		null,
	[TransactionEndDatetime]	datetime		null,
	[BusinessUnit]				nvarchar(100)	null,
	[TransactionId]				bigint			null,
	[Asset Fleet Owner]			nvarchar(100)	null,
	[FleetOwnerType]			nvarchar(50)	null,
	[Asset Type]				nvarchar(100)	null,
	[AssetDecription]			nvarchar(255)	null,
	[Asset Tag]					nvarchar(50)	null,
	[Location]					nvarchar(100)	null,
	[AssetFunction]				nvarchar(100)	null,
	[RegistrationNumber]		nvarchar(50)	null,
	[CostCode]					nvarchar(50)	null,
	[Manufacturer]				nvarchar(100)	null,
	[Controller]				nvarchar(100)	null,
	[Model]						nvarchar(100)	null,
	[UnitofMeasure]				nvarchar(50)	null,
	[Operator]					nvarchar(100)	null,
	[PersonnelType]				nvarchar(50)	null,
	[User Tag]					nvarchar(50)	null,
	[DieselPrice(R)]			decimal(18, 2)	default 0,
	[StartOdometer]				decimal(18, 2)	default 0,
	[EndOdometer]				decimal(18, 2)	default 0,
	[KilometersTravelled]		decimal(18, 2)	default 0,
	[HoursOperated]				decimal(18, 2)	default 0,
	[ReceiptVolume]				decimal(18, 2)	default 0,
	[DispenseVolume]			decimal(18, 2)	default 0,
	[FillingVolume]				decimal(18, 2)	default 0,
	[DieselBurnRatePerKm(l/km)] decimal(18, 3)	default 0,
	[FuelEfficiency(km/l)]		decimal(18, 3)	default 0,
	[Diesel Burn Rate (L/hr)]	decimal(18, 3)	default 0,
	[Fuel Efficiency (hr/L)]	decimal(18, 3)	default 0,
	[Total(R)]					decimal(18, 2)	default 0,
	[Litres]					decimal(18, 2)	default 0,
	[LoadDate]					datetime		default getdate()
) on [PRIMARY]
go


