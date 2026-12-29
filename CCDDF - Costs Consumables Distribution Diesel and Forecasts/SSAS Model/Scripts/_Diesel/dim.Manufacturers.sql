set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Manufacturers](
					[ManufacturerID]						bigint identity(1,1) primary key,
					[SK_DimManufacturer]				bigint					not null,
					[BK_ManufacturerId]					bigint					null,
					[Manufacturer]							nvarchar(255)		null,
					[LoadDate]									datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_manufacturers_unique_manufacturerid
on [dim].[Manufacturers] ([ManufacturerID])

create nonclustered index incx_manufacturers_sk_dimmanufacturer                                  
on [dim].[Manufacturers] ([SK_DimManufacturer]) 