create or alter trigger [staging].[Load_Source_ETL]
on [staging].[ETLStatistics]
after update
as
begin
    set nocount on;

    insert into   [dbo].[SSISExecutionQueue]
                  (
                   SourceTable,
                   RecordID
                  )
    select        [SourceTableName],
                  i.[ETLStatsID]
    from          inserted i
    inner join    deleted d
       on         d.[ETLStatsID] = i.[ETLStatsID]
    where         i.[SourceLoadStatus] = 1
      and         d.[SourceLoadStatus] = 0

end;
go


create or alter trigger [staging].[Load_Staging_ETL]
on [staging].[ETLStatistics]
after update
as
begin
    set nocount on;

    insert into   [dbo].[SSISExecutionQueue]
                  (
                   SourceTable,
                   RecordID
                  )
    select        [StagingTableName],
                  i.[ETLStatsID]
    from          inserted i
    inner join    deleted d
       on         d.[ETLStatsID] = i.[ETLStatsID]
    where         i.[StagingLoadStatus] = 1
      and         d.[StagingLoadStatus] = 0

end;
go