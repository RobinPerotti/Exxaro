set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Scenario]
create table [dim].[Scenario](
	[ScenarioID]			bigint identity(1,1) primary key,											
	[ScenarioCode]		nvarchar(3)			null,																	
	[Scenario]				nvarchar(20)		null,																	
	[ScenarioShort]		nvarchar(10)		null,																	
	[ScenarioAbbr]		nvarchar(3)			null,																	
	[LoadDate]				datetime				default getdate()											
) on [PRIMARY]																														
go

create unique index idx_scenario_unique_scenarioid 
on [dim].[Scenario] ([ScenarioID])


