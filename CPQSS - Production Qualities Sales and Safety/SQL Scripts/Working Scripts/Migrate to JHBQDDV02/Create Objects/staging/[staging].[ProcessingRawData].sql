set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ProcessingRawData](
	[ProcessingRawDataID]		bigint identity(1,1)	not null,
	[BU]						nvarchar(10)			null,
	[BusinessUnit]				nvarchar(100)			not null,
	[Product]					nvarchar(100)			not null,
	[PeriodStart]				date					not null,
	[PeriodEnd]					date					not null,
	[ReportDate]				date					not null,
	[Actual_WTD]				decimal(18, 2)			default 0,
	[Actual_MTD]				decimal(18, 2)			default 0,
	[Budget_WTD]				decimal(18, 2)			default 0,
	[Budget_MTD]				decimal(18, 2)			default 0,
	[Forecast_WTD]				decimal(18, 2)			default 0,
	[Forecast_MTD]				decimal(18, 2)			default 0
) on [PRIMARY]
go


