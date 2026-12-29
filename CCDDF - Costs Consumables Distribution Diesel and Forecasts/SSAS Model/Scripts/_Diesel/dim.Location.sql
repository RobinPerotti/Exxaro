set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Location](
					[LocationID]								bigint identity(1,1) primary key,
					[SK_DimLocation]						bigint					not null,
					[SK_DimBusinessUnit]				bigint					null,
					[BK_LocationId]							bigint					null,
					[Name]											nvarchar(255)		null,
					[Code]											nvarchar(255)		null,
					[BUID]											varbinary(32)		null,
					[BU]												nvarchar(100)		null,
					[StartDate]									datetime				null,
					[EndDate]										datetime				null,
					[IsCurrent]									bit							null,
					[LoadDate]									datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_location_unique_locationid
on [dim].[Location] ([LocationID])

create nonclustered index incx_location_                                  
on [dim].[Location] ([SK_DimLocation]) 
