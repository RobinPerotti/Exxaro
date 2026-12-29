set ansi_nulls on
go

set quoted_identifier on
go

create table [staging].[BKPF](
	[BKPFID]		bigint identity(1,1) primary key,
	[MANDT]		nvarchar(3)		null,
	[BUKRS]		nvarchar(4)		null,
	[BELNR]		nvarchar(10)	null,
	[GJAHR]		nvarchar(4)		null,
	[BLART]		nvarchar(2)		null,
	[BLDAT]		nvarchar(10)	null,
	[BUDAT]		nvarchar(10)	null,
	[USNAM]		nvarchar(12)	null,
	[PPNAM]		nvarchar(12)	null,
	[SNAME]		nvarchar(12)	null,
	[BSTAT]		nvarchar(1)		null,
	[MONAT]		nvarchar(2)		null,
	[CPUDT]		nvarchar(10)	null,
	[AWKEY]		nvarchar(20)	null,
	[AWTYP]		nvarchar(5)		null,
	[HWAER]		nvarchar(5)		null,
	[WAERS]		nvarchar(5)		null,
	[STBLG]		nvarchar(10)	null,
	[XBLNR]		nvarchar(16)	null,
	[BKTXT]		nvarchar(25)	null,
	[TCODE]		nvarchar(20)	null,
	[PPDAT]		nvarchar(10)	null,
	[STGRD]		nvarchar(2)		null,
	[LOADDATE]  datetime			default getdate()
) ON [PRIMARY]
GO

create unique index idx_bkpf_unique_BKPFID
on [staging].[BKPF] ([BKPFID])																									
																										
create nonclustered index incx_bkpf_gjahr 			
on [staging].[BKPF]([GJAHR])	
