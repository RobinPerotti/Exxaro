
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COSS]
create table [staging].[COSS](
	[COSSID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)    null,				 -- Client
	[LEDNR]			nvarchar(2)    null,				 -- Ledger
	[OBJNR]			nvarchar(22)   null,				 -- Object Number
	[GJAHR]			nvarchar(4)    null,				 -- Financial_Year
	[WRTTP]			nvarchar(2)    null,				 -- Scenario
	[VERSN]			nvarchar(3)    null,				 -- Version
	[KSTAR]			nvarchar(10)   null,				 -- Cost Element
	[HRKFT]			nvarchar(14)   null,
	[VRGNG]			nvarchar(4)    null,
	[PAROB]			nvarchar(22)   null,
	[USPOB]			nvarchar(22)   null,
	[BEKNZ]			nvarchar(1)    null,
	[TWAER]			nvarchar(5)    null,
	[PERBL]			nvarchar(3)    null,				 -- Period_Block
	[MEINH]			nvarchar(3)    null,				 -- Unit_Of_Measure
	[WTG001]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 1
	[WTG002]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 2
	[WTG003]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 3
	[WTG004]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 4
	[WTG005]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 5
	[WTG006]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 6
	[WTG007]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 7
	[WTG008]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 8
	[WTG009]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 9
	[WTG010]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 10
	[WTG011]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 11
	[WTG012]			decimal(28, 2) default 0,		 -- Total Transaxtion Currency Period 12
	[WTG013]			decimal(28, 2) default 0,
	[WTG014]			decimal(28, 2) default 0,
	[WTG015]			decimal(28, 2) default 0,
	[WTG016]			decimal(28, 2) default 0,
	[WOG001]			decimal(28, 2) default 0,
	[WOG002]			decimal(28, 2) default 0,
	[WOG003]			decimal(28, 2) default 0,
	[WOG004]			decimal(28, 2) default 0,
	[WOG005]			decimal(28, 2) default 0,
	[WOG006]			decimal(28, 2) default 0,
	[WOG007]			decimal(28, 2) default 0,
	[WOG008]			decimal(28, 2) default 0,
	[WOG009]			decimal(28, 2) default 0,
	[WOG010]			decimal(28, 2) default 0,
	[WOG011]			decimal(28, 2) default 0,
	[WOG012]			decimal(28, 2) default 0,
	[WOG013]			decimal(28, 2) default 0,
	[WOG014]			decimal(28, 2) default 0,
	[WOG015]			decimal(28, 2) default 0,
	[WOG016]			decimal(28, 2) default 0,
	[WKG001]			decimal(28, 2) default 0,
	[WKG002]			decimal(28, 2) default 0,
	[WKG003]			decimal(28, 2) default 0,
	[WKG004]			decimal(28, 2) default 0,
	[WKG005]			decimal(28, 2) default 0,
	[WKG006]			decimal(28, 2) default 0,
	[WKG007]			decimal(28, 2) default 0,
	[WKG008]			decimal(28, 2) default 0,
	[WKG009]			decimal(28, 2) default 0,
	[WKG010]			decimal(28, 2) default 0,
	[WKG011]			decimal(28, 2) default 0,
	[WKG012]			decimal(28, 2) default 0,
	[WKG013]			decimal(28, 2) default 0,
	[WKG014]			decimal(28, 2) default 0,
	[WKG015]			decimal(28, 2) default 0,
	[WKG016]			decimal(28, 2) default 0,
	[WKF001]			decimal(28, 2) default 0,
	[WKF002]			decimal(28, 2) default 0,
	[WKF003]			decimal(28, 2) default 0,
	[WKF004]			decimal(28, 2) default 0,
	[WKF005]			decimal(28, 2) default 0,
	[WKF006]			decimal(28, 2) default 0,
	[WKF007]			decimal(28, 2) default 0,
	[WKF008]			decimal(28, 2) default 0,
	[WKF009]			decimal(28, 2) default 0,
	[WKF010]			decimal(28, 2) default 0,
	[WKF011]			decimal(28, 2) default 0,
	[WKF012]			decimal(28, 2) default 0,
	[WKF013]			decimal(28, 2) default 0,
	[WKF014]			decimal(28, 2) default 0,
	[WKF015]			decimal(28, 2) default 0,
	[WKF016]			decimal(28, 2) default 0,
	[PAG001]			decimal(28, 2) default 0,
	[PAG002]			decimal(28, 2) default 0,
	[PAG003]			decimal(28, 2) default 0,
	[PAG004]			decimal(28, 2) default 0,
	[PAG005]			decimal(28, 2) default 0,
	[PAG006]			decimal(28, 2) default 0,
	[PAG007]			decimal(28, 2) default 0,
	[PAG008]			decimal(28, 2) default 0,
	[PAG009]			decimal(28, 2) default 0,
	[PAG010]			decimal(28, 2) default 0,
	[PAG011]			decimal(28, 2) default 0,
	[PAG012]			decimal(28, 2) default 0,
	[PAG013]			decimal(28, 2) default 0,
	[PAG014]			decimal(28, 2) default 0,
	[PAG015]			decimal(28, 2) default 0,
	[PAG016]			decimal(28, 2) default 0,
	[PAF001]			decimal(28, 2) default 0,
	[PAF002]			decimal(28, 2) default 0,
	[PAF003]			decimal(28, 2) default 0,
	[PAF004]			decimal(28, 2) default 0,
	[PAF005]			decimal(28, 2) default 0,
	[PAF006]			decimal(28, 2) default 0,
	[PAF007]			decimal(28, 2) default 0,
	[PAF008]			decimal(28, 2) default 0,
	[PAF009]			decimal(28, 2) default 0,
	[PAF010]			decimal(28, 2) default 0,
	[PAF011]			decimal(28, 2) default 0,
	[PAF012]			decimal(28, 2) default 0,
	[PAF013]			decimal(28, 2) default 0,
	[PAF014]			decimal(28, 2) default 0,
	[PAF015]			decimal(28, 2) default 0,
	[PAF016]			decimal(28, 2) default 0,
	[MEG001]			decimal(28, 3) default 0,		-- Total Quantity Period 1
	[MEG002]			decimal(28, 3) default 0,		-- Total Quantity Period 2
	[MEG003]			decimal(28, 3) default 0,		-- Total Quantity Period 3
	[MEG004]			decimal(28, 3) default 0,		-- Total Quantity Period 4
	[MEG005]			decimal(28, 3) default 0,		-- Total Quantity Period 5
	[MEG006]			decimal(28, 3) default 0,		-- Total Quantity Period 6
	[MEG007]			decimal(28, 3) default 0,		-- Total Quantity Period 7
	[MEG008]			decimal(28, 3) default 0,		-- Total Quantity Period 8
	[MEG009]			decimal(28, 3) default 0,		-- Total Quantity Period 9
	[MEG010]			decimal(28, 3) default 0,		-- Total Quantity Period 10
	[MEG011]			decimal(28, 3) default 0,		-- Total Quantity Period 11
	[MEG012]			decimal(28, 3) default 0,		-- Total Quantity Period 12
	[MEG013]			decimal(28, 3) default 0,
	[MEG014]			decimal(28, 3) default 0,
	[MEG015]			decimal(28, 3) default 0,
	[MEG016]			decimal(28, 3) default 0,
	[MEF001]			decimal(28, 3) default 0,
	[MEF002]			decimal(28, 3) default 0,
	[MEF003]			decimal(28, 3) default 0,
	[MEF004]			decimal(28, 3) default 0,
	[MEF005]			decimal(28, 3) default 0,
	[MEF006]			decimal(28, 3) default 0,
	[MEF007]			decimal(28, 3) default 0,
	[MEF008]			decimal(28, 3) default 0,
	[MEF009]			decimal(28, 3) default 0,
	[MEF010]			decimal(28, 3) default 0,
	[MEF011]			decimal(28, 3) default 0,
	[MEF012]			decimal(28, 3) default 0,
	[MEF013]			decimal(28, 3) default 0,
	[MEF014]			decimal(28, 3) default 0,
	[MEF015]			decimal(28, 3) default 0,
	[MEF016]			decimal(28, 3) default 0,
	[MUV001]			nvarchar(1)    null,
	[MUV002]			nvarchar(1)    null,
	[MUV003]			nvarchar(1)    null,
	[MUV004]			nvarchar(1)    null,
	[MUV005]			nvarchar(1)    null,
	[MUV006]			nvarchar(1)    null,
	[MUV007]			nvarchar(1)    null,
	[MUV008]			nvarchar(1)    null,
	[MUV009]			nvarchar(1)    null,
	[MUV010]			nvarchar(1)    null,
	[MUV011]			nvarchar(1)    null,
	[MUV012]			nvarchar(1)    null,
	[MUV013]			nvarchar(1)    null,
	[MUV014]			nvarchar(1)    null,
	[MUV015]			nvarchar(1)    null,
	[MUV016]			nvarchar(1)    null,
	[BELTP]			nvarchar(1)    null,
	[TIMESTMP]		numeric(28,0)  null,			-- Timestamp
	[BUKRS]			nvarchar(4)    null,			-- Company_Code
	[FKBER]			nvarchar(16)   null,			-- Fund
	[SEGMENT]		nvarchar(10)   null,			-- Segment
	[GEBER]			nvarchar(10)   null,
	[GRANT_NBR]		nvarchar(20)   null,			-- Grant
	[BUDGET_PD]		nvarchar(10)   null,
	[LoadDateTime]	datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_coss_unique_cossid
   on	[staging].[COSS] ([COSSID])

create nonclustered index ncidx_coss_client
   on	[staging].[COSS] ([MANDT])

create nonclustered index ncidx_coss_object_number
   on	[staging].[COSS] ([OBJNR])			

create nonclustered index ncidx_coss_financial_year
   on	[staging].[COSS] ([GJAHR])			

create nonclustered index ncidx_coss_scenario
   on	[staging].[COSS] ([WRTTP])			

create nonclustered index ncidx_coss_version
   on	[staging].[COSS] ([VERSN])			

create nonclustered index ncidx_coss_cost_element
   on	[staging].[COSS] ([KSTAR])			

create nonclustered index ncidx_coss_period_block
   on	[staging].[COSS] ([PERBL])			

create nonclustered index ncidx_coss_unit_of_measure
   on	[staging].[COSS] ([MEINH])			

create nonclustered index ncidx_coss_company_code
   on	[staging].[COSS] ([BUKRS])			

create nonclustered index ncidx_coss_fund
   on	[staging].[COSS] ([FKBER])			

create nonclustered index ncidx_coss_timestamp
   on	[staging].[COSS] ([TIMESTMP])	