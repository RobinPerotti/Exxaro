--drop table [staging].[MatlaProduction]
--drop table [fact].[ProductionTranMAT]
--drop table [pending].[ProductionTranMAT]
go
set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[ProductionTranMAT](
	[ProductionTranMATID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			null,
	[ProductionDate]			datetime			null,
	[CompanyID]					bigint			null,
	[BusinessUnitID]			bigint			null,
	[MineID]						bigint			null,
	[Section]					varchar(100)	null,
	[NormalTime]				decimal(28, 2)	default 0,
	[WeekendWork]				decimal(28, 2)	default 0,
	[BaseRate]					decimal(28, 2)	default 0,
	[TotalTonnes]				decimal(28, 2)	default 0,
	[Tonnes]  					decimal(28, 2)	default 0,
	[Budget]						decimal(28, 2)	default 0,
	[Forecast]					decimal(28, 2)	default 0,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_productiontranmat_unique_productiontranmatid
on [fact].[ProductionTranMAT] ([ProductionTranMATID])

create nonclustered index incx_productiontranmat_trandate
on [fact].[ProductionTranMAT] ([TranDate])

create nonclustered index incx_productiontranmat_productiondate
on [fact].[ProductionTranMAT] ([ProductionDate])

create nonclustered index incx_productiontranmat_section
on [fact].[ProductionTranMAT] ([Section])


go
set ansi_nulls on
go

set quoted_identifier on
go

create table [pending].[ProductionTranMAT](
	[ProductionTranMATID]	bigint identity(1,1) primary key,
	[TranDate]					datetime			null,
	[ProductionDate]			datetime			null,
	[CompanyID]					bigint			null,
	[BusinessUnitID]			bigint			null,
	[MineID]						bigint			null,
	[Section]					varchar(100)	null,
	[NormalTime]				decimal(28, 2)	default 0,
	[WeekendWork]				decimal(28, 2)	default 0,
	[BaseRate]					decimal(28, 2)	default 0,
	[TotalTonnes]				decimal(28, 2)	default 0,
	[Tonnes]  					decimal(28, 2)	default 0,
	[Budget]						decimal(28, 2)	default 0,
	[Forecast]					decimal(28, 2)	default 0,
	[LoadDate]					datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_pending_productiontranmat_unique_productiontranmatid
on [pending].[ProductionTranMAT] ([ProductionTranMATID])

create nonclustered index incx_pending_productiontranmat_trandate
on [pending].[ProductionTranMAT] ([TranDate])

create nonclustered index incx_pending_productiontranmat_productiondate
on [pending].[ProductionTranMAT] ([ProductionDate])

create nonclustered index incx_pending_productiontranmat_section
on [pending].[ProductionTranMAT] ([Section])

set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[MatlaProduction](
	[ID]					int identity(1,1) primary key,
	[Date]				date				null,
	[Mine]				varchar(100)	null,
	[Section]			varchar(100)	null,
	[NormalTime]		numeric(28, 2)	default 0,
	[WeekendWork]		numeric(28, 2)	default 0,
	[BaseRate]			numeric(28, 2)	default 0,
	[TotalTonnes]		numeric(28, 2)	default 0,
	[Tonnes]				numeric(28, 2)	default 0,
	[Budget]				numeric(28, 2)	default 0,
	[Forecast]			numeric(28, 2)	default 0,
	[LoadDate]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_matlaproduction_unique_id
on [staging].[MatlaProduction] ([ID])

create nonclustered index incx_matlaproduction_date
on [staging].[MatlaProduction] ([Date])

create nonclustered index incx_matlaproduction_mine
on [staging].[MatlaProduction] ([Mine])

create nonclustered index incx_matlaproduction_section
on [staging].[MatlaProduction] ([Section])





