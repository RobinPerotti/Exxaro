set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[Document](
			[DocumentID]				  bigint identity(1,1) primary key,
			[DocumentNumber]			  nvarchar(20)		not null,			
			[DocumentDate]				  datetime			null,			 
			[Client]					  nvarchar(3)		null,
			[ControllingArea]			  nvarchar(4)		null,
			[LedgerNumber]				  nvarchar(2)		null,
			[FunctionalArea]			  nvarchar(16)		null,
			[ValueTypeCode]				  nvarchar(2)		null,
			[TranDetVersion]			  nvarchar(3)		null,
			[BusinessTransaction]		  nvarchar(4)		null,
			[ValueTypeReporting]		  nvarchar(3)		null,
			[MeasureTypeReporting]		  nvarchar(6)		null,
			[ValueTypeDetailReporting]	  nvarchar(2)		null,
			[StatisticsID]				  nvarchar(1)		null,
			[ValuationView]				  nvarchar(1)		null,
			[DebitCredit]				  nvarchar(1)		null,
			[DebitType]					  nvarchar(1)		null,
			[Segment]					  nvarchar(10)		null,
			[Fund]						  nvarchar(10)		null,
			[Grant]						  nvarchar(20)		null,
			[BudgetPeriod]				  nvarchar(10)		null,
			[PeriodBlock]				  int				null,
			[GLAccount]					  nvarchar(20)		null,
			[ProcessingDate]			  nvarchar(10)		null,
			[SystemDate]				  nvarchar(10)		null,
			[LoadDate]					  datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_fact_document_unique_documentid 
on [fact].[Document] ([DocumentID])

create nonclustered index incx_fact_document_documentnumber 
on [fact].[Document] ([DocumentNumber])

create nonclustered index incx_fact_document_document_date
on [fact].[Document] ([DocumentDate])

create nonclustered index incx_fact_document_processing_date
on [fact].[Document] ([ProcessingDate])

create nonclustered index incx_fact_document_system_date
on [fact].[Document] ([SystemDate])

create nonclustered index incx_fact_document_gl_account
on [fact].[Document] ([GLAccount])



	
	
	
	
	