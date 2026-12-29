set ansi_nulls on
go

set quoted_identifier on
go

create view [fact].[uwv_domesticqualities] 
as
            select              F.[TranDate]                    [Date]
                                ,Co.[CompanyName]               [Company]
                                ,B.[BusinessUnitName]           [BU]
                                ,M.[MarketName]                 [Market]
                                ,Cu.[CustomerCode]              [CustomerNo]
                                ,Cu.[CustomerName]              [Customer]
                                ,Q.[Quality]                    [Abbreviation]
                                ,Cu.[CustomerName]              [CustomerName]
                                ,P.[Product]                    [Product]
                                ,isnull([Value],0)              [Value]
                                ,F.[SourceLoadDateTime]         [SourceLoadDateTime]
                                ,F.[LoadDate]                   [LoadDate]
                                ,case when Q.[Quality] like '%Ash%'                 then 'Ash'
                                      when Q.[Quality] like '%CV%'                  then 'CV'
                                      when Q.[Quality] like '%Moist%'               then 'Total Moisture'
                                      when Q.[Quality] in ('TotalSulphur','S (DB)') then 'Sulphur'
                                      else Q.[Quality] end      [Quality]
            from                [fact].[QualitiesDomesticTran] F (nolock)
            left outer join     [dim].[BusinessUnit] B (nolock)
                on              F.[BusinessUnitID]  =   B.BusinessUnitID
            left outer join     [dim].[Company] Co (nolock)
                on              B.CompanyCode       =   Co.CompanyCode
            left outer join     [dim].[Market] M (nolock)
                on              F.[MarketID]        =   M.[MarketID]
            left outer join     [dim].[Customer] Cu (nolock)
                on              F.[CustomerID]      =   Cu.[CustomerID]
            left outer join     [dim].[Qualities] Q (nolock)
                on              F.[QualitiesID]     =   Q.[QualitiesID]
            left outer join     [dim].[ProductKPI] P (nolock)
                on              F.[ProductID]       =   P.[ProductID]
            union all 
            select              F.[TranDate]                    [Date]
                                ,Co.[CompanyName]               [Company]
                                ,B.[BusinessUnitName]           [BU]
                                ,M.[MarketName]                 [Market]
                                ,Cu.[CustomerCode]              [CustomerNo]
                                ,Cu.[CustomerName]              [Customer]
                                ,Q.[Quality]                    [Abbreviation]
                                ,Cu.[CustomerName]              [CustomerName]
                                ,P.[Product]                    [Product]
                                ,isnull([Value],0)              [Value]
                                ,F.[SourceLoadDateTime]         [SourceLoadDateTime]
                                ,F.[LoadDate]                   [LoadDate]
                                ,case when Q.[Quality] like '%Ash%'                 then 'Ash'
                                      when Q.[Quality] like '%CV%'                  then 'CV'
                                      when Q.[Quality] like '%Moist%'               then 'Total Moisture'
                                      when Q.[Quality] in ('TotalSulphur','S (DB)') then 'Sulphur'
                                      else Q.[Quality] end      [Quality]
            from                [pending].[QualitiesDomesticTran] F (nolock)
            left outer join     [dim].[BusinessUnit] B (nolock)
                on              F.[BusinessUnitID]  =   B.BusinessUnitID
            left outer join     [dim].[Company] Co (nolock)
                on              B.CompanyCode       =   Co.CompanyCode
            left outer join     [dim].[Market] M (nolock)
                on              F.[MarketID]        =   M.[MarketID]
            left outer join     [dim].[Customer] Cu (nolock)
                on              F.[CustomerID]      =   Cu.[CustomerID]
            left outer join     [dim].[Qualities] Q (nolock)
                on              F.[QualitiesID]     =   Q.[QualitiesID]
            left outer join     [dim].[ProductKPI] P (nolock)
                on              F.[ProductID]       =   P.[ProductID]

go


