insert into [staging].[ActualBudgetCosts]		
			( [Ledger]
			 ,[ObjectNumber]
			 ,[Year]
			 ,[ValueType]
			 ,[Version]
			 ,[CostElement]
			 ,[BusTran]
			 ,[ValueTypeReporting]
			 ,[MeasureTypeReporting]
			 ,[ValueTypeDetailReporting]
			 ,[StatistisID]
			 ,[ValuatioNView]
			 ,[DebitCredit]
			 ,[Currency]
			 ,[PeriodBlock]
			 ,[UnitOfMeasure]
			 ,[ActualTC]
			 ,[Month]
			 ,[Value]
			 ,[Type]
			 ,[DebitType]
			 ,[TIMESTMP]
			 ,[CompanyCode]
			 ,[FunctionalArea]
			 ,[Segment]
			 ,[Fund]
			 ,[Grant]
			 ,[BudgetPeriod]
			 ,[LoadDate])
--Jan
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG001'			ActualTC
		,'01'				[Month]
		,C.[WTG001]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--Feb
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG002'			ActualTC
		,'02'				[Month]
		,C.[WTG002]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--mar
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG003'			ActualTC
		,'03'				[Month]
		,C.[WTG003]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--apr
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG004'			ActualTC
		,'04'				[Month]
		,C.[WTG004]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--may
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG005'			ActualTC
		,'05'				[Month]
		,C.[WTG005]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--jun
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG006'			ActualTC
		,'06'				[Month]
		,C.[WTG006]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--jul
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG007'			ActualTC
		,'07'				[Month]
		,C.[WTG007]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--aug
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG008'			ActualTC
		,'08'				[Month]
		,C.[WTG008]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--sep
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG009'			ActualTC
		,'09'				[Month]
		,C.[WTG009]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--oct
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG010'			ActualTC
		,'10'				[Month]
		,C.[WTG010]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--nov
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG011'			ActualTC
		,'11'				[Month]
		,C.[WTG011]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'
  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
--dec
union all
select	 C.[LEDNR]			[Ledger]	
		,C.[OBJNR]			[ObjectNumber]	
		,C.[GJAHR]			[Year]	
		,C.[WRTTP]			[ValueType]	
		,C.[VERSN]			[Version]	
		,C.[KSTAR]			[CostElement]	
		,C.[VRGNG]			[BusTran]
		,t.[VTYPE_BIW]		ValueTypeReporting
		,t.[MEASTYPE_BIW]	MeasureTypeReporting
		,t.[VTDETAIL_BIW]	ValueTypeDetailReporting
		,t.[VTSTAT_BIW]		StatisticsID
		,k.[VALUTYP]		ValuationView
		,C.[BEKNZ]			DebitCredit
		,C.[TWAER]			Currency
		,C.[PERBL]			PeriodBlock
		,C.[MEINH]			UnitOfMeasure
		,'WTG012'			ActualTC
		,'12'				[Month]
		,C.[WTG012]			[Value]
		,'Actual'			[Type]
		,C.[BELTP]			DebitType
		,C.[TIMESTMP]
		,C.[BUKRS]			CompanyCode
		,C.[FKBER]			FunctionalArea
		,C.[SEGMENT]		Segment
		,C.[GEBER]			Fund
		,C.[GRANT_NBR]		[Grant]
		,C.[BUDGET_PD]		[BudgetPeriod]
		,C.[LOAD_DATE]		LoadDate
from	[staging].[COSS] C
left outer join	[staging].[COSP_VTYPE] t
	on	C.WRTTP	=	t.WRTTP_OLTP
	and	C.VRGNG =	t.VRGNG_OLTP
left outer join	[staging].[TKA09] k
	on substring(C.OBJNR,3,4)	=	k.KOKRS
	and C.VERSN					=	k.VERSN
where substring(C.OBJNR, 1, 2)	= 'KS'
  and C.GJAHR					>= datepart(YYYY,getdate())-3
  and C.WRTTP					= '04'

  and C.VERSN					= '000'
  and C.BUKRS					in ('BC01', 'GG01','EMC1','LP01')
