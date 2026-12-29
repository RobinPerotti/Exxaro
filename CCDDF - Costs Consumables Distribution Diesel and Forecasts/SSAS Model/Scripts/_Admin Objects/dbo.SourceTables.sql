set ansi_nulls on
go

set quoted_identifier on
go
--drop table if exists [dbo].[SourceTables]
create table [dbo].[SourceTables]
						(
						[SourceTablesID]				bigint identity(1,1) primary key,
						[Function]						nvarchar(50)		not null,
						[SourceSystem]					nvarchar(255)		not null,
						[SourceServer]             nvarchar(255)		null,
                  [SourceSchema]				   nvarchar(255)		null,
                  [SourceTableName]				nvarchar(255)		not null,
						[DestinationServer]        nvarchar(255)		null,
						[StagingSchema]				nvarchar(255)		null,
						[StagingTableName]			nvarchar(255)		null,
						[StagingDateColumn]			nvarchar(255)		null,
						[StagingRowCount]				int					default 0,
						[PendingSchema]				nvarchar(100)		null,
						[PendingTableName]			nvarchar(100)		null,
						[PendingDateColumn]			nvarchar(100)		null,
						[PendingRowCount]				int					default 0,
						[DestinationSchema]			nvarchar(100)		null,
						[DestinationTableName]		nvarchar(100)		null,
						[DestinationDateColumn]		nvarchar(100)		null,
						[DestinationRowCount]		int					default 0,
						[LoadType]						int					default 0,	--	0 - Not Set, 1 - Full Load, 2 - PartialLoad, 3 - Incremental
						[IsDim]							bit					default 0,	--	}	Can be Eithet Dim (Dimension) or Fact
						[IsFact]							bit					default 0,	--	}	Can be Eithet Dim (Dimension) or Fact
						[IsStatic]						bit					default 0, -- Static Table is not Re Loaded
                  [ApprovedUser]				   nvarchar(255)		null,			-- If not Physically Approve by A User will be set to "System"
						[ApprovedDate]				   datetime				null,			-- If not Physically Approve by A User Will be Set to Approved at Month End
						[NoOfMonths]					int					default 0,	--	Number of Months to be Replaced On Partial Load.
						[ReloadFromDate]				datetime				null,			-- Beginning date for transactions to be loaded from (Usually First Day of three Months Before today)
						[ReloadToDate]					datetime				null,			-- Last date for transactions to be loaded to (Usually last day of the Month of todays date)
						[PendingFromDate]				datetime				null,
						[PendingToDate]				datetime				null,
						[LastExecution]				datetime				null,
						[WatermarkColumn]				nvarchar(255)		null,
						[WatermarkLastText]			nvarchar(1000)		null,
						[WatermarkLastDate]			datetime				null,
						[WatermarkLastBigInt]		bigint				null,
						[ProcessStatus]				int					default 0,	-- -1 - Between Stages, 0 - Not Running, 1 - In Progress, 2 - Failed, 3 - Completed, 9 - Maintenance Completed
						[ProcessID]						bigint				default 0,	--	ID Column From the [dbo].[ProcessLog] Table 
						[StepID]							bigint				default 0,	--	ID Column From the [dbo].[ProcessLogStep] Table 
						[LoadDate]						datetime				default getdate(),
						) on [PRIMARY]
go

create unique index idx_sourcetables_unique_sourcetablesid
	on [dbo].[SourceTables] ([SourceTablesID])

create nonclustered index ncidx_sourcetables_function
	on [dbo].[SourceTables] ([Function])

create nonclustered index ncidx_sourcetables_sourcesystem
	on [dbo].[SourceTables] ([SourceSystem])

create nonclustered index ncidx_sourcetables_sourceserver
	on [dbo].[SourceTables] ([SourceServer])

create nonclustered index ncidx_sourcetables_sourceschema
	on [dbo].[SourceTables] ([SourceSchema])

create nonclustered index ncidx_sourcetables_sourcetablename
	on [dbo].[SourceTables] ([SourceTableName])

create nonclustered index ncidx_sourcetables_destinationserver
	on [dbo].[SourceTables] ([DestinationServer])

create nonclustered index ncidx_sourcetables_stagingtablename
	on [dbo].[SourceTables] ([StagingTableName])

