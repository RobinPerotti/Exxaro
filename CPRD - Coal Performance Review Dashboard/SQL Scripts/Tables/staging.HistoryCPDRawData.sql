
set ansi_nulls on
go

set quoted_identifier on
go
 drop table if exists [archive].[CPDRawData]


create table [archive].[CPDRawData](
			[HistoryID]			int identity(1,1) primary key,
			[CPDRawDataID]		int					null,				-- CPD (Coal Performance Dashboard) Raw Data from Excel ID
			[Header]			nvarchar(255)		null,					--	GL Account Definition
			[KPI]				nvarchar(255)		null,					--	Main KPI (Revenue, Sales, Production etc.)
			[KPI_Sub]			nvarchar(255)		null,					--	First Division of KPI (BU, Market etc)
			[KPI_Sub2]			nvarchar(255)		null,					--	Split to Comapnies and location
			[KPI_Sub3]			nvarchar(255)		null,					--	Location Split
			[KPI_Sub4]			nvarchar(255)		null,					--	Product Split
			[KPI_Sub5]			nvarchar(255)		null,
			[Year]				nvarchar(255)		null,					--	Financial Year of the Import
			[Scenario]			nvarchar(255)		null,					--	Actual, Budget Forecast etc.
			[ScenarioSub]		nvarchar(255)		null,
			[ColumnA]			nvarchar(255)		null,					--	KPI Description
			[ColumnB]			nvarchar(255)		null,					--	January Values	
			[ColumnC]			nvarchar(255)		null,					--	February Values	
			[ColumnD]			nvarchar(255)		null,					--	March Values
			[ColumnE]			nvarchar(255)		null,					--	April Values
			[ColumnF]			nvarchar(255)		null,					--	May Values	
			[ColumnG]			nvarchar(255)		null,					--	June Values
			[ColumnH]			nvarchar(255)		null,					--	July Values
			[ColumnI]			nvarchar(255)		null,					--	August Values
			[ColumnJ]			nvarchar(255)		null,					--	September Values
			[ColumnK]			nvarchar(255)		null,					--	October Values
			[ColumnL]			nvarchar(255)		null,					--	November Values
			[ColumnM]			nvarchar(255)		null,					--	December Values
			[ColumnN]			nvarchar(255)		null,					--	RowNumber
			[ColumnO]			nvarchar(255)		null,					--	Q1
			[ColumnP]			nvarchar(255)		null,					--	Q2
			[ColumnQ]			nvarchar(255)		null,					--	Q3
			[ColumnR]			nvarchar(255)		null,					--	Q4
			[ColumnS]			nvarchar(255)		null,					--	JantoJun
			[ColumnT]			nvarchar(255)		null,					--	JultoDec
			[ColumnU]			nvarchar(255)		null,					--	YTD to Current Month
			[ColumnV]			nvarchar(255)		null,					--	Whole Year
			[ColumnW]			nvarchar(255)		null,					--	AccountCategory	
			[ColumnX]			nvarchar(255)		null,					--	Core				
			[ColumnY]			nvarchar(255)		null,					--	BusUnit	
			[ColumnZ]			nvarchar(255)		null,					--	AccountCategory	
			[ColumnAA]			nvarchar(255)		null,					--	Core	
			[ColumnAB]			nvarchar(255)		null,					--	AccountCategory1		
			[ColumnAC]			nvarchar(255)		null,					--	AccountCategory2	
			[ColumnAD]			nvarchar(255)		null,					-- 	AccountCategory3	
			[ColumnAE]			nvarchar(255)		null,					-- 	InterCoPtnr		
			[ColumnAF]			nvarchar(255)		null,					-- 	Category1		
			[ColumnAG]			nvarchar(255)		null,					
			[ColumnAH]			nvarchar(255)		null,					
			[ColumnAI]			nvarchar(255)		null,					
			[ColumnAJ]			nvarchar(255)		null,	
			[ColumnAK]			nvarchar(255)		null,	
			[ColumnAL]			nvarchar(255)		null,	
			[ColumnAM]			nvarchar(255)		null,	
			[ColumnAN]			nvarchar(255)		null,
			[SourceFile]		nvarchar(100)		null,
			[SourceURL]			nvarchar(1000)		null,
			[Worksheet]			nvarchar(100)		null,
			[TemplateCode]		nvarchar(100)		null,
			[LoadDate]			datetime			default getdate()	
) on [PRIMARY]
go

create unique index idx_historycpdrawdata_unique_historyid
on [staging].[HistoryCPDRawData] ([HistoryID])
