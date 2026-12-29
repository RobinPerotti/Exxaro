select      *
into        dbo.ActualBudgetCostsStg
from        (
select   [LEDNR]                                  [Ledger]
        ,[OBJNR]                                  [ObjectNumber]
        ,[GJAHR]                                  [Year]
        ,[WRTTP]                                  [ValueType]
        ,[VERSN]                                  [Version]
        ,[KSTAR]                                  [CostElement]
        ,[VRGNG]                                  [BusTran]
	    ,[VTYPE_BIW]                              [ValueTypeReporting]
	    ,[MEASTYPE_BIW]                           [MeasureTypeReporting]
	    ,[VTDETAIL_BIW]                           [ValueTypeDetailReporting]
	    ,[VTSTAT_BIW]                             [StatisticsID]
	    ,[VALUTYP]                                [ValuationView]     
        ,[BEKNZ]                                  [DebitCredit]
        ,[TWAER]                                  [Currency]
        ,[PERBL]                                  [PeriodBlock]
        ,[MEINH]                                  [UnitOfMeasure]
	    ,case when ActualTC = 'WTG001' then 'Jan'
              when ActualTC = 'WTG002' then 'Feb'
              when ActualTC = 'WTG003' then 'Mar'
              when ActualTC = 'WTG004' then 'Apr'
              when ActualTC = 'WTG005' then 'May'
              when ActualTC = 'WTG006' then 'Jun'
              when ActualTC = 'WTG007' then 'Jul'
              when ActualTC = 'WTG008' then 'Aug'
              when ActualTC = 'WTG009' then 'Sep'
              when ActualTC = 'WTG010' then 'Oct'
              when ActualTC = 'WTG011' then 'Nov'
              else 'Dec' end                      [MonthShort]
        ,replace(ActualTC,'WTG0','')              [Month]
	    ,Actual                                   [Value]
	    ,[Type] =                                 'Actual'
        ,[BELTP]                                  [DebitType]
        ,[TIMESTMP]                               [TimeStamp]
        ,[BUKRS]                                  [CompanyCode]
        ,[FKBER]                                  [FunctionalArea]
        ,[SEGMENT]                                [Segment]
        ,[GEBER]                                  [Fund]
        ,[GRANT_NBR]                              [Grant]
        ,[BUDGET_PD]                              [BudgetPeriod]
        ,[LOAD_DATE]                              [LoadDate]
from    ( select  C.*,K.VALUTYP, T.VTSTAT_BIW, T.VTDETAIL_BIW, T.MEASTYPE_BIW, T.VTYPE_BIW 
          from    [dbo].[COSS] C
          left outer join COSP_VTYPE T
             on   C.WRTTP                 =   T.WRTTP_OLTP
            and   C.VRGNG                 =   T.VRGNG_OLTP
          left outer join TKA09 K
             on   substring(C.OBJNR,3,4)  =   K.KOKRS
            and   C.VERSN                 =   K.VERSN
          where   substring(C.OBJNR, 1, 2) =   'KS'
            and   C.GJAHR                 >=  datepart(YYYY,getdate())-3
            and   C.WRTTP                 =   '04'
            and   C.VERSN                 =   '000'
            and   C.BUKRS                 in  ('BC01', 'GG01','EMC1','LP01')
        ) CS
unpivot 
        (Actual for [ActualTC] 
            in ([WTG001] 
               ,[WTG002]
               ,[WTG003] 
               ,[WTG004] 
               ,[WTG005] 
               ,[WTG006] 
               ,[WTG007] 
               ,[WTG008] 
               ,[WTG009] 
               ,[WTG010] 
               ,[WTG011] 
               ,[WTG012]
               ) 
        ) as CS
union all
select   [LEDNR]                                  [Ledger]
        ,[OBJNR]                                  [ObjectNumber]
        ,[GJAHR]                                  [Year]
        ,[WRTTP]                                  [ValueType]
        ,[VERSN]                                  [Version]
        ,[KSTAR]                                  [CostElement]
        ,[VRGNG]                                  [BusTran]
	    ,[VTYPE_BIW]                              [ValueTypeReporting]
	    ,[MEASTYPE_BIW]                           [MeasureTypeReporting]
	    ,[VTDETAIL_BIW]                           [ValueTypeDetailReporting]
	    ,[VTSTAT_BIW]                             [StatisticsID]
	    ,[VALUTYP]                                [ValuationView]     
        ,[BEKNZ]                                  [DebitCredit]
        ,[TWAER]                                  [Currency]
        ,[PERBL]                                  [PeriodBlock]
        ,[MEINH]                                  [UnitOfMeasure]
	    ,case when ActualTC = 'WTG001' then 'Jan'
              when ActualTC = 'WTG002' then 'Feb'
              when ActualTC = 'WTG003' then 'Mar'
              when ActualTC = 'WTG004' then 'Apr'
              when ActualTC = 'WTG005' then 'May'
              when ActualTC = 'WTG006' then 'Jun'
              when ActualTC = 'WTG007' then 'Jul'
              when ActualTC = 'WTG008' then 'Aug'
              when ActualTC = 'WTG009' then 'Sep'
              when ActualTC = 'WTG010' then 'Oct'
              when ActualTC = 'WTG011' then 'Nov'
              else 'Dec' end                      [MonthShort]
        ,replace(ActualTC,'WTG0','')              [Month]
	    ,Actual                                   [Value]
	    ,[Type] =                                 'Actual'
        ,[BELTP]                                  [DebitType]
        ,[TIMESTMP]                               [TimeStamp]
        ,[BUKRS]                                  [CompanyCode]
        ,[FKBER]                                  [FunctionalArea]
        ,[SEGMENT]                                [Segment]
        ,[GEBER]                                  [Fund]
        ,[GRANT_NBR]                              [Grant]
        ,[BUDGET_PD]                              [BudgetPeriod]
        ,[LOAD_DATE]                              [LoadDate]
from    ( select  C.*,K.VALUTYP, T.VTSTAT_BIW, T.VTDETAIL_BIW, T.MEASTYPE_BIW, T.VTYPE_BIW 
          from    [dbo].[COSP] C
          left outer join COSP_VTYPE T
             on   C.WRTTP                 =   T.WRTTP_OLTP
            and   C.VRGNG                 =   T.VRGNG_OLTP
          left outer join TKA09 K
             on   substring(C.OBJNR,3,4)  =   K.KOKRS
            and   C.VERSN                 =   K.VERSN
          where  substring(C.OBJNR, 1, 2) =   'KS'
            and   C.GJAHR                 >=  datepart(YYYY,getdate())-3
            and   C.WRTTP                 =   '04'
            and   C.VERSN                 =   '000'
            and   C.BUKRS                 in  ('BC01', 'GG01','EMC1','LP01')
        ) CS
unpivot 
        (Actual for [ActualTC] 
            in ([WTG001] 
               ,[WTG002]
               ,[WTG003] 
               ,[WTG004] 
               ,[WTG005] 
               ,[WTG006] 
               ,[WTG007] 
               ,[WTG008] 
               ,[WTG009] 
               ,[WTG010] 
               ,[WTG011] 
               ,[WTG012]  
               ) 
        ) as CS
union all 
select   [LEDNR]                                  [Ledger]
        ,[OBJNR]                                  [ObjectNumber]
        ,[GJAHR]                                  [Year]
        ,[WRTTP]                                  [ValueType]
        ,[VERSN]                                  [Version]
        ,[KSTAR]                                  [CostElement]
        ,[VRGNG]                                  [BusTran]
	    ,[VTYPE_BIW]                              [ValueTypeReporting]
	    ,[MEASTYPE_BIW]                           [MeasureTypeReporting]
	    ,[VTDETAIL_BIW]                           [ValueTypeDetailReporting]
	    ,[VTSTAT_BIW]                             [StatisticsID]
	    ,[VALUTYP]                                [ValuationView]     
        ,[BEKNZ]                                  [DebitCredit]
        ,[TWAER]                                  [Currency]
        ,[PERBL]                                  [PeriodBlock]
        ,[MEINH]                                  [UnitOfMeasure]
	    ,case when ActualTC = 'WTG001' then 'Jan'
              when ActualTC = 'WTG002' then 'Feb'
              when ActualTC = 'WTG003' then 'Mar'
              when ActualTC = 'WTG004' then 'Apr'
              when ActualTC = 'WTG005' then 'May'
              when ActualTC = 'WTG006' then 'Jun'
              when ActualTC = 'WTG007' then 'Jul'
              when ActualTC = 'WTG008' then 'Aug'
              when ActualTC = 'WTG009' then 'Sep'
              when ActualTC = 'WTG010' then 'Oct'
              when ActualTC = 'WTG011' then 'Nov'
              else 'Dec' end                      [MonthShort]
        ,replace(ActualTC,'WTG0','')              [Month]
	    ,Actual                                   [Value]
	    ,[Type] =                                 'Budget'
        ,[BELTP]                                  [DebitType]
        ,[TIMESTMP]                               [TimeStamp]
        ,case when CC = 'BC' then 'BC01'
              when CC = 'LP' then 'LP01'
              when CC = 'EM' then 'EMC1'
              when CC = 'GG' then 'GG01'
              else 'MAF' end                      [CompanyCode]
        ,[FKBER]                                  [FunctionalArea]
        ,[SEGMENT]                                [Segment]
        ,[GEBER]                                  [Fund]
        ,[GRANT_NBR]                              [Grant]
        ,[BUDGET_PD]                              [BudgetPeriod]
        ,[LOAD_DATE]                              [LoadDate]
from    ( select  C.*,substring(C.OBJNR,7,2) CC, K.VALUTYP, T.VTSTAT_BIW, T.VTDETAIL_BIW, T.MEASTYPE_BIW, T.VTYPE_BIW 
          from    [dbo].[COSP] C
          left outer join COSP_VTYPE T
             on   C.WRTTP                 =   T.WRTTP_OLTP
            and   C.VRGNG                 =   T.VRGNG_OLTP
          left outer join TKA09 K
             on   substring(C.OBJNR,3,4)  =   K.KOKRS
            and   C.VERSN                 =   K.VERSN
          where  substring(C.OBJNR, 1, 2) =   'KS'
            and   C.GJAHR                 >=  datepart(YYYY,getdate())-3
            and   C.WRTTP                 =   '01'
            and   C.VERSN                 =   '000'
            and   substring(OBJNR,7,2)    in  ('BC', 'LP', 'EM', 'GG')
        ) CP
unpivot 
        (Actual for [ActualTC] 
            in ([WTG001] 
               ,[WTG002]
               ,[WTG003] 
               ,[WTG004] 
               ,[WTG005] 
               ,[WTG006] 
               ,[WTG007] 
               ,[WTG008] 
               ,[WTG009] 
               ,[WTG010] 
               ,[WTG011] 
               ,[WTG012]  
               ) 
        ) as CP
            ) as ABC
