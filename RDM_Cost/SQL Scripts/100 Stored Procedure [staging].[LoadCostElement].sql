set ansi_nulls on
go

set quoted_identifier on
go

/********************************************************************************************/
/*	NAME:       staging.LoadCostElement													*/
/*	PURPOSE:	Return Current Cost Element Data.											*/
/********************************************************************************************/
/*	AUTHOR:          Robin Perotti															*/
/*	CREATED:         2026-05-27																*/
/********************************************************************************************/
/*	DEPENDENCIES:    LAKE_SAP_ECC.dbo.SETNODE												*/
/*					 LAKE_SAP_ECC.dbo.SETLEAF												*/
/********************************************************************************************/
/*	PARAMETERS:      No Input Parameters Required											*/
/********************************************************************************************/
/*	MODIFICATION HISTORY:																	*/
/*	Date		|	Developer			|	Description										*/
/* ------------ |----------------------	|---------------------------------------------------*/
/* 2026-05-27	|	Robin Perotti		|	Initial creation.								*/
/********************************************************************************************/
create procedure [staging].[LoadCostElement]
     	
as
begin
declare	@SetClass	nvarchar(10)	=	'0102'
declare	@SubClass	nvarchar(10)	=	'ISCO'

--Check if Temp Table Exists and drop it.
if object_id(N'tempdb..#LT_ROOT') is not null
	drop table #LT_ROOT

--Insert Unique Rows into Temp Table
	select		MANDT		as MANDT, 
				null		as PARENT, 
				SETNAME		as GROUP_NODE,
				null		as COST_ELEMENT, 
				1			as LEVEL, 
				@SubClass	as CONTROLLING_AREA
	into		#LT_ROOT
	from		staging.SETNODE n
	where		SETCLASS	= @SetClass 
	  and		SUBCLASS	= @SubClass 
	group by	MANDT, SETNAME

/*incase for a group node, there is no subgroup, then it will not be in SETNODE, but only in SETLEAF*/

--Check if Temp Table Exists and drop it.
if object_id(N'tempdb..#LT_ROOT2') is not null
	drop table #LT_ROOT2

--Insert Unique Rows into Temp Table
	select		MANDT		as MANDT, 
				null		as PARENT, 
				SETNAME		as GROUP_NODE,
				null		as COST_ELEMENT, 
				1			as LEVEL, 
				@SubClass	as CONTROLLING_AREA
	into		#LT_ROOT2 
	from		staging.SETLEAF l
	where		SETCLASS	= @SetClass 
	  and		SUBCLASS	= @SubClass 
	group by	MANDT, SETNAME

--Check if Temp Table Exists and drop it. 
  if object_id(N'tempdb..#LT_HIERARCHY') is not null
	drop table #LT_HIERARCHY

	-- Create Temp Table
	create table #LT_HIERARCHY 
				(
				MANDT				varchar(256), 
				PARENT				varchar(256), 
				GROUP_NODE			varchar(256),
				COST_ELEMENT		varchar(256), 
				[LEVEL]				varchar(256),
				CONTROLLING_AREA	varchar(256)
				)

	-- Insert into Heirarchy Temp Table
	insert into #LT_HIERARCHY
	select MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA 
	from	(	
			select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA 
			from	#LT_ROOT
			union all
			select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA 
			from	#LT_ROOT2
			) SubQ

