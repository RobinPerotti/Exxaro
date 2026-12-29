set ansi_nulls on
go

set quoted_identifier on
go
create table [fact].[CostTran](
            [CostTranID]        bigint identity(1,1) primary key,
            [DocumentID]        bigint            not null,
            [DocumentNumber]    nvarchar(20)		  not null,
            [ObjectNumber]      nvarchar(25)		  null,
            [TranDate]          datetime          not null, 
            [DocumentDate]      datetime          not null,                              						
            [ScenarioID]        bigint            not null,                              				
            [UnitOfMeasureID]   bigint            not null,                              				
            [CurrencyID]        bigint            not null,                              				
            [CompanyID]         bigint            not null,                              				
            [BusinessUnitID]    bigint            not null,                              				
            [CostCentreID]      bigint            not null,                              				
            [CostElementID]     bigint            not null,                              				
            [CC_CE_ID]          bigint            not null,
            [Narration]         nvarchar(255)	  null,
            [Amount]            decimal(28,2)     default 0,                             
            [Quantity]          decimal(28,2)     default 0,                             
            [LoadDateTime]      datetime          default getdate()                      
) on [PRIMARY]                                                                           
go                                                                                       
                                                                                         
create unique index idx_costtran_unique_costtranid                                       
on [fact].[CostTran] ([CostTranID])                                                      
                                                                                         
create nonclustered index incx_costtran_documentid                                       
on [fact].[CostTran] ([DocumentID])                                                      
 
create nonclustered index incx_costtran_trandate                                    
on [fact].[CostTran] ([TranDate])

create nonclustered index incx_costtran_document_date                                    
on [fact].[CostTran] ([DocumentDate])                                                    
                                                                                         
create nonclustered index incx_costtran_companyid                                        
on [fact].[CostTran]	([CompanyID])                                                      
                                                                                         
create nonclustered index incx_costtran_businessunitid                                   
on [fact].[CostTran]	([BusinessUnitID])                                                 
                                                                                         
create nonclustered index incx_costtran_costcentreid                                     
on [fact].[CostTran]	([CostCentreID])                                                   
                                                                                         
create nonclustered index incx_costtran_costelementid                                    
on [fact].[CostTran]	([CostElementID])

create nonclustered index incx_costtran_cc_ce_id
on [fact].[CostTran]([CC_CE_ID])




	
	
	
	
	