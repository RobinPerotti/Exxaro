
set ansi_nulls on
go

set quoted_identifier on
go

-- =============================================
-- Author:      Zipho-Zihle Mphela 
-- Create Date: 30/04/2026
-- Description: <Description, , >
-- =============================================
/*====================================================
  2. MERGE LOAD PROC
====================================================*/
create   procedure [raw].[Load_Distribution]
as
begin
    set nocount on;

    ;with SourceData as
    (
        select 
            A.SGTXT        as [Name],
            A.BELNR        as [Document Number],
            A.OBJNR        as [Object_number],
            try_convert(decimal(18,2), A.WTGBTR) AS [Amount],
            A.OWAER        as [Currency_Key],
            C.KOKRS        as [Controlling Area],
            C.BUKRS        as [Company Code],
            C.ABTEI        as [Department],
            A.KSTAR        as [CostElement],
            B.LTEXT        as [CostElement Name],
            C.KOSTL        as [Cost Center],
            D.LTEXT        as [Cost Center Name],  
            try_convert(date, A.BLDAT) as [Document Date],
            try_convert(date, A.BUDAT) as [Posting Date],
            try_convert(int, A.GJAHR) as [Year],
            try_convert(int, A.PERIO) as [Month]
        from [raw].[COVP] as A
        inner join [raw].[CSKU] as B 
            on  B.KSTAR = A.KSTAR
            and B.KTOPL = 'ISCO'
            and B.SPRAS = 'E'
        left join [raw].[CSKS] as C 
            on  C.OBJNR = A.OBJNR
            and C.DATBI >= getdate()   
        left join [raw].[CSKT] as D 
            on  D.KOSTL = C.KOSTL
            and D.SPRAS = 'E'          
        where A.KSTAR in ('0000883100','0000882030','0000882110','0000883035')
          and A.GJAHR in ('2024','2025','2026')
          and A.SCOPE = 'OC'
    )

    merge [raw].[Distribution] AS T
    using SourceData as S
        on  isnull(T.[Document Number], '') = isnull(S.[Document Number], '')
        and isnull(T.[Object_number], '')   = isnull(S.[Object_number], '')
        and isnull(T.[CostElement], '')     = isnull(S.[CostElement], '')
        and isnull(T.[Year], 0)             = isnull(S.[Year], 0)
        and isnull(T.[Month], 0)            = isnull(S.[Month], 0)
        and isnull(T.[Amount], 0)           = isnull(S.[Amount], 0)

    when matched then
        update set
            T.[Name] = S.[Name],
            T.[Currency_Key] = S.[Currency_Key],
            T.[Controlling Area] = S.[Controlling Area],
            T.[Company Code] = S.[Company Code],
            T.[Department] = S.[Department],
            T.[CostElement Name] = S.[CostElement Name],
            T.[Cost Center] = S.[Cost Center],
            T.[Cost Center Name] = S.[Cost Center Name],
            T.[Document Date] = S.[Document Date],
            T.[Posting Date] = S.[Posting Date],
            T.MartUpdateDate = getdate()

    when not matched by target then
        insert
        (
            [Name],
            [Document Number],
            [Object_number],
            [Amount],
            [Currency_Key],
            [Controlling Area],
            [Company Code],
            [Department],
            [CostElement],
            [CostElement Name],
            [Cost Center],
            [Cost Center Name],
            [Document Date],
            [Posting Date],
            [Year],
            [Month],
            MartLoadDate
        )
        values
        (
            S.[Name],
            S.[Document Number],
            S.[Object_number],
            S.[Amount],
            S.[Currency_Key],
            S.[Controlling Area],
            S.[Company Code],
            S.[Department],
            S.[CostElement],
            S.[CostElement Name],
            S.[Cost Center],
            S.[Cost Center Name],
            S.[Document Date],
            S.[Posting Date],
            S.[Year],
            S.[Month],
            getdate()
        );

end;
go


