set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[CostCenter](
			[CostCenterID]	bigint identity(1,1) primary key,
			[MANDT]			nvarchar(3)		null,
			[KOKRS]			nvarchar(4)		null,
			[KOSTL]			nvarchar(10)	null,
			[DATBI]			nvarchar(10)	null,
			[DATAB]			nvarchar(10)	null,
			[BKZKP]			nvarchar(1)		null,
			[PKZKP]			nvarchar(1)		null,
			[BUKRS]			nvarchar(4)		null,
			[GSBER]			nvarchar(4)		null,
			[KOSAR]			nvarchar(1)		null,
			[VERAK]			nvarchar(20)	null,
			[VERAK_USER]	nvarchar(12)	null,
			[WAERS]			nvarchar(5)		null,
			[KALSM]			nvarchar(6)		null,
			[TXJCD]			nvarchar(15)	null,
			[PRCTR]			nvarchar(10)	null,
			[WERKS]			nvarchar(4)		null,
			[LOGSYSTEM]		nvarchar(10)	null,
			[ERSDA]			nvarchar(10)	null,
			[USNAM]			nvarchar(12)	null,
			[BKZKS]			nvarchar(1)		null,
			[BKZER]			nvarchar(1)		null,
			[BKZOB]			nvarchar(1)		null,
			[PKZKS]			nvarchar(1)		null,
			[PKZER]			nvarchar(1)		null,
			[VMETH]			nvarchar(2)		null,
			[MGEFL]			nvarchar(1)		null,
			[ABTEI]			nvarchar(12)	null,
			[NKOST]			nvarchar(10)	null,
			[KVEWE]			nvarchar(1)		null,
			[KAPPL]			nvarchar(2)		null,
			[KOSZSCHL]		nvarchar(6)		null,
			[LAND1]			nvarchar(3)		null,
			[ANRED]			nvarchar(15)	null,
			[NAME1]			nvarchar(35)	null,
			[NAME2]			nvarchar(35)	null,
			[NAME3]			nvarchar(35)	null,
			[NAME4]			nvarchar(35)	null,
			[ORT01]			nvarchar(35)	null,
			[ORT02]			nvarchar(35)	null,
			[STRAS]			nvarchar(35)	null,
			[PFACH]			nvarchar(10)	null,
			[PSTLZ]			nvarchar(10)	null,
			[PSTL2]			nvarchar(10)	null,
			[REGIO]			nvarchar(3)		null,
			[SPRAS]			nvarchar(1)		null,
			[TELBX]			nvarchar(15)	null,
			[TELF1]			nvarchar(16)	null,
			[TELF2]			nvarchar(16)	null,
			[TELFX]			nvarchar(31)	null,
			[TELTX]			nvarchar(30)	null,
			[TELX1]			nvarchar(30)	null,
			[DATLT]			nvarchar(14)	null,
			[DRNAM]			nvarchar(4)		null,
			[KHINR]			nvarchar(12)	null,
			[CCKEY]			nvarchar(23)	null,
			[KOMPL]			nvarchar(1)		null,
			[STAKZ]			nvarchar(1)		null,
			[OBJNR]			nvarchar(22)	null,
			[FUNKT]			nvarchar(3)		null,
			[AFUNK]			nvarchar(3)		null,
			[CPI_TEMPL]		nvarchar(10)	null,
			[CPD_TEMPL]		nvarchar(10)	null,
			[FUNC_AREA]		nvarchar(16)	null,
			[SCI_TEMPL]		nvarchar(10)	null,
			[SCD_TEMPL]		nvarchar(10)	null,
			[SKI_TEMPL]		nvarchar(10)	null,
			[SKD_TEMPL]		nvarchar(10)	null,
			[VNAME]			nvarchar(6)		null,
			[RECID]			nvarchar(2)		null,
			[ETYPE]			nvarchar(3)		null,
			[JV_OTYPE]		nvarchar(4)		null,
			[JV_JIBCL]		nvarchar(3)		null,
			[JV_JIBSA]		nvarchar(5)		null,
			[FERC_IND]		nvarchar(4)		null,
			[LOAD_DATE]		datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_costcenter_unique_costcenterid 
on [staging].[CostCenter] (CostCenterID)

create index idx_costcenter_cost_center_master
on [staging].[CostCenter] ([KOKRS])

create index idx_costcenter_cost_center
on [staging].[CostCenter] ([KOSTL])

create index idx_costcenter_company_code
on [staging].[CostCenter] ([BUKRS])

create index idx_costcenter_object_number
on [staging].[CostCenter] ([OBJNR])
