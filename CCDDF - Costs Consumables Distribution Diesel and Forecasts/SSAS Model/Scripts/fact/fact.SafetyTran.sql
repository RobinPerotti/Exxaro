
set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[SafetyTran](
	[SafetyTranID]			bigint identity(1,1) primary key,
	[TranDate]				datetime				not null,
	[Period_Start]			date					not null,
	[Period_End]			date					not null,
	[BusinessUnitID]		bigint				not null,
	[TITrendID]				bigint				null,
	[LTIFRTrendID]			bigint				null,
	[Fatals]					int					default 0,
	[LTIs]					int					default 0,
	[MTC]						int					default 0,
	[FAC]						int					default 0,
	[LTIFR]					decimal(28,2)		default 0,
	[TI_Total]				int					default 0,
	[HPIs]					int					default 0,
	[TRI]						int					default 0,
	[TRIFR]					decimal(28,2)		default 0,
	[SourceLoadDateTime]	datetime2(3)		default getdate(),
	[LoadDate]				datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_safetytran_unique_domestic_safetytranid
on [fact].[SafetyTran] ([SafetyTranID])

create nonclustered index incx_safetytran_trandate
on [fact].[SafetyTran] ([TranDate])

create nonclustered index incx_safetytran_period_start
on [fact].[SafetyTran] ([Period_Start])

create nonclustered index incx_safetytran_period_end
on [fact].[SafetyTran] ([Period_End])

create nonclustered index incx_safetytran_businessunitid
on [fact].[SafetyTran] ([BusinessUnitID])