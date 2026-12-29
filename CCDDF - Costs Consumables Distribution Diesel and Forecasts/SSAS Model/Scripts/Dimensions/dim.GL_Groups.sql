set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[GL_Groups](
	[GLGroupID]		 bigint identity(1,1) primary key,
	[GroupCode]		 nvarchar(10)	   not null,
	[GroupName]		 nvarchar(50)	   null,
	[GL_Group_Name]	 nvarchar(255)	   null,
	[LoadDate]		 datetime		   default getdate(),
) on [PRIMARY]
go

create unique index idx_glgroup_unique_glgroupid
on [dim].[GL_Groups] ([GLGroupID])

create nonclustered index incx_glgroup_groupcode
on[dim].[GL_Groups] ([GroupCode])