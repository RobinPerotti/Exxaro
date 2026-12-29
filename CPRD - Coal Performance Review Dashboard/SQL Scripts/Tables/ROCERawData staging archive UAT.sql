
set ansi_nulls on
go

set quoted_identifier on
go
SELECT		ExcelRowNumber, KPI, Jan2024, Feb2024, Mar2024, Apr2024, May2024, Jun2024, Jul2024, Aug2024, Sep2024, Oct2024, Nov2024, Dec2024, Jan2025, Feb2025, Mar2025, Apr2025, May2025, Jun2025, Jul2025, Aug2025, Sep2025, 
            Oct2025, Nov2025, Dec2025, Jan2026, Feb2026, Mar2026, Apr2026, May2026, Jun2026, Jul2026, Aug2026, Sep2026, Oct2026, Nov2026, Dec2026, Jan2027, Feb2027, Mar2027, Apr2027, May2027, Jun2027, Jul2027, Aug2027, Sep2027, Oct2027, 
            Nov2027, Dec2027, AcctGrp, CoreNon, NotUsed, LoadDate
into			#ROCERaw
FROM			staging.ROCERawData

drop table if exists [staging].[ROCERawData]

create table [staging].[ROCERawData](
	[ROCERawDataID]	bigint identity(1,1) primary key,
	[ExcelRowNumber]	int				null,
	[KPI]					nvarchar(255)	null,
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
	[AcctGrp]			nvarchar(255)	null,
	[CoreNon]			nvarchar(255)	null,
	[NotUsed]			nvarchar(255)	null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index ncidx_coalperformance_unique_rocerawdataid
on [staging].[ROCERawData] ([ROCERawDataID])



drop table if exists [archive].[ROCERawData]

create table [archive].[ROCERawData](
	[ArcROCERawDataID]bigint identity(1,1) primary key,
	[ROCERawDataID]	bigint			not null,
	[ExcelRowNumber]	int				null,
	[KPI]					nvarchar(255)	null,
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
	[AcctGrp]			nvarchar(255)	null,
	[CoreNon]			nvarchar(255)	null,
	[NotUsed]			nvarchar(255)	null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index ncidx_coalperformance_unique_arcrocerawdataid
on [archive].[ROCERawData] ([ArcROCERawDataID])

create unique index ncidx_coalperformance_unique_rocerawdataid
on [archive].[ROCERawData] ([ROCERawDataID])





drop table if exists [UAT].[ROCERawData]

create table [UAT].[ROCERawData](
	[UATROCERawDataID]bigint identity(1,1) primary key,
	[ExcelRowNumber]	int				null,
	[KPI]					nvarchar(255)	null,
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
	[AcctGrp]			nvarchar(255)	null,
	[CoreNon]			nvarchar(255)	null,
	[NotUsed]			nvarchar(255)	null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index ncidx_coalperformance_unique_uatrocerawdataid
on [UAT].[ROCERawData] ([UATROCERawDataID])



