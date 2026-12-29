set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[GL_CostElement](
	[GLCostElementID]	   bigint identity(1,1) primary key,
	[CE_Level2]			   nvarchar(50)		 null,
	[CE_Level2_Name]	   nvarchar(255)	 null,
	[CostElementID]		   bigint			 null,
	[LoadDate]			   datetime			 default getdate(),
) on [PRIMARY]
go

create unique index idx_GL_CostElement_unique_GLCostElementID
on [dim].[GL_CostElement] ([GLCostElementID])

create nonclustered index incx_gl_costelement_ce_level2
on [dim].[GL_CostElement] ([CE_Level2])

create nonclustered index incx_gl_costelement_costelementid
on [dim].[GL_CostElement] ([CostElementID])