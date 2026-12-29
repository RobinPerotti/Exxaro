set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[ForecastTran]
create table [fact].[ForecastTran](
			[ForecastTranID]	bigint identity(1,1) primary key,
			[CompanyID]			bigint		   null,
			[BusinessUnitID]	bigint		   null,
			[ScenarioID]		bigint		   null,
			[Version]			nvarchar(max)  null,
			[CostCentreID]		bigint		   null,
			[CostElementID]		bigint		   null,
			[CC_CE_ID]			bigint		   null,
			[CurrencyID]		bigint		   null,
			[ForecastDate]		datetime	   null,
			[ForecastNumber]	int			   null,
			[Amount]			decimal(28, 2) default 0,	  
			[Type]				nvarchar(20)   null,
			[Load_date]			datetime	   default	getdate(),
) on [PRIMARY]
go

create unique index idx_forecasttran_unique_forecasttranid 
on [fact].[ForecastTran] ([ForecastTranID])


--Version
--Entity	 Entity_Alias  Cost Centre
--Account	 AccountAlias
--Customer

