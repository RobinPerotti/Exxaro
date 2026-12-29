set ansi_nulls on
go

set quoted_identifier on
go

create table [dbo].[ProcessLog](
	[ProcessLogID]			[bigint] identity(1,1)	not null,
	[ProcessName]			[nvarchar](256)			not null,
	[ProcessDescription]	[nvarchar](4000)		not null,
	[ProcessStartDateTime]	[datetime]				null,
	[ProcessEndDateTime]	[datetime]				null,
	[ProcessDuration]		[int]					null,
	[InsertedRows]			[int]					null,
	[DeletedRows]			[int]					null,
	[UpdatedRows]			[int]					null,
	[ProcessTotalSteps]		[int]					null,
	[ProcessStartStep]		[int]					null,
	[ProcessUser]			[nvarchar](200)			null,
	[ProcessStatus]			[int]					null,
primary key clustered 
(
	[ProcessLogID] asc
)with (pad_index = off, statistics_norecompute = off, ignore_dup_key = off, allow_row_locks = on, allow_page_locks = on, optimize_for_sequential_key = off) on [PRIMARY]
) on [PRIMARY]
go


