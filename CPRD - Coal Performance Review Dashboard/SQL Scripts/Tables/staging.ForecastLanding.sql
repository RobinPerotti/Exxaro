set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ForecastLanding](
	[ForecastLandingID]	bigint identity(1,1) primary key,
	[Scenario]			nvarchar(max)	null,
	[Year]				nvarchar(max)	null,
	[Version]			nvarchar(max)	null,
	[Entity]			nvarchar(max)	null,
	[Entity_Alias]		nvarchar(max)	null,
	[Account]			nvarchar(max)	null,
	[Account_Alias]		nvarchar(max)	null,
	[Customer]			nvarchar(max)	null,
	[ProductServices]	nvarchar(max)	null,
	[PlanElement]		nvarchar(max)	null,
	[Currency]			nvarchar(max)	null,
	[Jan]				decimal(28, 2)	default 0,
	[Feb]				decimal(28, 2)	default 0,
	[Mar]				decimal(28, 2)	default 0,
	[Apr]				decimal(28, 2)	default 0,
	[May]				decimal(28, 2)	default 0,
	[Jun]				decimal(28, 2)	default 0,
	[Jul]				decimal(28, 2)	default 0,
	[Aug]				decimal(28, 2)	default 0,
	[Sep]				decimal(28, 2)	default 0,
	[Oct]				decimal(28, 2)	default 0,
	[Nov]				decimal(28, 2)	default 0,
	[Dec]				decimal(28, 2)	default 0,
	[LoadDate]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_forecastlanding_unique_forecastlandingid
on [staging].[ForecastLanding] ([ForecastLandingID])


