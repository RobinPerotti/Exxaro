set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[WCAPRawData]
create table [staging].[WCAPRawData](
	[WCAPRawDataID]		bigint identity(1,1) primary key,
	[ExcelRowNumber]	int				null,
	[HypAcct]			nvarchar(255)	null,
	[GrpNon1]			nvarchar(255)	null,
	[GrpNon2]			nvarchar(255)	null,
	[GrpNon3]			nvarchar(255)	null,
	[GrpNon4]			nvarchar(255)	null,
	[ICPNone]			nvarchar(255)	null,
	[G_Blank]			nvarchar(255)	null,
	[KPI]				nvarchar(255)	null,
	[I_Blank]			nvarchar(255)	null,
	[Jan2024]			nvarchar(255)	null,
	[Feb2024]			nvarchar(255)	null,
	[Mar2024]			nvarchar(255)	null,
	[Apr2024]			nvarchar(255)	null,
	[May2024]			nvarchar(255)	null,
	[Jun2024]			nvarchar(255)	null,
	[Jul2024]			nvarchar(255)	null,
	[Aug2024]			nvarchar(255)	null,
	[Sep2024]			nvarchar(255)	null,
	[Oct2024]			nvarchar(255)	null,
	[Nov2024]			nvarchar(255)	null,
	[Dec2024]			nvarchar(255)	null,
	[Jan2025]			nvarchar(255)	null,
	[Feb2025]			nvarchar(255)	null,
	[Mar2025]			nvarchar(255)	null,
	[Apr2025]			nvarchar(255)	null,
	[May2025]			nvarchar(255)	null,
	[Jun2025]			nvarchar(255)	null,
	[Jul2025]			nvarchar(255)	null,
	[Aug2025]			nvarchar(255)	null,
	[Sep2025]			nvarchar(255)	null,
	[Oct2025]			nvarchar(255)	null,
	[Nov2025]			nvarchar(255)	null,
	[Dec2025]			nvarchar(255)	null,
	[Jan2026]			nvarchar(255)	null,
	[Feb2026]			nvarchar(255)	null,
	[Mar2026]			nvarchar(255)	null,
	[Apr2026]			nvarchar(255)	null,
	[May2026]			nvarchar(255)	null,
	[Jun2026]			nvarchar(255)	null,
	[Jul2026]			nvarchar(255)	null,
	[Aug2026]			nvarchar(255)	null,
	[Sep2026]			nvarchar(255)	null,
	[Oct2026]			nvarchar(255)	null,
	[Nov2026]			nvarchar(255)	null,
	[Dec2026]			nvarchar(255)	null,
	[Jan2027]			nvarchar(255)	null,
	[Feb2027]			nvarchar(255)	null,
	[Mar2027]			nvarchar(255)	null,
	[Apr2027]			nvarchar(255)	null,
	[May2027]			nvarchar(255)	null,
	[Jun2027]			nvarchar(255)	null,
	[Jul2027]			nvarchar(255)	null,
	[Aug2027]			nvarchar(255)	null,
	[Sep2027]			nvarchar(255)	null,
	[Oct2027]			nvarchar(255)	null,
	[Nov2027]			nvarchar(255)	null,
	[Dec2027]			nvarchar(255)	null,
	[LoadDate]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_wcaprawdata_unique_wcaprawdataid
on [staging].[WCAPRawData] ([WCAPRawDataID])

create nonclustered index incx_wcaprawdata_excelrownumber
on [staging].[WCAPRawData] ([ExcelRowNumber])