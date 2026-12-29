
set ansi_nulls on
go

set quoted_identifier on
go
SELECT	CPDRawDataID, Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, [Year], Scenario, ScenarioSub, ColumnA, ColumnB, ColumnC, ColumnD, ColumnE, ColumnF, ColumnG, ColumnH, ColumnI, ColumnJ, 
         ColumnK, ColumnL, ColumnM, ColumnN, ColumnO, ColumnP, ColumnQ, ColumnR, [ColumnS], ColumnT, ColumnU, ColumnV, ColumnW, ColumnX, ColumnY, ColumnZ, ColumnAA, ColumnAB, ColumnAC, ColumnAD, ColumnAE, ColumnAF, 
         ColumnAG, ColumnAH, ColumnAI, ColumnAJ, ColumnAK, ColumnAL, ColumnAM, ColumnAN, SourceFile, SourceURL, Worksheet, TemplateCode, LoadDate LoadDateTime
into		#arcrd
FROM     archive.CPDRawData

drop table if exists [archive].[CPDRawData]

create table [archive].[CPDRawData](
	[CPDRArchiveID]	bigint identity(1,1) primary key,
	[CPDRawDataID]		bigint			not null,
	[Header]				nvarchar(500)	null,
	[KPI]					nvarchar(500)	null,
	[KPI_Sub]			nvarchar(500)	null,
	[KPI_Sub2]			nvarchar(500)	null,
	[KPI_Sub3]			nvarchar(500)	null,
	[KPI_Sub4]			nvarchar(500)	null,
	[KPI_Sub5]			nvarchar(500)	null,
	[Year]				nvarchar(4)		null,
	[Scenario]			nvarchar(10)	null,
	[ScenarioSub]		nvarchar(20)	null,
	[ColumnA]			nvarchar(500)	null,
	[ColumnB]			nvarchar(50)	null,
	[ColumnC]			nvarchar(50)	null,
	[ColumnD]			nvarchar(50)	null,
	[ColumnE]			nvarchar(50)	null,
	[ColumnF]			nvarchar(50)	null,
	[ColumnG]			nvarchar(50)	null,
	[ColumnH]			nvarchar(50)	null,
	[ColumnI]			nvarchar(50)	null,
	[ColumnJ]			nvarchar(50)	null,
	[ColumnK]			nvarchar(50)	null,
	[ColumnL]			nvarchar(50)	null,
	[ColumnM]			nvarchar(50)	null,
	[ColumnN]			nvarchar(50)	null,
	[ColumnO]			nvarchar(50)	null,
	[ColumnP]			nvarchar(50)	null,
	[ColumnQ]			nvarchar(50)	null,
	[ColumnR]			nvarchar(50)	null,
	[ColumnS]			nvarchar(50)	null,
	[ColumnT]			nvarchar(50)	null,
	[ColumnU]			nvarchar(50)	null,
	[ColumnV]			nvarchar(50)	null,
	[ColumnW]			nvarchar(255)	null,
	[ColumnX]			nvarchar(255)	null,
	[ColumnY]			nvarchar(255)	null,
	[ColumnZ]			nvarchar(255)	null,
	[ColumnAA]			nvarchar(255)	null,
	[ColumnAB]			nvarchar(255)	null,
	[ColumnAC]			nvarchar(255)	null,
	[ColumnAD]			nvarchar(255)	null,
	[ColumnAE]			nvarchar(255)	null,
	[ColumnAF]			nvarchar(255)	null,
	[ColumnAG]			nvarchar(255)	null,
	[ColumnAH]			nvarchar(255)	null,
	[ColumnAI]			nvarchar(255)	null,
	[ColumnAJ]			nvarchar(255)	null,
	[ColumnAK]			nvarchar(255)	null,
	[ColumnAL]			nvarchar(255)	null,
	[ColumnAM]			nvarchar(255)	null,
	[ColumnAN]			nvarchar(255)	null,
	[SourceFile]		nvarchar(1000)	null,
	[SourceURL]			nvarchar(1000)	null,
	[Worksheet]			nvarchar(1000)	null,
	[TemplateCode]		nvarchar(1000)	null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index ncidx_cpdrawdata_unique_cpdrarchiveid
on [archive].[CPDRawData] ([CPDRArchiveID])

create nonclustered index ncncidx_cpdrawdata_cpdrawdataid
on [archive].[CPDRawData] ([CPDRawDataID])

create nonclustered index ncncidx_cpdrawdata_header
on [archive].[CPDRawData] ([Header])

create nonclustered index ncncidx_cpdrawdata_kpi
on [archive].[CPDRawData] ([KPI])

create nonclustered index ncncidx_cpdrawdata_kpi_sub
on [archive].[CPDRawData] ([KPI_Sub])

create nonclustered index ncncidx_cpdrawdata_kpi_sub2
on [archive].[CPDRawData] ([KPI_Sub2])

create nonclustered index ncncidx_cpdrawdata_kpi_sub3
on [archive].[CPDRawData] ([KPI_Sub3])

create nonclustered index ncncidx_cpdrawdata_kpi_sub4
on [archive].[CPDRawData] ([KPI_Sub4])

create nonclustered index ncncidx_cpdrawdata_kpi_sub5
on [archive].[CPDRawData] ([KPI_Sub5])

set ansi_nulls on
go

set quoted_identifier on
go
SELECT	Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, [Year], Scenario, ScenarioSub, ColumnA, ColumnB, ColumnC, ColumnD, ColumnE, ColumnF, ColumnG, ColumnH, ColumnI, ColumnJ, ColumnK, ColumnL, 
         ColumnM, ColumnN, ColumnO, ColumnP, ColumnQ, ColumnR, [ColumnS], ColumnT, ColumnU, ColumnV, ColumnW, ColumnX, ColumnY, ColumnZ, ColumnAA, ColumnAB, ColumnAC, ColumnAD, ColumnAE, ColumnAF, ColumnAG, ColumnAH, 
         ColumnAI, ColumnAJ, ColumnAK, ColumnAL, ColumnAM, ColumnAN, SourceFile, SourceURL, Worksheet, TemplateCode, LoadDateTime
into		#Stg
FROM     staging.CPDRawData

drop table if exists [staging].[CPDRawData]

create table [staging].[CPDRawData](
	[CPDRawDataID]		bigint identity(1,1) primary key,
	[Header]				nvarchar(500)	null,
	[KPI]					nvarchar(500)	null,
	[KPI_Sub]			nvarchar(500)	null,
	[KPI_Sub2]			nvarchar(500)	null,
	[KPI_Sub3]			nvarchar(500)	null,
	[KPI_Sub4]			nvarchar(500)	null,
	[KPI_Sub5]			nvarchar(500)	null,
	[Year]				nvarchar(4)		null,
	[Scenario]			nvarchar(10)	null,
	[ScenarioSub]		nvarchar(20)	null,
	[ColumnA]			nvarchar(500)	null,
	[ColumnB]			nvarchar(50)	null,
	[ColumnC]			nvarchar(50)	null,
	[ColumnD]			nvarchar(50)	null,
	[ColumnE]			nvarchar(50)	null,
	[ColumnF]			nvarchar(50)	null,
	[ColumnG]			nvarchar(50)	null,
	[ColumnH]			nvarchar(50)	null,
	[ColumnI]			nvarchar(50)	null,
	[ColumnJ]			nvarchar(50)	null,
	[ColumnK]			nvarchar(50)	null,
	[ColumnL]			nvarchar(50)	null,
	[ColumnM]			nvarchar(50)	null,
	[ColumnN]			nvarchar(50)	null,
	[ColumnO]			nvarchar(50)	null,
	[ColumnP]			nvarchar(50)	null,
	[ColumnQ]			nvarchar(50)	null,
	[ColumnR]			nvarchar(50)	null,
	[ColumnS]			nvarchar(50)	null,
	[ColumnT]			nvarchar(50)	null,
	[ColumnU]			nvarchar(50)	null,
	[ColumnV]			nvarchar(50)	null,
	[ColumnW]			nvarchar(255)	null,
	[ColumnX]			nvarchar(255)	null,
	[ColumnY]			nvarchar(255)	null,
	[ColumnZ]			nvarchar(255)	null,
	[ColumnAA]			nvarchar(255)	null,
	[ColumnAB]			nvarchar(255)	null,
	[ColumnAC]			nvarchar(255)	null,
	[ColumnAD]			nvarchar(255)	null,
	[ColumnAE]			nvarchar(255)	null,
	[ColumnAF]			nvarchar(255)	null,
	[ColumnAG]			nvarchar(255)	null,
	[ColumnAH]			nvarchar(255)	null,
	[ColumnAI]			nvarchar(255)	null,
	[ColumnAJ]			nvarchar(255)	null,
	[ColumnAK]			nvarchar(255)	null,
	[ColumnAL]			nvarchar(255)	null,
	[ColumnAM]			nvarchar(255)	null,
	[ColumnAN]			nvarchar(255)	null,
	[SourceFile]		nvarchar(1000)	null,
	[SourceURL]			nvarchar(1000)	null,
	[Worksheet]			nvarchar(1000)	null,
	[TemplateCode]		nvarchar(1000)	null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index ncidx_cpdrawdata_unique_cpdrawdataid
on [staging].[CPDRawData] ([CPDRawDataID])

create nonclustered index ncncidx_cpdrawdata_header
on [staging].[CPDRawData] ([Header])

create nonclustered index ncncidx_cpdrawdata_kpi
on [staging].[CPDRawData] ([KPI])

create nonclustered index ncncidx_cpdrawdata_kpi_sub
on [staging].[CPDRawData] ([KPI_Sub])

create nonclustered index ncncidx_cpdrawdata_kpi_sub2
on [staging].[CPDRawData] ([KPI_Sub2])

create nonclustered index ncncidx_cpdrawdata_kpi_sub3
on [staging].[CPDRawData] ([KPI_Sub3])

create nonclustered index ncncidx_cpdrawdata_kpi_sub4
on [staging].[CPDRawData] ([KPI_Sub4])

create nonclustered index ncncidx_cpdrawdata_kpi_sub5
on [staging].[CPDRawData] ([KPI_Sub5])

insert into [staging].[CPDRawData] (
			Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, [Year], Scenario, ScenarioSub, ColumnA, ColumnB, ColumnC, ColumnD, ColumnE, ColumnF, ColumnG, ColumnH, ColumnI, ColumnJ, ColumnK, ColumnL, 
         ColumnM, ColumnN, ColumnO, ColumnP, ColumnQ, ColumnR, [ColumnS], ColumnT, ColumnU, ColumnV, ColumnW, ColumnX, ColumnY, ColumnZ, ColumnAA, ColumnAB, ColumnAC, ColumnAD, ColumnAE, ColumnAF, ColumnAG, ColumnAH, 
         ColumnAI, ColumnAJ, ColumnAK, ColumnAL, ColumnAM, ColumnAN, SourceFile, SourceURL, Worksheet, TemplateCode, LoadDateTime)
SELECT	Header, KPI, KPI_Sub, KPI_Sub2, KPI_Sub3, KPI_Sub4, KPI_Sub5, [Year], Scenario, ScenarioSub, ColumnA, ColumnB, ColumnC, ColumnD, ColumnE, ColumnF, ColumnG, ColumnH, ColumnI, ColumnJ, ColumnK, ColumnL, 
         ColumnM, ColumnN, ColumnO, ColumnP, ColumnQ, ColumnR, [ColumnS], ColumnT, ColumnU, ColumnV, ColumnW, ColumnX, ColumnY, ColumnZ, ColumnAA, ColumnAB, ColumnAC, ColumnAD, ColumnAE, ColumnAF, ColumnAG, ColumnAH, 
         ColumnAI, ColumnAJ, ColumnAK, ColumnAL, ColumnAM, ColumnAN, SourceFile, SourceURL, Worksheet, TemplateCode, LoadDateTime
from		#Stg

set ansi_nulls on
go

set quoted_identifier on
go

create table [UAT].[CPDRawData](
	[CPDUATRawDataID]	bigint identity(1,1) primary key,
	[Header]				nvarchar(500)	null,
	[KPI]					nvarchar(500)	null,
	[KPI_Sub]			nvarchar(500)	null,
	[KPI_Sub2]			nvarchar(500)	null,
	[KPI_Sub3]			nvarchar(500)	null,
	[KPI_Sub4]			nvarchar(500)	null,
	[KPI_Sub5]			nvarchar(500)	null,
	[Year]				nvarchar(4)		null,
	[Scenario]			nvarchar(10)	null,
	[ScenarioSub]		nvarchar(20)	null,
	[ColumnA]			nvarchar(500)	null,
	[ColumnB]			nvarchar(50)	null,
	[ColumnC]			nvarchar(50)	null,
	[ColumnD]			nvarchar(50)	null,
	[ColumnE]			nvarchar(50)	null,
	[ColumnF]			nvarchar(50)	null,
	[ColumnG]			nvarchar(50)	null,
	[ColumnH]			nvarchar(50)	null,
	[ColumnI]			nvarchar(50)	null,
	[ColumnJ]			nvarchar(50)	null,
	[ColumnK]			nvarchar(50)	null,
	[ColumnL]			nvarchar(50)	null,
	[ColumnM]			nvarchar(50)	null,
	[ColumnN]			nvarchar(50)	null,
	[ColumnO]			nvarchar(50)	null,
	[ColumnP]			nvarchar(50)	null,
	[ColumnQ]			nvarchar(50)	null,
	[ColumnR]			nvarchar(50)	null,
	[ColumnS]			nvarchar(50)	null,
	[ColumnT]			nvarchar(50)	null,
	[ColumnU]			nvarchar(50)	null,
	[ColumnV]			nvarchar(50)	null,
	[ColumnW]			nvarchar(255)	null,
	[ColumnX]			nvarchar(255)	null,
	[ColumnY]			nvarchar(255)	null,
	[ColumnZ]			nvarchar(255)	null,
	[ColumnAA]			nvarchar(255)	null,
	[ColumnAB]			nvarchar(255)	null,
	[ColumnAC]			nvarchar(255)	null,
	[ColumnAD]			nvarchar(255)	null,
	[ColumnAE]			nvarchar(255)	null,
	[ColumnAF]			nvarchar(255)	null,
	[ColumnAG]			nvarchar(255)	null,
	[ColumnAH]			nvarchar(255)	null,
	[ColumnAI]			nvarchar(255)	null,
	[ColumnAJ]			nvarchar(255)	null,
	[ColumnAK]			nvarchar(255)	null,
	[ColumnAL]			nvarchar(255)	null,
	[ColumnAM]			nvarchar(255)	null,
	[ColumnAN]			nvarchar(255)	null,
	[SourceFile]		nvarchar(1000)	null,
	[SourceURL]			nvarchar(1000)	null,
	[Worksheet]			nvarchar(1000)	null,
	[TemplateCode]		nvarchar(1000)	null,
	[LoadDateTime]		datetime			default getdate(),
) on [PRIMARY]
go

create unique index ncidx_cpdrawdata_unique_cpduatrawdataid
on [UAT].[CPDRawData] ([CPDUATRawDataID])

create nonclustered index ncncidx_cpdrawdata_header
on [UAT].[CPDRawData] ([Header])

create nonclustered index ncncidx_cpdrawdata_kpi
on [UAT].[CPDRawData] ([KPI])

create nonclustered index ncncidx_cpdrawdata_kpi_sub
on [UAT].[CPDRawData] ([KPI_Sub])

create nonclustered index ncncidx_cpdrawdata_kpi_sub2
on [UAT].[CPDRawData] ([KPI_Sub2])

create nonclustered index ncncidx_cpdrawdata_kpi_sub3
on [UAT].[CPDRawData] ([KPI_Sub3])

create nonclustered index ncncidx_cpdrawdata_kpi_sub4
on [UAT].[CPDRawData] ([KPI_Sub4])

create nonclustered index ncncidx_cpdrawdata_kpi_sub5
on [UAT].[CPDRawData] ([KPI_Sub5])