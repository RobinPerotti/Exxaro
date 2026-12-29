set ansi_nulls on
go

set quoted_identifier on
go

alter view [dbo].[uwv_exportqualities] 
as
with PivotedData as (
    select   cast([RBCTDestinationDate] as datetime) [RBCTDestinationDate]
            ,[BU]
            ,[Category]
            ,[Category] [Market]
            ,[TrainNo]
            ,[Ash]
            ,[Sulphur]
            ,[TotalMoisture] [Total Moisture]
            ,[CV]
            ,[LoadDateTime]
    from    [staging].[Qualities] (nolock)
    )
    select  p.[RBCTDestinationDate]
            ,p.[BU]
            ,p.[Category]
            ,p.[Category] [Market]
            ,p.[TrainNo]
            ,p.[LoadDateTime]
            ,m.[Measure]
            ,m.[Value]
    from    PivotedData p
    cross apply (VALUES
                ('Ash',           p.Ash),
                ('Sulphur',       p.Sulphur),
                ('TotalMoisture', p.[Total Moisture]),
                ('CV',            p.CV)) AS m(Measure, Value)

go


