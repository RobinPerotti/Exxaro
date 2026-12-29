set ansi_nulls on
go

set quoted_identifier on
go

create table  [dim].[Rebate](
					[RebateID]									bigint identity(1,1) primary key,
					[SK_Rebate]									bigint					not null,
					[SK_DimBusinessUnit]				bigint					not null,
					[RebatePercentage]					decimal(28,2)		default 0,
					[RebateActivity]						nvarchar(40)		null,
					[RebateLocation]						nvarchar(25)		null,
					[RebateHash]								varbinary(32)		null,
					[StartDate]									datetime				null,
					[EndDate]										datetime				null,
					[IsCurrent]									bit							null,
					[LoadDate]									datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_rebate_unique_rateid
on [dim].[Rebate] ([RebateID])

create nonclustered index incx_rebate_sk_rebate                              
on [dim].[Rebate] ([SK_Rebate]) 

create nonclustered index incx_rebate_sk_dimbusinessunit                       
on [dim].[Rebate] ([SK_DimBusinessUnit]) 
