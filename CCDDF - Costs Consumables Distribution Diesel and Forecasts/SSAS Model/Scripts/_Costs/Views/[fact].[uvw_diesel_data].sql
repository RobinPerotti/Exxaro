set ansi_nulls on
go

set quoted_identifier on
go

--drop view [fact].[uvw_diesel_data]
create view [fact].[uvw_diesel_data]
--with schemabinding
as
               select             DT.[SourceTransactionID]
                                 ,DT.[TranDate]
                                 ,DT.[TrxStartDate]
                                 ,DT.[TrxEndDate]
                                 ,DT.[GroupStart]
                                 ,DT.[GroupEnd]
                                 ,DT.[Year]
                                 ,DT.[Month]
                                 ,DT.[CompanyID]
                                 ,Co.Company
                                 ,DT.[BusinessUnitID]
                                 ,Bu.BusinessUnitName [BusinessUnit]
                                 ,DT.[TransactionTypeID]
                                 ,TT.TransactionType
                                 ,DT.[LocationID]
                                 ,L.[Location]
                                 ,DT.[CostCentreID]
                                 ,CC.CostCentre
                                 ,CC.CostCentreName
                                 ,DT.[CostElementID]
                                 ,CE.CostElement
                                 ,CE.CostElementName
                                 ,DT.[CC_CE_ID]
                                 ,DT.[ScenarioID]
                                 ,Sc.Scenario
                                 ,DT.[AssetTypeID]
                                 ,[AT].[AssetType]
                                 ,DT.[AssetFunctionID]
                                 ,[AF].[AssetFunction]
                                 ,DT.[AssetDescription]
                                 ,DT.[AssetTag]
                                 ,DT.[AssetFleetOwner]
                                 ,DT.[FleetOwnerType]
                                 ,DT.[BowserCode]
                                 ,DT.[BowserRegistrationNumber]
                                 ,DT.[Manufacturer]
                                 ,DT.[Controller]
                                 ,DT.[Model]
                                 ,DT.[Operator]
                                 ,DT.[PersonnelType]
                                 ,DT.[RegistrationNumber]
                                 ,DT.[UserTag]
                                 ,DT.[TransactionCount]
                                 ,DT.[UnitOfMeasureID]
                                 ,[U].[UnitOfMeasure]
                                 ,DT.[StartOdometer]
                                 ,DT.[EndOdometer]
                                 ,DT.[KilometersTravelled]
                                 ,DT.[HoursOperated]
                                 ,DT.[ReceiptVolume]
                                 ,DT.[DispenseVolume]
                                 ,DT.[FillingVolume]
                                 ,DT.[Litres]
                                 ,DT.[DieselBurnRatePerKm]
                                 ,DT.[FuelEfficiencyPerKm]
                                 ,DT.[DieselBurnRatePerHr]
                                 ,DT.[FuelEfficiencyPerHr]
                                 ,DT.[DieselPrice]
                                 ,DT.[DieselTotal]
                                 ,DT.[LoadDate]
                 from            [fact].[DieselTran] (nolock) DT
                 left outer join [dim].[Company] (nolock) Co
                    on           DT.CompanyID         =     Co.CompanyID
                 left outer join [dim].[BusinessUnit] (nolock) Bu
                    on           DT.BusinessUnitID    =     BU.BusinessUnitID
                 left outer join [dim].[TransactionType] (nolock) TT
                    on           DT.TransactionTypeID =     TT.TransactionTypeID
                 left outer join [dim].[Location] (nolock) L
                    on           DT.LocationID        =     L.LocationID
                 left outer join [dim].[CostCentre] (nolock) CC
                    on           DT.CostCentreID      =     CC.CostCentreID
                 left outer join [dim].[CostElement] (nolock) CE
                    on           DT.CostElementID     =     CE.CostElementID
                 left outer join [dim].[CostCentreElement] (nolock) CCE
                    on           CC.CostCentreID      =     CCE.CostCentreID
                   and           CE.CostElementID     =     CCE.CostElementID
                 left outer join [dim].[Scenario] (nolock) Sc
                    on           DT.ScenarioID        =     Sc.ScenarioID
                 left outer join [dim].[AssetType] (nolock) [AT]
                    on           DT.AssetTypeID       =       [AT].[AssetTypeID]
                 left outer join [dim].[AssetFunction] (nolock) [AF]
                    on           DT.AssetFunctionID   =    [AF].[AssetFunctionID]
                 left outer join [dim].[UnitOfMeasure] (nolock) U
                    on           DT.UnitOfMeasureID   =    [U].[UnitOfMeasureID]

GO

--CREATE UNIQUE CLUSTERED INDEX idx_fact_uvw_diesel_data_sourcetransactionid
--ON [fact].[uvw_diesel_data] ([SourceTransactionID]);
--GO
----create unique clustered index idx_fact_uvw_diesel_data_sourcetransactionid
----on [fact].[uvw_diesel_data] ([SourceTransactionID]);
----go


--create nonclustered index fact_uvw_diesel_data_trandate
--on [fact].[uvw_diesel_data] ([TranDate]);
--go

--create nonclustered index fact_uvw_diesel_data_year
--on [fact].[uvw_diesel_data] ([Year]);
--go

--create nonclustered index fact_uvw_diesel_data_month
--on [fact].[uvw_diesel_data] ([Month]);
--go

--create nonclustered index fact_uvw_diesel_data_company
--on [fact].[uvw_diesel_data] ([Company]);
--go

--create nonclustered index fact_uvw_diesel_data_businessunit
--on [fact].[uvw_diesel_data] ([BusinessUnit]);
--go

--create nonclustered index fact_uvw_diesel_data_transactiontype
--on [fact].[uvw_diesel_data] ([TransactionType]);
--go

--create nonclustered index fact_uvw_diesel_data_location
--on [fact].[uvw_diesel_data] ([Location]);
--go

--create nonclustered index fact_uvw_diesel_data_costcentre
--on [fact].[uvw_diesel_data] ([CostCentre]);
--go

--create nonclustered index fact_uvw_diesel_data_costcentrename
--on [fact].[uvw_diesel_data] ([CostCentreName]);
--go

--create nonclustered index fact_uvw_diesel_data_costelement
--on [fact].[uvw_diesel_data] ([CostElement]);
--go

--create nonclustered index fact_uvw_diesel_data_costelementname
--on [fact].[uvw_diesel_data] ([CostElementName]);
--go

--create nonclustered index fact_uvw_diesel_data_scenario
--on [fact].[uvw_diesel_data] ([Scenario]);
--go

--create nonclustered index fact_uvw_diesel_data_assettype
--on [fact].[uvw_diesel_data] ([AssetType]);
--go

--create nonclustered index fact_uvw_diesel_data_assetfunction
--on [fact].[uvw_diesel_data] ([AssetFunction]);
--go

--create nonclustered index fact_uvw_diesel_data_assetdescription
--on [fact].[uvw_diesel_data] ([AssetDescription]);
--go
