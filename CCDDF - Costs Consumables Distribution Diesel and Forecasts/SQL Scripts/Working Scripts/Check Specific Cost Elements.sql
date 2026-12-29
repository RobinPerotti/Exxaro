declare @CE1 as nvarchar(10), @CE2 as nvarchar(10), @CE3 as nvarchar(10), @CE4 as nvarchar(10)
declare @BU1 as nvarchar(10), @BU2 as nvarchar(10), @BU3 as nvarchar(10), @BU4 as nvarchar(10)
declare @YR1 as nvarchar(10), @YR2 as nvarchar(10)
set @CE1	=		'0000406105'
set @CE2	=		'0000430000'
set @CE3	=		''
set @CE4	=		''
set @BU1	=		'GG01'
set @BU2	=		'BC01'
set @BU3	=		'LP01'
set @BU4	=		'EMC1'
set	@YR1	=		'2025'
set @YR2	=		'2026a'

drop table if exists #T
drop table if exists #S

select   GJAHR, Scenario, BUKRS,  KSTAR, 
         isnull([001],0) [01], isnull([002],0) [02], 
         isnull([003],0) [03], isnull([004],0) [04],
         isnull([005],0) [05], isnull([006],0) [06], 
         isnull([007],0) [07], isnull([008],0) [08], 
         isnull([009],0) [09], isnull([010],0) [10],
         isnull([011],0) [11], isnull([012],0) [12]
into     #T
from     (select      EP.BUKRS, EP.KSTAR, EP.GJAHR, EP.PERIO, [EP].[WRTTP], [EP].[WTGBTR],
                     case when [WRTTP] = '04' then 'Actual' else 'Budget' end Scenario
         from        [staging].[COBK] BK
         inner join  [staging].[COEP] EP
            on       BK.BELNR        =       EP.BELNR
         where       KSTAR           in      (@CE1, @CE2, @CE3, @CE4)
           and       BK.GJAHR        in      (@Yr1, @YR2)
           and       EP.BUKRS        in      (@BU1, @BU2, @BU3, @BU4)
           and       EP.[WRTTP]      =        '04' ) as SourceTable
pivot    (sum([WTGBTR]) for PERIO    in      ([001], [002], [003], [004], [005], [006], 
                                              [007], [008], [009], [010], [011], [012])) as PivotData
order by GJAHR, Scenario, BUKRS, KSTAR


select      GJAHR, Scenario, BUKRS, KSTAR, [01],[02],[03],[04],[05],[06],[07],[08],[09],[10],[11],[12]
into        #S
from        (
select      GJAHR, case when [WRTTP] = '04' then 'Actual' else 'Budget' end Scenario, BUKRS, KSTAR, 
            sum(WTG001) [01], sum(WTG002) [02],
            sum(WTG003) [03], sum(WTG004) [04],
            sum(WTG005) [05], sum(WTG006) [06],
            sum(WTG007) [07], sum(WTG008) [08],
            sum(WTG009) [09], sum(WTG010) [10],
            sum(WTG011) [11], sum(WTG012) [12]
from        dbo.COSS
where       KSTAR   in      (@CE1,@CE2,@CE3,@CE4)
  and       GJAHR   in      (@YR1, @YR2)
  and       BUKRS   in      (@BU1,@BU2,@BU3,@BU4)
group by    GJAHR, case when [WRTTP] = '04' then 'Actual' else 'Budget' end, BUKRS, KSTAR
union all
select      GJAHR, case when [WRTTP] = '04' then 'Actual' else 'Budget' end Scenario, BUKRS, KSTAR, 
            sum(WTG001) [01], sum(WTG002) [02],
            sum(WTG003) [03], sum(WTG004) [04],
            sum(WTG005) [05], sum(WTG006) [06],
            sum(WTG007) [07], sum(WTG008) [08],
            sum(WTG009) [09], sum(WTG010) [10],
            sum(WTG011) [11], sum(WTG012) [12]
from        dbo.COSP
where       KSTAR   in      (@CE1,@CE2,@CE3,@CE4)
  and       GJAHR   in      (@YR1, @YR2)
  and       BUKRS   in      (@BU1,@BU2,@BU3,@BU4)
group by    GJAHR, case when [WRTTP] = '04' then 'Actual' else 'Budget' end, BUKRS, KSTAR) as ZX
order by    GJAHR, Scenario, BUKRS, KSTAR

select      GJAHR, Scenario, BUKRS,  KSTAR, format(sum(cast([01] as decimal(28,2))), 'N2') [01], 
                                            format(sum(cast([02] as decimal(28,2))), 'N2') [02], 
                                            format(sum(cast([03] as decimal(28,2))), 'N2') [03], 
                                            format(sum(cast([04] as decimal(28,2))), 'N2') [04], 
                                            format(sum(cast([05] as decimal(28,2))), 'N2') [05], 
                                            format(sum(cast([06] as decimal(28,2))), 'N2') [06], 
                                            format(sum(cast([07] as decimal(28,2))), 'N2') [07], 
                                            format(sum(cast([08] as decimal(28,2))), 'N2') [08], 
                                            format(sum(cast([09] as decimal(28,2))), 'N2') [09], 
                                            format(sum(cast([10] as decimal(28,2))), 'N2') [10], 
                                            format(sum(cast([11] as decimal(28,2))), 'N2') [11], 
                                            format(sum(cast([12] as decimal(28,2))), 'N2') [12]  
from #T
group by    GJAHR, Scenario, BUKRS,  KSTAR
order by    GJAHR, Scenario, BUKRS,  KSTAR

select      GJAHR, Scenario, BUKRS,  KSTAR, format(sum(cast([01] as decimal(28,2))), 'N2') [01], 
                                            format(sum(cast([02] as decimal(28,2))), 'N2') [02], 
                                            format(sum(cast([03] as decimal(28,2))), 'N2') [03], 
                                            format(sum(cast([04] as decimal(28,2))), 'N2') [04], 
                                            format(sum(cast([05] as decimal(28,2))), 'N2') [05], 
                                            format(sum(cast([06] as decimal(28,2))), 'N2') [06], 
                                            format(sum(cast([07] as decimal(28,2))), 'N2') [07], 
                                            format(sum(cast([08] as decimal(28,2))), 'N2') [08], 
                                            format(sum(cast([09] as decimal(28,2))), 'N2') [09], 
                                            format(sum(cast([10] as decimal(28,2))), 'N2') [10], 
                                            format(sum(cast([11] as decimal(28,2))), 'N2') [11], 
                                            format(sum(cast([12] as decimal(28,2))), 'N2') [12]  
from #S
group by    GJAHR, Scenario, BUKRS,  KSTAR
order by    GJAHR, Scenario, BUKRS,  KSTAR
