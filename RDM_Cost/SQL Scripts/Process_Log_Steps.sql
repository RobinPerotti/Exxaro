set ansi_nulls on
go

set quoted_identifier on
go

create table [dbo].[Process_Log_Steps](
			[ProcessStep_ID]				bigint identity(1,1) primary key,
			[Process_ID]					bigint				not null,
			[StepNumber]					int					default 1,
			[StepName]						nvarchar(100)		not null,
			[StepDescription]				nvarchar(max)		null,
			[StepStartDateTime]				datetime			default getdate(),
			[StepEndDateTime]				datetime			null,
			[StepDuration]					int					null,
			[InsertedRows]					int					default 0,
			[DeletedRows]					int					default 0,
			[UpdatedRows]					int					default 0,
			[StepComments]					nvarchar(max)		null,
			[StepStatus]					int					default 0		/* 0 = Not Run, 1 = Completed, 2 = In Progress	*/
) on [PRIMARY]
go

create unique index idx_process_log_steps_unique_processstep_id
on [dbo].[Process_Log_Steps] ([ProcessStep_ID])

create index idx_process_log_steps_step_name	
on [dbo].[Process_Log_Steps] ([StepName])

create index idx_process_log_steps_stepstartdatetime	
on [dbo].[Process_Log_Steps] ([StepStartDateTime])

create index idx_process_log_steps_stepstatus	
on [dbo].[Process_Log_Steps] ([StepStatus])

create index idx_process_log_steps_stepduration	
on [dbo].[Process_Log_Steps] ([StepDuration])