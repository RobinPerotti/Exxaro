set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[Diesel](
	[DieselID]					bigint identity(1,1) primary key,
	[BU]						nvarchar(10)		null,
	[BusinessUnit]				nvarchar(100)		NULL,
	[CompanyCode]				nvarchar(10)		null,
	[CC_CE_ID]					nvarchar(120)		null,
	[Date]						date				not null,
	[Year]						int					null,
	[YearTxt]					nvarchar(4)			null,
	[Month]						int					null,
	[MonthTxt]					nvarchar(2)			null,
	[TransactionStartDatetime]	datetime			null,
	[TransactionEndDatetime]	datetime			null,
	[TransactionId]				bigint				NULL,
	[Asset Fleet Owner]			nvarchar(100)		null,
	[FleetOwnerType]			nvarchar(50)		null,
	[AssetType]					nvarchar(100)		null,
	[AssetDescription]			nvarchar(255)		null,
	[AssetTag]					nvarchar(50)		null,
	[Location]					nvarchar(100)		null,
	[AssetFunction]				nvarchar(100)		null,
	[RegistrationNumber]		nvarchar(50)		null,
	[Cost Code]					nvarchar(50)		null,
	[Manufacturer]				nvarchar(100)		null,
	[Controller]				nvarchar(100)		null,
	[Model]						nvarchar(100)		null,
	[Unit of Measure]			nvarchar(50)		null,
	[Operator]					nvarchar(100)		null,
	[PersonnelType]				nvarchar(50)		null,
	[User Tag]					nvarchar(50)		null,
	[DieselPrice(R)]			decimal(18, 2)		default 0,
	[StartOdometer]				decimal(18, 2)		default 0,
	[EndOdometer]				decimal(18, 2)		default 0,
	[KilometersTravelled]		decimal(18, 2)		default 0,
	[HoursOperated]				decimal(18, 2)		default 0,
	[ReceiptVolume]				decimal(18, 2)		default 0,
	[DispenseVolume]			decimal(18, 2)		default 0,
	[FillingVolume]				decimal(18, 2)		default 0,
	[DieselBurnRatePerKm(l/km)] decimal(18, 3)		default 0,
	[FuelEfficiency(km/l)]		decimal(18, 3)		default 0,
	[Diesel Burn Rate (L/hr)]	decimal(18, 3)		default 0,
	[Fuel Efficiency (hr/L)]	decimal(18, 3)		default 0,
	[Total(R)]					decimal(18, 2)		default 0,
	[Litres]					decimal(18, 2)		default 0,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_diesel_unique_dieselid 
on [fact].[Diesel] ([DieselID])

create index idx_diesel_transactionid
on [fact].[Diesel] ([TransactionId])

