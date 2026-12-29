
set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[Exxaro_Sales_Budget_Forecast](
	[filename]						nvarchar(255)		null,
	[user_report_year]			int 					null,
	[user_report_month]			int 					null,
	[timePeriod]					nvarchar(50) 		null,
	[timePeriodNumeric]			int 					null,
	[bu]								nvarchar(20) 		null,
	[grade]							nvarchar(50) 		null,
	[total_sales_agg_subtype]	nvarchar(50) 		null,
	[transport_mode]				nvarchar(50) 		null,
	[transport_method]			nvarchar(50) 		null,
	[measure]						nvarchar(50) 		null,
	[port]							nvarchar(50) 		null,
	[export_flowagg_type]		nvarchar(50) 		null,
	[domestic_flow_agg_type]	nvarchar(50) 		null,
	[submeasure]					nvarchar(50) 		null,
	[customer_group]				nvarchar(100) 		null,
	[Market]							nvarchar(100) 		null,
	[customer]						nvarchar(255) 		null,
	[customer_plant]				nvarchar(100) 		null,
	[value]							decimal(18, 2) 	null,
	[Market_cl]						nvarchar(50) 		null,
	[Market_alias]					nvarchar(50) 		null,
	[Market_segment_customer]	nvarchar(100) 		null,
	[CargoMovementType]			nvarchar(50) 		null,
	[port_cl]						nvarchar(50) 		null,
	[customer_group_cl]			nvarchar(100) 		null,
	[customer_plant_cl]			nvarchar(100) 		null,
	[BusinessUnit]					nvarchar(100) 		null,
	[MonthStart]					date 					null,
	[Date]							date 					null,
	[DailyValue]					decimal(18, 4) 	null,
	[LoadDateTime]					datetime				default getdate(),
) ON [PRIMARY]
GO



