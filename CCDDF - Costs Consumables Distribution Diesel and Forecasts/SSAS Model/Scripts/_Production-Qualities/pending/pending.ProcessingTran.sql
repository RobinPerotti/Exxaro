set ansi_nulls on
go

set quoted_identifier on
go
-- drop table [pending].[ProcessingTran]
create table [pending].[ProcessingTran](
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
	[LoadDate]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_processingtran_unique_processingtranid
on [pending].[ProcessingTran] ([ProcessingTranID])

create nonclustered index incx_processingtran_trandate
on [pending].[ProcessingTran] ([TranDate])

create nonclustered index incx_processingtran_processingdate
on [pending].[ProcessingTran] ([ProcessingDate])

create nonclustered index incx_processingtran_companyid
on [pending].[ProcessingTran] ([CompanyID])

create nonclustered index incx_processingtran_businessunitid
on [pending].[ProcessingTran] ([BusinessUnitID])

create nonclustered index incx_processingtran_productid
on [pending].[ProcessingTran] ([ProductID])

create nonclustered index incx_processingtran_scenarioid
on [pending].[ProcessingTran] ([ScenarioID])

create nonclustered index incx_processingtran_unitofmeasureid
on [pending].[ProcessingTran] ([UnitOfMeasureID])

create nonclustered index incx_processingtran_businesskey
on [pending].[ProcessingTran] ([BusinessKey])
