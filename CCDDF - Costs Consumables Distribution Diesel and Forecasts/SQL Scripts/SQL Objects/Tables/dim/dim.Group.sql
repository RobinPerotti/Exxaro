set ansi_nulls on
go

set quoted_identifier on
go
--drop table [dim].[Calendar]
create table [dim].[Group](
	[GroupID]		bigint identity(1,1) primary key,
	[GroupCode]		nvarchar(10)		not null,
	[GroupName]		nvarchar(255)		not null,
	[LoadDateTime]	datetime				default getdate()
) on [PRIMARY]
go

create unique index idx_group_unique_groupid 
on [dim].[Group] ([GroupID])

create unique index idx_group_unique_groupcode
on [dim].[Group] ([GroupCode])

create unique index idx_group_unique_groupname
on [dim].[Group] ([GroupName])