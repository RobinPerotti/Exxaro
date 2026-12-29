set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CPDValidatedData]
create table [UAT].[CPDValidatedData](
			[CPDValidatedID]		bigint identity(1,1) primary key,
			[CPDRawDataID]			int					null,
			[RowNumber]				int					null,
			[Header]					nvarchar(500)		null,
			[KPI]						nvarchar(500)		null,
			[KPI_Sub]				nvarchar(500)		null,
			[KPI_Sub2]				nvarchar(500)		null,
			[KPI_Sub3]				nvarchar(500)		null,
			[KPI_Sub4]				nvarchar(500)		null,
			[KPI_Sub5]				nvarchar(500)		null,
			[FinancialYear]		int					null,
			[FinancialPeriod]		int					null,
			[Scenario]				nvarchar(10)		null,
			[ScenarioSub]			nvarchar(10)		null,
			[PeriodRef]				int					null,
			[MonthName]				nvarchar(50)		null,
			[YearTxt]				nvarchar(4)			null,
			[MonthNoTxt]			nvarchar(2)			null,
			[Amount]					decimal(28, 2)		default 0,
			[Amount_Absolute]		decimal(28, 2)		default 0,
			[Actual]					decimal(28, 2)		default 0,
			[Budget]					decimal(28, 2)		default 0,
			[Forecast]				decimal(28, 2)		default 0,
			[Q1toDate]				decimal(28, 2)		default 0,
			[Q2toDate]				decimal(28, 2)		default 0,
			[Q3toDate]				decimal(28, 2)		default 0,
			[Q4toDate]				decimal(28, 2)		default 0,
			[JantoJun]				decimal(28, 2)		default 0,
			[JultoDec]				decimal(28, 2)		default 0,
			[CurrentMonthYTD]		decimal(28, 2)		default 0,
			[WholeYearYTD]			decimal(28, 2)		default 0,
			[SourceFile]			nvarchar(100)		null,
			[SourceURL]				nvarchar(1000)		null,
			[Worksheet]				nvarchar(100)		null,
			[TemplateCode]			nvarchar(50)		null,
			[ValidationStatus]	int					default 0,			-- 0 - Ingested not live, 1 - Most Current Loaded and Live in Fact Table, 2 - Next last import 4 etc
			[LoadDate]				datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_uatcpdvalidateddata_unique_cpdvalidatedid
on [UAT].[CPDValidatedData] ([CPDValidatedID])

