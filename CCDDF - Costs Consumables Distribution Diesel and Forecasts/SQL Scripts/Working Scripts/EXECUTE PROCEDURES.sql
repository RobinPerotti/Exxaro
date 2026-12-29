declare	@FinancialYear		int,
			@FromPeriod			int,
			@ToPeriod			int,
			@Scenarios			nvarchar(1) = 'C',
			@NoOfMonths			int

select	@NoOfMonths			=	NoOfMonths
from		[dbo].[SourceTables] (nolock)
where		SourceTableName	=	'DistributionRawData'
  and		LoadType				=	2

select	@FinancialYear		=	year(GetDate()),
			@FromPeriod			=	(month(getdate()) + @NoOfMonths),
			@ToPeriod			=	month(getdate())

exec [fact].[CCDDF_Cont_Sync_ReInsert_01_Cost] @Scenarios, @FinancialYear, @FromPeriod, @ToPeriod