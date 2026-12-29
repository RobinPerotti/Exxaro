go

set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKS]
create table [staging].[CSKS](
	[CSKSID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)    null,		 -- Client
	[KOKRS]			nvarchar(4)    null,		 -- Controlling Area
	[KOSTL]			nvarchar(10)   null,		 -- Cost Centre
	[DATBI]			nvarchar(10)   null,
	[DATAB]			nvarchar(10)   null,
	[BKZKP]			nvarchar(1)    null,
	[PKZKP]			nvarchar(1)    null,
	[BUKRS]			nvarchar(4)    null,
	[GSBER]			nvarchar(4)    null,
	[KOSAR]			nvarchar(1)    null,		 -- Category
	[VERAK]			nvarchar(20)   null,
	[VERAK_USER]	nvarchar(12)   null,
	[WAERS]			nvarchar(5)    null,		 -- Currency
	[KALSM]			nvarchar(6)    null,
	[TXJCD]			nvarchar(15)   null,
	[PRCTR]			nvarchar(10)   null,
	[WERKS]			nvarchar(4)    null,
	[LOGSYSTEM]		nvarchar(10)   null,
	[ERSDA]			nvarchar(10)   null,
	[USNAM]			nvarchar(12)   null,
	[BKZKS]			nvarchar(1)    null,
	[BKZER]			nvarchar(1)    null,
	[BKZOB]			nvarchar(1)    null,
	[PKZKS]			nvarchar(1)    null,
	[PKZER]			nvarchar(1)    null,
	[VMETH]			nvarchar(2)    null,
	[MGEFL]			nvarchar(1)    null,
	[ABTEI]			nvarchar(12)   null,		 -- Department
	[NKOST]			nvarchar(10)   null,
	[KVEWE]			nvarchar(1)    null,
	[KAPPL]			nvarchar(2)    null,
	[KOSZSCHL]		nvarchar(6)    null,
	[LAND1]			nvarchar(3)    null,
	[ANRED]			nvarchar(15)   null,
	[NAME1]			nvarchar(35)   null,
	[NAME2]			nvarchar(35)   null,
	[NAME3]			nvarchar(35)   null,
	[NAME4]			nvarchar(35)   null,
	[ORT01]			nvarchar(35)   null,
	[ORT02]			nvarchar(35)   null,
	[STRAS]			nvarchar(35)   null,
	[PFACH]			nvarchar(10)   null,
	[PSTLZ]			nvarchar(10)   null,
	[PSTL2]			nvarchar(10)   null,
	[REGIO]			nvarchar(3)    null,
	[SPRAS]			nvarchar(1)    null,
	[TELBX]			nvarchar(15)   null,
	[TELF1]			nvarchar(16)   null,
	[TELF2]			nvarchar(16)   null,
	[TELFX]			nvarchar(31)   null,
	[TELTX]			nvarchar(30)   null,
	[TELX1]			nvarchar(30)   null,
	[DATLT]			nvarchar(14)   null,
	[DRNAM]			nvarchar(4)    null,
	[KHINR]			nvarchar(12)   null,
	[CCKEY]			nvarchar(23)   null,
	[KOMPL]			nvarchar(1)    null,
	[STAKZ]			nvarchar(1)    null,
	[OBJNR]			nvarchar(22)   null,		  -- Object Number
	[FUNKT]			nvarchar(3)    null,
	[AFUNK]			nvarchar(3)    null,
	[CPI_TEMPL]		nvarchar(10)   null,
	[CPD_TEMPL]		nvarchar(10)   null,
	[FUNC_AREA]		nvarchar(16)   null,
	[SCI_TEMPL]		nvarchar(10)   null,
	[SCD_TEMPL]		nvarchar(10)   null,
	[SKI_TEMPL]		nvarchar(10)   null,
	[SKD_TEMPL]		nvarchar(10)   null,
	[VNAME]			nvarchar(6)    null,
	[RECID]			nvarchar(2)    null,
	[ETYPE]			nvarchar(3)    null,
	[JV_OTYPE]		nvarchar(4)    null,
	[JV_JIBCL]		nvarchar(3)    null,
	[JV_JIBSA]		nvarchar(5)    null,
	[FERC_IND]		nvarchar(4)    null,
	[LoadDateTime]	datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_csks_unique_csksid 
on [staging].[CSKS] ([CSKSID])

create nonclustered index ncidx_csks_client
on [staging].[CSKS] ([MANDT])

create nonclustered index ncidx_csks_controlling_area
on [staging].[CSKS] ([KOKRS]) 

create nonclustered index ncidx_csks_cost_centre
on [staging].[CSKS] ([KOSTL]) 

create nonclustered index ncidx_csks_category
on [staging].[CSKS] ([KOSAR]) 

create nonclustered index ncidx_csks_currency
on [staging].[CSKS] ([WAERS]) 


