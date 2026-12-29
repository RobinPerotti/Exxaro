
set ansi_nulls on
go
set quoted_identifier on
go
-- =============================================
-- Author:      Zipho_Zihle Mphela 
-- Create Date: 30/04/2026
-- Description: <Description, , >
-- =============================================
/*====================================================
  2. MERGE LOAD PROC
====================================================*/
create   procedure [raw].[Load_Consumables]
as
begin
    set nocount on;

    ;with SourceData AS
    (
        select 
            A.SGTXT as [Name],
            A.BELNR as [Document Number],
            try_convert(decimal(18,2), A.WTGBTR) as [Amount],
            try_convert(decimal(18,3), A.MEGBTR) as [Total_Quantity],
            A.OWAER as [Currency_Key],
            A.MEINH as [Unit_of_Measure],
            A.MEINB as [Posted_Unit_of_Measure],
            C.KOKRS as [Controlling Area],
            C.BUKRS as [Company Code],
            C.ABTEI as [Department],
            A.KSTAR as [CostElement],
            B.LTEXT as [CostElement Name],
            case a.kstar 
                when '0000405120' then 4
                when '0000405121' then 4
                when '0000484936' then 4
                when '0000404310' then 5
                when '0000405170' then 5
                when '0000419030' then 5
                when '0000484935' then 5
                when '0000416100' then 2
                when '0000416200' then 2
                when '0000416210' then 2
                when '0000416220' then 2
                when '0000416230' then 2
                when '0000416260' then 2
                when '0000406105' then 7
                when '0000405002' then 1
                when '0000405264' then 6
                when '0000405264' then 8
                else null
            end as Consumables_ID,
            C.KOSTL as [Cost Center],
            D.LTEXT as [Cost Center Name],
            A.MATNR as [Material Number],
            A.EBELN as [Purchasing Document Number],
            try_convert(date, A.BLDAT) as [Document Date],
            try_convert(date, A.BUDAT) as [Posting Date],
            try_convert(int, A.GJAHR) as [Year],
            try_convert(int, A.PERIO) as [Month]
        from [raw].[COVP] as A
        left join [raw].[CSKU] as B 
            on B.KSTAR = A.KSTAR
           and B.KTOPL = 'ISCO'
           and B.SPRAS = 'E'
        left join [raw].[CSKS] as C 
            on C.OBJNR = A.OBJNR
        left join [raw].[CSKT] as D 
            on D.KOSTL = C.KOSTL
           and D.SPRAS = 'E'
        where A.KSTAR in 
        (
            '0000405120',
            '0000405121',
            '0000484936',
            '0000404310',
            '0000405170',
            '0000419030',
            '0000484935',
            '0000416100',
            '0000416200',
            '0000416210',
            '0000416220',
            '0000416230',
            '0000416260',
            '0000406112',
            '0000405002',
            '0000405264',
            '0000406105'
        )
    )

    merge dbo.Consumables as T
    using SourceData as S
        on  isnull(T.[Document Number], '') = isnull(S.[Document Number], '')
        and isnull(T.[CostElement], '') = isnull(S.[CostElement], '')
        and isnull(T.[Cost Center], '') = isnull(S.[Cost Center], '')
        and isnull(T.[Material Number], '') = isnull(S.[Material Number], '')
        and isnull(T.[Purchasing Document Number], '') = isnull(S.[Purchasing Document Number], '')
        and isnull(T.[Year], 0) = isnull(S.[Year], 0)
        and isnull(T.[Month], 0) = isnull(S.[Month], 0)

    when matched then
        update set
            T.[Name] = S.[Name],
            T.[Amount] = S.[Amount],
            T.[Total_Quantity] = S.[Total_Quantity],
            T.[Currency_Key] = S.[Currency_Key],
            T.[Unit_of_Measure] = S.[Unit_of_Measure],
            T.[Posted_Unit_of_Measure] = S.[Posted_Unit_of_Measure],
            T.[Controlling Area] = S.[Controlling Area],
            T.[Company Code] = S.[Company Code],
            T.[Department] = S.[Department],
            T.[CostElement Name] = S.[CostElement Name],
            T.Consumables_ID = S.Consumables_ID,
            T.[Cost Center Name] = S.[Cost Center Name],
            T.[Document Date] = S.[Document Date],
            T.[Posting Date] = S.[Posting Date],
            T.MartUpdateDate = getdate()

    when not matched by target then
        insert
        (
            [Name],
            [Document Number],
            [Amount],
            [Total_Quantity],
            [Currency_Key],
            [Unit_of_Measure],
            [Posted_Unit_of_Measure],
            [Controlling Area],
            [Company Code],
            [Department],
            [CostElement],
            [CostElement Name],
            Consumables_ID,
            [Cost Center],
            [Cost Center Name],
            [Material Number],
            [Purchasing Document Number],
            [Document Date],
            [Posting Date],
            [Year],
            [Month],
            MartLoadDate
        )
        VALUES
        (
            S.[Name],
            S.[Document Number],
            S.[Amount],
            S.[Total_Quantity],
            S.[Currency_Key],
            S.[Unit_of_Measure],
            S.[Posted_Unit_of_Measure],
            S.[Controlling Area],
            S.[Company Code],
            S.[Department],
            S.[CostElement],
            S.[CostElement Name],
            S.Consumables_ID,
            S.[Cost Center],
            S.[Cost Center Name],
            S.[Material Number],
            S.[Purchasing Document Number],
            S.[Document Date],
            S.[Posting Date],
            S.[Year],
            S.[Month],
            getdate()
        );

end;
