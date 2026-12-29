declare           @BSFromDate       date           =  '2026-01-01'
declare           @ISFromDate       date           =  '2026-01-01'
declare           @ToDate           date           =  '2026-07-31'
declare           @AccountTxtFrom   nvarchar(1000) =  '0000895000'   --   '0000415112,0000415113,0000415114'
declare           @AccountTxtTo     nvarchar(1000) =  '0000895000'   --   '0000415112,0000415113,0000415114'
declare           @AccountIntFrom   int            =  415112        
declare           @AccountIntTo     int            =  415112 
declare           @FinYear          int            =  2025
declare           @MonthFrom        int            =  1
declare           @MonthTo          int            =  12
declare           @Office           nvarchar(1000) =  'GG01'         --  --('BC01,GG01,LP01,EMC1,CM01,CB01,DN01,EC01,HL01,TS01')



select            [h].[MANDT]                                             [Client],
                  [h].[BUKRS]                                             [CompanyCode],
                  [h].[BELNR]                                             [DocumentNumber],
                  [h].[GJAHR]                                             [FinancialYear],
                  [h].[MONAT]                                             [FinancialPeriod],
                  [h].[BLART]                                             [DocumentType],
                  try_cast([h].[BLDAT] as date)                           [DocumentDate],
                  try_cast([h].[BUDAT] as date)                           [PostingDate],
                  ltrim(rtrim([l].[HKONT]))                               [GLAccount],
                  ltrim(rtrim([l].[KOSTL]))                               [CostCentreCode],
                  case when [l].[SHKZG] = 'H' then 'Cr' else 'Dr' end     [DebitCreditInd],
                  [h].[WAERS]                                             [CurrencyCode],
                  [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)        [AmountLocalCurrency],
                  [l].[WRBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)        [AmountDocumentCurrency],
                  case when [h].[MONAT] = '01' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Jan_ZAR],
                  case when [h].[MONAT] = '02' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Feb_ZAR],
                  case when [h].[MONAT] = '03' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Mar_ZAR],
                  case when [h].[MONAT] = '04' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Apr_ZAR],
                  case when [h].[MONAT] = '05' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [May_ZAR],
                  case when [h].[MONAT] = '06' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Jun_ZAR],
                  case when [h].[MONAT] = '07' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Jul_ZAR],
                  case when [h].[MONAT] = '08' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Aug_ZAR],
                  case when [h].[MONAT] = '09' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Sep_ZAR],
                  case when [h].[MONAT] = '10' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Oct_ZAR],
                  case when [h].[MONAT] = '11' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Nov_ZAR],
                  case when [h].[MONAT] >= '12' 
                  then [l].[DMBTR] * 
                  (case when [l].[SHKZG] = 'H' then -1 else 1 end)
                  else 0 end                                              [Dec_ZAR],
                  replace(replace([l].[SGTXT], 
                  char(13), '|'), char(10), '|')                          [Narration],
                  replace(replace([h].[BKTXT], 
                  char(13), '|'), char(10), '|')                          [HeaderText]
from              [staging].[BKPF] (nolock) [h]
inner join        [staging].[BSEG] (nolock) [l] 
   on             [h].[MANDT]                      =        [l].[MANDT] 
  and             [h].[BUKRS]                      =        [l].[BUKRS] 
  and             [h].[BELNR]                      =        [l].[BELNR] 
  and             [h].[GJAHR]                      =        [l].[GJAHR]
inner join        (select  [value] [OfficeCode] 
                   from    string_split(@Office,',')) [O]
   on             [h].[BUKRS]                      =        [O].[OfficeCode]
where             cast([h].[GJAHR] as int)         =        @FinYear                               --(2026)
  and             cast([h].[MONAT] as int)         between  @MonthFrom        and   @MonthTo       --7
  and             [l].[HKONT]                      between  @AccountTxtFrom   and   @AccountTxtTo        --('0000415112')    -- 10-digit padded GL Account
  --and             cast([l].[HKONT] as int)         between  @AccountIntFrom   and   @AccountIntTo        --(415112)          -- 6 Digit Numeric Account
  --and             try_cast([h].[BUDAT] as date)    between  @ISFromDate       and   @ToDate

select	         [C].Client,
			         [C].ControllingArea,
			         [C].DocumentNumber,
			         [C].ObjectNumber,
			         [C].FinancialYear,
			         [C].FinancialPeriod,
			         [C].Scenario,
			         [C].ScenarioDet,
			         [C].TranDetVersion,
			         [C].DebitCredit,
			         [C].DebitType,
			         [C].CompanyCode,
			         [C].CostCentreCode,
			         [C].CostElementCode,
			         [C].PostingDate,
			         [C].CurrencyCode,
			         [C].UnitOfMeasureCode,
			         [C].AmountZAR,
			         [C].AmountTrxCur,
			         [C].AmountObjCur,
			         [C].Quantity,
			         [C].HeadText,
			         [C].Narration
from              staging.CostRawData (nolock) [C]
inner join        (select  [value] [OfficeCode] 
                   from    string_split(@Office,',')) [O]
   on             [C].[CompanyCode]                      =        [O].[OfficeCode]
where		         FinancialYear		=	@FinYear
  and		         CostElementCode	=	@AccountTxtFrom



  --BUZEI - Line Number
  --KOART - Account Type
  --UMSKZ}    Special GL
  --UMSKS}    Special GL
  --GSBER  -  Business Area
  --KURSR   - Exchange rate
  --SAKNR - GL Acc No
  --GVTYP - P&L Acc type




  /*

      --[h].[BSTAT] [DocStatus],
    --[h].[CPUDT] SystemDate,
    --[h].[AWKEY] ReferenceKey,
    --[h].[AWTYP] RefrenceTrx,
    --[h].[HWAER] CompanyCurr,
    --[h].[WAERS] DocCurrency,
    --[h].[STBLG] ReversalNo,
    --[h].[XBLNR] RefDocNo,
    --[h].[BKTXT] HeadText,
    --[h].[TCODE] TrxCode,
    --[h].[PPDAT] ParkDate,
    -- [h].[STGRD] ReversalReason,
    --l.BSCHL postingKey,
    --[l].[SHKZG] DebitCrdeditUnd,
    --l.WRBTR AmountDocCurr,
    --l.MWSTS  TaxLocalCurr,
    ----l.GSBER  BusinessArea,
    --l.PRCTR ProfitCentre


  select sum([l].[DMBTR])
  FROM staging.BKPF h
INNER JOIN staging.BSEG l 
    ON [h].MANDT = l.MANDT 
    AND [h].BUKRS = l.BUKRS 
    AND [h].BELNR = l.BELNR 
    AND [h].GJAHR = l.GJAHR
WHERE [h].MANDT = '100'
  AND [h].BUKRS = 'GG01'
  AND l.HKONT = '0000415112' -- 10-digit padded GL Account
  AND try_cast([h].BUDAT as date) BETWEEN '20260101' AND '20260731';


  select distinct SHKZG from staging.BSEG 
  */