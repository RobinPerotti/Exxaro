set ansi_nulls on
go

set quoted_identifier on
go

create table [raw].[SETHEADERT](
			[SETHEADERT_ID]		int identity(1,1) primary key,
			[MANDT]				nvarchar(3)		null,
			[SETCLASS]			nvarchar(4)		null,
			[SUBCLASS]			nvarchar(12)	null,
			[SETNAME]			nvarchar(24)	null,
			[LANGU]				nvarchar(1)		null,
			[DESCRIPT]			nvarchar(40)	null,
			[LOAD_DATE]			datetime		default getdate()
) on [PRIMARY]
go

create unique index idx_setheadert_unique_setheadert_id 
on [raw].[SETHEADERT] (SETHEADERT_ID)

create index idx_setheadert_cost_centre_groups
on [raw].[SETHEADERT] ([SETCLASS])

create index idx_setheadert_organizational_unit
on [raw].[SETHEADERT] ([SUBCLASS])

create index idx_setheadert_description
on [raw].[SETHEADERT] ([SETNAME])


--insert into [raw].[SETHEADERT]
--			(MANDT, SETCLASS, SUBCLASS, SETNAME, LANGU, DESCRIPT, LOAD_DATE)
--select		MANDT, SETCLASS, SUBCLASS, SETNAME, LANGU, DESCRIPT, getdate()
--from		staging.SETHEADERT
