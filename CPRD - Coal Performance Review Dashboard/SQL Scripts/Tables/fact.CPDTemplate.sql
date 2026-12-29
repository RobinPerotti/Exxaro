set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[CPDTemplate](
	[CPDTemplateID]		int identity(1,1) primary key,
	[TemplateCode]		nvarchar(50)	not null,
	[RowNumber]			int				null,								--[RowNumber]	
	[Header]			nvarchar(255)	null,								--[Header]			
	[KPI]				nvarchar(255)	null,								--[KPI]				
	[KPI_Sub]			nvarchar(255)	null,								--[KPI_Sub]			
	[KPI_Sub2]			nvarchar(255)	null,								--[KPI_Sub2]			
	[KPI_Sub3]			nvarchar(255)	null,								--[KPI_Sub3]			
	[KPI_Sub4]			nvarchar(255)	null,								--[KPI_Sub4]			
	[KPI_Sub5]			nvarchar(255)	null,								--[KPI_Sub5]			
	[Year]				nvarchar(255)	null,								--[Year]				
	[Scenario]			nvarchar(255)	null,								--[Scenario]	
	[ScenarioSub]		nvarchar(255)	null,								--[Scenario]	
	[SheetDetail]		nvarchar(255)	null,								--[SheetDetail]		
	[Jan]				nvarchar(255)	null,								--[January]			
	[Feb]				nvarchar(255)	null,								--[February]			
	[Mar]				nvarchar(255)	null,								--[March]				
	[Apr]				nvarchar(255)	null,								--[April]				
	[May]				nvarchar(255)	null,								--[May]				
	[Jun]				nvarchar(255)	null,								--[June]				
	[Jul]				nvarchar(255)	null,								--[July]				
	[Aug]				nvarchar(255)	null,								--[August]			
	[Sep]				nvarchar(255)	null,								--[September]			
	[Oct]				nvarchar(255)	null,								--[October]			
	[Nov]				nvarchar(255)	null,								--[November]			
	[Dec]				nvarchar(255)	null,								--[December]			
	[Q1toDate]			nvarchar(255)	null,								--[Q1]				
	[Q2toDate]			nvarchar(255)	null,								--[Q2]				
	[Q3toDate]			nvarchar(255)	null,								--[Q3]				
	[Q4toDate]			nvarchar(255)	null,								--[Q4]				
	[JantoJun]			nvarchar(255)	null,								--[1to6]				
	[JultoDec]			nvarchar(255)	null,								--[7to12]				
	[CurrentMonthYTD]	nvarchar(255)	null,								--[YTD Current Month] 
	[WholeYearYTD]		nvarchar(255)	null,								--[Full Year]			
	[Blank]				nvarchar(255)	null,								--[W]					
	[DecCalc]			nvarchar(255)	null,								--[F33]				
	[NullColumn]		nvarchar(255)	null,								--[X]					
	[BusUnit]			nvarchar(255)	null,								--[Y]					
	[AccountCategory]	nvarchar(255)	null,								--[Z]					
	[Core]				nvarchar(255)	null,								--[AA]				
	[AccountCategory1]	nvarchar(255)	null,								--[AB]				
	[AccountCategory2]	nvarchar(255)	null,								--[AC]				
	[AccountCategory3]	nvarchar(255)	null,								--[AD]				
	[InterCoPtnr]		nvarchar(255)	null,								--[AE]				
	[Category1]			nvarchar(255)	null,								--[AF]				
	[Category2]			nvarchar(255)	null,								--[AG]				
	[Category3]			nvarchar(255)	null,								--[AH]				
	[Category4]			nvarchar(255)	null,								--[AI]				
	[Category5]			nvarchar(255)	null,								--[AJ]				
	[Category6]			nvarchar(255)	null,								--[AK]				
	[Category7]			nvarchar(255)	null,								--[AL]				
	[Category8]			nvarchar(255)	null,								--[AM]				
	[Category9]			nvarchar(255)	null,								--[AN]	
) on [PRIMARY]
go

create unique index idx_cpdtemplate_unique_cpdtemplateid
on [fact].[CPDTemplate] ([CPDTemplateID])



