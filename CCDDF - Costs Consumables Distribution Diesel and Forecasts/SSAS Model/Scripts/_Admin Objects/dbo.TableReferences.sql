set ansi_nulls on
go

set quoted_identifier on
go
--drop table if exists [dbo].[SourceTables]
create table [dbo].[TableReferences]
						(
[TableReferenceID]				   bigint identity(1,1) primary key,
[Function]						      nvarchar(50)		not null,
[SourceSystem]					      nvarchar(100)		not null,
[Source_TableName]					nvarchar(255)		not null,
[Staged_TableName]					nvarchar(255)		not null,
[Staged_DateColumn]					nvarchar(255)		not null,
[UnApp_TableName]						nvarchar(255)		not null,
[UnApp_DateColumn]					nvarchar(255)		not null,
[Final_TableName]						nvarchar(255)		not null,
[Final_DateColumn]					nvarchar(255)		not null,
[LoadType]						      int					default 0,	--	0 - Not Set, 1 - Full Load, 2 - PartialLoad, 3 - Incremental, 4 - STatic (Not reloaded)
[IsDim]							      bit					default 0,	--	}	Can be Eithet Dim (Dimension) or Fact
[IsFact]							      bit					default 0,	--	}	Can be Eithet Dim (Dimension) or Fact
[IsStatic]                       bit               default 0,  -- If Flagged as static, will not be deleted from, truncated or loaded to.
[NumberOfMonthsToReload]			int					default 0,	--	Number of Months to be Replaced On Partial Load.
[LastExecution]				      datetime				null,
[WatermarkColumn]				      nvarchar(255)		null,
[WatermarkLastText]			      nvarchar(255)		null,
[WatermarkLastDate]			      datetime				null,
[WatermarkLastBigInt]		      bigint				null,
[WatermarkLastHashByte]		      varbinary(32)		null,
[ProcessStatus]				      int					default 0,	-- -1 - Between Stages, 0 - Not Running, 1 - In Progress, 2 - Failed, 3 - Completed, 9 - Maintenance Completed
[ProcessID]						      bigint				default 0,	--	ID Column From the [dbo].[ProcessLog] Table 
[StepID]							      bigint				default 0,	--	ID Column From the [dbo].[ProcessLogStep] Table 
[LoadDate]						      datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_tablereferences_unique_tablereferenceid
	on [dbo].[TableReferences] ([TableReferenceID])																							 
																																						 
create nonclustered index ncidx_tablereferences_function																					 
	on [dbo].[TableReferences] ([Function])																									 
																																						 
create nonclustered index ncidx_stablereferences_sourcesystem																			 
	on [dbo].[TableReferences] ([SourceSystem])																								 
																																						 
create nonclustered index ncidx_tablereferences_sourcetablename																		 
	on [dbo].[TableReferences] ([Source_TableName])																							 
																																						 
create nonclustered index ncidx_tablereferences_Staged_tablename																 
	on [dbo].[TableReferences] ([Staged_TableName])																					 
																																						 
create nonclustered index ncidx_tablereferences_staged_datecolumn															 
	on [dbo].[TableReferences] ([Staged_DateColumn])																					 

create nonclustered index ncidx_tablereferences_unapp_tablename											 
	on [dbo].[TableReferences] ([UnApp_TableName])												 
																													 
create nonclustered index ncidx_tablereferences_unapp_datecolumn											 
	on [dbo].[TableReferences] ([UnApp_DateColumn])	

create nonclustered index ncidx_tablereferences_final_tablename															 
	on [dbo].[TableReferences] ([Final_TableName])																					 
																																						 
create nonclustered index ncidx_tablereferences_final_datecolumn														 
	on [dbo].[TableReferences] ([Final_DateColumn])	


																																						 
