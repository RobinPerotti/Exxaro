INSERT INTO [fact].[ProductionTranLPN]
           ([CapturedDate]
           ,[PeriodStart]
           ,[PeriodEnd]
           ,[PeriodID]
           ,[ScenarioID]
           ,[UnitOfMeasureID]
           ,[ThemeID]
           ,[RegionID]
           ,[BusinessUnitID]
           ,[CompanyID]
           ,[ProductID]
           ,[SubProductID]
           ,[SubProductID2]
           ,[Amount]
           ,[Quantity]
           ,[LoadDate])
 select distinct PL.CapturedDate,                                                                        
		PL.PeriodStart,                                                                         
		PL.PeriodEnd,                                                                           
		P.PeriodID,                                                                             
		S.ScenarioID,                                                                           
		isnull(U.UnitOfMeasureID,U2.UnitOfMeasureID) UnitOfMeasureID,                           
		T.ThemeID,                                                                              
		R.RegionID,                                                                             
		B.BusinessUnitID,                                                                       
		C.CompanyID,                                                                            
		isnull(KPI.ProductID,KPIa.ProductID) ProductID ,                                        
		isnull(SubKPI.ProductID,SubKPIa.ProductID),                                             
		isnull(SubKPI2.ProductID,SubKPI2a.ProductID) ,                                           
        PL.[Value] [Amount],
        0,
        getdate()
from staging.[ProductionLeeuwpan] PL                                                            
left outer join [dim].[Periods] P                                                               
on PL.Period = P.[PeriodCode]                                                                   
left outer join [dim].[Scenario] S
on PL.Scenario = S.Scenario
left outer join [dim].[UnitOfMeasure] U
on PL.Unit = U.UnitOfMeasure
left outer join [dim].[UnitOfMeasure] U2
on PL.Unit = U.UnitOfMeasureCode
left outer join [dim].Themes T
on PL.Theme = T.[ThemeDescription]
left outer join [dim].[Regions] R
on PL.Region = R.[RegionDescription]
left outer join [dim].[BusinessUnit] B
on PL.BU = B.BusinessUnitName
left outer join [dim].[Company] C
on B.CompanyCode = C.CompanyCode
left outer join [dim].[Product] KPI
on PL.KPI = KPI.ProductName
left outer join [dim].[Product] KPIa
on PL.KPI = KPIa.ProductCode
left outer join [dim].[Product] SubKPI
on PL.Sub_KPI = SubKPI.ProductName
left outer join [dim].[Product] SubKPIa
on PL.Sub_KPI = SubKPIa.ProductCode
left outer join [dim].[Product] SubKPI2
on PL.Sub_KPI2 = SubKPI2.ProductName
left outer join [dim].[Product] SubKPI2a
on PL.Sub_KPI2 = SubKPI2a.ProductCode


