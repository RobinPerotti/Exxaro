set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[LOC_L4](
	[LOC_L4ID]		bigint identity(1,1) primary key,
	[LOC_L4]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_loc_L4_unique_loc_L4id 
on [dim].[LOC_L4] ([LOC_L4ID])

create nonclustered index ncidx_loc_L4_loc_L4
on [dim].[LOC_L4] ([LOC_L4])
