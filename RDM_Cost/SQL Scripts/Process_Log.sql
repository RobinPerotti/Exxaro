set ansi_nulls on
go

set quoted_identifier on
go

create table [dbo].[Process_Log](
			[Process_ID]					bigint identity(1,1) primary key,
			[ProcessName]					nvarchar(256)		not null,
			[ProcessDescription]			nvarchar(max)		not null,
			[ProcessStartDateTime]			datetime			default getdate(),
			[ProcessEndDateTime]			datetime			null,
			[ProcessDuration]				int					null,
			[InsertedRows]					int					default 0,
			[DeletedRows]					int					default 0,
			[UpdatedRows]					int					default 0,
			[ProcessTotalSteps]				int					default 1,
			[ProcessStartStep]				int					default 1,		/* Start Step cannot be more than total steps. */
			[ProcessUser]					nvarchar(200)		null,
			[ProcessStatus]					int					default 0		/* 0 = Not Run, 1 = Completed, 2 = In Progress	*/
) on [PRIMARY]
go

create unique index idx_process_log_unique_process_id 
on [dbo].[Process_Log] ([Process_ID])

create index idx_process_log_process_name
on [dbo].[Process_Log] ([ProcessName])

create index idx_process_log_process_start_datetime
on [dbo].[Process_Log] ([ProcessStartDateTime])

create index idx_process_log_processstatus
on [dbo].[Process_Log] ([ProcessStatus])

create index idx_process_log_processduration
on [dbo].[Process_Log] ([ProcessDuration])


