set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Regions]
create table [dim].[Regions](
	[RegionID]				bigint identity(1,1) primary key,
	[RegionCode]			nvarchar(50)		not null,
	[RegionDescription]		nvarchar(255)		null,
	[LoadDate]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_regions_unique_regionid 
on [dim].[Regions] ([RegionID])

create nonclustered index ncidx_regions_region_code
on [dim].[Regions] ([RegionCode])

create nonclustered index ncidx_themes_region_description
on [dim].[Regions] ([RegionDescription])





