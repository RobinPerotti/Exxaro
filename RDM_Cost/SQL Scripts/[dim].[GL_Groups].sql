set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[GL_Groups](
			[GL_GroupID]		int identity(1,1) primary key,
			[GL_Group_Name]		nvarchar(255) null,
) on [PRIMARY]
go			

create unique index idx_gl_groups_unique_gl_groupid 
on [dim].[GL_Groups] ([GL_GroupID])

create index idx_gl_groups_cost_center
on [dim].[GL_Groups] ([GL_Group_Name])


