set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[CPDMasterData](
	[CPDMasterDataID]	bigint identity(1,1) primary key,
	[Header]			nvarchar(255) null,
	[KPI]				nvarchar(255) null,
	[KPI_Sub]			nvarchar(255) null,
	[KPI_Sub2]			nvarchar(255) null,
	[KPI_Sub3]			nvarchar(255) null,
	[KPI_Sub4]			nvarchar(255) null,
	[KPI_Sub5]			nvarchar(255) null,
	[Year]				nvarchar(255) null,
	[Scenario]			nvarchar(255) null,
	[SheetDesc]			nvarchar(255) null,
	[January]			nvarchar(255) null,
	[February]			nvarchar(255) null,
	[March]				nvarchar(255) null,
	[April]				nvarchar(255) null,
	[May]				nvarchar(255) null,
	[June]				nvarchar(255) null,
	[July]				nvarchar(255) null,
	[August]			nvarchar(255) null,
	[September]			nvarchar(255) null,
	[October]			nvarchar(255) null,
	[November]			nvarchar(255) null,
	[December]			nvarchar(255) null,
	[ColumnN]			nvarchar(255) null,
	[ColumnO]			nvarchar(255) null,
	[ColumnP]			nvarchar(255) null,
	[ColumnQ]			nvarchar(255) null,
	[ColumnR]			nvarchar(255) null,
	[ColumnS]			nvarchar(255) null,
	[ColumnT]			nvarchar(255) null,
	[ColumnU]			nvarchar(255) null,
	[ExcelLineNumber]	nvarchar(255) null,
	[ColumnW]			nvarchar(255) null,
	[ColumnX]			nvarchar(255) null,
	[ColumnY]			nvarchar(255) null,
	[ColumnZ]			nvarchar(255) null,
	[ColumnAA]			nvarchar(255) null,
	[ColumnAB]			nvarchar(255) null,
	[ColumnAC]			nvarchar(255) null,
	[ColumnAD]			nvarchar(255) null,
	[ColumnAE]			nvarchar(255) null,
	[ColumnAF]			nvarchar(255) null,
	[ColumnAG]			nvarchar(255) null,
	[ColumnAH]			nvarchar(255) null,
	[ColumnAI]			nvarchar(255) null,
	[ColumnAJ]			nvarchar(255) null,
	[ColumnAK]			nvarchar(255) null,
	[ColumnAL]			nvarchar(255) null,
	[ColumnAM]			nvarchar(255) null,
	[LoadDate]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_cpdmasterdata_unique_cpdmasterdataid
on [fact].[CPDMasterData] ([CPDMasterDataID])


