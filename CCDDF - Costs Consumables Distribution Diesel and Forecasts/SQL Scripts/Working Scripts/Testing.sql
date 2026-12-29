create table dbo.TableList(
	SourceTable		nvarchar(100)	null,
	Staging			nvarchar(100)	null,
	Pending			nvarchar(100)	null,
	NoOfMonths		int				null,
	LoadType			int				null,
	RowsBefore		int				null
	)


create table staging.Table001(
	TranDate			datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)

	create table staging.Table002(
	TranDate			datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)

	create table staging.Table003(
	TranDate			datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)

	create table staging.Table004(
	OtherDate		datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)


create table pending.PTable001(
	TranDate			datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)

	create table pending.PTable002(
	TranDate			datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)

	create table pending.PTable003(
	TranDate			datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)

	create table pending.PTable004(
	OtherDate		datetime			not null,
	Narration		nvarchar(100)	null,
	Amoint			decimal(28,2)	default 0,
	)


	insert into dbo.TableList
	(SourceTable	
	 ,Staging		
	 ,Pending		
	 ,NoOfMonths	
	 ,LoadType		
	 ,RowsBefore)	
	select 'Table001', '[staging].[Table001]', '[pending].[PTable001]', -3, 2, 0
	union all select 'Table002', '[staging].[Table002]', '[pending].[PTable002]', -3, 2, 0
	union all select 'Table003', '[staging].[Table003]', '[pending].[PTable003]', -3, 2, 0
	union all select 'Table004', '[staging].[Table004]', '[pending].[PTable004]', -1, 2, 0

INSERT INTO staging.Table004
(OtherDate, Narration, Amoint)
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-08-01' and '2026-08-31'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-07-01' and '2026-07-31'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-06-01' and '2026-06-30'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-05-01' and '2026-05-31'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-04-01' and '2026-04-30'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-03-01' and '2026-03-31'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2026-01-01' and '2026-01-31'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2025-12-01' and '2025-12-31'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2025-11-01' and '2025-11-30'
union all
	select top 10 [Date], [Category], [Value] from [staging].[ProductionBelfast] where [Date] between '2025-10-01' and '2025-10-31'



