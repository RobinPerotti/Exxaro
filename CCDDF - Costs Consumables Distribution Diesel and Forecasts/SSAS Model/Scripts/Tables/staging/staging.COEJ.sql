
go

set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[COEJ](
	[COEJID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)       null,				 -- Client
	[KOKRS]			nvarchar(4)       null,				 -- Controlling Area
	[BELNR]			nvarchar(10)      null,				 -- Document Number
	[BUZEI]			nvarchar(3)       null,
	[PERBL]			nvarchar(3)       null,				 -- Period Block
	[WTG001]			decimal(28, 2)    default 0,		 -- Total Period 1	 Transaction Currency
	[WTG002]			decimal(28, 2)    default 0,		 -- Total Period 2	 Transaction Currency
	[WTG003]			decimal(28, 2)    default 0,		 -- Total Period 3	 Transaction Currency
	[WTG004]			decimal(28, 2)    default 0,		 -- Total Period 4	 Transaction Currency
	[WTG005]			decimal(28, 2)    default 0,		 -- Total Period 5	 Transaction Currency
	[WTG006]			decimal(28, 2)    default 0,		 -- Total Period 6	 Transaction Currency
	[WTG007]			decimal(28, 2)    default 0,		 -- Total Period 7	 Transaction Currency
	[WTG008]			decimal(28, 2)    default 0,		 -- Total Period 8	 Transaction Currency
	[WTG009]			decimal(28, 2)    default 0,		 -- Total Period 9	 Transaction Currency
	[WTG010]			decimal(28, 2)    default 0,		 -- Total Period 10	 Transaction Currency
	[WTG011]			decimal(28, 2)    default 0,		 -- Total Period 11	 Transaction Currency
	[WTG012]			decimal(28, 2)    default 0,		 -- Total Period 12	 Transaction Currency
	[WTG013]			decimal(28, 2)    default 0,
	[WTG014]			decimal(28, 2)    default 0,
	[WTG015]			decimal(28, 2)    default 0,
	[WTG016]			decimal(28, 2)    default 0,
	[WOG001]			decimal(28, 2)    default 0,		 -- Total Period 1	 Object Currency
	[WOG002]			decimal(28, 2)    default 0,		 -- Total Period 2	 Object Currency
	[WOG003]			decimal(28, 2)    default 0,		 -- Total Period 3	 Object Currency
	[WOG004]			decimal(28, 2)    default 0,		 -- Total Period 4	 Object Currency
	[WOG005]			decimal(28, 2)    default 0,		 -- Total Period 5	 Object Currency
	[WOG006]			decimal(28, 2)    default 0,		 -- Total Period 6	 Object Currency
	[WOG007]			decimal(28, 2)    default 0,		 -- Total Period 7	 Object Currency
	[WOG008]			decimal(28, 2)    default 0,		 -- Total Period 8	 Object Currency
	[WOG009]			decimal(28, 2)    default 0,		 -- Total Period 9	 Object Currency
	[WOG010]			decimal(28, 2)    default 0,		 -- Total Period 10	 Object Currency
	[WOG011]			decimal(28, 2)    default 0,		 -- Total Period 11	 Object Currency
	[WOG012]			decimal(28, 2)    default 0,		 -- Total Period 12	 Object Currency
	[WOG013]			decimal(28, 2)    default 0,
	[WOG014]			decimal(28, 2)    default 0,
	[WOG015]			decimal(28, 2)    default 0,
	[WOG016]			decimal(28, 2)    default 0,
	[WKG001]			decimal(28, 2)    default 0,		 -- Total Period 1	 Controlling Area Currency
	[WKG002]			decimal(28, 2)    default 0,		 -- Total Period 2	 Controlling Area Currency
	[WKG003]			decimal(28, 2)    default 0,		 -- Total Period 3	 Controlling Area Currency
	[WKG004]			decimal(28, 2)    default 0,		 -- Total Period 4	 Controlling Area Currency
	[WKG005]			decimal(28, 2)    default 0,		 -- Total Period 5	 Controlling Area Currency
	[WKG006]			decimal(28, 2)    default 0,		 -- Total Period 6	 Controlling Area Currency
	[WKG007]			decimal(28, 2)    default 0,		 -- Total Period 7	 Controlling Area Currency
	[WKG008]			decimal(28, 2)    default 0,		 -- Total Period 8	 Controlling Area Currency
	[WKG009]			decimal(28, 2)    default 0,		 -- Total Period 9	 Controlling Area Currency
	[WKG010]			decimal(28, 2)    default 0,		 -- Total Period 10	 Controlling Area Currency
	[WKG011]			decimal(28, 2)    default 0,		 -- Total Period 11	 Controlling Area Currency
	[WKG012]			decimal(28, 2)    default 0,		 -- Total Period 12	 Controlling Area Currency
	[WKG013]			decimal(28, 2)    default 0,
	[WKG014]			decimal(28, 2)    default 0,
	[WKG015]			decimal(28, 2)    default 0,
	[WKG016]			decimal(28, 2)    default 0,
	[WKF001]			decimal(28, 2)    default 0,		-- Total Period 1		Fixed Value
	[WKF002]			decimal(28, 2)    default 0,		-- Total Period 2		Fixed Value
	[WKF003]			decimal(28, 2)    default 0,		-- Total Period 3		Fixed Value
	[WKF004]			decimal(28, 2)    default 0,		-- Total Period 4		Fixed Value
	[WKF005]			decimal(28, 2)    default 0,		-- Total Period 5		Fixed Value
	[WKF006]			decimal(28, 2)    default 0,		-- Total Period 6		Fixed Value
	[WKF007]			decimal(28, 2)    default 0,		-- Total Period 7		Fixed Value
	[WKF008]			decimal(28, 2)    default 0,		-- Total Period 8		Fixed Value
	[WKF009]			decimal(28, 2)    default 0,		-- Total Period 9		Fixed Value
	[WKF010]			decimal(28, 2)    default 0,		-- Total Period 10	Fixed Value
	[WKF011]			decimal(28, 2)    default 0,		-- Total Period 11	Fixed Value
	[WKF012]			decimal(28, 2)    default 0,		-- Total Period 12	Fixed Value
	[WKF013]			decimal(28, 2)    default 0,
	[WKF014]			decimal(28, 2)    default 0,
	[WKF015]			decimal(28, 2)    default 0,
	[WKF016]			decimal(28, 2)    default 0,
	[PAG001]			decimal(28, 2)    default 0,
	[PAG002]			decimal(28, 2)    default 0,
	[PAG003]			decimal(28, 2)    default 0,
	[PAG004]			decimal(28, 2)    default 0,
	[PAG005]			decimal(28, 2)    default 0,
	[PAG006]			decimal(28, 2)    default 0,
	[PAG007]			decimal(28, 2)    default 0,
	[PAG008]			decimal(28, 2)    default 0,
	[PAG009]			decimal(28, 2)    default 0,
	[PAG010]			decimal(28, 2)    default 0,
	[PAG011]			decimal(28, 2)    default 0,
	[PAG012]			decimal(28, 2)    default 0,
	[PAG013]			decimal(28, 2)    default 0,
	[PAG014]			decimal(28, 2)    default 0,
	[PAG015]			decimal(28, 2)    default 0,
	[PAG016]			decimal(28, 2)    default 0,
	[PAF001]			decimal(28, 2)    default 0,
	[PAF002]			decimal(28, 2)    default 0,
	[PAF003]			decimal(28, 2)    default 0,
	[PAF004]			decimal(28, 2)    default 0,
	[PAF005]			decimal(28, 2)    default 0,
	[PAF006]			decimal(28, 2)    default 0,
	[PAF007]			decimal(28, 2)    default 0,
	[PAF008]			decimal(28, 2)    default 0,
	[PAF009]			decimal(28, 2)    default 0,
	[PAF010]			decimal(28, 2)    default 0,
	[PAF011]			decimal(28, 2)    default 0,
	[PAF012]			decimal(28, 2)    default 0,
	[PAF013]			decimal(28, 2)    default 0,
	[PAF014]			decimal(28, 2)    default 0,
	[PAF015]			decimal(28, 2)    default 0,
	[PAF016]			decimal(28, 2)    default 0,
	[MEG001]			decimal(28, 3)    default 0,		 -- Quantitys Period 1
	[MEG002]			decimal(28, 3)    default 0,		 -- Quantitys Period 2
	[MEG003]			decimal(28, 3)    default 0,		 -- Quantitys Period 3
	[MEG004]			decimal(28, 3)    default 0,		 -- Quantitys Period 4
	[MEG005]			decimal(28, 3)    default 0,		 -- Quantitys Period 5
	[MEG006]			decimal(28, 3)    default 0,		 -- Quantitys Period 6
	[MEG007]			decimal(28, 3)    default 0,		 -- Quantitys Period 7
	[MEG008]			decimal(28, 3)    default 0,		 -- Quantitys Period 8
	[MEG009]			decimal(28, 3)    default 0,		 -- Quantitys Period 9
	[MEG010]			decimal(28, 3)    default 0,		 -- Quantitys Period 10
	[MEG011]			decimal(28, 3)    default 0,		 -- Quantitys Period 11
	[MEG012]			decimal(28, 3)    default 0,		 -- Quantitys Period 12
	[MEG013]			decimal(28, 3)    default 0,
	[MEG014]			decimal(28, 3)    default 0,
	[MEG015]			decimal(28, 3)    default 0,
	[MEG016]			decimal(28, 3)    default 0,
	[MEF001]			decimal(28, 3)    default 0,
	[MEF002]			decimal(28, 3)    default 0,
	[MEF003]			decimal(28, 3)    default 0,
	[MEF004]			decimal(28, 3)    default 0,
	[MEF005]			decimal(28, 3)    default 0,
	[MEF006]			decimal(28, 3)    default 0,
	[MEF007]			decimal(28, 3)    default 0,
	[MEF008]			decimal(28, 3)    default 0,
	[MEF009]			decimal(28, 3)    default 0,
	[MEF010]			decimal(28, 3)    default 0,
	[MEF011]			decimal(28, 3)    default 0,
	[MEF012]			decimal(28, 3)    default 0,
	[MEF013]			decimal(28, 3)    default 0,
	[MEF014]			decimal(28, 3)    default 0,
	[MEF015]			decimal(28, 3)    default 0,
	[MEF016]			decimal(28, 3)    default 0,
	[MBG001]			decimal(28, 3)    default 0,
	[MBG002]			decimal(28, 3)    default 0,
	[MBG003]			decimal(28, 3)    default 0,
	[MBG004]			decimal(28, 3)    default 0,
	[MBG005]			decimal(28, 3)    default 0,
	[MBG006]			decimal(28, 3)    default 0,
	[MBG007]			decimal(28, 3)    default 0,
	[MBG008]			decimal(28, 3)    default 0,
	[MBG009]			decimal(28, 3)    default 0,
	[MBG010]			decimal(28, 3)    default 0,
	[MBG011]			decimal(28, 3)    default 0,
	[MBG012]			decimal(28, 3)    default 0,
	[MBG013]			decimal(28, 3)    default 0,
	[MBG014]			decimal(28, 3)    default 0,
	[MBG015]			decimal(28, 3)    default 0,
	[MBG016]			decimal(28, 3)    default 0,
	[MBF001]			decimal(28, 3)    default 0,
	[MBF002]			decimal(28, 3)    default 0,
	[MBF003]			decimal(28, 3)    default 0,
	[MBF004]			decimal(28, 3)    default 0,
	[MBF005]			decimal(28, 3)    default 0,
	[MBF006]			decimal(28, 3)    default 0,
	[MBF007]			decimal(28, 3)    default 0,
	[MBF008]			decimal(28, 3)    default 0,
	[MBF009]			decimal(28, 3)    default 0,
	[MBF010]			decimal(28, 3)    default 0,
	[MBF011]			decimal(28, 3)    default 0,
	[MBF012]			decimal(28, 3)    default 0,
	[MBF013]			decimal(28, 3)    default 0,
	[MBF014]			decimal(28, 3)    default 0,
	[MBF015]			decimal(28, 3)    default 0,
	[MBF016]			decimal(28, 3)    default 0,
	[LEDNR]			nvarchar(2)       null,				-- Ledger
	[OBJNR]			nvarchar(22)      null,				-- Object Number
	[GJAHR]			nvarchar(4)       null,				-- Financial Year
	[WRTTP]			nvarchar(2)       null,				-- Type - Scenario 01 - Budget, 04 - Actual
	[VERSN]			nvarchar(3)       null,				-- Version
	[KSTAR]			nvarchar(10)      null,				-- Cost Element
	[HRKFT]			nvarchar(14)      null,				
	[VRGNG]			nvarchar(4)       null,				
	[PAROB]			nvarchar(22)      null,				
	[PAROB1]			nvarchar(22)      null,				
	[USPOB]			nvarchar(22)      null,				
	[VBUND]			nvarchar(6)       null,				
	[PARGB]			nvarchar(4)       null,				
	[BEKNZ]			nvarchar(1)       null,				-- Debit Credit Indicator
	[TWAER]			nvarchar(5)       null,				-- Currency
	[MEINH]			nvarchar(3)       null,				-- Unit of Measure
	[MEINB]			nvarchar(3)       null,				-- Posted Unit of Measure
	[SGTXT]			nvarchar(50)      null,				-- Narration
	[REFBZ]			nvarchar(3)       null,				 
	[ZLENR]			nvarchar(3)       null,				-- Document Item Number
	[BW_REFBZ]		nvarchar(3)       null,				 
	[BELTP]			nvarchar(1)       null,				-- Debit Type
	[TIMESTMP]		numeric(28, 0)    null,				-- TimeStamp
	[PAOBJNR]		nvarchar(10)      null,				 
	[FKBER]			nvarchar(16)      null,				-- Functional Area
	[PFKBER]			nvarchar(16)      null,				-- Partner Functional Area
	[GEBER]			nvarchar(10)      null,				-- Fund
	[PGEBER]			nvarchar(10)      null,				 
	[GRANT_NBR]		nvarchar(20)      null,				-- Grant Number
	[PGRANT_NBR]	nvarchar(20)      null,				 
	[SEGMENT]		nvarchar(10)      null,				-- Segment
	[PSEGMENT]		nvarchar(10)      null,				 
	[BUDGET_PD]		nvarchar(10)      null,				-- Budget Period
	[PBUDGET_PD]	nvarchar(10)      null,				 
	[LoadDateTime]	datetime				default getdate(),
) on [PRIMARY]
go

