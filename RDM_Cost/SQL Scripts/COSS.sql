set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[COSS](
	[COSS_ID]		int identity(1,1) primary key,
	[MANDT]			nvarchar(3)		null,
	[LEDNR]			nvarchar(2)		null,					--	Ledger Number
	[OBJNR]			nvarchar(22)	null,					--	ObjectNumber
	[GJAHR]			nvarchar(4)		null,					--	Financial Year
	[WRTTP]			nvarchar(2)		null,                   --	Transaction Type (04 - Actual, 01 - Budget/Plan) 
	[VERSN]			nvarchar(3)		null,					--	Version
	[KSTAR]			nvarchar(10)	null,					--	Cost Element
	[HRKFT]			nvarchar(14)	null,
	[VRGNG]			nvarchar(4)		null,
	[PAROB]			nvarchar(22)	null,
	[USPOB]			nvarchar(22)	null,
	[BEKNZ]			nvarchar(1)		null,					--	Debit/Credit
	[TWAER]			nvarchar(5)		null,					--	Currency
	[PERBL]			nvarchar(3)		null,					--	Period Block
	[MEINH]			nvarchar(3)		null,					--	Unit Of Measure
	[WTG001]		decimal(28, 2)	null,					--	Month 01 - (January)
	[WTG002]		decimal(28, 2)	null,					--	Month 01 - (February)
	[WTG003]		decimal(28, 2)	null,					--	Month 03 - (March)
	[WTG004]		decimal(28, 2)	null,					--	Month 04 - (April)
	[WTG005]		decimal(28, 2)	null,					--	Month 05 - (May)
	[WTG006]		decimal(28, 2)	null,					--	Month 06 - (June)
	[WTG007]		decimal(28, 2)	null,					--	Month 07 - (July)
	[WTG008]		decimal(28, 2)	null,					--	Month 08 - (August)
	[WTG009]		decimal(28, 2)	null,					--	Month 09 - (September)
	[WTG010]		decimal(28, 2)	null,					--	Month 10 - (October)
	[WTG011]		decimal(28, 2)	null,					--	Month 11 - (November)
	[WTG012]		decimal(28, 2)	null,					--	Month 12 - (December)
	[WTG013]		decimal(28, 2)	null,
	[WTG014]		decimal(28, 2)	null,
	[WTG015]		decimal(28, 2)	null,
	[WTG016]		decimal(28, 2)	null,
	[WOG001]		decimal(28, 2)	null,
	[WOG002]		decimal(28, 2)	null,
	[WOG003]		decimal(28, 2)	null,
	[WOG004]		decimal(28, 2)	null,
	[WOG005]		decimal(28, 2)	null,
	[WOG006]		decimal(28, 2)	null,
	[WOG007]		decimal(28, 2)	null,
	[WOG008]		decimal(28, 2)	null,
	[WOG009]		decimal(28, 2)	null,
	[WOG010]		decimal(28, 2)	null,
	[WOG011]		decimal(28, 2)	null,
	[WOG012]		decimal(28, 2)	null,
	[WOG013]		decimal(28, 2)	null,
	[WOG014]		decimal(28, 2)	null,
	[WOG015]		decimal(28, 2)	null,
	[WOG016]		decimal(28, 2)	null,
	[WKG001]		decimal(28, 2)	null,
	[WKG002]		decimal(28, 2)	null,
	[WKG003]		decimal(28, 2)	null,
	[WKG004]		decimal(28, 2)	null,
	[WKG005]		decimal(28, 2)	null,
	[WKG006]		decimal(28, 2)	null,
	[WKG007]		decimal(28, 2)	null,
	[WKG008]		decimal(28, 2)	null,
	[WKG009]		decimal(28, 2)	null,
	[WKG010]		decimal(28, 2)	null,
	[WKG011]		decimal(28, 2)	null,
	[WKG012]		decimal(28, 2)	null,
	[WKG013]		decimal(28, 2)	null,
	[WKG014]		decimal(28, 2)	null,
	[WKG015]		decimal(28, 2)	null,
	[WKG016]		decimal(28, 2)	null,
	[WKF001]		decimal(28, 2)	null,
	[WKF002]		decimal(28, 2)	null,
	[WKF003]		decimal(28, 2)	null,
	[WKF004]		decimal(28, 2)	null,
	[WKF005]		decimal(28, 2)	null,
	[WKF006]		decimal(28, 2)	null,
	[WKF007]		decimal(28, 2)	null,
	[WKF008]		decimal(28, 2)	null,
	[WKF009]		decimal(28, 2)	null,
	[WKF010]		decimal(28, 2)	null,
	[WKF011]		decimal(28, 2)	null,
	[WKF012]		decimal(28, 2)	null,
	[WKF013]		decimal(28, 2)	null,
	[WKF014]		decimal(28, 2)	null,
	[WKF015]		decimal(28, 2)	null,
	[WKF016]		decimal(28, 2)	null,
	[PAG001]		decimal(28, 2)	null,
	[PAG002]		decimal(28, 2)	null,
	[PAG003]		decimal(28, 2)	null,
	[PAG004]		decimal(28, 2)	null,
	[PAG005]		decimal(28, 2)	null,
	[PAG006]		decimal(28, 2)	null,
	[PAG007]		decimal(28, 2)	null,
	[PAG008]		decimal(28, 2)	null,
	[PAG009]		decimal(28, 2)	null,
	[PAG010]		decimal(28, 2)	null,
	[PAG011]		decimal(28, 2)	null,
	[PAG012]		decimal(28, 2)	null,
	[PAG013]		decimal(28, 2)	null,
	[PAG014]		decimal(28, 2)	null,
	[PAG015]		decimal(28, 2)	null,
	[PAG016]		decimal(28, 2)	null,
	[PAF001]		decimal(28, 2)	null,
	[PAF002]		decimal(28, 2)	null,
	[PAF003]		decimal(28, 2)	null,
	[PAF004]		decimal(28, 2)	null,
	[PAF005]		decimal(28, 2)	null,
	[PAF006]		decimal(28, 2)	null,
	[PAF007]		decimal(28, 2)	null,
	[PAF008]		decimal(28, 2)	null,
	[PAF009]		decimal(28, 2)	null,
	[PAF010]		decimal(28, 2)	null,
	[PAF011]		decimal(28, 2)	null,
	[PAF012]		decimal(28, 2)	null,
	[PAF013]		decimal(28, 2)	null,
	[PAF014]		decimal(28, 2)	null,
	[PAF015]		decimal(28, 2)	null,
	[PAF016]		decimal(28, 2)	null,
	[MEG001]		decimal(28, 3)	null,
	[MEG002]		decimal(28, 3)	null,
	[MEG003]		decimal(28, 3)	null,
	[MEG004]		decimal(28, 3)	null,
	[MEG005]		decimal(28, 3)	null,
	[MEG006]		decimal(28, 3)	null,
	[MEG007]		decimal(28, 3)	null,
	[MEG008]		decimal(28, 3)	null,
	[MEG009]		decimal(28, 3)	null,
	[MEG010]		decimal(28, 3)	null,
	[MEG011]		decimal(28, 3)	null,
	[MEG012]		decimal(28, 3)	null,
	[MEG013]		decimal(28, 3)	null,
	[MEG014]		decimal(28, 3)	null,
	[MEG015]		decimal(28, 3)	null,
	[MEG016]		decimal(28, 3)	null,
	[MEF001]		decimal(28, 3)	null,
	[MEF002]		decimal(28, 3)	null,
	[MEF003]		decimal(28, 3)	null,
	[MEF004]		decimal(28, 3)	null,
	[MEF005]		decimal(28, 3)	null,
	[MEF006]		decimal(28, 3)	null,
	[MEF007]		decimal(28, 3)	null,
	[MEF008]		decimal(28, 3)	null,
	[MEF009]		decimal(28, 3)	null,
	[MEF010]		decimal(28, 3)	null,
	[MEF011]		decimal(28, 3)	null,
	[MEF012]		decimal(28, 3)	null,
	[MEF013]		decimal(28, 3)	null,
	[MEF014]		decimal(28, 3)	null,
	[MEF015]		decimal(28, 3)	null,
	[MEF016]		decimal(28, 3)	null,
	[MUV001]		nvarchar(1)		null,
	[MUV002]		nvarchar(1)		null,
	[MUV003]		nvarchar(1)		null,
	[MUV004]		nvarchar(1)		null,
	[MUV005]		nvarchar(1)		null,
	[MUV006]		nvarchar(1)		null,
	[MUV007]		nvarchar(1)		null,
	[MUV008]		nvarchar(1)		null,
	[MUV009]		nvarchar(1)		null,
	[MUV010]		nvarchar(1)		null,
	[MUV011]		nvarchar(1)		null,
	[MUV012]		nvarchar(1)		null,
	[MUV013]		nvarchar(1)		null,
	[MUV014]		nvarchar(1)		null,
	[MUV015]		nvarchar(1)		null,
	[MUV016]		nvarchar(1)		null,
	[BELTP]			nvarchar(1)		null,
	[TIMESTMP]		decimal(28, 0)	null,
	[BUKRS]			nvarchar(4)		null,					 --	Comapny Code (Business Unit)
	[FKBER]			nvarchar(16)	null,
	[SEGMENT]		nvarchar(10)	null,
	[GEBER]			nvarchar(10)	null,
	[GRANT_NBR]		nvarchar(20)	null,
	[BUDGET_PD]		nvarchar(10)	null,
	[LOAD_DATE]		datetime		null,
	[Comment]		nvarchar(200)	null
) on [PRIMARY]
go

create unique index idx_coss_unique_coss_id 
on [raw].[COSS] (COSS_ID)

create index idx_coss_company_code
on [raw].[COSS] ([BUKRS])

create index idx_coss_cost_element
on [raw].[COSS] ([KSTAR])

create index idx_coss_transaction_Version
on [raw].[COSS] ([VERSN])

create index idx_coss_transaction_type
on [raw].[COSS] ([WRTTP])

create index idx_coss_financial_year
on [raw].[COSS] ([GJAHR])

create index idx_coss_object_number
on [raw].[COSS] ([OBJNR])

create index idx_coss_ledgaer_number
on [raw].[COSS] ([LEDNR])
