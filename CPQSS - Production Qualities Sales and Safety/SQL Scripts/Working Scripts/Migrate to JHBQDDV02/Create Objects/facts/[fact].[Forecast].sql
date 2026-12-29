set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[Forecast](
	[ForecastID]			bigint identity(1,1) primary key,
	[BU]					nvarchar(10)		not null,
	[CompanyCode]			nvarchar(10)		null,
	[CC_CE_ID]				nvarchar(120)		null,
	[Scenario]				nvarchar(20)		null,
	[Year]					int					null,
	[YearTxt]				nvarchar(4)			null,
	[Month]					int					null,
	[MonthTxt]				nvarchar(2)			null,
	[Version]				nvarchar(50)		null,
	[Entity]				nvarchar(10)		null,
	[Entity_Alias]			nvarchar(80)		null,
	[Account]				nvarchar(15)		null,
	[AccountAlias]			nvarchar(80)		null,
	[Customer]				nvarchar(15)		null,
	[ProductServices]		nvarchar(40)		null,
	[PlanElement]			nvarchar(15)		null,
	[Currency]				nvarchar(25)		null,
	[MonthShort]			nvarchar(3)			null,
	[AmountRaw]				nvarchar(80)		null,
	[FcstNumber]			int					null,
	[ForecastMonthName]		nvarchar(20)		null,
	[ForecastDate]			date				null,
	[Amount]				decimal(18, 2)		default 0,
	[Type]					nvarchar(20)		null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_forecast_unique_forecastid
on [fact].[Forecast] ([ForecastID])



