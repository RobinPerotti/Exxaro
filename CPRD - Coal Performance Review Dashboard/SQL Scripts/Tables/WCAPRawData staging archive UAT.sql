
set ansi_nulls on
go

set quoted_identifier on
go
SELECT		ExcelRowNumber, HypAcct, GrpNon1, GrpNon2, GrpNon3, GrpNon4, ICPNone, G_Blank, KPI, I_Blank, Jan2024, Feb2024, Mar2024, Apr2024, May2024, Jun2024, Jul2024, Aug2024, Sep2024, Oct2024, Nov2024, Dec2024, 
            Jan2025, Feb2025, Mar2025, Apr2025, May2025, Jun2025, Jul2025, Aug2025, Sep2025, Oct2025, Nov2025, Dec2025, Jan2026, Feb2026, Mar2026, Apr2026, May2026, Jun2026, Jul2026, Aug2026, Sep2026, Oct2026, Nov2026, Dec2026, Jan2027, 
            Feb2027, Mar2027, Apr2027, May2027, Jun2027, Jul2027, Aug2027, Sep2027, Oct2027, Nov2027, Dec2027, LoadDate LoadDateTime
into			#WC
FROM			staging.WCAPRawData

drop table if exists [staging].[WCAPRawData]

create table [staging].[WCAPRawData](
	[WCAPRawDataID]	bigint identity(1,1) primary key,
	[ExcelRowNumber]	int					null,
	[HypAcct]			nvarchar(255)		null,
	[GrpNon1]			nvarchar(255)		null,
	[GrpNon2]			nvarchar(255)		null,
	[GrpNon3]			nvarchar(255)		null,
	[GrpNon4]			nvarchar(255)		null,
	[ICPNone]			nvarchar(255)		null,
	[G_Blank]			nvarchar(255)		null,
	[KPI]					nvarchar(255)		null,
	[I_Blank]			nvarchar(255)		null,
	[Jan2024]			nvarchar(255)		null,
	[Feb2024]			nvarchar(255)		null,
	[Mar2024]			nvarchar(255)		null,
	[Apr2024]			nvarchar(255)		null,
	[May2024]			nvarchar(255)		null,
	[Jun2024]			nvarchar(255)		null,
	[Jul2024]			nvarchar(255)		null,
	[Aug2024]			nvarchar(255)		null,
	[Sep2024]			nvarchar(255)		null,
	[Oct2024]			nvarchar(255)		null,
	[Nov2024]			nvarchar(255)		null,
	[Dec2024]			nvarchar(255)		null,
	[Jan2025]			nvarchar(255)		null,
	[Feb2025]			nvarchar(255)		null,
	[Mar2025]			nvarchar(255)		null,
	[Apr2025]			nvarchar(255)		null,
	[May2025]			nvarchar(255)		null,
	[Jun2025]			nvarchar(255)		null,
	[Jul2025]			nvarchar(255)		null,
	[Aug2025]			nvarchar(255)		null,
	[Sep2025]			nvarchar(255)		null,
	[Oct2025]			nvarchar(255)		null,
	[Nov2025]			nvarchar(255)		null,
	[Dec2025]			nvarchar(255)		null,
	[Jan2026]			nvarchar(255)		null,
	[Feb2026]			nvarchar(255)		null,
	[Mar2026]			nvarchar(255)		null,
	[Apr2026]			nvarchar(255)		null,
	[May2026]			nvarchar(255)		null,
	[Jun2026]			nvarchar(255)		null,
	[Jul2026]			nvarchar(255)		null,
	[Aug2026]			nvarchar(255)		null,
	[Sep2026]			nvarchar(255)		null,
	[Oct2026]			nvarchar(255)		null,
	[Nov2026]			nvarchar(255)		null,
	[Dec2026]			nvarchar(255)		null,
	[Jan2027]			nvarchar(255)		null,
	[Feb2027]			nvarchar(255)		null,
	[Mar2027]			nvarchar(255)		null,
	[Apr2027]			nvarchar(255)		null,
	[May2027]			nvarchar(255)		null,
	[Jun2027]			nvarchar(255)		null,
	[Jul2027]			nvarchar(255)		null,
	[Aug2027]			nvarchar(255)		null,
	[Sep2027]			nvarchar(255)		null,
	[Oct2027]			nvarchar(255)		null,
	[Nov2027]			nvarchar(255)		null,
	[Dec2027]			nvarchar(255)		null,
	[LoadDateTime]		datetime				default getdate()
) on [PRIMARY]
go

