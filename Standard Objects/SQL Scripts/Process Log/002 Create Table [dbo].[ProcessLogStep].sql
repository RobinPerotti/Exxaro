
set ansi_nulls on
go

set quoted_identifier on
go

create table [dbo].[ProcessLogStep](
	[ProcessLogStepID]	[bigint] identity(1,1)	not null,
	[ProcessLogID]		[bigint]				not null,
	[StepNumber]		[int]					null,
	[StepName]			[nvarchar](100)			not null,
	[StepDescription]	[nvarchar](4000)		null,
	[StepStartDateTime]	[datetime]				null,
	[StepEndDateTime]	[datetime]				null,
	[StepDuration]		[int]					null,
	[InsertedRows]		[int]					null,
	[DeletedRows]		[int]					null,
	[UpdatedRows]		[int]					null,
	[StepComments]		[nvarchar](4000)		null,
	[StepStatus]		[int]					null,
primary key clustered 
(
	[ProcessLogStepID] ASC
)with (pad_index = off, statistics_norecompute = off, ignore_dup_key = off, allow_row_locks = on, allow_page_locks = on, optimize_for_sequential_key = off) on [PRIMARY]
) on [PRIMARY]
go


