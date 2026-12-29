set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ROCEWCAPDays]
create table [fact].[ROCEWCAPDays](
	[ROCEWCAPDaysID]	bigint identity(1,1) primary key,
	[RawDataID]			bigint				null,
	[ExcelRowNumber]	int					null,
	[KPI]				nvarchar(200)		null,
	[FinancialYear]		int					null,
	[FinancialPeriod]	int					null,
	[Scenario]			nvarchar(10)		null,
	[ScenarioSub]		nvarchar(10)		null,
	[PeriodRef]			int					null,
	[Month_Name]		nvarchar(20)		null,
	[Month_Short]		nvarchar(20)		null,
	[YearTxt]			nvarchar(4)			null,
	[MonthNoTxt]		nvarchar(2)			null,
	[QuarterNo]			int					null,
	[SixMonthNo]		int					null,
	[TransactionDate]	datetime			null,
	[Amount]			decimal(28, 2)		default 0,
	[Amount_Absolute]	decimal(28, 2)		default 0,
	[Percentage]		decimal(28, 2)		default 0,
	[Days]				decimal(28, 2)		default 0,
	[Q1Total]			decimal(28, 2)		default 0,
	[Q2Total]			decimal(28, 2)		default 0,
	[Q3Total]			decimal(28, 2)		default 0,
	[Q4Total]			decimal(28, 2)		default 0,
	[1stSixMonthTotal]	decimal(28, 2)		default 0,
	[2ndSixMonthTotal]	decimal(28, 2)		default 0,
	[SourceFile]		nvarchar(100)		null,
	[SourceURL]			nvarchar(1000)		null,
	[Worksheet]			nvarchar(100)		null,
	[LoadDate]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_rocewcapdays_unique_rocewcapdaysid
on [fact].[ROCEWCAPDays] ([ROCEWCAPDaysID])


