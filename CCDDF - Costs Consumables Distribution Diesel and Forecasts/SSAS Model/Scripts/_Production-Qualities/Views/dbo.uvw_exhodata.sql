set ansi_nulls on
go

set quoted_identifier on
go


create view [dbo].[uvw_exhodata]
as
        select           [ReportDate]
                        ,[PeriodStart]
                        ,[PeriodEnd]
                        ,[Frequency]
                        ,'MF01'   [CompanyCode]
                        ,'Mafube' [Company]
                        ,'MAF'    [BusinessUnitCode]
                        ,'Mafube' [BusinessUnit]
                        ,[REF_ID]				
                        ,[Metric_ID]			
                        ,[KPI]
                        ,[Description]
                        ,[UnitOfMeasure]	
                        ,[Product]						
                        ,[Recon Daily]		
                        ,[Plan]				
                        ,[Budget]			
                        ,[Forecast]			
                        ,[loadDate]			
        from            [staging].[exhodata] F (nolock)

GO


