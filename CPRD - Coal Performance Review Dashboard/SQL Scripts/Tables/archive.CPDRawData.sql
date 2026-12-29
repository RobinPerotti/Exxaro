set ansi_nulls on
go

set quoted_identifier on
go
--drop table [archive].[CPDRawData]
create table [archive].[CPDRawData](
			[CPDRArchiveID]	bigint identity(1,1) primary key,
			[CPDRawDataID]		bigint			not null,			-- CPD (Coal Performance Dashboard) Raw Data from Excel ID
			[Header]				nvarchar(500)	null,					--	GL Account Definition
			[KPI]					nvarchar(500)	null,					--	Main KPI (Revenue, Sales, Production etc.)
			[KPI_Sub]			nvarchar(500)	null,					--	First Division of KPI (BU, Market etc)
			[KPI_Sub2]			nvarchar(500)	null,					--	Split to Comapnies and location
			[KPI_Sub3]			nvarchar(500)	null,					--	Location Split
			[KPI_Sub4]			nvarchar(500)	null,					--	Product Split
			[KPI_Sub5]			nvarchar(500)	null,
			[Year]				nvarchar(4)		null,					--	Financial Year of the Import
			[Scenario]			nvarchar(25)	null,					--	Actual, Budget Forecast etc.
			[ScenarioSub]		nvarchar(25)	null,
			[ColumnA]			nvarchar(500)	null,					--	KPI Description
			[ColumnB]			nvarchar(30)	null,					--	January Values	
			[ColumnC]			nvarchar(30)	null,					--	February Values	
			[ColumnD]			nvarchar(30)	null,					--	March Values
			[ColumnE]			nvarchar(30)	null,					--	April Values
			[ColumnF]			nvarchar(30)	null,					--	May Values	
			[ColumnG]			nvarchar(30)	null,					--	June Values
			[ColumnH]			nvarchar(30)	null,					--	July Values
			[ColumnI]			nvarchar(30)	null,					--	August Values
			[ColumnJ]			nvarchar(30)	null,					--	September Values
			[ColumnK]			nvarchar(30)	null,					--	October Values
			[ColumnL]			nvarchar(30)	null,					--	November Values
			[ColumnM]			nvarchar(30)	null,					--	December Values
			[ColumnN]			nvarchar(10)	null,					--	RowNumber
			[ColumnO]			nvarchar(30)	null,					--	Q1
			[ColumnP]			nvarchar(30)	null,					--	Q2
			[ColumnQ]			nvarchar(30)	null,					--	Q3
			[ColumnR]			nvarchar(30)	null,					--	Q4
			[ColumnS]			nvarchar(30)	null,					--	JantoJun
			[ColumnT]			nvarchar(30)	null,					--	JultoDec
			[ColumnU]			nvarchar(30)	null,					--	YTD to Current Month
			[ColumnV]			nvarchar(30)	null,					--	Whole Year
			[ColumnW]			nvarchar(255)	null,					--	AccountCategory	
			[ColumnX]			nvarchar(255)	null,					--	Core				
			[ColumnY]			nvarchar(255)	null,					--	BusUnit	
			[ColumnZ]			nvarchar(255)	null,					--	AccountCategory	
			[ColumnAA]			nvarchar(255)	null,					--	Core	
			[ColumnAB]			nvarchar(255)	null,					--	AccountCategory1		
			[ColumnAC]			nvarchar(255)	null,					--	AccountCategory2	
			[ColumnAD]			nvarchar(255)	null,					-- 	AccountCategory3	
			[ColumnAE]			nvarchar(255)	null,					-- 	InterCoPtnr		
			[ColumnAF]			nvarchar(255)	null,					-- 	Category1		
			[ColumnAG]			nvarchar(255)	null,					
			[ColumnAH]			nvarchar(255)	null,					
			[ColumnAI]			nvarchar(255)	null,					
			[ColumnAJ]			nvarchar(255)	null,	
			[ColumnAK]			nvarchar(255)	null,	
			[ColumnAL]			nvarchar(255)	null,	
			[ColumnAM]			nvarchar(255)	null,	
			[ColumnAN]			nvarchar(255)	null,
			[SourceFile]		nvarchar(1000)	null,
			[SourceURL]			nvarchar(1000) null,
			[Worksheet]			nvarchar(1000)	null,
			[TemplateCode]		nvarchar(1000)	null,
			[LoadDate]			datetime			default getdate()	
) on [PRIMARY]
go

create unique index idx_archcpdrawdata_unique_cpdrarchiveid
on [archive].[CPDRawData] ([CPDRArchiveID])

create nonclustered index ncidx_archcpdrawdata_unique_cpdrawdataidid
on [archive].[CPDRawData] ([CPDRawDataID])