-- Create Cursor for Heirarchy
	declare @Lev int = 1, @NUM int = 0
	while (1 = 1 )
	begin

	--Check if Temp Table Exists and drop it. 
	if object_id(N'tempdb..#LT_HIERARCHY_TMP') is not null
		drop table #LT_HIERARCHY_TMP
	
	-- Create Temp and Insert Heirarchy data.
	select		n.MANDT			as MANDT, 
				n.SETNAME		as PARENT,
				n.SUBSETNAME	as GROUP_NODE, 
				null			as COST_ELEMENT, 
				@Lev + 1		as [LEVEL], 
				@SubClass		as CONTROLLING_AREA 
	into		#LT_HIERARCHY_TMP
	from		#LT_HIERARCHY h 
	inner join	staging.SETNODE n
	   on		n.MANDT		= h.MANDT 
	  and		n.SETNAME	= h.GROUP_NODE
	where		n.SETCLASS	= @SetClass
	  and		n.SUBCLASS	= @SubClass 
	  and		h.LEVEL		= @Lev;
 
	set			@NUM = (select count(*) from #LT_HIERARCHY_TMP)
 
	if			@NUM = 0 
		begin
			break
		end
 
	--Check if Temp Table Exists and drop it.  
	if object_id(N'tempdb..#LT_HIERARCHY2') is not null
		drop table #LT_HIERARCHY2
	
		-- Create Temp and Insert Heirarchy data.
		create table #LT_HIERARCHY2
					(
					MANDT				varchar(256), 
					PARENT				varchar(256), 
					GROUP_NODE			varchar(256),
					COST_ELEMENT		varchar(256), 
					[LEVEL]				varchar(256),
					CONTROLLING_AREA	varchar(256)
					)

		insert into #LT_HIERARCHY2
		select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, [LEVEL], CONTROLLING_AREA  
		from	(
				select	MANDT, cast(PARENT as varchar(256)) PARENT, GROUP_NODE, COST_ELEMENT, [LEVEL], CONTROLLING_AREA 
				from	#LT_HIERARCHY
				union all
				select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, [LEVEL], CONTROLLING_AREA 
				from #LT_HIERARCHY_TMP
				) SUBQ

		truncate table #LT_HIERARCHY;

		insert into #LT_HIERARCHY
		select	MANDT									MANDT, 
				cast(PARENT as varchar(256))			PARENT, 
				cast(GROUP_NODE as varchar(256))		GROUP_NODE, 
				cast(COST_ELEMENT as varchar(256))		COST_ELEMENT, 
				[LEVEL]									[LEVEL], 
				cast(CONTROLLING_AREA as varchar(256))	CONTROLLING_AREA 
		from	#LT_HIERARCHY2
 
		set		@LEV = @LEV + 1;
end

	--Check if Temp Table Exists and drop it.  
	if object_id(N'tempdb..#LT_CC_TMP') is not null
		drop table #LT_CC_TMP

	--Insert Temp Data
	select	l.MANDT			as MANDT, 
			l.SETNAME		as PARENT, 
			null			as GROUP_NODE,
			l.VALOPTION		as VALOPTION, 
			l.VALFROM		as VALFROM, 
			l.VALTO			as VALTO, 
			h.[LEVEL] + 1	as [LEVEL], 
			@SubClass		as CONTROLLING_AREA
	into	#LT_CC_TMP
	from	#LT_HIERARCHY h 
	inner join	staging.SETLEAF l 
	   on	h.MANDT			= l.MANDT 
	  and	h.GROUP_NODE	= l.SETNAME 
	where	l.SETCLASS		= @SetClass
	  and	l.SUBCLASS		= @SubClass


	--Check if Temp Table Exists and drop it.  
	if object_id(N'tempdb..#LT_CC') is not null
		drop table #LT_CC

	select	MANDT, PARENT, GROUP_NODE, VALFROM AS COST_ELEMENT, LEVEL, CONTROLLING_AREA
	into	#LT_CC
	from	#LT_CC_TMP
 
	--Check if Temp Table Exists and drop it.  
	if object_id(N'tempdb..#LT_CC_TMP2') is not null
		drop table #LT_CC_TMP2

	select t.MANDT			as MANDT, 
			t.PARENT		as PARENT, 
			t.GROUP_NODE	as GROUP_NODE, 
			c.KSTAR			as COST_ELEMENT, 
			t.[LEVEL]		as [LEVEL], 
			@SubClass		as CONTROLLING_AREA
	into	#LT_CC_TMP2
	from	#LT_CC_TMP t
	inner join staging.CSKA c
	   on	c.MANDT = t.MANDT 
	  and	c.KSTAR >= t.VALFROM 
	  and	c.KSTAR <= t.VALTO
	where	c.KTOPL = @SubClass

	--Check if Temp Table Exists and drop it.  
	if object_id(N'tempdb..#LT_CC2') is not null
		drop table #LT_CC2

	select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA
	into	#LT_CC2 
	from	(
			select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA
			from	#LT_CC
			union all
			select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA 
			from	#LT_CC_TMP2
			)	SUBQ

	--Check if Temp Table Exists and drop it.  
	if object_id(N'tempdb..#var_out') is not null
		drop table #var_out

	select	MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA
	into	#var_out 
	From	(
			select	MANDT, cast(PARENT as varchar) Parent, cast(GROUP_NODE  as varchar) GROUP_NODE, cast(COST_ELEMENT as varchar) COST_ELEMENT, LEVEL, CONTROLLING_AREA
			from	#LT_HIERARCHY2
			union all
			select	MANDT, cast(PARENT as varchar) Parent, cast(GROUP_NODE  as varchar) GROUP_NODE, cast(COST_ELEMENT as varchar) COST_ELEMENT, LEVEL, CONTROLLING_AREA 
			from	#LT_CC2
			) Subq


	truncate table [staging].[CostElementHierarchy]

	insert into [staging].[CostElementHierarchy]
	select		MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA
	from		#var_out 
	order by	[Level]

end
go


