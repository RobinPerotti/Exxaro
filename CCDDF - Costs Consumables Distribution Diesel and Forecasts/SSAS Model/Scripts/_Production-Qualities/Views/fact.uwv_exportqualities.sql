set ansi_nulls on
go

set quoted_identifier on
go

alter view [fact].[uwv_exportqualities] 
as
with PivotedData as (
    select               cast([RBCTDestinationDate] as datetime) [RBCTDestinationDate]
                        ,Co.[CompanyCode]
                        ,Co.[CompanyName] Company
                        ,Bu.[BusinessUnit] BusinessUnitCode
                        ,Bu.BusinessUnitName [BusinessUnit]
                        ,Bu.BusinessUnitName [BU]
                        ,Ca.[CategoryName] [Category]
                        ,Ca.[CategoryName] [Market]
                        ,F.[TrainNo]
                        ,F.[Ash]
                        ,F.[Sulphur]
                        ,F.[TotalMoisture] [Total Moisture]
                        ,F.[CV]
                        ,F.[LoadDateTime]
    from                [fact].[QualitiesTran] F (nolock)
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.[BusinessUnitID] = Bu.BusinessUnitID
    left outer join     [dim].[Company] Co (nolock)
        on              Bu.[CompanyCode] = Co.CompanyCode
    left outer join     [dim].[Category] Ca (nolock)
        on              F.[CategoryID] = Ca.CategoryID
    union all
    select               cast([RBCTDestinationDate] as datetime) [RBCTDestinationDate]
                        ,Co.[CompanyCode]
                        ,Co.[CompanyName] Company
                        ,Bu.[BusinessUnit] BusinessUnitCode
                        ,Bu.BusinessUnitName [BusinessUnit]
                        ,Bu.BusinessUnitName [BU]
                        ,Ca.[CategoryName] [Category]
                        ,Ca.[CategoryName] [Market]
                        ,F.[TrainNo]
                        ,F.[Ash]
                        ,F.[Sulphur]
                        ,F.[TotalMoisture] [Total Moisture]
                        ,F.[CV]
                        ,F.[LoadDateTime]
    from                [pending].[QualitiesTran] F (nolock)
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.[BusinessUnitID] = Bu.BusinessUnitID
    left outer join     [dim].[Company] Co (nolock)
        on              Bu.[CompanyCode] = Co.CompanyCode
    left outer join     [dim].[Category] Ca (nolock)
        on              F.[CategoryID] = Ca.CategoryID
    )
    select               p.[RBCTDestinationDate]
                        ,p.[CompanyCode]
                        ,p.[Company]
                        ,p.[BusinessUnitCode]
                        ,p.[BusinessUnit]
                        ,p.[BU]
                        ,p.[Category]
                        ,p.[Market]
                        ,p.[TrainNo]
                        ,p.[LoadDateTime]
                        ,m.[Measure]
                        ,m.[Value]
    from                PivotedData p
    cross apply         (VALUES
                        ('Ash',           p.Ash),
                        ('Sulphur',       p.Sulphur),
                        ('TotalMoisture', p.[Total Moisture]),
                        ('CV',            p.CV)) AS m(Measure, Value)

go


