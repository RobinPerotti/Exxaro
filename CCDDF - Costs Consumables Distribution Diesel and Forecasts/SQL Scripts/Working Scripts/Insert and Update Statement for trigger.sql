
--Insert Row
USE [RDM_Finance]
GO
declare @ETLReference nvarchar(50) = cast(((((year(getdate()) * 100) + month(getdate())) *100) + day(getdate())) as nvarchar(20))

INSERT INTO [staging].[ETLStatistics]
           ([ExecutionDate]
           ,[ETLReference]
           ,[SourceTableName]
           ,[SourceLastDate]
           ,[SourceFinalRowCount]
           ,[LoadType]
           ,[NoOfMonths]
           ,[SourceLoadStatus]
           ,[StagingLoadStatus]
           ,[PendingLoadStatus]
           ,[FactLoadStatus]
           ,[ETLProcessStage]
           ,[LoadDate])
select      getdate()               [ExecutionDate]
           ,@ETLReference           [ETLReference]
           ,'domestic_qualities'    [SourceTableName]
           ,DateFromSource          [SourceLastDate]
           ,RowCountFromSource      [SourceFinalRowCount]
           ,2                       [LoadType]
           ,-3                      [NoOfMonths]
           ,1                       [SourceLoadStatus]      -- 0 Not Running, 1 - In Progress, 2 - Failed, 3 - Completed Successfully
           ,0                       [StagingLoadStatus]
           ,0                       [PendingLoadStatus]
           ,0                       [FactLoadStatus]
           ,1                       [ETLProcessStage]       -- 1 - Load to Dev (003), 2 - Load Staging, 3 - Load Pending, 4 - Load Fact
           ,getdate()               [LoadDate]
           
           
 -- Update Row When Process Complete          
           update    [staging].[ETLStatistics]
           set       [SourceLastDate]        =  Last Date From Source,
                     [SourceFinalRowCount]   =  Totoal Rows inserted from Source,
                     [SourceLoadStatus]      =  3                    -- This Update will Trigger the SSIS Package to Run for this Table (BU)
           where     [SourceTableName]       =  Source Table Name
             and     [ETLReference]          =  @ETLReference
           