create unique index ncidx_wcaprawdata_unique_wcaprawdataid
on [staging].[WCAPRawData] ([WCAPRawDataID])

insert into [staging].[WCAPRawData]
				(ExcelRowNumber, HypAcct, GrpNon1, GrpNon2, GrpNon3, GrpNon4, ICPNone, G_Blank, KPI, I_Blank, Jan2024, Feb2024, Mar2024, Apr2024, May2024, Jun2024, Jul2024, Aug2024, Sep2024, Oct2024, Nov2024, Dec2024, 
            Jan2025, Feb2025, Mar2025, Apr2025, May2025, Jun2025, Jul2025, Aug2025, Sep2025, Oct2025, Nov2025, Dec2025, Jan2026, Feb2026, Mar2026, Apr2026, May2026, Jun2026, Jul2026, Aug2026, Sep2026, Oct2026, Nov2026, Dec2026, Jan2027, 
            Feb2027, Mar2027, Apr2027, May2027, Jun2027, Jul2027, Aug2027, Sep2027, Oct2027, Nov2027, Dec2027, LoadDateTime)
SELECT		ExcelRowNumber, HypAcct, GrpNon1, GrpNon2, GrpNon3, GrpNon4, ICPNone, G_Blank, KPI, I_Blank, Jan2024, Feb2024, Mar2024, Apr2024, May2024, Jun2024, Jul2024, Aug2024, Sep2024, Oct2024, Nov2024, Dec2024, 
            Jan2025, Feb2025, Mar2025, Apr2025, May2025, Jun2025, Jul2025, Aug2025, Sep2025, Oct2025, Nov2025, Dec2025, Jan2026, Feb2026, Mar2026, Apr2026, May2026, Jun2026, Jul2026, Aug2026, Sep2026, Oct2026, Nov2026, Dec2026, Jan2027, 
            Feb2027, Mar2027, Apr2027, May2027, Jun2027, Jul2027, Aug2027, Sep2027, Oct2027, Nov2027, Dec2027, LoadDateTime
from			#WC


drop table if exists [archive].[WCAPRawData]

