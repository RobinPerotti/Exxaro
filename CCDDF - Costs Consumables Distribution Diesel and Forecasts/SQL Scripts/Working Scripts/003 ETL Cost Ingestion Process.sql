/********************************************************************************************/
/*	NAME:       Cost Data Ingestion Process													*/
/*	PURPOSE:	Determine the SQL Processes and Test Data Ingestion.						*/
/********************************************************************************************/
/*	AUTHOR:          Robin Perotti															*/
/*	CREATED:         2026-05-27																*/
/********************************************************************************************/
/*	DEPENDENCIES:	ecc.RD_CostCenter														*/
/*					ecc.RD_CostCenterDescription											*/
/*					ecc.RD_CostElementDescription											*/
/********************************************************************************************/
/*	PARAMETERS:      [List of inputs if this is a Stored Procedure]							*/
/********************************************************************************************/
/*	MODIFICATION HISTORY:																	*/
/*	Date		|	Developer			|	Description										*/
/* ------------ |----------------------	|---------------------------------------------------*/
/* 2026-05-27	|	Robin Perotti		|	Initial creation.								*/
/********************************************************************************************/

/* 01	Truncate RD_Cost Table	
select count(*) from ecc.RD_CostCenter;					-- 11068
select count(*) from ecc.RD_CostCenterDescription;		-- 11068
select count(*) from ecc.RD_CostElementDescription;		-- 0
*/

truncate table ecc.RD_CostCenter;
truncate table ecc.RD_CostCenterDescription;
truncate table ecc.RD_CostElementDescription;

/* 02 Load RD_Cost Center */

--from 001 LAKE_SAP_ECC [dbo].[CSKS]
--Into 002 RDM_SAP_BW  ecc.RD_CostCenter

/* 03 Load Cost Center Description */

--from 001 LAKE_SAP_ECC [dbo].[CSKT]
--Into 002 RDM_SAP_BW  ecc.RD_CostCenterDescription

/* 04 Load Cost Element Description */

--from 001 LAKE_SAP_ECC [dbo].[CSKU]
--Into 002 RDM_SAP_BW  ecc.RD_CostElemantDescription

/* 05 Execute SQL (Truncate from Lake_SAP_ECC */

truncate table [dbo].[CostCenter_GGR_GG01];
truncate table [dbo].[CE_Hierarchy];

/* 06 Execute SQL (Exec Stored Proc from Lake_SAP_ECC */


GO 
Insert into [dbo].[CostCenter_CC]
EXec [dbo].[usp_CostCenter_All];

GO 
Exec dbo.usp_CostElement;

/* 07 Execute SQL truncate tables in  Lake_SAP_ECC */


Truncate table ecc.RD_ActualBudgetCostsStg;
Truncate table ecc.RD_ActualBudgetCosts;

/* 08 Load Actual Budget Costs from Lake_SAP_ECC into RDM_SAP_BW ecc,RD_ActualBudgetCostsStg*/
---SOurce Query on LAKE_SAP_ECC

SELECT [LEDNR] Ledger
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as StatistisID
	  ,( Select VALUTYP from TKA09 
	  WHERE KOKRS =  SUBSTRING(CS.OBJNR,3,4)
	  AND VERSN = CS.VERSN ) as ValuatioNView      -- select  * from tka09
      --,[VBUND]
      --,[PARGB]
      ,[BEKNZ] DebitCredit
      ,[TWAER] Currency
      ,[PERBL] PeriodBlock
      ,[MEINH] UnitOfMeasure
	  ,ActualTC
      , REPLACE(ActualTC,'WTG0','') as [Month]
	   , Actual as [Value]
	  , [Type] = 'Actual'
      ,[BELTP] DebitType
      ,[TIMESTMP]
      ,[BUKRS] CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
      ,[LOAD_DATE] LoadDate
  FROM ( SELECT * FROM [dbo].[COSS] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR >= DATEPART(YYYY,GETDATE())-3
  AND WRTTP = '04'
  AND VERSN = '000'
  AND BUKRS in ('BC01', 'GG01','EMC1','LP01')
  --AND objnr = 'KSIM01BC7283'
  ) CS
  unpivot 
  ( Actual FOR [ActualTC] 
    in (    [WTG001] 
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
      ,[WTG012]  ) ) AS CS

	 
