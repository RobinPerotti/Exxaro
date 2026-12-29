set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[CSKS]
create table [staging].[CSKS](
			[CSKSID]			bigint identity(1,1) primary key,
			[MANDT]				nvarchar(3)		null,
			[KOKRS]				nvarchar(4)		null,
			[KOSTL]				nvarchar(10)	null,
			[DATBI]				nvarchar(10)	null,
			[DATAB]				nvarchar(10)	null,
			[BKZKP]				nvarchar(1)		null,
			[PKZKP]				nvarchar(1)		null,
			[BUKRS]				nvarchar(4)		null,
			[GSBER]				nvarchar(4)		null,
			[KOSAR]				nvarchar(1)		null,
			[VERAK]				nvarchar(20)	null,
			[VERAK_USER]		nvarchar(12)	null,
			[WAERS]				nvarchar(5)		null,
			[KALSM]				nvarchar(6)		null,
			[TXJCD]				nvarchar(15)	null,
			[PRCTR]				nvarchar(10)	null,
			[WERKS]				nvarchar(4)		null,
			[LOGSYSTEM]			nvarchar(10)	null,
			[ERSDA]				nvarchar(10)	null,
			[USNAM]				nvarchar(12)	null,
			[BKZKS]				nvarchar(1)		null,
			[BKZER]				nvarchar(1)		null,
			[BKZOB]				nvarchar(1)		null,
			[PKZKS]				nvarchar(1)		null,
			[PKZER]				nvarchar(1)		null,
			[VMETH]				nvarchar(2)		null,
			[MGEFL]				nvarchar(1)		null,
			[ABTEI]				nvarchar(12)	null,
			[NKOST]				nvarchar(10)	null,
			[KVEWE]				nvarchar(1)		null,
			[KAPPL]				nvarchar(2)		null,
			[KOSZSCHL]			nvarchar(6)		null,
			[LAND1]				nvarchar(3)		null,
			[ANRED]				nvarchar(15)	null,
			[NAME1]				nvarchar(35)	null,
			[NAME2]				nvarchar(35)	null,
			[NAME3]				nvarchar(35)	null,
			[NAME4]				nvarchar(35)	null,
			[ORT01]				nvarchar(35)	null,
			[ORT02]				nvarchar(35)	null,
			[STRAS]				nvarchar(35)	null,
			[PFACH]				nvarchar(10)	null,
			[PSTLZ]				nvarchar(10)	null,
			[PSTL2]				nvarchar(10)	null,
			[REGIO]				nvarchar(3)		null,
			[SPRAS]				nvarchar(1)		null,
			[TELBX]				nvarchar(15)	null,
			[TELF1]				nvarchar(16)	null,
			[TELF2]				nvarchar(16)	null,
			[TELFX]				nvarchar(31)	null,
			[TELTX]				nvarchar(30)	null,
			[TELX1]				nvarchar(30)	null,
			[DATLT]				nvarchar(14)	null,
			[DRNAM]				nvarchar(4)		null,
			[KHINR]				nvarchar(12)	null,
			[CCKEY]				nvarchar(23)	null,
			[KOMPL]				nvarchar(1)		null,
			[STAKZ]				nvarchar(1)		null,
			[OBJNR]				nvarchar(22)	null,
			[FUNKT]				nvarchar(3)		null,
			[AFUNK]				nvarchar(3)		null,
			[CPI_TEMPL]			nvarchar(10)	null,
			[CPD_TEMPL]			nvarchar(10)	null,
			[FUNC_AREA]			nvarchar(16)	null,
			[SCI_TEMPL]			nvarchar(10)	null,
			[SCD_TEMPL]			nvarchar(10)	null,
			[SKI_TEMPL]			nvarchar(10)	null,
			[SKD_TEMPL]			nvarchar(10)	null,
			[VNAME]				nvarchar(6)		null,
			[RECID]				nvarchar(2)		null,
			[ETYPE]				nvarchar(3)		null,
			[JV_OTYPE]			nvarchar(4)		null,
			[JV_JIBCL]			nvarchar(3)		null,
			[JV_JIBSA]			nvarchar(5)		null,
			[FERC_IND]			nvarchar(4)		null,
			[LOADDATE]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_csks_unique_csksid 
on [staging].[CSKS] ([CSKSID])

create nonclustered index ncidx_csks_Office_bu
on [staging].[CSKS] ([KOKRS])

create nonclustered index ncidx_csks_cost_centre
on [staging].[CSKS] ([KOSTL])

create nonclustered index ncidx_csks_company_code
on [staging].[CSKS] ([BUKRS])

create nonclustered index ncidx_csks_group_code
on [staging].[CSKS] ([ANRED])

create nonclustered index ncidx_csks_object_Number
on [staging].[CSKS] ([OBJNR])


--insert into [raw].[CSKS]
--			(MANDT, KOKRS, KOSTL, DATBI, DATAB, BKZKP, PKZKP, BUKRS, GSBER, KOSAR, VERAK, VERAK_USER, WAERS, KALSM, TXJCD, PRCTR, WERKS, LOGSYSTEM, ERSDA, USNAM, BKZKS, BKZER, BKZOB, PKZKS, PKZER, VMETH, MGEFL, 
--            ABTEI, NKOST, KVEWE, KAPPL, KOSZSCHL, LAND1, ANRED, NAME1, NAME2, NAME3, NAME4, ORT01, ORT02, STRAS, PFACH, PSTLZ, PSTL2, REGIO, SPRAS, TELBX, TELF1, TELF2, TELFX, TELTX, TELX1, DATLT, DRNAM, KHINR, CCKEY, 
--            KOMPL, STAKZ, OBJNR, FUNKT, AFUNK, CPI_TEMPL, CPD_TEMPL, FUNC_AREA, SCI_TEMPL, SCD_TEMPL, SKI_TEMPL, SKD_TEMPL, VNAME, RECID, ETYPE, JV_OTYPE, JV_JIBCL, JV_JIBSA, FERC_IND, LOAD_DATE)
--select      MANDT, KOKRS, KOSTL, DATBI, DATAB, BKZKP, PKZKP, BUKRS, GSBER, KOSAR, VERAK, VERAK_USER, WAERS, KALSM, TXJCD, PRCTR, WERKS, LOGSYSTEM, ERSDA, USNAM, BKZKS, BKZER, BKZOB, PKZKS, PKZER, VMETH, MGEFL, 
--            ABTEI, NKOST, KVEWE, KAPPL, KOSZSCHL, LAND1, ANRED, NAME1, NAME2, NAME3, NAME4, ORT01, ORT02, STRAS, PFACH, PSTLZ, PSTL2, REGIO, SPRAS, TELBX, TELF1, TELF2, TELFX, TELTX, TELX1, DATLT, DRNAM, KHINR, CCKEY, 
--            KOMPL, STAKZ, OBJNR, FUNKT, AFUNK, CPI_TEMPL, CPD_TEMPL, FUNC_AREA, SCI_TEMPL, SCD_TEMPL, SKI_TEMPL, SKD_TEMPL, VNAME, RECID, ETYPE, JV_OTYPE, JV_JIBCL, JV_JIBSA, FERC_IND, getdate()
--from        staging.CSKS