go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dbo].[SourceTables]
create table	[dbo].[SourceTables]	(
				[SourceTablesID]			bigint identity(1,1) primary key,
				[ProcessGroup]				nvarchar(100)	not null,
				[Process]					nvarchar(100)	not null,
				[ExtractTransformLoad]	nvarchar(50)	null,
				[PackageName]				nvarchar(100)	null,
				[SourceSystem]				nvarchar(100)	null,
				[SourceServer]				nvarchar(100)	null,
				[SourceSchema]				nvarchar(100)	null,
				[SourceTableName]			nvarchar(100)	not null,
				[StagingSchema]			nvarchar(100)	null,
				[StagingTableName]		nvarchar(100)	null,
				[StagingDateColumn]		nvarchar(100)	null,
				[PendingSchema]			nvarchar(100)	null,
				[PendingTableName]		nvarchar(100)	null,
				[PendingDateColumn]		nvarchar(100)	null,
				[Fact/DimSchema]			nvarchar(100)	null,
				[Fact/DimTableName]		nvarchar(100)	null,
				[Fact/DimDateColumn]		nvarchar(100)	null,
				[LoadType]					int				default 1,	-- 1 - Truncate and Load, 2 - Reload Last @NoOfMonths, 3 - Incremental, 4 - Static
				[NoOfMonths]				int				default 0,	-- -3 - 3 months back (etc) -99 - Reload all, 0 - No Reload
				[FromDate]					datetime			null,
				[IsDim]						bit				default 0,
				[IsFact]						bit				default 0,
				[ProcessStatus]			int				default 0,	-- 0 - Idle, 1 - Source To Staging, 2 - Staging to Pending/Dim/Fact, 3 - Complete
				[ProcessLogID]				bigint			null,
				[ProcessLogStepID]		bigint			null,
				[WatermarkColumnName]	nvarchar(255)	null,
				[WatermarkColumnType]	nvarchar(255)	null,
				[Watermark]					nvarchar(max)	null,
				[LoadDateTime]				datetime			default getdate(),
												) on [PRIMARY]
go

create unique index idx_sourcetables_unique_sourcetablesid
on [dbo].[SourceTables] ([SourceTablesID])

create nonclustered index incx_sourcetables_processgroup
on [dbo].[SourceTables] ([ProcessGroup])

create nonclustered index incx_sourcetables_process
on [dbo].[SourceTables] ([Process])

create nonclustered index incx_sourcetables_extracttransformload
on [dbo].[SourceTables] ([ExtractTransformLoad])

create nonclustered index incx_sourcetables_packagename
on [dbo].[SourceTables] ([PackageName])

create nonclustered index incx_sourcetables_sourcetablename
on [dbo].[SourceTables] ([SourceTableName])

create nonclustered index incx_sourcetables_stagingtablename
on [dbo].[SourceTables] ([StagingTableName])

--select					[ProcessGroup]				
--							,[Process]					
--							,[ExtractTransformLoad]	
--							,[PackageName]				
--							,[SourceSystem]				
--							,[SourceServer]				
--							,[SourceSchema]				
--							,[SourceTableName]			
--							,[StagingSchema]			
--							,[StagingTableName]		
--							,[StagingDateColumn]		
--							,[PendingSchema]			
--							,[PendingTableName]		
--							,[PendingDateColumn]		
--							,[Fact/DimSchema]			
--							,[Fact/DimTableName]		
--							,[Fact/DimDateColumn]		
--							,[LoadType]					
--							,[NoOfMonths]				
--							,[FromDate]					
--							,[IsDim]						
--							,[IsFact]						
--							,0 [ProcessStatus]			
--							,[ProcessLogID]				
--							,[ProcessLogStepID]		
--							,[WatermarkColumnName]	
--							,[WatermarkColumnType]	
--							,[Watermark]					
--							,[LoadDateTime]	
--into						#Source							
--from						[dbo].[SourceTables] (nolock)

