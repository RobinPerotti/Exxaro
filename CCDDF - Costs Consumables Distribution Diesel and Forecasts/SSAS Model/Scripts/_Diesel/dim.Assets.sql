set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Assets]
create table [dim].[Assets](
			[AssetID]				bigint identity(1,1) primary key,
			[AssetCode]				nvarchar(50)	not null,
			[AssetDescription]		nvarchar(100)	not null,
			[RegistrationNumber]	nvarchar(50)	null,
			[GPSDeviceSerialNumber]	nvarchar(20)	null,
			[AssetFunction]			nvarchar(10)	null,
			[AnalysisFactor]		decimal(28,2)	default 0,
			[CompanyID]				bigint			not null,
			[BusinessUnitID]		bigint			not null,
			[AssetTypeID]			bigint			null,
			[AssetFunctionID]		bigint			null,
			[ManufacturerID]		bigint			null,
			[FleetOwnerID]			bigint			null,
			[AssetTypeCode]			nvarchar(20)	null,
			[AssetTypeName]			nvarchar(100)	null,
			[AssetModelID]			bigint			null,			
			[AssetModelCode]		nvarchar(20)	null,
			[AssetModelName]		nvarchar(50)	null,
			[ValidFromDateTime]		datetime		null,
			[ValidToDSateTime]		datetime		null,
			[StartDate] 			datetime		null,
			[EndDate]				datetime		null,
			[IsCurrent]				bit				default 0,
			[UnitOfMeasureID]		bigint			null,
			[OdometerDateTime]		datetime		null,
			[MonitorStandingAvr]	decimal(28,2)	default 0,
			[LoadDate]				datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_assets_unique_assetid 
on [dim].[Assets] ([AssetID])

create nonclustered index ncidx_assets_asset_code                                       
on [dim].[Assets] ([AssetCode])  

create nonclustered index ncidx_assets_asset_description                                       
on [dim].[Assets] ([AssetDescription])  

create nonclustered index ncidx_assets_registration_number
on [dim].[Assets] ([RegistrationNumber])

create nonclustered index ncidx_assets_gpsdeviceserialnumber
on [dim].[Assets] ([GPSDeviceSerialNumber])

create nonclustered index ncidx_assets_comapny_id
on [dim].[Assets] ([CompanyID])

create nonclustered index ncidx_assets_business_unit_id
on [dim].[Assets] ([BusinessUnitID])

create nonclustered index ncidx_assets_asset_type_id
on [dim].[Assets] ([AssetTypeID])

create nonclustered index ncidx_assets_asset_function_id
on [dim].[Assets] ([AssetFunctionID])

create nonclustered index ncidx_assets_manufacturer_id
on [dim].[Assets] ([ManufacturerID])

create nonclustered index ncidx_assets_fleet_owner_id
on [dim].[Assets] ([FleetOwnerID])