--	select distinct Category from [staging].[Exxaro_Sales_Actuals] where FieldName = ''										 
																																						 
																																						 
--		 select  [Function]																														 
--				  ,[SourceSystem]				
--				  ,[Source_TableName]			
--				  ,[Staged_TableName]		
--				  ,[Staged_DateColumn]
--				  ,[UnApp_TableName]		
--				  ,[UnApp_DateColumn]			
--				  ,[Final_TableName]	
--				  ,[Final_DateColumn]
--				  ,[LoadType]					
--				  ,[IsDim]						
--				  ,[IsFact]
--				  ,[IsStatic]	
--				  ,[NumberOfMonthToClear]	
--				  ,[UnApp_FromDate] 
--				  ,[UnApp_ToDate]  
--				  ,[Reload_FromDate] 
--				  ,[Reload_ToDate] 
--				  ,[ProcessStatus]			
--				  ,[ProcessID]					
--				  ,[StepID]	
--into #ST
--from [dbo].[SourceTables]				  



--insert into dbo.SourceTables (
--					[Function]					
--				  ,[SourceSystem]				
--				  ,[SourceTableName]			
--				  ,[StagingTableName]		
--				  ,[StagingRowCount]			
--				  ,[StagingProcedure]		
--				  ,[PendingTableName]		
--				  ,[PendingRowCount]			
--				  ,[DestinationTableName]	
--				  ,[DestinationRowCount]	
--				  ,[DestinationProcedure]	
--				  ,[LoadType]					
--				  ,[IsDim]						
--				  ,[IsFact]						
--				  ,[ApprovedByUser]			
--				  ,[ApprovedOnDate]			
--				  ,[PendingFromDate]						
--				  ,[PendingToDate]				
--				  ,[NoOfMonths]								
--				  ,[ReloadFromDate]				
--				  ,[ReloadToDate]					
--				  ,[Pipeline]						
--				  ,[Schedule]							
--				  ,[LastExecution]				
--				  ,[WatermarkColumn]			
--				  ,[WatermarkLastText]		
--				  ,[WatermarkLastDate]		
--				  ,[WatermarkLastBigInt]	
--				  ,[WatermarkLastHashByte]	
--				  ,[ProcessStatus]			
--				  ,[ProcessID]					
--				  ,[StepID]						
--					,[LoadDate])	
--select [Function]					
--				  ,[SourceSystem]				
--				  ,[SourceTableName]			
--				  ,[StagingTableName]		
--				  ,[StagingRowCount]			
--				  ,[StagingProcedure]		
--				  ,[PendingTableName]		
--				  ,[PendingRowCount]			
--				  ,[DestinationTableName]	
--				  ,[DestinationRowCount]	
--				  ,[DestinationProcedure]	
--				  ,[LoadType]					
--				  ,[IsDim]						
--				  ,[IsFact]						
--				  ,[ApprovedByUser]			
--				  ,[ApprovedOnDate]			
--				  ,[PendingFromDate]						
--				  ,[PendingToDate]				
--				  ,[NoOfMonths]								
--				  ,[ReloadFromDate]				
--				  ,[ReloadToDate]					
--				  ,[Pipeline]						
--				  ,[Schedule]							
--				  ,[LastExecution]				
--				  ,[WatermarkColumn]			
--				  ,[WatermarkLastText]		
--				  ,[WatermarkLastDate]		
--				  ,[WatermarkLastBigInt]	
--				  ,[WatermarkLastHashByte]	
--				  ,[ProcessStatus]			
--				  ,[ProcessID]					
--				  ,[StepID]						
--					,getdate() [LoadDate]
--from #ST		



