set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[ROCERawData]
create table [staging].[ROCERawData](
	[ROCERawDataID]		bigint identity(1,1) primary key,
	[ExcelRowNumber]	int				null,
	[KPI]				nvarchar(255)	null,					--A				  [KPI]
	[Jan2024]			nvarchar(255)	null,					--B				  [Jan2024]
	[Feb2024]			nvarchar(255)	null,					--C				  [Feb2024]
	[Mar2024]			nvarchar(255)	null,					--D				  [Mar2024]
	[Apr2024]			nvarchar(255)	null,					--E				  [Apr2024]
	[May2024]			nvarchar(255)	null,					--F				  [May2024]
	[Jun2024]			nvarchar(255)	null,					--G				  [Jun2024]
	[Jul2024]			nvarchar(255)	null,					--H				  [Jul2024]
	[Aug2024]			nvarchar(255)	null,					--I				  [Aug2024]
	[Sep2024]			nvarchar(255)	null,					--J				  [Sep2024]
	[Oct2024]			nvarchar(255)	null,					--K				  [Oct2024]
	[Nov2024]			nvarchar(255)	null,					--L				  [Nov2024]
	[Dec2024]			nvarchar(255)	null,					--M				  [Dec2024]
	[Jan2025]			nvarchar(255)	null,					--N				  [Jan2025]
	[Feb2025]			nvarchar(255)	null,					--O				  [Feb2025]
	[Mar2025]			nvarchar(255)	null,					--P				  [Mar2025]
	[Apr2025]			nvarchar(255)	null,					--Q				  [Apr2025]
	[May2025]			nvarchar(255)	null,					--R				  [May2025]
	[Jun2025]			nvarchar(255)	null,					--S				  [Jun2025]
	[Jul2025]			nvarchar(255)	null,					--T				  [Jul2025]
	[Aug2025]			nvarchar(255)	null,					--U				  [Aug2025]
	[Sep2025]			nvarchar(255)	null,					--V				  [Sep2025]
	[Oct2025]			nvarchar(255)	null,					--W				  [Oct2025]
	[Nov2025]			nvarchar(255)	null,					--X				  [Nov2025]
	[Dec2025]			nvarchar(255)	null,					--Y				  [Dec2025]
	[Jan2026]			nvarchar(255)	null,					--Z				  [Jan2026]
	[Feb2026]			nvarchar(255)	null,					--AA			  [Feb2026]
	[Mar2026]			nvarchar(255)	null,					--AB			  [Mar2026]
	[Apr2026]			nvarchar(255)	null,					--AC			  [Apr2026]
	[May2026]			nvarchar(255)	null,					--AD			  [May2026]
	[Jun2026]			nvarchar(255)	null,					--AE			  [Jun2026]
	[Jul2026]			nvarchar(255)	null,					--AF			  [Jul2026]
	[Aug2026]			nvarchar(255)	null,					--AG			  [Aug2026]
	[Sep2026]			nvarchar(255)	null,					--AH			  [Sep2026]
	[Oct2026]			nvarchar(255)	null,					--AI			  [Oct2026]
	[Nov2026]			nvarchar(255)	null,					--AJ			  [Nov2026]
	[Dec2026]			nvarchar(255)	null,					--AK			  [Dec2026]
	[Jan2027]			nvarchar(255)	null,					--AL			  [Jan2027]
	[Feb2027]			nvarchar(255)	null,					--AM			  [Feb2027]
	[Mar2027]			nvarchar(255)	null,					--AN			  [Mar2027]
	[Apr2027]			nvarchar(255)	null,					--AO			  [Apr2027]
	[May2027]			nvarchar(255)	null,					--AP			  [May2027]
	[Jun2027]			nvarchar(255)	null,					--AQ			  [Jun2027]
	[Jul2027]			nvarchar(255)	null,					--AR			  [Jul2027]
	[Aug2027]			nvarchar(255)	null,					--AS			  [Aug2027]
	[Sep2027]			nvarchar(255)	null,					--AT			  [Sep2027]
	[Oct2027]			nvarchar(255)	null,					--AU			  [Oct2027]
	[Nov2027]			nvarchar(255)	null,					--AV			  [Nov2027]
	[Dec2027]			nvarchar(255)	null,					--AW			  [Dec2027]
	[AcctGrp]			nvarchar(255)	null,					--AX			  [AcctGrp]
	[CoreNon]			nvarchar(255)	null,					--AY			  [CoreNon]
	[NotUsed]			nvarchar(255)	null,					--AZ			  [NotUsed]
	[LoadDate]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_rocerawdata_unique_rocerawdataid
on [staging].[ROCERawData] ([ROCERawDataID])

create nonclustered index incx_rocerawdata_excelrownumber
on [staging].[ROCERawData] ([ExcelRowNumber])