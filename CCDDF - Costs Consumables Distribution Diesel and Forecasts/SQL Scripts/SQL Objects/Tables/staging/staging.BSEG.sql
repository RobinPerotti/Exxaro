set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[BSEG](
	[BSEGID]			bigint identity(1,1) primary key,
	[MANDT]			nvarchar(3)			null,
	[BUKRS]			nvarchar(4)			null,
	[BELNR]			nvarchar(10)		null,
	[GJAHR]			nvarchar(4)			null,
	[BUZEI]			nvarchar(3)			null,
	[AUGDT]			nvarchar(10)		null,
	[DMBTR]			decimal(28, 2)		default 0,
	[ZUONR]			nvarchar(18)		null,
	[MENGE]			decimal(28, 3)		default 0,
	[MEINS]			nvarchar(3)			null,
	[LIFNR]			nvarchar(10)		null,
	[SHKZG]			nvarchar(1)			null,
	[HKONT]			nvarchar(10)		null,
	[PSWSL]			nvarchar(5)			null,
	[ZLSPR]			nvarchar(1)			null,
	[WRBTR]			decimal(28, 2)		default 0,
	[SAKNR]			nvarchar(10)		null,
	[KUNNR]			nvarchar(10)		null,
	[VBELN]			nvarchar(10)		null,
	[MWSKZ]			nvarchar(2)			null,
	[STCEG]			nvarchar(20)		null,
	[VBUND]			nvarchar(6)			null,
	[TXGRP]			nvarchar(3)			null,
	[EBELN]			nvarchar(10)		null,
	[SGTXT]			nvarchar(50)		null,
	[KOSTL]			nvarchar(10)		null,
	[AUGBL]			nvarchar(10)		null,
	[BUZID]			nvarchar(1)			null,
	[AUGCP]			nvarchar(10)		null,
	[BSCHL]			nvarchar(2)			null,
	[KOKRS]			nvarchar(4)			null,
	[AUFNR]			nvarchar(12)		null,
	[XBILK]			nvarchar(1)			null,
	[ZTERM]			nvarchar(4)			null,
	[PRCTR]			nvarchar(10)		null,
	[UMSKZ]			nvarchar(1)			null,
	[ZFBDT]			nvarchar(10)		null,
	[VBEL2]			nvarchar(10)		null,
	[EGBLD]			nvarchar(3)			null,
	[EGLLD]			nvarchar(3)			null,
	[PSWBT]			decimal(28, 2)		default 0,
	[MWSTS]			decimal(28, 2)		default 0,
	[HWBAS]			decimal(28, 2)		default 0,
	[SHZUZ]			nvarchar(1)			null,
	[MATNR]			nvarchar(18)		null,
	[ZBD1T]			decimal(28,0)		default 0,
	[EBELP]			nvarchar(5)			null,
	[ANLN1]			nvarchar(12)		null,
	[PROJK]			nvarchar(8)			null,
	[KOART]			nvarchar(1)			null,
	[WERKS]			nvarchar(4)			null,
	[LOAD_DATE]		datetime				default getdate()
) ON [PRIMARY]
GO


create unique index idx_bseg_unique_BSEGID
on [staging].[BSEG] ([BSEGID])																									
																										
create nonclustered index incx_bseg_gjahr 			
on [staging].[BSEG]([GJAHR])	
