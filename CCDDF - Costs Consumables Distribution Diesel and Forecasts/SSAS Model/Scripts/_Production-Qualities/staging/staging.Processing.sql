set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[Processing](
	[ProcessingID]		bigint identity(1,1) primary key,
	[BusinessUnit]		nvarchar(100)		not null,
	[KPI]					nvarchar(100)		not null,
	[Scenario]			nvarchar(100)		not null,
	[Amount]				decimal(28, 2)		null,
	[Unit]				nvarchar(50)		not null,
	[LoadDate]			datetime				default getdate(),
	[Date]				date					not null,
	[BusinessKey]		nvarchar(100)		not null,
) on [PRIMARY]
go

create unique index idx_processing_unique_processingid
on [staging].[Processing] ([ProcessingID])

create nonclustered index incx_processing_businessunit
on [staging].[Processing] ([BusinessUnit])

create nonclustered index incx_processing_kpi
on [staging].[Processing] ([KPI])

create nonclustered index incx_processing_scenario
on [staging].[Processing] ([Scenario])

create nonclustered index incx_processing_unit
on [staging].[Processing] ([Unit])

create nonclustered index incx_processing_date
on [staging].[Processing] ([Date])

create nonclustered index incx_processing_businesskey
on [staging].[Processing] ([BusinessKey])

