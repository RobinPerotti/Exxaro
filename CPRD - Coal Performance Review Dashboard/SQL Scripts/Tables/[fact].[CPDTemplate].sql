set ansi_nulls on
go

set quoted_identifier on
go
--drop table [fact].[CPDTemplate]
create table [fact].[CPDTemplate](
	[CPDTemplateID]	bigint identity(1,1) primary key,
	[RowNumber13]		int				not null,
	[RowNumber14]		int				not null,
	[Header]				nvarchar(500)	null,
	[KPI]					nvarchar(500)	null,
	[KPI_Sub]			nvarchar(500)	null,
	[KPI_Sub2]			nvarchar(500)	null,
	[KPI_Sub3]			nvarchar(500)	null,
	[KPI_Sub4]			nvarchar(500)	null,
	[KPI_Sub5]			nvarchar(500)	null,
	[Year]				nvarchar(4)		null,
	[Scenario]			nvarchar(20)	null,
	[ScenarioSub]		nvarchar(20)	null,
	[SheetDetail]		nvarchar(255)	null,
	[Jan]					decimal(28,2)	null,
	[Feb]					decimal(28,2)	null,
	[Mar]					decimal(28,2)	null,
	[Apr]					decimal(28,2)	null,
	[May]					decimal(28,2)	null,
	[Jun]					decimal(28,2)	null,
	[Jul]					decimal(28,2)	null,
	[Aug]					decimal(28,2)	null,
	[Sep]					decimal(28,2)	null,
	[Oct]					decimal(28,2)	null,
	[Nov]					decimal(28,2)	null,
	[Dec]					decimal(28,2)	null,
	[Q1toDate]			decimal(28,2)	null,
	[Q2toDate]			decimal(28,2)	null,
	[Q3toDate]			decimal(28,2)	null,
	[Q4toDate]			decimal(28,2)	null,
	[JantoJun]			decimal(28,2)	null,
	[JultoDec]			decimal(28,2)	null,
	[CurrentMonthYTD] decimal(28,2)	null,
	[WholeYearYTD]		decimal(28,2)	null,
	[W]					nvarchar(10)	null,
	[IGNORE]				nvarchar(10)	null,
	[X]					nvarchar(10)	null,
	[Y]					nvarchar(25)	null,
	[Z]					nvarchar(25)	null,
	[AA]					nvarchar(25)	null,
	[AB]					nvarchar(25)	null,
	[AC]					nvarchar(25)	null,
	[AD]					nvarchar(25)	null,
	[AE]					nvarchar(25)	null,
	[AF]					nvarchar(25)	null,
	[AG]					nvarchar(25)	null,
	[AH]					nvarchar(25)	null,
	[AI]					nvarchar(25)	null,
	[AJ]					nvarchar(25)	null,
	[AK]					nvarchar(25)	null,
	[SourceFile]		nvarchar(1000)	null,
	[SourceURL]			nvarchar(1000)	null,
	[WorkSheet]			nvarchar(1000)	null,
	[TemplateCode]		nvarchar(1000)	null,
	[LoadDate]			datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_cpdrawdata_unique_cpdtemplateid
on [fact].[CPDTemplate] ([CPDTemplateID])

create nonclustered index ncidx_cpdrawdata_rownumber13
on [fact].[CPDTemplate] ([RowNumber13])

create nonclustered index ncidx_cpdrawdata_rownumber14
on [fact].[CPDTemplate] ([RowNumber14])

--SELECT				RowNumber [RowNumber14], RowNumber-1 [RowNumber13], Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, [Year], Scenario, ScenarioSub, SheetDetail, 
--						case when Jan > 0 then null else 0 end [Jan], 
--						case when [Feb] >0 then null else 0 end [Feb], 
--						case when [Mar] >0 then null else 0 end [Mar], 
--						case when [Apr] >0 then null else 0 end [Apr], 
--						case when [May] >0 then null else 0 end [May], 
--						case when [Jun] >0 then null else 0 end [Jun], 
--						case when [Jul] >0 then null else 0 end [Jul], 
--						case when [Aug] >0 then null else 0 end [Aug], 
--						case when [Sep] >0 then null else 0 end [Sep], 
--						case when [Oct] >0 then null else 0 end [Oct], 
--						case when [Nov] >0 then null else 0 end [Nov], 
--						case when [Dec] >0 then null else 0 end [Dec], 
--						case when [Q1toDate] > 0 then null else 0 end [Q1toDate], 
--						case when [Q2toDate] > 0 then null else 0 end [Q2toDate], 
--						case when [Q3toDate] > 0 then null else 0 end [Q3toDate], 
--						case when [Q4toDate] > 0 then null else 0 end [Q4toDate], 
--                  case when [JantoJun] > 0 then null else 0 end [JantoJun], 
--						case when [JultoDec] > 0 then null else 0 end [JultoDec], 
--						case when [CurrentMonthYTD] > 0 then null else 0 end [CurrentMonthYTD], 
--						case when [WholeYearYTD] >0 then null else 0 end [WholeYearYTD], null W, null IGNORE, null X, null Y, null Z, null AA, null AB, null AC, null AD, null AE, null AF, null AG, null AH, null AI, null AJ, null AK, SourceFile, SourceURL, WorkSheet, TemplateCode, LoadDate
--into					#CPDR
--FROM					fact.CPDTemplate

--truncate table [fact].[CPDTemplate]

--INSERT INTO [fact].[CPDTemplate]
--           ([RowNumber13]
--           ,[RowNumber14]
--           ,[Header]
--           ,[KPI]
--           ,[KPI_Sub]
--           ,[KPI_Sub2]
--           ,[KPI_Sub3]
--           ,[KPI_Sub4]
--           ,[KPI_Sub5]
--           ,[Year]
--           ,[Scenario]
--           ,[ScenarioSub]
--           ,[SheetDetail]
--           ,[Jan]
--           ,[Feb]
--           ,[Mar]
--           ,[Apr]
--           ,[May]
--           ,[Jun]
--           ,[Jul]
--           ,[Aug]
--           ,[Sep]
--           ,[Oct]
--           ,[Nov]
--           ,[Dec]
--           ,[Q1toDate]
--           ,[Q2toDate]
--           ,[Q3toDate]
--           ,[Q4toDate]
--           ,[JantoJun]
--           ,[JultoDec]
--           ,[CurrentMonthYTD]
--           ,[WholeYearYTD]
--           ,[W]
--           ,[IGNORE]
--           ,[X]
--           ,[Y]
--           ,[Z]
--           ,[AA]
--           ,[AB]
--           ,[AC]
--           ,[AD]
--           ,[AE]
--           ,[AF]
--           ,[AG]
--           ,[AH]
--           ,[AI]
--           ,[AJ]
--           ,[AK]
--           ,[SourceFile]
--           ,[SourceURL]
--           ,[WorkSheet]
--           ,[TemplateCode]
--           ,[LoadDate])
--select [RowNumber13]
--           ,[RowNumber14]
--           ,[Header]
--           ,[KPI]
--           ,[KPI_Sub]
--           ,[KPI_Sub2]
--           ,[KPI_Sub3]
--           ,[KPI_Sub4]
--           ,[KPI_Sub5]
--           ,[Year]
--           ,[Scenario]
--           ,[ScenarioSub]
--           ,[SheetDetail]
--           ,[Jan]
--           ,[Feb]
--           ,[Mar]
--           ,[Apr]
--           ,[May]
--           ,[Jun]
--           ,[Jul]
--           ,[Aug]
--           ,[Sep]
--           ,[Oct]
--           ,[Nov]
--           ,[Dec]
--           ,[Q1toDate]
--           ,[Q2toDate]
--           ,[Q3toDate]
--           ,[Q4toDate]
--           ,[JantoJun]
--           ,[JultoDec]
--           ,[CurrentMonthYTD]
--           ,[WholeYearYTD]
--           ,[W]
--           ,[IGNORE]
--           ,[X]
--           ,[Y]
--           ,[Z]
--           ,[AA]
--           ,[AB]
--           ,[AC]
--           ,[AD]
--           ,[AE]
--           ,[AF]
--           ,[AG]
--           ,[AH]
--           ,[AI]
--           ,[AJ]
--           ,[AK]
--           ,[SourceFile]
--           ,[SourceURL]
--           ,[WorkSheet]
--           ,[TemplateCode]
--           ,[LoadDate]
--from #CPDR
--order by [RowNumber13]
