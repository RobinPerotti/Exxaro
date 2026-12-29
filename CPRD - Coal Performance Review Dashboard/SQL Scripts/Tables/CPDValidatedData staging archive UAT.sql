
set ansi_nulls on
go

set quoted_identifier on
go
SELECT	CPDValidatedID, CPDRawDataID, 1 Fator, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, MonthName, YearTxt, MonthNoTxt, 
			0 [RawAmount], Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, ValidationStatus, [LoadDateTime]
into		#VD
FROM     staging.CPDValidatedData

drop table if exists [staging].[CPDValidatedData]

create table	[staging].[CPDValidatedData](
					[CPDValidatedID]		bigint identity(1,1) primary key,
					[CPDRawDataID]			bigint				not null,
					[Factor]					decimal(28, 2)		default 1,
					[RowNumber]				int					not null,
					[Header]					nvarchar(100)		null,
					[KPI]						nvarchar(500)		null,
					[KPI_Sub]				nvarchar(500)		null,
					[KPI_Sub2]				nvarchar(500)		null,
					[KPI_Sub3]				nvarchar(500)		null,
					[KPI_Sub4]				nvarchar(500)		null,
					[KPI_Sub5]				nvarchar(500)		null,
					[FinancialYear]		int					null,
					[FinancialPeriod]		int					null,
					[Scenario]				nvarchar(10)		null,
					[ScenarioSub]			nvarchar(20)		null,
					[PeriodRef]				int					null,
					[MonthName]				nvarchar(50)		null,
					[YearTxt]				nvarchar(4)			null,
					[MonthNoTxt]			nvarchar(2)			null,
					[RawAmount]				decimal(28, 2)		default 0,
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
					[ValidationStatus]	int					default 1,
					[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_cpdvalidateddata_unique_cpdvalidatedid
on [staging].[CPDValidatedData] ([CPDValidatedID])

create nonclustered index incx_cpdvalidateddata_cpdrawdataid
on [staging].[CPDValidatedData] ([CPDRawDataID])

create nonclustered index incx_cpdvalidateddata_header
on [staging].[CPDValidatedData] ([Header])

create nonclustered index incx_cpdvalidateddata_kpi
on [staging].[CPDValidatedData] ([KPI])

create nonclustered index incx_cpdvalidateddata_kpi_sub
on [staging].[CPDValidatedData] ([KPI_Sub])

create nonclustered index incx_cpdvalidateddata_kpi_sub2
on [staging].[CPDValidatedData] ([KPI_Sub2])

create nonclustered index incx_cpdvalidateddata_kpi_sub3
on [staging].[CPDValidatedData] ([KPI_Sub3])

create nonclustered index incx_cpdvalidateddata_kpi_sub4
on [staging].[CPDValidatedData] ([KPI_Sub4])

create nonclustered index incx_cpdvalidateddata_kpi_sub5
on [staging].[CPDValidatedData] ([KPI_Sub5])

set ansi_nulls on
go

set quoted_identifier on
go

insert into [staging].[CPDValidatedData]
			(CPDRawDataID, Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, MonthName, YearTxt, MonthNoTxt, 
			[RawAmount], Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, ValidationStatus, [LoadDateTime])
SELECT	CPDRawDataID, Fator, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, MonthName, YearTxt, MonthNoTxt, 
			[RawAmount], Amount, Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, ValidationStatus, [[LoadDateTime]]]
from		#VD

SELECT	CPDArcValidateID CPDValidatedID, CPDRawDataID, 1 Factor, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, [MonthName], YearTxt, MonthNoTxt, 0 [RawAmount], Amount, 
         Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, ValidationStatus, [LoadDate] [LoadDateTime]
into		#AC
FROM     archive.CPDValidatedData

drop table if exists [archive].[CPDValidatedData]


create table	[archive].[CPDValidatedData](
					[CPDArcValidateID]	bigint identity(1,1) primary Key,
					[CPDValidatedID]		bigint				not null,
					[CPDRawDataID]			bigint				not null,
					[Factor]					decimal(28, 2)		default 1,	
					[RowNumber]				int					not null,
					[Header]					nvarchar(100)		null,
					[KPI]						nvarchar(500)		null,
					[KPI_Sub]				nvarchar(500)		null,
					[KPI_Sub2]				nvarchar(500)		null,
					[KPI_Sub3]				nvarchar(500)		null,
					[KPI_Sub4]				nvarchar(500)		null,
					[KPI_Sub5]				nvarchar(500)		null,
					[FinancialYear]		int					null,
					[FinancialPeriod]		int					null,
					[Scenario]				nvarchar(10)		null,
					[ScenarioSub]			nvarchar(20)		null,
					[PeriodRef]				int					null,
					[MonthName]				nvarchar(50)		null,
					[YearTxt]				nvarchar(4)			null,
					[MonthNoTxt]			nvarchar(2)			null,
					[RawAmount]				decimal(28, 2)		default 0,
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
					[ValidationStatus]	int					default 1,
					[LoadDateTime]			datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_cpdvalidateddata_unique_cpdarcvalidateid
on [archive].[CPDValidatedData] ([CPDArcValidateID])

create nonclustered index incx_cpdvalidateddata_cpdrawdataid
on [archive].[CPDValidatedData] ([CPDRawDataID])

insert into archive.CPDValidatedData
			(CPDValidatedID, CPDRawDataID, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, [MonthName], YearTxt, MonthNoTxt, [RawAmount], Amount, 
         Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, ValidationStatus, [LoadDateTime])
SELECT	CPDValidatedID, CPDRawDataID, RowNumber, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, FinancialYear, FinancialPeriod, Scenario, ScenarioSub, PeriodRef, [MonthName], YearTxt, MonthNoTxt, [RawAmount], Amount, 
         Amount_Absolute, Actual, Budget, Forecast, Q1toDate, Q2toDate, Q3toDate, Q4toDate, JantoJun, JultoDec, CurrentMonthYTD, WholeYearYTD, SourceFile, SourceURL, Worksheet, TemplateCode, ValidationStatus, [LoadDateTime]
from		#AC


drop table if exists [UAT].[CPDValidatedData]

create table	[UAT].[CPDValidatedData](
					[CPDUATValidatedID]	bigint identity(1,1) primary Key,
					[CPDRawDataID]			bigint				not null,
					[RowNumber]				bigint				not null,
					[Factor]					decimal(28,2)		default 1,
					[Header]					nvarchar(100)		null,
					[KPI]						nvarchar(500)		null,
					[KPI_Sub]				nvarchar(500)		null,
					[KPI_Sub2]				nvarchar(500)		null,
					[KPI_Sub3]				nvarchar(500)		null,
					[KPI_Sub4]				nvarchar(500)		null,
					[KPI_Sub5]				nvarchar(500)		null,
					[FinancialYear]		int					null,
					[FinancialPeriod]		int					null,
					[Scenario]				nvarchar(10)		null,
					[ScenarioSub]			nvarchar(20)		null,
					[PeriodRef]				int					null,
					[MonthName]				nvarchar(50)		null,
					[YearTxt]				nvarchar(4)			null,
					[MonthNoTxt]			nvarchar(2)			null,
					[RawAmount]				decimal(28, 2)		default 0,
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
					[ValidationStatus]	int					default 1,
					[LoadDate]				datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_cpdvalidateddata_unique_cpduatvalidatedid
on [UAT].[CPDValidatedData] ([CPDUATValidatedID])

create nonclustered index incx_cpdvalidateddata_cpdrawdataid
on [UAT].[CPDValidatedData] ([CPDRawDataID])

create nonclustered index incx_cpdvalidateddata_header
on [UAT].[CPDValidatedData] ([Header])

create nonclustered index incx_cpdvalidateddata_kpi
on [UAT].[CPDValidatedData] ([KPI])

create nonclustered index incx_cpdvalidateddata_kpi_sub
on [UAT].[CPDValidatedData] ([KPI_Sub])

create nonclustered index incx_cpdvalidateddata_kpi_sub2
on [UAT].[CPDValidatedData] ([KPI_Sub2])

create nonclustered index incx_cpdvalidateddata_kpi_sub3
on [UAT].[CPDValidatedData] ([KPI_Sub3])

create nonclustered index incx_cpdvalidateddata_kpi_sub4
on [UAT].[CPDValidatedData] ([KPI_Sub4])

create nonclustered index incx_cpdvalidateddata_kpi_sub5
on [UAT].[CPDValidatedData] ([KPI_Sub5])