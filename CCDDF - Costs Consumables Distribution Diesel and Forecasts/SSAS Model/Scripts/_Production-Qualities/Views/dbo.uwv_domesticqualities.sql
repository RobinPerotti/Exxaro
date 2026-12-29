set ansi_nulls on
go

set quoted_identifier on
go

create view [dbo].[uwv_domesticqualities] as
            select  [Date]
                    ,[BU]
                    ,[Market]
                    ,[CustomerNo]
                    ,[Customer]
                    ,[Quality] Abbreviation
                    ,[CustomerName]
                    ,[Product]
                    ,isnull([Value],0) [Value]
                    ,0 [Quantity]
                    ,[LoadDateTime]
                    ,case when [Quality] like '%Ash%' then 'Ash'
                          when [Quality] like '%CV%' then 'CV'
                          when [Quality] like '%Moist%' then 'Total Moisture'
                          when [Quality] in ('TotalSulphur','S (DB)') then 'Sulphur'
                          else [Quality] end [Quality]
            from    [staging].[domestic_qualities] (nolock)
go


