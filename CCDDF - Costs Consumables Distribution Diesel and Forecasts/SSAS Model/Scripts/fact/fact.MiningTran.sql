set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[MiningTran]
create table [fact].[MiningTran](
	[MiningTranID]		bigint identity(1,1) primary key,
	[TranDate]			datetime				not null,
	[MiningDate]		datetime				not null,
	[CompanyID]			bigint				not null,
	[BusinessUnitID]	bigint				not null,
	[ScenarioID]		bigint				not null,
	[UnitOfMeasureID]	bigint				not null,
	[KPIID]				bigint				not null,
	[BusinessKey]		nvarchar(100)		not null,
	[Amount]				decimal(18, 2)		default 0,
	[LoadDate]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_miningtran_unique_miningtranid
on [fact].[MiningTran] ([MiningTranID])

create nonclustered index incx_miningtran_trandate
on [fact].[MiningTran] ([TranDate])

create nonclustered index incx_miningtran_miningdate
on [fact].[MiningTran] ([MiningDate])

create nonclustered index incx_miningtran_companyid
on [fact].[MiningTran] ([CompanyID])

create nonclustered index incx_miningtran_businessunitid
on [fact].[MiningTran] ([BusinessUnitID])

create nonclustered index incx_miningtran_scenarioid
on [fact].[MiningTran] ([ScenarioID])

create nonclustered index incx_miningtran_unitofmeasureid
on [fact].[MiningTran] ([UnitOfMeasureID])

create nonclustered index incx_miningtran_kpi
on [fact].[MiningTran] ([KPIID])

create nonclustered index incx_miningtran_businesskey
on [fact].[MiningTran] ([BusinessKey])


--select	[MiningDate] [TranDate]			
--			,[MiningDate]		
--			,[CompanyID]			
--			,[BusinessUnitID]	
--			,[ScenarioID]		
--			,[UnitOfMeasureID]	
--			,[KPIID]				
--			,[BusinessKey]		
--			,[Amount]				
--			,[LoadDate]		
--into #MM
--from [fact].[MiningTran]


--insert into [fact].[MiningTran](
--				[TranDate]			
--			,[MiningDate]		
--			,[CompanyID]			
--			,[BusinessUnitID]	
--			,[ScenarioID]		
--			,[UnitOfMeasureID]	
--			,[KPIID]				
--			,[BusinessKey]		
--			,[Amount]				
--			,[LoadDate]	)
--select		[TranDate]			
--			,[MiningDate]		
--			,[CompanyID]			
--			,[BusinessUnitID]	
--			,[ScenarioID]		
--			,[UnitOfMeasureID]	
--			,[KPIID]				
--			,[BusinessKey]		
--			,[Amount]				
--			,[LoadDate]	
--from #MM

