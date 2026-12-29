set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[MiningTran]
create table [pending].[MiningTran](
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
on [pending].[MiningTran] ([MiningTranID])

create nonclustered index incx_miningtran_trandate
on [pending].[MiningTran] ([TranDate])

create nonclustered index incx_miningtran_miningdate
on [pending].[MiningTran] ([MiningDate])

create nonclustered index incx_miningtran_companyid
on [pending].[MiningTran] ([CompanyID])

create nonclustered index incx_miningtran_businessunitid
on [pending].[MiningTran] ([BusinessUnitID])

create nonclustered index incx_miningtran_scenarioid
on [pending].[MiningTran] ([ScenarioID])

create nonclustered index incx_miningtran_unitofmeasureid
on [pending].[MiningTran] ([UnitOfMeasureID])

create nonclustered index incx_miningtran_kpi
on [pending].[MiningTran] ([KPIID])

create nonclustered index incx_miningtran_businesskey
on [pending].[MiningTran] ([BusinessKey])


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
--from [pending].[MiningTran]


--insert into [pending].[MiningTran](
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

