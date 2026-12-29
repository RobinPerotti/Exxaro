
set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[Frequency](
	[FrequencyID]	bigint identity(1,1) primary key,
	[Frequency]		nvarchar(255) NULL,
) on [PRIMARY]
go

create unique index idx_frequency_unique_frequencyid 
on [dim].[Frequency] ([FrequencyID])

create nonclustered index ncidx_frequency_frequency
on [dim].[Frequency] ([Frequency])


