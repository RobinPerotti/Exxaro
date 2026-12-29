set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Location](
	[LocationID]	bigint identity(1,1) primary key,
	[Location]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_location_unique_locationid 
on [dim].[Location] ([LocationID])

create nonclustered index ncidx_location_location
on [dim].[Location] ([Location])
