set ansi_nulls on
go

set quoted_identifier on
go

create view [dbo].[uvw_csa_data]
as
        select           F.[BU]
                        ,F.[BU] [Company]
                        ,F.[Product]
                        ,F.[Quality]
                        ,F.[ContractualAgreement]
                        ,F.[Market]
                        ,F.[Customer]
                        ,[Value]
                        ,[LoadDateTime]
        from            [staging].[CSA_Data] F (nolock)

go


