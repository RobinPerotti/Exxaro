insert into [fact].[QualitiesTran]
           ([RBCTDestinationDate], [TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime])
select [RBCTDestinationDate], [RBCTDestinationDate]
           ,Co.[CompanyID]
           ,BU.[BusinessUnitID]
           ,Ca.[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime]
from        [staging].[Qualities] Q
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       Q.BU = DM.BusinessUnitText
inner join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Category] (nolock) Ca
   on       Q.Category = Ca.CategoryName
where [RBCTDestinationDate] <= '2026-07-31'

insert into [pending].[QualitiesTran]
           ([RBCTDestinationDate], [TranDate]
           ,[CompanyID]
           ,[BusinessUnitID]
           ,[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime])
select [RBCTDestinationDate], [RBCTDestinationDate]
           ,Co.[CompanyID]
           ,BU.[BusinessUnitID]
           ,Ca.[CategoryID]
           ,[TrainNo]
           ,[Ash]
           ,[Sulphur]
           ,[TotalMoisture]
           ,[CV]
           ,[LoadDateTime]
from        [staging].[Qualities] Q
left outer join (select BusinessUnitText, GlobalText from [dim].[DimensionMap] (nolock) where FieldName = 'BusinessUnit') DM
   on       Q.BU = DM.BusinessUnitText
inner join [dim].[BusinessUnit] (nolock) BU
   on       DM.GlobalText = [BU].[BusinessUnitName]
left outer join [dim].[Company] (nolock) Co
   on       [BU].CompanyCode = [Co].[CompanyCode]
left outer join [dim].[Category] (nolock) Ca
   on       Q.Category = Ca.CategoryName
where [RBCTDestinationDate] > '2026-07-31'
