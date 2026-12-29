INSERT INTO [fact].[QualitiesTranDOM]
           ([TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Amount]
           ,[Quantity]
           ,[SourceLoadDateTime]
           ,[LoadDate])
select      [Date] [TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Value] [Amount]
           ,0 [Quantity]
           ,[LoadDateTime] [SourceLoadDateTime]
           ,getdate() [LoadDate]
from        [staging].[domestic_qualities] (nolock) DQ
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       DQ.BU = DM.BusinessUnitText
left outer join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Market] (nolock) M
   on       DQ.Market = M.MarketName
left outer join [dim].[ProductKPI] (nolock) P
   on       DQ.[Product] = P.ProductDisplay
left outer join [dim].[Qualities] (nolock) Q
   on       DQ.Quality = Q.[QualityDisplay]
left outer join [dim].[Customer] (nolock) Cu
   on       DQ.CustomerName = Cu.CustomerName
where [Date] <= '2026-07-31'

INSERT INTO [pending].[QualitiesTranDOM]
           ([TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Amount]
           ,[Quantity]
           ,[SourceLoadDateTime]
           ,[LoadDate])
select      [Date] [TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[MarketID]
           ,[ProductID]
           ,[QualitiesID]
           ,[CustomerID]
           ,[Value] [Amount]
           ,0 [Quantity]
           ,[LoadDateTime] [SourceLoadDateTime]
           ,getdate() [LoadDate]
from        [staging].[domestic_qualities] (nolock) DQ
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       DQ.BU = DM.BusinessUnitText
left outer join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Market] (nolock) M
   on       DQ.Market = M.MarketName
left outer join [dim].[ProductKPI] (nolock) P
   on       DQ.[Product] = P.ProductDisplay
left outer join [dim].[Qualities] (nolock) Q
   on       DQ.Quality = Q.[QualityDisplay]
left outer join [dim].[Customer] (nolock) Cu
   on       DQ.CustomerName = Cu.CustomerName
where [Date] > '2026-07-31'