--insert into				dbo.SourceTables (
--							[ProcessGroup]				
--							,[Process]					
--							,[ExtractTransformLoad]	
--							,[PackageName]				
--							,[SourceSystem]				
--							,[SourceServer]				
--							,[SourceSchema]				
--							,[SourceTableName]			
--							,[StagingSchema]			
--							,[StagingTableName]		
--							,[StagingDateColumn]		
--							,[PendingSchema]			
--							,[PendingTableName]		
--							,[PendingDateColumn]		
--							,[Fact/DimSchema]			
--							,[Fact/DimTableName]		
--							,[Fact/DimDateColumn]		
--							,[LoadType]					
--							,[NoOfMonths]				
--							,[FromDate]					
--							,[IsDim]						
--							,[IsFact]						
--							,[ProcessStatus]			
--							,[ProcessLogID]				
--							,[ProcessLogStepID]		
--							,[WatermarkColumnName]	
--							,[WatermarkColumnType]	
--							,[Watermark]					
--							,[LoadDateTime])
--select					[ProcessGroup]				
--							,[Process]					
--							,[ExtractTransformLoad]	
--							,[PackageName]				
--							,[SourceSystem]				
--							,[SourceServer]				
--							,[SourceSchema]				
--							,[SourceTableName]			
--							,[StagingSchema]			
--							,[StagingTableName]		
--							,[StagingDateColumn]		
--							,[PendingSchema]			
--							,[PendingTableName]		
--							,[PendingDateColumn]		
--							,[Fact/DimSchema]			
--							,[Fact/DimTableName]		
--							,[Fact/DimDateColumn]		
--							,[LoadType]					
--							,[NoOfMonths]				
--							,[FromDate]					
--							,[IsDim]						
--							,[IsFact]						
--							,0 [ProcessStatus]			
--							,[ProcessLogID]				
--							,[ProcessLogStepID]		
--							,[WatermarkColumnName]	
--							,[WatermarkColumnType]	
--							,[Watermark]					
--							,[LoadDateTime]	
--from						#Source	



--select	[ProcessGroup]													[ProcessGroup]				
--			,[Process]														[Process]					
--			,'SSIS'															[ExtractTransformLoad]	
--			,case when [LoadType] = 2 then concat('Continuous Sync - ',[SourceTableName])
--					when [LoadType] = 1 then concat('Full Load - ',[SourceTableName])
--					else null end											[PackageName]
--			,[SourceSystem]												[SourceSystem]								
--			,[SourceServer]												[SourceServer]				
--			,[SourceSchema]												[SourceSchema]				
--			,[SourceTableName]											[SourceTableName]			
--			,[StagingSchema]												[StagingSchema]			
--			,[StagingTableName]											[StagingTableName]		
--			,[StagingDateColumn]											[StagingDateColumn]		
--			,[PendingSchema]												[PendingSchema]			
--			,[PendingTableName]											[PendingTableName]		
--			,[PendingDateColumn]											[PendingDateColumn]		
--			,[DestinationSchema]											[Fact/DimSchema]			
--			,[DestinationTableName]										[Fact/DimTableName]		
--			,[DestinationDateColumn]									[Fact/DimDateColumn]		
--			,[LoadType]														[LoadType]					
--			,[NoOfMonths]													[NoOfMonths]				
--			,case when [LoadType] = 2 then '2026-07-31'
--					when [LoadType] = 1 then '1900-01-01'
--					else null end											[FromDate]
--			,[IsDim]															[IsDim]										
--			,[IsFact]														[IsFact]						
--			,[ProcessID]													[ProcessLogID]				
--			,[StepID]														[ProcessLogStepID]
--			,null																[WatermarkColumnName]
--			,null																[WatermarkColumnType]
--			,null																[Watermark]				
--			,[LoadDate]														[LoadDateTime]	
--into		#ST			
--from     [dbo].[SourceTables] (nolock)

--insert into dbo.SourceTables (
--				[ProcessGroup]																				
--				,[Process]					
--				,[ExtractTransformLoad]	
--				,[PackageName]				
--				,[SourceSystem]				
--				,[SourceServer]				
--				,[SourceSchema]				
--				,[SourceTableName]			
--				,[StagingSchema]			
--				,[StagingTableName]		
--				,[StagingDateColumn]		
--				,[PendingSchema]			
--				,[PendingTableName]		
--				,[PendingDateColumn]		
--				,[Fact/DimSchema]			
--				,[Fact/DimTableName]		
--				,[Fact/DimDateColumn]		
--				,[LoadType]					
--				,[NoOfMonths]				
--				,[FromDate]					
--				,[IsDim]						
--				,[IsFact]						
--				,[ProcessLogID]				
--				,[ProcessLogStepID]		
--				,[WatermarkColumnName]	
--				,[WatermarkColumnType]	
--				,[Watermark]					
--				,[LoadDateTime])
--select		[ProcessGroup]																				
--				,[Process]					
--				,[ExtractTransformLoad]	
--				,[PackageName]				
--				,[SourceSystem]				
--				,[SourceServer]				
--				,[SourceSchema]				
--				,[SourceTableName]			
--				,[StagingSchema]			
--				,[StagingTableName]		
--				,[StagingDateColumn]		
--				,[PendingSchema]			
--				,[PendingTableName]		
--				,[PendingDateColumn]		
--				,[Fact/DimSchema]			
--				,[Fact/DimTableName]		
--				,[Fact/DimDateColumn]		
--				,[LoadType]					
--				,[NoOfMonths]				
--				,[FromDate]					
--				,[IsDim]						
--				,[IsFact]						
--				,[ProcessLogID]				
--				,[ProcessLogStepID]		
--				,[WatermarkColumnName]	
--				,[WatermarkColumnType]	
--				,[Watermark]					
--				,[LoadDateTime]
--from			#ST				