set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[KPI](
			[KPIID]			bigint identity(1,1) primary key,
			[KPI_Name]		nvarchar(255)		null,
) on [PRIMARY]
go			

create unique index idx_KPI_unique_kpiid 
on [dim].[KPI] ([KPIID])

create index idx_kpi_kpi_name
on [dim].[KPI] ([KPI_Name])

--insert into [dim].[KPI]
--([KPI_Name])
--SELECT [KPI_Name]
--  FROM [dbo].[Dim_KPI]