set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[DocumentTran](
	[DocumentID]               bigint identity(1,1) primary key,
	[DocumentNumber]           nvarchar(20)	not null,
	[DocumentDate]             datetime			null,
	[Client]                   nvarchar(3)		null,
	[ControllingArea]          nvarchar(4)		null,
	[LedgerNumber]             nvarchar(2)		null,
	[FunctionalArea]           nvarchar(16)	null,
	[ValueTypeCode]            nvarchar(2)		null,
	[TranDetVersion]           nvarchar(3)		null,
	[BusinessTransaction]      nvarchar(4)		null,
	[ValueTypeReporting]       nvarchar(3)		null,
	[MeasureTypeReporting]     nvarchar(6)		null,
	[ValueTypeDetailReporting]	nvarchar(2)		null,
	[StatisticsID]             nvarchar(1)		null,
	[ValuationView]            nvarchar(1)		null,
	[DebitCredit]              nvarchar(1)		null,
	[DebitType]                nvarchar(1)		null,
	[Segment]                  nvarchar(10)	null,
	[Fund]                     nvarchar(10)	null,
	[Grant]                    nvarchar(20)	null,
	[BudgetPeriod]             nvarchar(10)	null,
	[PeriodBlock]              int				null,
	[GLAccount]                nvarchar(20)	null,
	[ProcessingDate]           nvarchar(10)	null,
	[SystemDate]               nvarchar(10)	null,
	[LoadDate]                 datetime			default getdate(),
) on [PRIMARY]
go
