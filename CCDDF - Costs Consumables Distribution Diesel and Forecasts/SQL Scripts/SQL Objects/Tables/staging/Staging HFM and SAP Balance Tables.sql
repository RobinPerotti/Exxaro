set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[HFMBalances](
	[HFMBalanceID]					bigint identity(1,1) primary key,
	[CompanyCode]					nvarchar(255)		null,
	[BusinessUnitCode]			nvarchar(255)		null,
	[BusinessUnit]					nvarchar(255)		null,
	[FinancialYear]				int					null,
	[FinancialPeriod]				int					null,
	[PeriodRef]						int					null,
	[Scenario]						nvarchar(255)		null,
	[HFMRowNo]						int					null,
	[CostElementNumericCode]	nvarchar(255)		null,
	[CostElementCode]				nvarchar(255)		null,
	[CostElementName]				nvarchar(255)		null,
	[HFMAmount]						decimal(25,2)		default 0,
	[LoadDateTime]					datetime				default getdate()
	) on [PRIMARY]
go

create unique index idx_hfmbalances_unique_hfmbalanceid
on [staging].[HFMBalances] ([HFMBalanceID])																									
																										
create nonclustered index incx_hfmbalances_financialyear 			
on [staging].[HFMBalances]([FinancialYear])	

create nonclustered index incx_hfmbalances_financialperiod 			
on [staging].[HFMBalances]([FinancialPeriod])	

create nonclustered index incx_hfmbalances_costelementcode			
on [staging].[HFMBalances]([CostElementCode])	

set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[SAPBalances](
	[SAPBalanceID]					bigint identity(1,1) primary key,
	[CompanyCode]					nvarchar(255)		null,
	[BusinessUnitCode]			nvarchar(255)		null,
	[BusinessUnit]					nvarchar(255)		null,
	[FinancialYear]				int					null,
	[FinancialPeriod]				int					null,
	[PeriodRef]						int					null,
	[Scenario]						nvarchar(255)		null,
	[HFMRowNo]						int					null,
	[CostElementCode]				nvarchar(255)		null,
	[CostElementName]				nvarchar(255)		null,
	[SAPAmount]						decimal(25,2)		default 0,
	[LoadDateTime]					datetime				default getdate()
	) on [PRIMARY]
go

create unique index idx_sapbalances_unique_sapbalanceid
on [staging].[SAPBalances] ([SAPBalanceID])																									
																										
create nonclustered index incx_sapbalances_financialyear 			
on [staging].[SAPBalances]([FinancialYear])	

create nonclustered index incx_sapbalances_financialperiod 			
on [staging].[SAPBalances]([FinancialPeriod])	

create nonclustered index incx_sapbalances_costelementcode			
on [staging].[SAPBalances]([CostElementCode])	