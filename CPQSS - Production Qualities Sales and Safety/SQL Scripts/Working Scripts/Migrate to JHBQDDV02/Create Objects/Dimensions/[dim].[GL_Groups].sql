set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[GL_Groups](
	[GLGroupID]			bigint IDENTITY(1,1) primary key,
	[GroupCode]			nvarchar(10)	null,
	[GroupName]			nvarchar(50)	null,
	[GL_Group_Name]		nvarchar(255)	null,
	[LoadDate]				datetime			default getdate(),
) on [PRIMARY]
go

create unique index idx_gl_groups_unique_glgroupid
on [dim].[GL_Groups] ([GLGroupID])

