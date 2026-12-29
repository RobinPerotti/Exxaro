insert into         [staging].[CostElement]
                    ([MANDT], [KOKRS], [KTOPL], [KSTAR], [ERSDA], [USNAM], [STEKZ], [ZAHKZ], [KSTSN], [DATBI], [DATAB], 
                    [KATYP], [EIGEN], [PLAZU], [PLAOR], [PLAUS], [KOSTL], [AUFNR], [MGEFL], [MSEHI], [DEAKT], [LOEVM], 
                    [RECID], [FUNC_AREA], [LOAD_DATE])                                   
select distinct     a.[MANDT], b.[KOKRS], a.[KTOPL], a.[KSTAR], a.[ERSDA], a.[USNAM], a.[STEKZ], a.[ZAHKZ], a.[KSTSN], b.[DATBI], b.[DATAB], 
                    b.[KATYP], b.[EIGEN], b.[PLAZU], b.[PLAOR], b.[PLAUS], b.[KOSTL], b.[AUFNR], b.[MGEFL], b.[MSEHI], b.[DEAKT], b.[LOEVM], 
                    b.[RECID], a.[FUNC_AREA], getdate() [LOAD_DATE]
from                [staging].[CSKA] a                         
inner join          [staging].[CSKB] b                   
   on               a.[KSTAR]   =   b.[KSTAR]    
  and               a.[MANDT]   =   b.[MANDT]
                                                  
                                                  
                                                  
                                                  
                                                  
                                                  
   