union all

SELECT [LEDNR] Ledger
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CS.WRTTP
	  AND VRGNG_OLTP= CS.VRGNG ) as StatistisID
	  ,( Select VALUTYP from TKA09 
	  WHERE KOKRS =  SUBSTRING(CS.OBJNR,3,4)
	  AND VERSN = CS.VERSN ) as ValuatioNView      -- select  * from tka09
      --,[VBUND]
      --,[PARGB]
      ,[BEKNZ] DebitCredit
      ,[TWAER] Currency
      ,[PERBL] PeriodBlock
      ,[MEINH] UnitOfMeasure
	  ,ActualTC
      , REPLACE(ActualTC,'WTG0','') as [Month]
	   , Actual as [Value]
	  , [Type] = 'Actual'
      ,[BELTP] DebitType
      ,[TIMESTMP]
      ,[BUKRS] CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
      ,[LOAD_DATE] LoadDate
  FROM ( SELECT * FROM [dbo].[COSP] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR >= DATEPART(YYYY,GETDATE())-3
  AND WRTTP = '04'
  AND VERSN = '000'
  AND BUKRS in ('BC01', 'GG01','EMC1','LP01')
  --AND objnr = 'KSIM01BC7283'
  ) CS
  unpivot 
  ( Actual FOR [ActualTC] 
    in (    [WTG001] 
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
      ,[WTG012]  ) ) AS CS

union all 

SELECT [LEDNR] Ledger
      ,[OBJNR] ObjectNumber
      ,[GJAHR] [Year]
      ,[WRTTP] [ValueType]
      ,[VERSN] [Version]
      ,[KSTAR] [CostElement]
     -- ,[HRKFT] 
      ,[VRGNG] [BusTran]
	  	  ,(  select VTYPE_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeReporting
	  ,(  select MEASTYPE_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as MeasureTypeReporting
	  ,(  select VTDETAIL_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as ValueTypeDetailReporting
	  ,(  select VTSTAT_BIW from COSP_VTYPE 
	  WHERE WRTTP_OLTP = CP.WRTTP
	  AND VRGNG_OLTP= CP.VRGNG ) as StatistisID
	  ,( Select VALUTYP from TKA09 
	  WHERE KOKRS = SUBSTRING(CP.OBJNR,3,4) 
	  AND VERSN = CP.VERSN ) as ValuatioNView
      --,[VBUND]
      --,[PARGB]
      ,[BEKNZ] DebitCredit
      ,[TWAER] Currency
      ,[PERBL] PeriodBlock
      ,[MEINH] UnitOfMeasure
	  ,ActualTC
      , REPLACE(ActualTC,'WTG0','') as [Month]
	  , Actual as [Value]
	  , [Type] = 'Budget'
      ,[BELTP] DebitType
      ,[TIMESTMP]
      ,[BUKRS] CompanyCode
      ,[FKBER] FunctionalArea
      ,[SEGMENT] Segment
      ,[GEBER] Fund
      ,[GRANT_NBR] [Grant]
      ,[BUDGET_PD] [BudgetPeriod]
      ,[LOAD_DATE] LoadDate
  FROM ( SELECT * FROM [dbo].[COSP] 
  where SUBSTRING(OBJNR, 1, 2) = 'KS'
  AND
    GJAHR >= DATEPART(YYYY,GETDATE())-3
  AND WRTTP = '01'
  AND VERSN = '000'
  AND BUKRS in ('BC01', 'GG01','EMC1','LP01')
  --AND objnr = 'KSIM01BC7283'
  ) CP
  unpivot 
  ( Actual FOR [ActualTC] 
    in (    [WTG001] 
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
      ,[WTG012]  ) ) AS CP









