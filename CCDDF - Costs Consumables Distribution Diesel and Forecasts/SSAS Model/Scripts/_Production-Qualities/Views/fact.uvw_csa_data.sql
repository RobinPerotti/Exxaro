set ansi_nulls on
go

set quoted_identifier on
go

create view [fact].[uvw_csa_data]
as
        select          B.BusinessUnitName [BU]
                        ,C.CompanyName [Company]
                        ,P.[Product]
                        ,P.[Description] ProductName
                        ,Q.[QualityDisplay]
                        ,Q.[Quality]
                        ,A.[ContractualAgreement]
                        ,M.MarketName [Market]
                        ,Cu.[CustomerName] [Customer]
                        ,[Amount] [Value]
                        ,[SourceLoadDateTime] [LoadDateTime]
        from            [fact].[CSATran] F (nolock)
        inner join      [dim].[BusinessUnit] B (nolock)
            on          F.[BusinessUnitID]          =   B.BusinessUnitID
        inner join      [dim].[Company] C (nolock)
            on          F.CompanyID                 =   C.[CompanyID]
        inner join      [dim].[Qualities] Q (nolock)
            on          F.[QualitiesID]             =   Q.[QualitiesID]
        inner join      [dim].[ProductKPI] P (nolock)
            on          F.[ProductID]               =   P.[ProductID]
        inner join      [dim].[Market] M (nolock)
            on          F.[MarketID]                =   M.MarketID
        inner join      [dim].[Customer] Cu (nolock)
            on          F.[CustomerID]              =   Cu.CustomerID
        inner join      [dim].[CoalSupplyAgreement] A (nolock)
            on          F.[CoalSupplyAgreementID]   =   A.[CoalSupplyAgreementID]

go


