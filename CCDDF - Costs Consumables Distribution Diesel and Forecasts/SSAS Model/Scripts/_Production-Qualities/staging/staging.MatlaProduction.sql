set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[MatlaProduction]
create table [staging].[MatlaProduction](
	[MatlaProductionID]	bigint identity(1,1) primary key,
	[ProductionDate]		datetime			null,
	[Mine]					varchar(100)	null,
	[Tonnes]					decimal(38, 2)	default 0,
	[Budget]					decimal(28, 2)	default 0,
	[Forecast]				decimal(28, 2)	default 0,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_matlaproduction_unique_matlaproductionid
on [staging].[MatlaProduction] ([MatlaProductionID])

create nonclustered index incx_matlaproduction_productiondate
on [staging].[MatlaProduction] ([ProductionDate])

create nonclustered index incx_matlaproduction_mine
on [staging].[MatlaProduction] ([Mine])