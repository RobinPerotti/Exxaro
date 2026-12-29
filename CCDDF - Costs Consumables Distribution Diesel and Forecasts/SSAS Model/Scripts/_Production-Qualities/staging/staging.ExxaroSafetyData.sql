
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[ExxaroSafetyData](
	[ExxaroSafetyDataID]	bigint identity(1,1) primary key,
	[BU]						nvarchar(255)		null,
	[Period_End]			date					not null,
	[Fatals]					nvarchar(50)		null,
	[LTIs]					nvarchar(50)		null,
	[MTC]						nvarchar(50)		null,
	[FAC]						nvarchar(50)		null,
	[LTIFR]					nvarchar(50)		null,
	[TI_Total]				nvarchar(50)		null,
	[TI_Trend]				nvarchar(50)		null,
	[LTIFR_Trend]			nvarchar(50)		null,
	[LoadDateTime]			datetime2(3)		default getdate(),
	[Period_Start]			date					not null,
	[HPIs]					nvarchar(50)		null,
	[TRI]						nvarchar(50)		null,
	[TRIFR]					nvarchar(50)		null
) on [PRIMARY]
go

create unique index idx_exxarosafetydata_unique_domestic_exxarosafetydataid
on [staging].[ExxaroSafetyData] ([ExxaroSafetyDataID])

create nonclustered index incx_exxarosafetydata_period_start
on [staging].[ExxaroSafetyData] ([Period_Start])

create nonclustered index incx_exxarosafetydata_period_end
on [staging].[ExxaroSafetyData] ([Period_End])