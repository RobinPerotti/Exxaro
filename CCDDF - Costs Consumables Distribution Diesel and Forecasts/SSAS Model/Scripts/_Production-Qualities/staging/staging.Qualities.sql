set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[Qualities]
create table [staging].[Qualities](
	[QualitiesID]				bigint identity(1,1) primary key,
	[RBCTDestinationDate]	datetime			not null,
	[BU]							nvarchar(100)	not null,
	[Category]					nvarchar(100)	not null,
	[TrainNo]					nvarchar(100)	not null,
	[Ash]							float				null,
	[Sulphur]					float				null,
	[TotalMoisture]			float				null,
	[CV]							float				null,
	[LoadDateTime]				datetime			default getdate()
) on [PRIMARY]
go

create unique index idx_qualities_unique_qualitiesid
on [staging].[Qualities] ([QualitiesID])

create nonclustered index incx_qualities_rbctdestinationdate
on [staging].[Qualities] ([RBCTDestinationDate])

create nonclustered index incx_qualities_bu
on [staging].[Qualities] ([BU])

create nonclustered index incx_qualities_category
on [staging].[Qualities] ([Category])

create nonclustered index incx_qualities_trainno
on [staging].[Qualities] ([TrainNo])

--select [RBCTDestinationDate]	
--	   ,[BU]					
--	   ,[Category]				
--	   ,[TrainNo]				
--	   ,[Ash]					
--	   ,[Sulphur]				
--	   ,[TotalMoisture]			
--	   ,[CV]					
--	   ,[LoadDateTime]			
--into #Qual
--from [staging].[Qualities]


--insert into [staging].[Qualities] (
--[RBCTDestinationDate]	
--	   ,[BU]					
--	   ,[Category]				
--	   ,[TrainNo]				
--	   ,[Ash]					
--	   ,[Sulphur]				
--	   ,[TotalMoisture]			
--	   ,[CV]					
--	   ,[LoadDateTime])
--select [RBCTDestinationDate]	
--	   ,[BU]					
--	   ,[Category]				
--	   ,[TrainNo]				
--	   ,[Ash]					
--	   ,[Sulphur]				
--	   ,[TotalMoisture]			
--	   ,[CV]					
--	   ,[LoadDateTime]			
--from #Qual