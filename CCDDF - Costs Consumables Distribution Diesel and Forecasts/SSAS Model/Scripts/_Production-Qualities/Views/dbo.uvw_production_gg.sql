set ansi_nulls on
go

set quoted_identifier on
go

create view [dbo].[uvw_production_gg]
as
with MAIN as
        (   select          MeasureID,
                            PeriodStart,
                            [Value],
                            case when MEASUREID in (45331, 45314) 
                                        then concat(DisplayName_L1,'_',cast(MEASUREID as varchar(50)))
                                 else DisplayName_L1
                            end DisplayName_L1,
                            [version],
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
                            case when   [KPI_L1]    = 'Pit Waste'       then 'Waste/Overburden' 
                                 else [KPI_L1] end [MiningKPI],
                            case when   [Version]   = '18MRF'           then 'Forecast' 
                                 else [Version] end [Scenario],
                            case when   [KPI]       = 'Product_PSC'     then 'PSC' 
                                 when   [KPI]       = 'Product_SSCC'    then 'SSCC' 
                                 when   [KPI]       = 'Product_MET'     then 'MET' 
                                 else null end [ProductKPI],
                            case when   [KPI]       in ('Product_PSC', 'Product_SSCC', 'Product_MET') then left([KPI],7) 
                                 else null end [Product]
            from            [staging].[GGProduction] (nolock)
            where           IntervalType = 'DAY'
              and           ((DisplayName_L1 IN ('[Rail Dispatching]_[Product Dispatched_MET_To Export]',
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
              and           [Version] in ('Actual', 'Plan', '18MRF', 'Budget'))
            or              (DisplayName_L1 in ('[Mining]_[Pit Waste_Overburden]',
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
              and           [Version] in ('Recon-Actual', 'Plan', '18MRF', 'Budget')))
        )
            select          measureID,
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
            group by        PeriodStart, [Version], IntervalType, DisplayName_L1, KPI, KPI_L1, KPI_L2, KPI_L3, KPI_L4, KPI_L5, [MiningKPI], [Scenario], [ProductKPI], [Product]

go


