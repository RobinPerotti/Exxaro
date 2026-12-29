set ansi_nulls on
go

set quoted_identifier on
go

create table [fact].[CostActual](
			[CostActualID]				bigint identity(1,1),
			[ExxaroCode]				nvarchar(3)			not null,		--	*	[MANDT]	}			
			[ControllingArea]			nvarchar(4)			not null,		--	*	[KOKRS]	}	These three fields are the Primary Key
			[DocumentNumber]			nvarchar(10)		not null,		--	*	[BELNR]	}
			[TotalAmount]				decimal(28, 2)		default 0,
			[LoadDate]					datetime			default getdate()
	constraint pk_cost_actual primary key ([ExxaroCode], [ControllingArea], [DocumentNumber])
) on [PRIMARY]
go

create unique index idx_costactual_unique_costactualid 
on [fact].[CostActual] ([CostActualID])

create index idx_costactual_exxarocode
on [fact].[CostActual] ([ExxaroCode])

create index idx_costactual_ControllingArea
on [fact].[CostActual] ([ControllingArea])

create index idx_costactual_documentnumber
on [fact].[CostActual] ([DocumentNumber])

create index idx_costactual_totalamount
on [fact].[CostActual] ([TotalAmount])




