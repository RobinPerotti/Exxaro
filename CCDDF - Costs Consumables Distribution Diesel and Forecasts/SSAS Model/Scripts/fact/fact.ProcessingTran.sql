set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ProcessingTran]
create table [fact].[ProcessingTran](
	[ProcessingTranID]	bigint identity(1,1) primary key,
	[TranDate]			datetime			not null,
	[ProcessingDate]	datetime			not null,
	[CompanyID]			bigint			not null,
	[BusinessUnitID]	bigint			not null,
	[ProductID]			bigint			not null,
	[ScenarioID]		bigint			not null,
	[UnitOfMeasureID]	bigint			not null,
	[Amount]				decimal(28, 2)	default 0,
	[Quantity]			decimal(28, 2)	default 0,
	[BusinessKey]		nvarchar(100)	NOT NULL,
	[LoadDate]			datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_processingtran_unique_processingtranid
on [fact].[ProcessingTran] ([ProcessingTranID])

create nonclustered index incx_processingtran_trandate
on [fact].[ProcessingTran] ([TranDate])

create nonclustered index incx_processingtran_processingdate
on [fact].[ProcessingTran] ([ProcessingDate])

create nonclustered index incx_processingtran_companyid
on [fact].[ProcessingTran] ([CompanyID])

create nonclustered index incx_processingtran_businessunitid
on [fact].[ProcessingTran] ([BusinessUnitID])

create nonclustered index incx_processingtran_productid
on [fact].[ProcessingTran] ([ProductID])

create nonclustered index incx_processingtran_scenarioid
on [fact].[ProcessingTran] ([ScenarioID])

create nonclustered index incx_processingtran_unitofmeasureid
on [fact].[ProcessingTran] ([UnitOfMeasureID])

create nonclustered index incx_processingtran_businesskey
on [fact].[ProcessingTran] ([BusinessKey])
