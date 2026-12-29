set ansi_nulls on
go

set quoted_identifier on
go

create table [dim].[GL_CostElement](
			[GLCostElementID]		bigint identity(1,1)	primary key,
			[CE_Level2_Description] nvarchar(50)	null,
			[CostElement]			nvarchar(50)	null,
			[CC_CE_ID]				nvarchar(120)	null,
			[LoadDate]				datetime		default getdate(),
) on [PRIMARY]
go

create unique index idx_gl_costelement_unique_glcostelementid
on [dim].[GL_CostElement] ([GLCostElementID])

create index idx_gl_costelement_cc_ce_id
on [dim].[GL_CostElement] ([CC_CE_ID])

4006205649182

1177447842865339
1177447842865339


support@hollywoodbets.net
admin@hollywoodbets.net
hwhelpline@hollywoodbets.net
support@hollywoodbets.co.za
admin@hollywoodbets.co.za
hwhelpline@hollywoodbets.co.za
