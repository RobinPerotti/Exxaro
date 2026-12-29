set ansi_nulls on
go

set quoted_identifier on
go


alter view [fact].[uwv_production_matla] AS
with casted as (
    select              [ProductionDate]    [Date],
                        Co.CompanyCode      [CompanyCode],
                        Co.CompanyName      [Company],
                        Bu.BusinessUnit     [BusinessUnitCode],
                        Bu.BusinessUnitName [BusinessUnit],
                        Bu.BusinessUnitName [BU],
                        M.Mine              [Mine],
                        F.[LoadDate]        [LoadDate],
                        'ROM'               [MiningKPI],
                        'PSC'               [ProductKPI],
                        'Conveyer'          [CargoType],
                        'PSC'               [CargoType_Alias],
                        'Domestic'          [Market],
                        cast([Tonnes]   as decimal(18,2)) as [Tonnes],
                        cast([Budget]   as decimal(18,2)) as [Budget],
                        cast([Forecast] as decimal(18,2)) as [Forecast]
    from                [fact].[ProductionTranMAT] F (nolock)
    left outer join     [dim].[Company] Co (nolock)
        on              F.CompanyID = Co.CompanyID
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.BusinessUnitID = Bu.BusinessUnitID
    left outer join     [dim].[Mine] M (nolock)
        on              F.MineID = M.MineID
    union all     
    select              [ProductionDate]    [Date],
                        Co.CompanyCode      [CompanyCode],
                        Co.CompanyName      [Company],
                        Bu.BusinessUnit     [BusinessUnitCode],
                        Bu.BusinessUnitName [BusinessUnit],
                        Bu.BusinessUnitName [BU],
                        M.Mine              [Mine],
                        F.[LoadDate]        [LoadDate],
                        'ROM'               [MiningKPI],
                        'PSC'               [ProductKPI],
                        'Conveyer'          [CargoType],
                        'PSC'               [CargoType_Alias],
                        'Domestic'          [Market],
                        cast([Tonnes]   as decimal(18,2)) as [Tonnes],
                        cast([Budget]   as decimal(18,2)) as [Budget],
                        cast([Forecast] as decimal(18,2)) as [Forecast]
    from                [pending].[ProductionTranMAT] F (nolock)
    left outer join     [dim].[Company] Co (nolock)
        on              F.CompanyID = Co.CompanyID
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.BusinessUnitID = Bu.BusinessUnitID
    left outer join     [dim].[Mine] M (nolock)
        on              F.MineID = M.MineID
    )
    select              [Date],
                        [CompanyCode],
                        [Company],
                        [BusinessUnitCode],
                        [BusinessUnit],
                        [BU],
                        [Mine],
                        [LoadDate],
                        [MiningKPI],
                        [ProductKPI],
                        [CargoType],
                        [CargoType_Alias],
                        [Market],
                        replace([Scenario],'Tonnes','Recon-Actual') [Scenario],
                        [Amount]
    from                casted
    unpivot             ([Amount] for [Scenario] in ([Tonnes], [Budget], [Forecast])) as unpvt;

go