--select [Function]
--      ,[SourceSystem]
--      ,[SourceTableName]
--		,'staging'[StagingSchema]
--      ,replace([StagingTableName], 'staging.','') [StagingTableName]
--		,null[StagingDateColumn]
--      ,[StagingRowCount]
--      ,[StagingProcedure]
--		,case when [PendingTableName] is null then null else 'pending' end [PendingSchema]
--      ,replace([PendingTableName],'pending.','') [PendingTableName]	
--		,null [PendingDateColumn]
--      ,[PendingRowCount]													
--      ,case when [IsFact] = 1 then 'fact' when [IsDim] = 1 then 'dim' else null end [DestinationSchema]	
--		,replace(replace([DestinationTableName],'fact.',''),'dim.','') [DestinationTableName]												
--      ,null [DestinationDateColumn]
--		,[DestinationRowCount]												
--      ,[DestinationProcedure]												
--      ,[LoadType]																
--      ,[IsDim]																	
--      ,[IsFact]																
--      ,[ApprovedByUser]
--      ,[ApprovedOnDate]
--      ,[PendingFromDate]
--      ,[PendingToDate]
--      ,[NoOfMonths]
--      ,[ReloadFromDate]
--      ,[ReloadToDate]
--      ,[Pipeline]
--      ,[Schedule]
--      ,[LastExecution]
--      ,[WatermarkColumn]
--      ,[WatermarkLastText]
--      ,[WatermarkLastDate]
--      ,[WatermarkLastBigInt]
--      ,[WatermarkLastHashByte]
--      ,[ProcessStatus]
--      ,[ProcessID]
--      ,[StepID]
--      ,[LoadDate]
--		into #Temp
--		from [dbo].[SourceTables]



--insert into dbo.SourceTables (
--[Function]
--      ,[SourceSystem]
--      ,[SourceTableName]
--      ,[StagingSchema]
--      ,[StagingTableName]
--      ,[StagingDateColumn]
--      ,[StagingRowCount]
--      ,[StagingProcedure]
--      ,[PendingSchema]
--      ,[PendingTableName]
--      ,[PendingDateColumn]
--      ,[PendingRowCount]
--      ,[DestinationSchema]
--      ,[DestinationTableName]
--      ,[DestinationDateColumn]
--      ,[DestinationRowCount]
--      ,[DestinationProcedure]
--      ,[LoadType]
--      ,[IsDim]
--      ,[IsFact]
--      ,[ApprovedByUser]
--      ,[ApprovedOnDate]
--      ,[PendingFromDate]
--      ,[PendingToDate]
--      ,[NoOfMonths]
--      ,[ReloadFromDate]
--      ,[ReloadToDate]
--      ,[Pipeline]
--      ,[Schedule]
--      ,[LastExecution]
--      ,[WatermarkColumn]
--      ,[WatermarkLastText]
--      ,[WatermarkLastDate]
--      ,[WatermarkLastBigInt]
--      ,[WatermarkLastHashByte]
--      ,[ProcessStatus]
--      ,[ProcessID]
--      ,[StepID]
--      ,[LoadDate])

--select [Function]
--      ,[SourceSystem]
--      ,[SourceTableName]
--      ,[StagingSchema]
--      ,[StagingTableName]
--      ,[StagingDateColumn]
--      ,[StagingRowCount]
--      ,[StagingProcedure]
--      ,[PendingSchema]
--      ,[PendingTableName]
--      ,[PendingDateColumn]
--      ,[PendingRowCount]
--      ,[DestinationSchema]
--      ,[DestinationTableName]
--      ,[DestinationDateColumn]
--      ,[DestinationRowCount]
--      ,[DestinationProcedure]
--      ,[LoadType]
--      ,[IsDim]
--      ,[IsFact]
--      ,[ApprovedByUser]
--      ,[ApprovedOnDate]
--      ,[PendingFromDate]
--      ,[PendingToDate]
--      ,[NoOfMonths]
--      ,[ReloadFromDate]
--      ,[ReloadToDate]
--      ,[Pipeline]
--      ,[Schedule]
--      ,[LastExecution]
--      ,[WatermarkColumn]
--      ,[WatermarkLastText]
--      ,[WatermarkLastDate]
--      ,[WatermarkLastBigInt]
--      ,[WatermarkLastHashByte]
--      ,[ProcessStatus]
--      ,[ProcessID]
--      ,[StepID]
--      ,[LoadDate]
--      from #Temp