create nonclustered index ncidx_sourcetables_pending_table_name	
	on [dbo].[SourceTables] ([PendingTableName])

create nonclustered index ncidx_sourcetables_destination_table_name
	on [dbo].[SourceTables] ([DestinationTableName])




--select				 [Function]						
--						,[SourceSystem]					
--						,null [SourceServer]             
--						,null [SourceSchema]				   
--						,[SourceTableName]				
--						,null [DestinationServer]        
--						,[StagingSchema]				
--						,[StagingTableName]			
--						,[StagingDateColumn]			
--						,[StagingRowCount]				
--						,[PendingSchema]				
--						,[PendingTableName]			
--						,[PendingDateColumn]			
--						,[PendingRowCount]				
--						,[DestinationSchema]			
--						,[DestinationTableName]		
--						,[DestinationDateColumn]		
--						,[DestinationRowCount]		
--						,[LoadType]						
--						,[IsDim]							
--						,[IsFact]							
--						,0 [IsStatic]            
--						,null [ApprovedUser]				   
--						,null [ApprovedDate]				   
--						,[NoOfMonths]					
--						,[ReloadFromDate]				
--						,[ReloadToDate]					
--						,[PendingFromDate]				
--						,[PendingToDate]				
--						,[LastExecution]				
--						,[WatermarkColumn]				
--						,[WatermarkLastText]			
--						,[WatermarkLastDate]			
--						,[WatermarkLastBigInt]		
--						,[ProcessStatus]				
--						,[ProcessID]						
--						,[StepID]							
--						,[LoadDate]						
--into #ST
--from	dbo.SourceTables

--insert into dbo.SourceTables ([Function]						
--						,[SourceSystem]					
--						,[SourceServer]             
--						,[SourceSchema]				   
--						,[SourceTableName]				
--						,[DestinationServer]        
--						,[StagingSchema]				
--						,[StagingTableName]			
--						,[StagingDateColumn]			
--						,[StagingRowCount]				
--						,[PendingSchema]				
--						,[PendingTableName]			
--						,[PendingDateColumn]			
--						,[PendingRowCount]				
--						,[DestinationSchema]			
--						,[DestinationTableName]		
--						,[DestinationDateColumn]		
--						,[DestinationRowCount]		
--						,[LoadType]						
--						,[IsDim]							
--						,[IsFact]							
--						,[IsStatic]            
--						,[ApprovedUser]				   
--						,[ApprovedDate]				   
--						,[NoOfMonths]					
--						,[ReloadFromDate]				
--						,[ReloadToDate]					
--						,[PendingFromDate]				
--						,[PendingToDate]				
--						,[LastExecution]				
--						,[WatermarkColumn]				
--						,[WatermarkLastText]			
--						,[WatermarkLastDate]			
--						,[WatermarkLastBigInt]		
--						,[ProcessStatus]				
--						,[ProcessID]						
--						,[StepID]							
--						,[LoadDate])
--select				 [Function]						
--						,[SourceSystem]					
--						,[SourceServer]             
--						,[SourceSchema]				   
--						,[SourceTableName]				
--						,[DestinationServer]        
--						,[StagingSchema]				
--						,[StagingTableName]			
--						,[StagingDateColumn]			
--						,[StagingRowCount]				
--						,[PendingSchema]				
--						,[PendingTableName]			
--						,[PendingDateColumn]			
--						,[PendingRowCount]				
--						,[DestinationSchema]			
--						,[DestinationTableName]		
--						,[DestinationDateColumn]		
--						,[DestinationRowCount]		
--						,[LoadType]						
--						,[IsDim]							
--						,[IsFact]							
--						,[IsStatic]            
--						,[ApprovedUser]				   
--						,[ApprovedDate]				   
--						,[NoOfMonths]					
--						,[ReloadFromDate]				
--						,[ReloadToDate]					
--						,[PendingFromDate]				
--						,[PendingToDate]				
--						,[LastExecution]				
--						,[WatermarkColumn]				
--						,[WatermarkLastText]			
--						,[WatermarkLastDate]			
--						,[WatermarkLastBigInt]		
--						,[ProcessStatus]				
--						,[ProcessID]						
--						,[StepID]							
--						,[LoadDate]						
--from #ST