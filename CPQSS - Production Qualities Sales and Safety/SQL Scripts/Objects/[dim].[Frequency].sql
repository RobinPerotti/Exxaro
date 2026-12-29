
set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Frequency]
create table [dim].[Frequency](
	[FrequencyID]			bigint identity(1,1) primary key,
	[FrequencyCode]		nvarchar(10)	not null,
	[FrequencyName]		nvarchar(255)	not null,
) on [PRIMARY]
go

create unique index idx_frequency_unique_frequencyid 
on [dim].[Frequency] ([FrequencyID])

create unique index idx_frequency_unique_frequencycode
on [dim].[Frequency] ([FrequencyCode])

create unique index idx_frequency_unique_frequencyname
on [dim].[Frequency] ([FrequencyName])

--select	[FrequencyID],
--			left([Frequency],1) [FrequencyCode],
--			[Frequency] [FrequencyName]
--into #F
--from [dim].[Frequency]

--set identity_insert [dim].[Frequency] on;

--insert into [dim].[Frequency] (
--											[FrequencyID],	
--											[FrequencyCode],
--											[FrequencyName]
--										)
--select									[FrequencyID],
--											[FrequencyCode],
--											[FrequencyName]
--from			#F

--set identity_insert [dim].[Frequency] off;