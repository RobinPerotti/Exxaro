=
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
