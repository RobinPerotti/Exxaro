go

set quoted_identifier on
go

alter view [fact].[uvw_production_gg]
as
with MAIN as
(
    select              F.MeasureID,
                        Co.CompanyCode,
                        Co.CompanyName Company,
                        Bu.BusinessUnit BusinessUnitCode,
                        Bu.BusinessUnitName BusinessUnit,
                        F.PeriodStart,
                        F.[Amount] [Value],
                        case when MeasureID IN (45331, 45314) then DN1.DisplayName + '_' + cast(MEASUREID as varchar(50))
                             else DN1.DisplayName
                        end DisplayName_L1,
                        S.Scenario [Version],
                        IntervalType,
                        DN3.DisplayName DisplayName_L3,
                        K.KPI,
                        K1.KPI_L1,
                        K2.KPI_L2,
                        K3.KPI_L3,
                        K4.KPI_L4,
                        K5.KPI_L5,
                        LastUpdate,
                        L.[Location],
                        L1.LOC_L1,
                        L2.LOC_L2,
                        L3.LOC_L3,
                        L4.LOC_L4,
                        L5.LOC_L5,
                        LimitLowLow,
                        LimitLow,
                        LimitHigh,
                        LimitHighHigh,
                        case when  K1.[KPI_L1] = 'Pit Waste' then 'Waste/Overburden' else K1.[KPI_L1] end [MiningKPI],
                        case when  S.Scenario = '18MRF' then 'Forecast' else S.Scenario end [Scenario],
                        case when   K.[KPI] = 'Product_PSC' then 'PSC' 
                             when   K.[KPI] = 'Product_SSCC' then 'SSCC' 
                             when   K.[KPI] = 'Product_MET' then 'MET' 
                             else null end [ProductKPI],
                        case when   K.[KPI] in ('Product_PSC', 'Product_SSCC', 'Product_MET') then left(K.[KPI],7) else null end [Product]
    from                [fact].[ProductionTranGG] F (nolock)
    left outer join     [dim].[Company] Co (nolock)
        on              F.CompanyID = Co.CompanyID
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.BusinessUnitID = Bu.BusinessUnitID
    left outer join     [dim].[DisplayName] DN1 (nolock)
        on              F.DisplayNameIDL1 = DN1.[DisplayNameID]
    left outer join     [dim].[Scenario] S (nolock)
        on              F.ScenarioID = S.ScenarioID
    left outer join     [dim].[DisplayName] DN3 (nolock)
        on              F.DisplayNameIDL3 = DN3.[DisplayNameID]
    left outer join     [dim].[ProductionKPI] K (nolock)
        on              F.KPIID = K.KPIID
    left outer join     [dim].[ProductionKPI_L1] K1 (nolock)
        on              F.KPIL1ID = K1.KPIL1ID
    left outer join     [dim].[ProductionKPI_L2] K2 (nolock)
        on              F.KPIL2ID = K2.KPIL2ID
    left outer join     [dim].[ProductionKPI_L3] K3 (nolock)
        on              F.KPIL3ID = K3.KPIL3ID
    left outer join     [dim].[ProductionKPI_L4] K4 (nolock)
        on              F.KPIL4ID = K4.KPIL4ID
    left outer join     [dim].[ProductionKPI_L5] K5 (nolock)
        on              F.KPIL5ID = K5.KPIL5ID
    left outer join     [dim].[Location] L (nolock)
        on              F.LocationID = L.LocationID
    left outer join     [dim].[LOC_L1] L1 (nolock)
        on              F.LOC_L1ID = L1.LOC_L1ID
    left outer join     [dim].[LOC_L2] L2 (nolock)
        on              F.LOC_L2ID = L2.LOC_L2ID
    left outer join     [dim].[LOC_L3] L3 (nolock)
        on              F.LOC_L3ID = L3.LOC_L3ID
    left outer join     [dim].[LOC_L4] L4 (nolock)
        on              F.LOC_L4ID = L4.LOC_L4ID
    left outer join     [dim].[LOC_L5] L5 (nolock)
        on              F.LOC_L5ID = L5.LOC_L5ID
    where               IntervalType = 'DAY'
      and               ((DN1.DisplayName IN ('[Rail Dispatching]_[Product Dispatched_MET_To Export]',
                                              '[Rail Dispatching]_[Product Dispatched_MET_To Local]',
                                              '[Road Dispatching]_[Product Dispatched_MET_To Export]',
                                              '[Road Dispatching]_[Product Dispatched_MET_To Local]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Matimba]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Medupi]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Export]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Local]',
                                              '[Road Dispatching]_[Product Dispatched_SSCC_To Export]',
                                              '[Road Dispatching]_[Product Dispatched_SSCC_To Local]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Export Blinkpan]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Export Mbokodo]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Matimba]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Medupi]')
      and               S.Scenario in ('Actual', 'Plan', '18MRF', 'Budget'))
    or                  (DN1.DisplayName in  ('[Mining]_[Pit Waste_Overburden]',
                                              '[Mining]_[Pit Waste_Interburden]',
                                              '[Mining Contractor]_[Pit Waste_Interburden]',
                                              '[Mining Contractor]_[Pit Waste_Overburden]',
                                              '[GG6]_[Product_PSC]',
                                              '[GG7/10]_[Product_PSC]',
                                              '[GG8]_[Product_PSC]',
                                              '[GG4/5]_[Product_PSC]',
                                              '[GG3]_[Product_PSC]',
                                              '[GG1]_[Product_PSC]',
                                              '[GG10]_[Product_MET]',
                                              '[GG4/5]_[Product_MET]',
                                              '[GG1]_[Product_SSCC]',
                                              '[GG6]_[Product_SSCC]',
                                              '[GG1]_[ROM]',
                                              '[GG3]_[ROM]',
                                              '[GG4/5]_[ROM]',
                                              '[GG6]_[ROM]',
                                              '[GG8]_[ROM]',
                                              '[GG7/10]_[ROM]',
                                              '[GG7/8/10_ROM Handling]_[Feed]',
                                              '[GG7/8/10]_[Product_PSC]',
                                              '[GG4/5]_[Feed]',
                                              '[Stockyard A]_[Product Stock_PSC]',
                                              '[Stockyard B]_[Product Stock_SSCC_Low Ash]',
                                              '[Stockyard C]_[Product Stock_MET_Duff]',
                                              '[Stockyard C]_[Product Stock_MET_PCI]',
                                              '[Stockyard C]_[Product Stock_MET_Peas]',
                                              '[Stockyard C]_[Product Stock_MET_Small nuts]',
                                              '[Stockyard E]_[Product Stock_SSCC]',
                                              '[Stockyard F]_[Product Stock_PSC]',
                                              '[Strategic Stockyard A]_[Product Stock_PSC]',
                                              '[Strategic Stockyard B]_[Product Stock_PSC]')
      and               S.Scenario in ('Recon-Actual', 'Plan', '18MRF', 'Budget')))
    union all 
    select              F.MeasureID,
                        Co.CompanyCode,
                        Co.CompanyName Company,
                        Bu.BusinessUnit BusinessUnitCode,
                        Bu.BusinessUnitName BusinessUnit,
                        F.PeriodStart,
                        F.[Amount] [Value],
                        case when MeasureID IN (45331, 45314) then DN1.DisplayName + '_' + cast(MEASUREID as varchar(50))
                             else DN1.DisplayName
                        end DisplayName_L1,
                        S.Scenario [Version],
                        IntervalType,
                        DN3.DisplayName DisplayName_L3,
                        K.KPI,
                        K1.KPI_L1,
                        K2.KPI_L2,
                        K3.KPI_L3,
                        K4.KPI_L4,
                        K5.KPI_L5,
                        LastUpdate,
                        L.[Location],
                        L1.LOC_L1,
                        L2.LOC_L2,
                        L3.LOC_L3,
                        L4.LOC_L4,
                        L5.LOC_L5,
                        LimitLowLow,
                        LimitLow,
                        LimitHigh,
                        LimitHighHigh,
                        case when  K1.[KPI_L1] = 'Pit Waste' then 'Waste/Overburden' else K1.[KPI_L1] end [MiningKPI],
                        case when  S.Scenario = '18MRF' then 'Forecast' else S.Scenario end [Scenario],
                        case when   K.[KPI] = 'Product_PSC' then 'PSC' 
                             when   K.[KPI] = 'Product_SSCC' then 'SSCC' 
                             when   K.[KPI] = 'Product_MET' then 'MET' 
                             else null end [ProductKPI],
                        case when   K.[KPI] in ('Product_PSC', 'Product_SSCC', 'Product_MET') then left(K.[KPI],7) else null end [Product]
    from                [pending].[ProductionTranGG] F (nolock)
    left outer join     [dim].[Company] Co (nolock)
        on              F.CompanyID = Co.CompanyID
    left outer join     [dim].[BusinessUnit] Bu (nolock)
        on              F.BusinessUnitID = Bu.BusinessUnitID
    left outer join     [dim].[DisplayName] DN1 (nolock)
        on              F.DisplayNameIDL1 = DN1.[DisplayNameID]
    left outer join     [dim].[Scenario] S (nolock)
        on              F.ScenarioID = S.ScenarioID
    left outer join     [dim].[DisplayName] DN3 (nolock)
        on              F.DisplayNameIDL3 = DN3.[DisplayNameID]
    left outer join     [dim].[ProductionKPI] K (nolock)
        on              F.KPIID = K.KPIID
    left outer join     [dim].[ProductionKPI_L1] K1 (nolock)
        on              F.KPIL1ID = K1.KPIL1ID
    left outer join     [dim].[ProductionKPI_L2] K2 (nolock)
        on              F.KPIL2ID = K2.KPIL2ID
    left outer join     [dim].[ProductionKPI_L3] K3 (nolock)
        on              F.KPIL3ID = K3.KPIL3ID
    left outer join     [dim].[ProductionKPI_L4] K4 (nolock)
        on              F.KPIL4ID = K4.KPIL4ID
    left outer join     [dim].[ProductionKPI_L5] K5 (nolock)
        on              F.KPIL5ID = K5.KPIL5ID
    left outer join     [dim].[Location] L (nolock)
        on              F.LocationID = L.LocationID
    left outer join     [dim].[LOC_L1] L1 (nolock)
        on              F.LOC_L1ID = L1.LOC_L1ID
    left outer join     [dim].[LOC_L2] L2 (nolock)
        on              F.LOC_L2ID = L2.LOC_L2ID
    left outer join     [dim].[LOC_L3] L3 (nolock)
        on              F.LOC_L3ID = L3.LOC_L3ID
    left outer join     [dim].[LOC_L4] L4 (nolock)
        on              F.LOC_L4ID = L4.LOC_L4ID
    left outer join     [dim].[LOC_L5] L5 (nolock)
        on              F.LOC_L5ID = L5.LOC_L5ID
    where               IntervalType = 'DAY'
      and               ((DN1.DisplayName IN ('[Rail Dispatching]_[Product Dispatched_MET_To Export]',
                                              '[Rail Dispatching]_[Product Dispatched_MET_To Local]',
                                              '[Road Dispatching]_[Product Dispatched_MET_To Export]',
                                              '[Road Dispatching]_[Product Dispatched_MET_To Local]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Matimba]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Medupi]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Export]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Local]',
                                              '[Road Dispatching]_[Product Dispatched_SSCC_To Export]',
                                              '[Road Dispatching]_[Product Dispatched_SSCC_To Local]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Export Blinkpan]',
                                              '[Rail Dispatching]_[Product Dispatched_SSCC_To Export Mbokodo]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Matimba]',
                                              '[Eskom Dispatching]_[Product Dispatched_PSC_To Medupi]')
      and               S.Scenario in ('Actual', 'Plan', '18MRF', 'Budget'))
    or                  (DN1.DisplayName in  ('[Mining]_[Pit Waste_Overburden]',
                                              '[Mining]_[Pit Waste_Interburden]',
                                              '[Mining Contractor]_[Pit Waste_Interburden]',
                                              '[Mining Contractor]_[Pit Waste_Overburden]',
                                              '[GG6]_[Product_PSC]',
                                              '[GG7/10]_[Product_PSC]',
                                              '[GG8]_[Product_PSC]',
                                              '[GG4/5]_[Product_PSC]',
                                              '[GG3]_[Product_PSC]',
                                              '[GG1]_[Product_PSC]',
                                              '[GG10]_[Product_MET]',
                                              '[GG4/5]_[Product_MET]',
                                              '[GG1]_[Product_SSCC]',
                                              '[GG6]_[Product_SSCC]',
                                              '[GG1]_[ROM]',
                                              '[GG3]_[ROM]',
                                              '[GG4/5]_[ROM]',
                                              '[GG6]_[ROM]',
                                              '[GG8]_[ROM]',
                                              '[GG7/10]_[ROM]',
                                              '[GG7/8/10_ROM Handling]_[Feed]',
                                              '[GG7/8/10]_[Product_PSC]',
                                              '[GG4/5]_[Feed]',
                                              '[Stockyard A]_[Product Stock_PSC]',
                                              '[Stockyard B]_[Product Stock_SSCC_Low Ash]',
                                              '[Stockyard C]_[Product Stock_MET_Duff]',
                                              '[Stockyard C]_[Product Stock_MET_PCI]',
                                              '[Stockyard C]_[Product Stock_MET_Peas]',
                                              '[Stockyard C]_[Product Stock_MET_Small nuts]',
                                              '[Stockyard E]_[Product Stock_SSCC]',
                                              '[Stockyard F]_[Product Stock_PSC]',
                                              '[Strategic Stockyard A]_[Product Stock_PSC]',
                                              '[Strategic Stockyard B]_[Product Stock_PSC]')
      and               S.Scenario in ('Recon-Actual', 'Plan', '18MRF', 'Budget')))
)
        select          measureID,
                        CompanyCode,
                        Company,
                        BusinessUnitCode,
                        BusinessUnit
                        PeriodStart,
                        [Value],
                        DisplayName_L1,
                        [Version],
                        IntervalType,
                        DisplayName_L3,
                        KPI,
                        KPI_L1,
                        KPI_L2,
                        KPI_L3,
                        KPI_L4,
                        KPI_L5,
                        LastUpdate,
                        [Location],
                        LOC_L1,
                        LOC_L2,
                        LOC_L3,
                        LOC_L4,
                        LOC_L5,
                        LimitLowLow,
                        LimitLow,
                        LimitHigh,
                        LimitHighHigh,
                        [MiningKPI],
                        [Scenario],
                        [ProductKPI],
                        [Product]
        from            MAIN
        union all
        select          0 as measureID,
                        CompanyCode,
                        Company,
                        BusinessUnitCode,
                        BusinessUnit
                        PeriodStart,
                        sum([Value]) as [Value],
                        case when DisplayName_L1 in ('[GG3]_[ROM]', '[GG4/5]_[ROM]') then '[GG3/4/5]_[ROM]'
                             when DisplayName_L1 in ('[GG4/5]_[Product_PSC]', '[GG3]_[Product_PSC]') then '[GG3/4/5]_[Product_PSC]'
                             when DisplayName_L1 in ('[GG7/10]_[ROM]', '[GG8]_[ROM]') then '[GG7/8/10]_[ROM]'
                             when DisplayName_L1 in ('[GG4/5]_[Product_PSC]', '[GG3]_[Product_PSC]', '[GG7/10]_[Product_PSC]', '[GG8]_[Product_PSC]',
                                        '[GG1]_[Product_PSC]', '[GG10]_[Product_MET]', '[GG4/5]_[Product_MET]', '[GG1]_[Product_SSCC]', '[GG6]_[Product_SSCC]') then 'Production%'
                        end as DisplayName_L1,
                        [Version],
                        IntervalType,
                        null as DisplayName_L3,
                        KPI,
                        KPI_L1,
                        KPI_L2,
                        KPI_L3,
                        KPI_L4,
                        KPI_L5,
                        null as     LastUpdate,
                        case when DisplayName_L1 in ('[GG3]_[ROM]', '[GG4/5]_[ROM]', '[GG4/5]_[Product_PSC]', '[GG3]_[Product_PSC]') then 'GG3/4/5'
                             when DisplayName_L1 in ('[GG7/10]_[ROM]', '[GG8]_[ROM]') then 'GG7/8/10'
                             when DisplayName_L1 in ('[GG4/5]_[Product_PSC]', '[GG3]_[Product_PSC]', '[GG7/10]_[Product_PSC]', '[GG8]_[Product_PSC]',
                                        '[GG1]_[Product_PSC]', '[GG10]_[Product_MET]', '[GG4/5]_[Product_MET]', '[GG1]_[Product_SSCC]', '[GG6]_[Product_SSCC]') then '[GGC]_[Production%]'
                        end as [Location],
                        null as LOC_L1,
                        null as LOC_L2,
                        null as LOC_L3,
                        null as LOC_L4,
                        null as LOC_L5,
                        null as LimitLowLow,
                        null as LimitLow,
                        null as LimitHigh,
                        null as LimitHighHigh,
                        [MiningKPI],
                        [Scenario],
                        [ProductKPI],
                        [Product]
        from            MAIN
        where           DisplayName_L1 in ('[GG3]_[ROM]', '[GG4/5]_[ROM]', '[GG7/10]_[ROM]', '[GG8]_[ROM]',
                                           '[GG4/5]_[Product_PSC]', '[GG3]_[Product_PSC]', '[GG7/10]_[Product_PSC]', '[GG8]_[Product_PSC]',
                                           '[GG1]_[Product_PSC]', '[GG10]_[Product_MET]', '[GG4/5]_[Product_MET]', '[GG1]_[Product_SSCC]', '[GG6]_[Product_SSCC]')
        group by        PeriodStart,
                        CompanyCode,
                        Company,
                        BusinessUnitCode,
                        BusinessUnit,
                        [Version],
                        IntervalType,
                        DisplayName_L1,
                        KPI,
                        KPI_L1,
                        KPI_L2,
                        KPI_L3,
                        KPI_L4,
                        KPI_L5,
                        [MiningKPI],
                        [Scenario],
                        [ProductKPI],
                        [Product]

go