create table [archive].[WCAPRawData](
	[ArcWCAPRawDataID]bigint identity(1,1) primary key,
	[WCAPRawDataID]	bigint				not null,
	[ExcelRowNumber]	int					null,
	[HypAcct]			nvarchar(255)		null,
	[GrpNon1]			nvarchar(255)		null,
	[GrpNon2]			nvarchar(255)		null,
	[GrpNon3]			nvarchar(255)		null,
	[GrpNon4]			nvarchar(255)		null,
	[ICPNone]			nvarchar(255)		null,
	[G_Blank]			nvarchar(255)		null,
	[KPI]					nvarchar(255)		null,
	[I_Blank]			nvarchar(255)		null,
	[Jan2024]			nvarchar(255)		null,
	[Feb2024]			nvarchar(255)		null,
	[Mar2024]			nvarchar(255)		null,
	[Apr2024]			nvarchar(255)		null,
	[May2024]			nvarchar(255)		null,
	[Jun2024]			nvarchar(255)		null,
	[Jul2024]			nvarchar(255)		null,
	[Aug2024]			nvarchar(255)		null,
	[Sep2024]			nvarchar(255)		null,
	[Oct2024]			nvarchar(255)		null,
	[Nov2024]			nvarchar(255)		null,
	[Dec2024]			nvarchar(255)		null,
	[Jan2025]			nvarchar(255)		null,
	[Feb2025]			nvarchar(255)		null,
	[Mar2025]			nvarchar(255)		null,
	[Apr2025]			nvarchar(255)		null,
	[May2025]			nvarchar(255)		null,
	[Jun2025]			nvarchar(255)		null,
	[Jul2025]			nvarchar(255)		null,
	[Aug2025]			nvarchar(255)		null,
	[Sep2025]			nvarchar(255)		null,
	[Oct2025]			nvarchar(255)		null,
	[Nov2025]			nvarchar(255)		null,
	[Dec2025]			nvarchar(255)		null,
	[Jan2026]			nvarchar(255)		null,
	[Feb2026]			nvarchar(255)		null,
	[Mar2026]			nvarchar(255)		null,
	[Apr2026]			nvarchar(255)		null,
	[May2026]			nvarchar(255)		null,
	[Jun2026]			nvarchar(255)		null,
	[Jul2026]			nvarchar(255)		null,
	[Aug2026]			nvarchar(255)		null,
	[Sep2026]			nvarchar(255)		null,
	[Oct2026]			nvarchar(255)		null,
	[Nov2026]			nvarchar(255)		null,
	[Dec2026]			nvarchar(255)		null,
	[Jan2027]			nvarchar(255)		null,
	[Feb2027]			nvarchar(255)		null,
	[Mar2027]			nvarchar(255)		null,
	[Apr2027]			nvarchar(255)		null,
	[May2027]			nvarchar(255)		null,
	[Jun2027]			nvarchar(255)		null,
	[Jul2027]			nvarchar(255)		null,
	[Aug2027]			nvarchar(255)		null,
	[Sep2027]			nvarchar(255)		null,
	[Oct2027]			nvarchar(255)		null,
	[Nov2027]			nvarchar(255)		null,
	[Dec2027]			nvarchar(255)		null,
	[LoadDateTime]		datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_wcaprawdata_unique_ArcWCAPRawDataID
on [archive].[WCAPRawData] ([ArcWCAPRawDataID])

create nonclustered index ncidx_wcaprawdata__WCAPRawDataID
on [archive].[WCAPRawData] ([WCAPRawDataID])

drop table if exists [UAT].[WCAPRawData]

create table [UAT].[WCAPRawData](
	[UATWCAPRawDataID]bigint identity(1,1) primary key,
	[ExcelRowNumber]	int					null,
	[HypAcct]			nvarchar(255)		null,
	[GrpNon1]			nvarchar(255)		null,
	[GrpNon2]			nvarchar(255)		null,
	[GrpNon3]			nvarchar(255)		null,
	[GrpNon4]			nvarchar(255)		null,
	[ICPNone]			nvarchar(255)		null,
	[G_Blank]			nvarchar(255)		null,
	[KPI]					nvarchar(255)		null,
	[I_Blank]			nvarchar(255)		null,
	[Jan2024]			nvarchar(255)		null,
	[Feb2024]			nvarchar(255)		null,
	[Mar2024]			nvarchar(255)		null,
	[Apr2024]			nvarchar(255)		null,
	[May2024]			nvarchar(255)		null,
	[Jun2024]			nvarchar(255)		null,
	[Jul2024]			nvarchar(255)		null,
	[Aug2024]			nvarchar(255)		null,
	[Sep2024]			nvarchar(255)		null,
	[Oct2024]			nvarchar(255)		null,
	[Nov2024]			nvarchar(255)		null,
	[Dec2024]			nvarchar(255)		null,
	[Jan2025]			nvarchar(255)		null,
	[Feb2025]			nvarchar(255)		null,
	[Mar2025]			nvarchar(255)		null,
	[Apr2025]			nvarchar(255)		null,
	[May2025]			nvarchar(255)		null,
	[Jun2025]			nvarchar(255)		null,
	[Jul2025]			nvarchar(255)		null,
	[Aug2025]			nvarchar(255)		null,
	[Sep2025]			nvarchar(255)		null,
	[Oct2025]			nvarchar(255)		null,
	[Nov2025]			nvarchar(255)		null,
	[Dec2025]			nvarchar(255)		null,
	[Jan2026]			nvarchar(255)		null,
	[Feb2026]			nvarchar(255)		null,
	[Mar2026]			nvarchar(255)		null,
	[Apr2026]			nvarchar(255)		null,
	[May2026]			nvarchar(255)		null,
	[Jun2026]			nvarchar(255)		null,
	[Jul2026]			nvarchar(255)		null,
	[Aug2026]			nvarchar(255)		null,
	[Sep2026]			nvarchar(255)		null,
	[Oct2026]			nvarchar(255)		null,
	[Nov2026]			nvarchar(255)		null,
	[Dec2026]			nvarchar(255)		null,
	[Jan2027]			nvarchar(255)		null,
	[Feb2027]			nvarchar(255)		null,
	[Mar2027]			nvarchar(255)		null,
	[Apr2027]			nvarchar(255)		null,
	[May2027]			nvarchar(255)		null,
	[Jun2027]			nvarchar(255)		null,
	[Jul2027]			nvarchar(255)		null,
	[Aug2027]			nvarchar(255)		null,
	[Sep2027]			nvarchar(255)		null,
	[Oct2027]			nvarchar(255)		null,
	[Nov2027]			nvarchar(255)		null,
	[Dec2027]			nvarchar(255)		null,
	[LoadDateTime]		datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_wcaprawdata_unique_uatwcaprawdataid
on [UAT].[WCAPRawData] ([UATWCAPRawDataID])