create unique index idx_coej_unique_coejid
   on	[staging].[COEJ] ([COEJID])

create nonclustered index ncidx_coej_document_number
   on	[staging].[COEJ] ([BELNR])

create nonclustered index ncidx_coej_client
   on	[staging].[COEJ] ([MANDT])

create nonclustered index ncidx_coej_controlling_area
   on	[staging].[COEJ] ([KOKRS]) 

create nonclustered index ncidx_coej_period
   on	[staging].[COEJ] ([PERBL]) 

create nonclustered index ncidx_coej_ledger
   on	[staging].[COEJ] ([LEDNR]) 

create nonclustered index ncidx_coej_object_number
   on	[staging].[COEJ] ([OBJNR]) 

create nonclustered index ncidx_coej_financial_year
   on	[staging].[COEJ] ([GJAHR]) 

create nonclustered index ncidx_coej_scenario
   on	[staging].[COEJ] ([WRTTP]) 

create nonclustered index ncidx_coej_version
   on	[staging].[COEJ] ([VERSN]) 

create nonclustered index ncidx_coej_cost_element
   on	[staging].[COEJ] ([KSTAR]) 

create nonclustered index ncidx_coej_currency
   on	[staging].[COEJ] ([TWAER]) 

create nonclustered index ncidx_coej_unit_of_measure
   on	[staging].[COEJ] ([MEINH]) 

create nonclustered index ncidx_coej_narration
   on	[staging].[COEJ] ([SGTXT]) 



