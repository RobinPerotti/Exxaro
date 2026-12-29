set ansi_nulls on
go

set quoted_identifier on
go
--drop table [pending].[QualitiesTran]
create table [pending].[QualitiesTran](
	[QualitiesTranID]		bigint identity(1,1) primary key,
	[TranDate]					datetime			not null,
	[RBCTDestinationDate]	datetime			not null,
	[CompanyID]					bigint			not null,
	[BusinessUnitID]			bigint			not null,
	[CategoryID]				bigint			not null,
	[TrainNo]					nvarchar(100)	not null,
	[Ash]							decimal(28, 2)	default 0,
	[Sulphur]					decimal(28, 2)	default 0,
	[TotalMoisture]			decimal(28, 2)	default 0,
	[CV]							decimal(28, 2)	default 0,
	[LoadDateTime]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_qualitiestran_unique_qualitiestranid
on [pending].[QualitiesTran] ([QualitiesTranID])

create nonclustered index incx_qualitiestran_trandate
on [pending].[QualitiesTran] ([TranDate])

create nonclustered index incx_qualitiestran_rbctdestinationdate
on [pending].[QualitiesTran] ([RBCTDestinationDate])

create nonclustered index incx_qualitiestran_companyid
on [pending].[QualitiesTran] ([CompanyID])

create nonclustered index incx_qualitiestran_businessunitid
on [pending].[QualitiesTran] ([BusinessUnitID])

create nonclustered index incx_qualitiestran_categoryid
on [pending].[QualitiesTran] ([CategoryID])

create nonclustered index incx_qualitiestran_trainno
on [pending].[QualitiesTran] ([TrainNo])



--select		[RBCTDestinationDate] [TranDate]				
--				,[RBCTDestinationDate]
--				,[CompanyID]				
--				,[BusinessUnitID]		
--				,[CategoryID]			
--				,[TrainNo]				
--				,[Ash]						
--				,[Sulphur]				
--				,[TotalMoisture]		
--				,[CV]						
--				,[LoadDateTime]	
--into #Qual
--from	[pending].[QualitiesTran]


--insert into [pending].[QualitiesTran] (
--			[TranDate]				
--				,[RBCTDestinationDate]
--				,[CompanyID]				
--				,[BusinessUnitID]		
--				,[CategoryID]			
--				,[TrainNo]				
--				,[Ash]						
--				,[Sulphur]				
--				,[TotalMoisture]		
--				,[CV]						
--				,[LoadDateTime])
--select [TranDate]				
--				,[RBCTDestinationDate]
--				,[CompanyID]				
--				,[BusinessUnitID]		
--				,[CategoryID]			
--				,[TrainNo]				
--				,[Ash]						
--				,[Sulphur]				
--				,[TotalMoisture]		
--				,[CV]						
--				,[LoadDateTime]
--from #Qual


