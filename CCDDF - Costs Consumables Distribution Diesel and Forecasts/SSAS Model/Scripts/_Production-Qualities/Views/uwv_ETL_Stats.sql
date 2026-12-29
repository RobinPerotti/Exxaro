set ansi_nulls on
go

set quoted_identifier on
go



create view [fact].[uvw_ETL_Statistics]
as
    
      select         PackageName, ExecutionDate, Reference, SourceTableName, LastTranDate, 
                     SourceRowCount, StagingRowCount, PendingRowCount, DestinationRowCount, 
                     LoadType, NoOfMonths, LoadDate
      from           [dbo].[ETLStats] (nolock)

go


