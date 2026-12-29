set ansi_nulls on
go

set quoted_identifier on
go
--drop table [staging].[SETHEADERT]
create table [staging].[SETHEADERT](
			[SETHEADERTID]		bigint identity(1,1) primary key,
			[MANDT]				nvarchar(3)		null,
			[SETCLASS]			nvarchar(4)		null,
			[SUBCLASS]			nvarchar(12)	null,
			[SETNAME]			nvarchar(24)	null,
			[LANGU]				nvarchar(1)		null,
			[DESCRIPT]			nvarchar(40)	null,
			[LOADDATE]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setheadert_unique_setheadertid 
on [staging].[SETHEADERT] (SETHEADERTID)

create nonclustered index ncidx_setheadert_cost_centre_groups
on [staging].[SETHEADERT] ([SETCLASS])

create nonclustered index ncidx_setheadert_organizational_unit
on [staging].[SETHEADERT] ([SUBCLASS])

create nonclustered index ncidx_setheadert_description
on [staging].[SETHEADERT] ([SETNAME])


--insert into [raw].[SETHEADERT]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LANGU, DESCRIPT, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LANGU, DESCRIPT, getdate()
--from		staging.SETHEADERT
