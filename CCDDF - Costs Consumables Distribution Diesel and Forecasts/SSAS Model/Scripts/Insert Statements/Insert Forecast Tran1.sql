INSERT INTO [RDM_Finance].[fact].[ForecastTran]
           ([CompanyID]
           ,[BusinessUnitID]
           ,[ScenarioID]
           ,[Version]
           ,[CostCentreID]
           ,[CostElementID]
           ,[CC_CE_ID]
           ,[CurrencyID]
           ,[ForecastDate]
           ,[ForecastNumber]
           ,[Amount]
           ,[Type]
           ,[Load_date])
select      C.CompanyID                       [CompanyID]
            ,B.BusinessUnitID                 [BusinessUnitID]
            ,S.ScenarioID                     [ScenarioID]
            ,F.[Version]                      [VersionID]
            ,CC.CostCentreID                  [CostCentreID]
            ,CE.CostElementID                 [CostElementID]
            ,CCE.CC_CE_ID                     [CC_CE_ID]
            ,CU.CurrencyID                    [CurrencyID]
            ,F.ForecastDate                   [ForecastDate]
            ,F.FcstNumber                     [ForecastNumber]
            ,F.Amount                         [Amount]
            ,F.[Type]                         [Type]
            ,getdate()
--select count(*)
from        [RDM_Finance].[fact].[Forecast] F
left outer join [RDM_Finance].[dim].[Company] C
on F.CompanyCode = C.CompanyCode
left outer join [RDM_Finance].[dim].[BusinessUnit] B
on F.CompanyCode = B.CompanyCode
left outer join [RDM_Finance].[dim].[Scenario] S
on F.Scenario = S.ScenarioShort
left outer join [RDM_Finance].[dim].[CostCentre] CC
on F.Entity = CC.CostCentre
left outer join [RDM_Finance].[dim].[CostElement] CE
on concat('0000',F.Account) = CE.CostElement
left outer join [RDM_Finance].[dim].[CostCentreElement] CCE
on CC.CostCentreID = CCE.CostCentreID
and CE.CostElementID = CCE.CostElementID
left outer join [RDM_Finance].[dim].[Currency] CU
on F.Currency = CU.CurrencyCode




