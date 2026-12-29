USE [RDM_Finance]
GO

/****** Object:  StoredProcedure [staging].[Load_Distribution]    Script Date: 2026/10/20 23:29:50 ******/
set ansi_nulls on
go

set quoted_identifier on
go


   /* ************************************************************************************************************************** */
   /*	NAME:          [staging].[Load_DistributionTran]  LOad Distribution Transactions 					                                 */
   /*	PURPOSE:       Get Distribution Data from SAP tables and Load to staging                                                    */
   /* ************************************************************************************************************************** */
   /*	AUTHOR:        Robin Perotti															                                                   */
   /*	CREATED:       2026-10-01																                                                   */
   /* ************************************************************************************************************************** */
   /*	DEPENDENCIES:  If no Dates Suppled the All Data will be Brought in.                                                        */
   /* ************************************************************************************************************************** */
   /*	PARAMETERS:    Required - @FromDate    and @ToDate					                                                            */
   /*	USAGE:         exec [staging].[Load_DistributionTran] @FromDate, @ToDate	                                                      */
   /* ========================================================================================================================== */
   /*	MODIFICATION HISTORY:																	                                                   */
   /*	Date		   |	Developer			      |	Description											                                       */
   /* ----------- |  ----------------------	|---------------------------------------------------------------------------------- */
   /* 2026-10-01	|	Robin Perotti		      |	Initial creation.									                                       */
   /* ************************************************************************************************************************** */
-- exec [staging].[Load_DistributionTran] '2021-01-01', '2026-12-31'
create   procedure [staging].[Load_DistributionTran]  (
                                    @FromDate      datetime = null,
                                    @ToDate        datetime = null
                                                      )
as
begin
    set nocount on;

    if isnull(@FromDate,'') = ''
         begin
            set   @FromDate   = '1900-01-01'
         end

   if isnull(@ToDate,@FromDate) <= @FromDate
         begin
            set   @ToDate     =  '2999-12-31'
         end


    ;with SourceData as
    (
        select             [A].[SGTXT]                               [Name],
                           [A].[BELNR]                               [DocumentNumber],
                           [A].[OBJNR]                               [ObjectNumber],
                           [A].[OWAER]                               [Currency],
                           'IM01'                                    [ControllingArea],
                           isnull([C].[BUKRS],
                           case	when [C].[KOSTL] like 'GG%' then 'GG01'
								         when [C].[KOSTL] like 'BF%' then 'BC01'
								         when [C].[KOSTL] like 'LP%' then 'LP01'
								         when [C].[KOSTL] like 'MT%' then 'EMC1'
								         else 'UN01' end)                    [CompanyCode],
                           [C].[ABTEI]                               [Department],
                           [A].[KSTAR]                               [CostElement],
                           [B].[LTEXT]                               [CostElementName],
                           [C].[KOSTL]                               [CostCentre],
                           [D].[LTEXT]                               [CostCentreName], 
                           case when [A].[WRTTP] = '01' then 'Budget'
                                when [A].[WRTTP] = '04' then 'Actual'
                                when [A].[WRTTP] = '11' then 'Actual'
                                when [A].[WRTTP] = '60' then 'Plan'
                                else 'Recon' end                     [Scenario],
                           try_convert(int,  [A].[GJAHR])            [Year],
                           try_convert(int,  [A].[PERIO])            [Month],
                           try_convert(date, [A].[BLDAT])            [DocumentDate],
                           try_convert(date, [A].[BUDAT])            [PostingDate],
                           try_convert(decimal(18,2), [A].[WTGBTR])  [Amount]
         from              [staging].[COVP] (nolock) [A]
         inner join        [staging].[CSKU] (nolock) [B] 
            on             [B].[KSTAR]       =     [A].[KSTAR]
           and             [B].[KTOPL]       =     'ISCO'
           and             [B].[SPRAS]       =     'E'
         left outer join   [staging].[CSKS] (nolock) [C] 
            on             [C].[OBJNR]       =     [A].[OBJNR]
           and             [C].[DATBI]       >=    getdate()   
         left outer join   [staging].[CSKT] (nolock) [D] 
            on             [D].[KOSTL]       =     [C].[KOSTL]
           and             [D].[SPRAS]       =     'E'          
         where             try_convert(date, a.bldat) >=   @FromDate
           and             try_convert(date, a.bldat) <=   @ToDate
           and             [A].[KSTAR]       in    ('0000883100','0000882030','0000882110','0000883035')
           and             [A].[GJAHR]       in    ('2018', '2019', '2020', '2021', '2022', '2023', '2024','2025','2026')
           and             [A].[SCOPE]       =    'OC'
    )

         merge             [staging].[DistributionRawData] [T]
         using             SourceData [S]
            on             isnull([T].[DocumentNumber], '')    =     isnull([S].[DocumentNumber], '')
           and             isnull([T].[ObjectNumber], '')      =     isnull([S].[ObjectNumber], '')
           and             isnull([T].[CostElement], '')       =     isnull([S].[CostElement], '')
           and             isnull([T].[Scenario], '')          =     isnull([S].[Scenario], '')
           and             isnull([T].[Year], 0)               =     isnull([S].[Year], 0)
           and             isnull([T].[Month], 0)              =     isnull([S].[Month], 0)
           and             isnull([T].[Amount], 0)             =     isnull([S].[Amount], 0)

    when matched then
        update set         [T].[Name]                          =     [S].[Name],
                           [T].[Currency]                      =     [S].[Currency],
                           [T].[ControllingArea]               =     [S].[ControllingArea],
                           [T].[CompanyCode]                   =     [S].[CompanyCode],
                           [T].[Department]                    =     [S].[Department],
                           [T].[CostElementName]               =     [S].[CostElementName],
                           [T].[CostCentre]                    =     [S].[CostCentre],
                           [T].[CostCentreName]                =     [S].[CostCentreName],
                           [T].[Scenario]                      =     [S].[Scenario],
                           [T].[DocumentDate]                  =     [S].[DocumentDate],
                           [T].[PostingDate]                   =     [S].[PostingDate],
                           [T].[MartUpdateDate]                =     getdate()

    when not matched by target then
        insert    (        [Name],
                           [DocumentNumber],
                           [ObjectNumber],
                           [Amount],
                           [Currency],
                           [ControllingArea],
                           [CompanyCode],
                           [Department],
                           [CostElement],
                           [CostElementName],
                           [CostCentre],
                           [CostCentreName],
                           [Scenario],
                           [DocumentDate],
                           [PostingDate],
                           [Year],
                           [Month],
                           [MartLoadDate])
        values          (  [S].[Name],
                           [S].[DocumentNumber],
                           [S].[ObjectNumber],
                           [S].[Amount],
                           [S].[Currency],
                           [S].[ControllingArea],
                           [S].[CompanyCode],
                           [S].[Department],
                           [S].[CostElement],
                           [S].[CostElementName],
                           [S].[CostCentre],
                           [S].[CostCentreName],
                           [S].[Scenario],
                           [S].[DocumentDate],
                           [S].[PostingDate],
                           [S].[Year],
                           [S].[Month],
                           getdate()
                        );

end;
go


