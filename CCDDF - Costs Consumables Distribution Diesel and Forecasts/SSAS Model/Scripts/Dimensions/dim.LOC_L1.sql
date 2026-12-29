set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[LOC_L1](
	[LOC_L1ID]		bigint identity(1,1) primary key,
	[LOC_L1]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_loc_l1_unique_loc_l1id 
on [dim].[LOC_L1] ([LOC_L1ID])

create nonclustered index ncidx_loc_l1_loc_l1
on [dim].[LOC_L1] ([LOC_L1])
