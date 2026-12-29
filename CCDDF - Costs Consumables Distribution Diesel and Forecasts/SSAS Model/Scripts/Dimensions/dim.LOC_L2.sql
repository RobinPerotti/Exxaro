set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[LOC_L2](
	[LOC_L2ID]		bigint identity(1,1) primary key,
	[LOC_L2]		nvarchar(255)	not null,
	[LoadDate]		datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_loc_L2_unique_loc_L2id 
on [dim].[LOC_L2] ([LOC_L2ID])

create nonclustered index ncidx_loc_L2_loc_L2
on [dim].[LOC_L2] ([LOC_L2])
