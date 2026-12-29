SELECT value, isnumeric([Value])
  FROM [fact].[Production_GG]
 where isnumeric([Value]) = 1
  update [fact].[Production_GG] set Value = replace([Value],' ','')
  select * from #ProdGG

  create table [fact].[Production] (
			[ProductionID]		bigint identity(1,1) primary key,
			[VersionID]			int				not null,
			[IntervalTypeID]	int				not null,
			[KPIID]				int				not null,
			[LocationID]		int				not null,
			[TypeID]			int				not null,
			[BusinessUnitID]	int				not null,
			[ProductionDate]	datetime		not null,
			[Amount]			decimal(28,2)	default 0,
			[DisplayName]		nvarchar(200)	null,
) on [PRIMARY]
go

create unique index idx_production_unique_productionid 
on [fact].[Production] ([ProductionID])

insert into fact.Production (
		[VersionID],		
		[IntervalTypeID],
		[KPIID],			
		[LocationID],	
		[TypeID],		
		[BusinessUnitID],
		[ProductionDate],
		[Amount],		
		[DisplayName])
select	cast([VersionID] as int) [VersionID],		
		cast([IntervalTypeID] as int) [IntervalTypeID],
		cast([KPIID] as int) [KPIID],			
		cast([LocationID] as int) [LocationID],	
		cast([TypeID] as int) [TypeID],		
		cast([BusinessUnitID] as int) [BusinessUnitID],
		cast([PeriodStart] as datetime) [ProductionDate],
		cast([Value] as decimal(28,2)) [Amount],		
		[DisplayName_L1] [DisplayCode],
		[DisplayName_L3] [DisplayName]
into fact.Production 
from #ProdGG

insert into fact.Production (
		[VersionID],		
		[IntervalTypeID],
		[KPIID],			
		[LocationID],	
		[TypeID],		
		[BusinessUnitID],
		[ProductionDate],
		[Amount],		
		[DisplayName])
select cast([VersionID] as int) [VersionID],		
		cast([IntervalTypeID] as int) [IntervalTypeID],
		cast([KPIID] as int) [KPIID],			
		cast([LocationID] as int) [LocationID],	
		cast([TypeID] as int) [TypeID],		
		cast([BusinessUnitID] as int) [BusinessUnitID],
		cast([PeriodStart] as datetime) [ProductionDate],
		cast([Value] as numeric(28,2)) [Amount],		
		[DisplayName_L1] [DisplayCode]
--into fact.Production		
from fact.Production_GG

select concat(LEFT([Value], CHARINDEX('.', [Value]) - 1),'.', left(SUBSTRING([Value], CHARINDEX('.', [Value]) + 1, len([Value])),2)) from fact.Production_GG where [value] like '%.%'

update fact.Production_GG
set [Value] = concat(LEFT([Value], CHARINDEX('.', [Value]) - 1),'.', left(SUBSTRING([Value], CHARINDEX('.', [Value]) + 1, len([Value])),2))
where len(SUBSTRING([Value], CHARINDEX('.', [Value]) + 1, len([Value]))) > 2
and Value like '%.%'




			alter table [fact].[Production_GG]
			add [LocationID] int null

			update [fact].[Production_GG]
			set KPIID = [dim].[Production_KPI].KPIID
			from [fact].[Production_GG] inner join [dim].[Production_KPI] on [fact].[Production_GG].KPI = [dim].[Production_KPI].KPI and [fact].[Production_GG].KPI_L1 = [dim].[Production_KPI].KPI_L1