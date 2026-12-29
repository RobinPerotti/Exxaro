
go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[COSP]
create table [staging].[COSP](
	[COSPID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)    null,			-- Client
	[LEDNR]			nvarchar(2)    null,			-- Ledger
	[OBJNR]			nvarchar(22)   null,			-- Object Number
	[GJAHR]			nvarchar(4)    null,			-- Financial_Year
	[WRTTP]			nvarchar(2)    null,			-- Scenario
	[VERSN]			nvarchar(3)    null,			-- Version
	[KSTAR]			nvarchar(10)   null,			-- Cost Element
	[HRKFT]			nvarchar(14)   null,
	[VRGNG]			nvarchar(4)    null,
	[VBUND]			nvarchar(6)    null,
	[PARGB]			nvarchar(4)    null,
	[BEKNZ]			nvarchar(1)    null,			
	[TWAER]			nvarchar(5)    null,
	[PERBL]			nvarchar(3)    null,			-- Period_Block
	[MEINH]			nvarchar(3)    null,			-- Unit_Of_Measure
	[WTG001]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 1
	[WTG002]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 2
	[WTG003]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 3
	[WTG004]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 4
	[WTG005]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 5
	[WTG006]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 6
	[WTG007]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 7
	[WTG008]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 8
	[WTG009]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 9
	[WTG010]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 10
	[WTG011]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 11
	[WTG012]			decimal(28, 2) null,			-- Total Transaxtion Currency Period 12
	[WTG013]			decimal(28, 2) null,
	[WTG014]			decimal(28, 2) null,			
	[WTG015]			decimal(28, 2) null,			
	[WTG016]			decimal(28, 2) null,
	[WOG001]			decimal(28, 2) null,			
	[WOG002]			decimal(28, 2) null,
	[WOG003]			decimal(28, 2) null,
	[WOG004]			decimal(28, 2) null,			
	[WOG005]			decimal(28, 2) null,
	[WOG006]			decimal(28, 2) null,
	[WOG007]			decimal(28, 2) null,
	[WOG008]			decimal(28, 2) null,			
	[WOG009]			decimal(28, 2) null,
	[WOG010]			decimal(28, 2) null,
	[WOG011]			decimal(28, 2) null,			
	[WOG012]			decimal(28, 2) null,
	[WOG013]			decimal(28, 2) null,
	[WOG014]			decimal(28, 2) null,
	[WOG015]			decimal(28, 2) null,
	[WOG016]			decimal(28, 2) null,
	[WKG001]			decimal(28, 2) null,
	[WKG002]			decimal(28, 2) null,
	[WKG003]			decimal(28, 2) null,
	[WKG004]			decimal(28, 2) null,
	[WKG005]			decimal(28, 2) null,
	[WKG006]			decimal(28, 2) null,
	[WKG007]			decimal(28, 2) null,
	[WKG008]			decimal(28, 2) null,			
	[WKG009]			decimal(28, 2) null,			
	[WKG010]			decimal(28, 2) null,
	[WKG011]			decimal(28, 2) null,
	[WKG012]			decimal(28, 2) null,
	[WKG013]			decimal(28, 2) null,
	[WKG014]			decimal(28, 2) null,
	[WKG015]			decimal(28, 2) null,
	[WKG016]			decimal(28, 2) null,
	[WKF001]			decimal(28, 2) null,
	[WKF002]			decimal(28, 2) null,
	[WKF003]			decimal(28, 2) null,
	[WKF004]			decimal(28, 2) null,
	[WKF005]			decimal(28, 2) null,
	[WKF006]			decimal(28, 2) null,
	[WKF007]			decimal(28, 2) null,			
	[WKF008]			decimal(28, 2) null,
	[WKF009]			decimal(28, 2) null,			
	[WKF010]			decimal(28, 2) null,
	[WKF011]			decimal(28, 2) null,
	[WKF012]			decimal(28, 2) null,			
	[WKF013]			decimal(28, 2) null,
	[WKF014]			decimal(28, 2) null,			
	[WKF015]			decimal(28, 2) null,
	[WKF016]			decimal(28, 2) null,
	[PAG001]			decimal(28, 2) null,
	[PAG002]			decimal(28, 2) null,
	[PAG003]			decimal(28, 2) null,
	[PAG004]			decimal(28, 2) null,
	[PAG005]			decimal(28, 2) null,
	[PAG006]			decimal(28, 2) null,
	[PAG007]			decimal(28, 2) null,
	[PAG008]			decimal(28, 2) null,
	[PAG009]			decimal(28, 2) null,
	[PAG010]			decimal(28, 2) null,
	[PAG011]			decimal(28, 2) null,
	[PAG012]			decimal(28, 2) null,
	[PAG013]			decimal(28, 2) null,
	[PAG014]			decimal(28, 2) null,
	[PAG015]			decimal(28, 2) null,
	[PAG016]			decimal(28, 2) null,
	[MEG001]			decimal(28, 3) null,			 -- Total Quantity Period 1
	[MEG002]			decimal(28, 3) null,			 -- Total Quantity Period 2
	[MEG003]			decimal(28, 3) null,			 -- Total Quantity Period 3
	[MEG004]			decimal(28, 3) null,			 -- Total Quantity Period 4
	[MEG005]			decimal(28, 3) null,			 -- Total Quantity Period 5
	[MEG006]			decimal(28, 3) null,			 -- Total Quantity Period 6
	[MEG007]			decimal(28, 3) null,			 -- Total Quantity Period 7
	[MEG008]			decimal(28, 3) null,			 -- Total Quantity Period 8
	[MEG009]			decimal(28, 3) null,			 -- Total Quantity Period 9
	[MEG010]			decimal(28, 3) null,			 -- Total Quantity Period 10
	[MEG011]			decimal(28, 3) null,			 -- Total Quantity Period 11
	[MEG012]			decimal(28, 3) null,			 -- Total Quantity Period 12
	[MEG013]			decimal(28, 3) null,
	[MEG014]			decimal(28, 3) null,
	[MEG015]			decimal(28, 3) null,
	[MEG016]			decimal(28, 3) null,
	[MEF001]			decimal(28, 3) null,
	[MEF002]			decimal(28, 3) null,
	[MEF003]			decimal(28, 3) null,
	[MEF004]			decimal(28, 3) null,
	[MEF005]			decimal(28, 3) null,
	[MEF006]			decimal(28, 3) null,
	[MEF007]			decimal(28, 3) null,
	[MEF008]			decimal(28, 3) null,
	[MEF009]			decimal(28, 3) null,
	[MEF010]			decimal(28, 3) null,
	[MEF011]			decimal(28, 3) null,
	[MEF012]			decimal(28, 3) null,
	[MEF013]			decimal(28, 3) null,
	[MEF014]			decimal(28, 3) null,
	[MEF015]			decimal(28, 3) null,
	[MEF016]			decimal(28, 3) null,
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
	[TIMESTMP]		numeric(28, 0) null,			  -- Timestamp
	[BUKRS]			nvarchar(4)    null,			  -- Company_Code
	[FKBER]			nvarchar(16)   null,			  -- Fund
	[SEGMENT]		nvarchar(10)   null,			  -- Segment
	[GEBER]			nvarchar(10)   null,
	[GRANT_NBR]		nvarchar(20)   null,			  -- Grant
	[BUDGET_PD]		nvarchar(10)   null,
	[LoadDateTime] datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_cosp_unique_cospid
   on	[staging].[COSP] ([COSPID])

create nonclustered index ncidx_cosp_client
   on	[staging].[COSP] ([MANDT]) 

create nonclustered index ncidx_cosp_object_number
   on	[staging].[COSP] ([OBJNR])			

create nonclustered index ncidx_cosp_financial_year
   on	[staging].[COSP] ([GJAHR])			

create nonclustered index ncidx_cosp_scenario
   on	[staging].[COSP] ([WRTTP])			

create nonclustered index ncidx_cosp_version
   on	[staging].[COSP] ([VERSN])			

create nonclustered index ncidx_cosp_cost_element
   on	[staging].[COSP] ([KSTAR])			

create nonclustered index ncidx_cosp_period_block
   on	[staging].[COSP] ([PERBL])			

create nonclustered index ncidx_cosp_unit_of_measure
   on	[staging].[COSP] ([MEINH])			

create nonclustered index ncidx_cosp_company_code
   on	[staging].[COSP] ([BUKRS])			

create nonclustered index ncidx_cosp_fund
   on	[staging].[COSP] ([FKBER])			

create nonclustered index ncidx_cosp_Timestamp
   on	[staging].[COSP] ([TIMESTMP])		
