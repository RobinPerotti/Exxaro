set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[LOC_L5](
	[LOC_L5ID]		bigint identity(1,1) primary key,
	[LOC_L5]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_loc_L5_unique_loc_L5id 
on [dim].[LOC_L5] ([LOC_L5ID])

create nonclustered index ncidx_loc_L5_loc_L5
on [dim].[LOC_L5] ([LOC_L5])
