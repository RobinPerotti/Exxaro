set ansi_nulls on
go

set quoted_identifier on
go

create table [production].[MatlaProduction](
	[ID]					int identity(1,1) not null,
	[Date]					date			null,
	[Mine]					varchar(100)	null,
	[Tonnes]				numeric(38, 2)	default 0,
	[Budget]				numeric(18, 2)	default 0,
	[Forecast]				numeric(18, 2)	default 0,
	[LoadDate]				datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_matlaproduction_unique_id
on [production].[MatlaProduction] ([ID])

create nonclustered index ncidx_matlaproduction_date
on [production].[MatlaProduction] ([Date])

create nonclustered index ncidx_matlaproduction_mine
on [production].[MatlaProduction] ([Mine])

create nonclustered index ncidx_matlaproduction_tonnes
on [production].[MatlaProduction] ([Tonnes])

create nonclustered index ncidx_matlaproduction_budget
on [production].[MatlaProduction] ([Budget])

create nonclustered index ncidx_matlaproduction_forecast
on [production].[MatlaProduction] ([Forecast])
