select               [O].[AUFNR]            --[Order]                                                                                                                   
                    ,[O].[KTEXT]            --[Description]                                                                                      
                    ,[O].[ERDAT]            --[Created On]                                                                                      
                    ,[H].[GSTRP]            --[Basic Start Date]                                                                        
                    ,[H].[PLNNR]            --[Group]                                                                                                                                      
                    ,[V].[KTSCH]            --[Standard Text Key]                                                                         
                    ,[V].[LTXA1]            --[Operation Short Text]                                                
                    ,[V].[VORNR]            --[Activity]                                                                                                
                    ,[W].[ARBEI]            --[Work]                    
                    ,[W].[ARBEH]            --[Units]                    
                    ,[W].[ISMNW]            --[Actual Work]      
                    ,[P].[StatusP]          --[Printed Status]
                    ,[P].[PrintedDate]      --[Printed Date]
                    ,[P].[PrintedTime]      --[Printed Time]
                    ,[C].[StatusC]          --[Confirmed Status]
                    ,[C].[ConfirmedDate]    --[Confirmed Date]
                    ,[C].[ConfirmedTime]    --[Confirmed Time]
from                 [dbo].[AUFK]   [O]                         -- Order Master
inner join           (select        [BEDID], 
                                    [AUFNR], 
                                    [GSTRP], 
                                    [PLNNR] 
                     from           [dbo].[AFKO]
                     where          [PLNNR] in ('CWSLINE', 
                                                'CWSMANU', 
                                                'CWSWALK')) [H]                                                                                                    -- Order Header
   on                [O].[AUFNR]    =   [H].[AUFNR]
inner join           [dbo].[AFVC]   [V]                         -- operation data
   on                [H].[BEDID]    =   [V].[BEDID]
inner join           (select        [OBJNR], 
                                    [ARBEI], 
                                    [ARBEH], 
                                    [ISMNW] 
                     from           [dbo].[VIAUF_AFVC]) [W]
   on                [V].[OBJNR]    =   [W].[OBJNR]
left outer join      (select        [L].[OBJNR], 
                                    [T].[TXT30] StatusP, 
                                    [L].[UDATE] PrintedDate, 
                                    [L].[UTIME] PrintedTime
                     from           [dbo].[JCDS]    [L]
                     inner join     [dbo].[TJ02T]   [T]
                        on          [L].[STAT]  =   [T].[ISTAT]
                     where          [L].[STAT]  =   'I0007')    [P]
   on                [W].[OBJNR]    =   [P].[OBJNR]
left outer join      (select        [L].[OBJNR], 
                                    [T].[TXT30] StatusC, 
                                    [L].[UDATE] ConfirmedDate, 
                                    [L].[UTIME] ConfirmedTime
                     from           [dbo].[JCDS]    [L]
                     inner join     [dbo].[TJ02T]   [T]
                       on           [L].[STAT]  =   [T].[ISTAT]
                     where          [L].[STAT]  =   'I0009')    [C]
   on                [W].[OBJNR]    =   [C].[OBJNR]