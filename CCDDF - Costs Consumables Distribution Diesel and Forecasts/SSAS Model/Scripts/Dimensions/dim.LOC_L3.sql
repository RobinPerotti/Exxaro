set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[LOC_L3](
	[LOC_L3ID]		bigint identity(1,1) primary key,
	[LOC_L3]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_loc_L3_unique_loc_L3id 
on [dim].[LOC_L3] ([LOC_L3ID])

create nonclustered index ncidx_loc_L3_loc_L3
on [dim].[LOC_L3] ([LOC_L3])
