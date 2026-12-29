set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[Diesel](
			[DieselID]				bigint identity(1,1) primary key,
			[Date] [date] NOT NULL,
			[TransactionStartDatetime] [datetime] NULL,
			[TransactionEndDatetime] [datetime] NULL,
			[BusinessUnit] [nvarchar](100) NULL,
			[TransactionId] [bigint] NULL,
			[Asset Fleet Owner] [nvarchar](100) NULL,
			[FleetOwnerType] [nvarchar](50) NULL,
			[AssetType] [nvarchar](100) NULL,
			[AssetDescription] [nvarchar](255) NULL,
			[AssetTag] [nvarchar](50) NULL,
			[Location] [nvarchar](100) NULL,
			[AssetFunction] [nvarchar](100) NULL,
			[RegistrationNumber] [nvarchar](50) NULL,
			[Cost Code] [nvarchar](50) NULL,
			[Manufacturer] [nvarchar](100) NULL,
			[Controller] [nvarchar](100) NULL,
			[Model] [nvarchar](100) NULL,
			[Unit of Measure] [nvarchar](50) NULL,
			[Operator] [nvarchar](100) NULL,
			[PersonnelType] [nvarchar](50) NULL,
			[User Tag] [nvarchar](50) NULL,
			[DieselPrice(R)] [decimal](18, 2) NULL,
			[StartOdometer] [decimal](18, 2) NULL,
			[EndOdometer] [decimal](18, 2) NULL,
			[KilometersTravelled] [decimal](18, 2) NULL,
			[HoursOperated] [decimal](18, 2) NULL,
			[ReceiptVolume] [decimal](18, 2) NULL,
			[DispenseVolume] [decimal](18, 2) NULL,
			[FillingVolume] [decimal](18, 2) NULL,
			[DieselBurnRatePerKm(l/km)] [decimal](18, 3) NULL,
			[FuelEfficiency(km/l)] [decimal](18, 3) NULL,
			[Diesel Burn Rate (L/hr)] [decimal](18, 3) NULL,
			[Fuel Efficiency (hr/L)] [decimal](18, 3) NULL,
			[Total(R)] [decimal](18, 2) NULL,
			[Litres] [decimal](18, 2) NULL
) on [PRIMARY]
go			

create unique index idx_diesel_unique_dieselid 
on [fact].[Diesel] ([DieselID])

create index idx_diesel_date
on [fact].[Diesel] ([Date])

create index idx_diesel_businessunit
on [fact].[Diesel] ([BusinessUnit])

create index idx_diesel_assettype
on [fact].[Diesel] ([AssetType])

create index idx_diesel_assetdescription
on [fact].[Diesel] ([AssetDescription])




