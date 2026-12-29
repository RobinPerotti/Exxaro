set ansi_nulls on
go

set quoted_identifier on
go


alter view [dbo].[uwv_production_matla] AS
with casted as (
    select
        [ProductionDate] [Date],
        [Mine],
        [LoadDate],
        'ROM' [MiningKPI],
        'PSC' [ProductKPI],
        'Matla' [BU],
        'Conveyer' [CargoType],
        'PSC' [CargoType_Alias],
        'Domestic' [Market],
        cast([Tonnes]   as decimal(18,2)) as [Tonnes],
        cast([Budget]   as decimal(18,2)) as [Budget],
        cast([Forecast] as decimal(18,2)) as [Forecast]
    from [staging].[MatlaProduction] (nolock)
    )
    select
        [Date],
        [Mine],
        [LoadDate],
        [MiningKPI],
        [ProductKPI],
        [BU],
        [CargoType],
        [CargoType_Alias],
        [Market],
        replace([Scenario],'Tonnes','Recon-Actual') [Scenario],
        [Amount]
    from casted
    unpivot (
        [Amount] for [Scenario] IN ([Tonnes], [Budget], [Forecast])
    ) as unpvt;

go


