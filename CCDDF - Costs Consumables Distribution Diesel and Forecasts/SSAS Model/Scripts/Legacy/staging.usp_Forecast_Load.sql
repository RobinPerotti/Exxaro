
set ansi_nulls on
go
set quoted_identifier on
go
   /* ************************************************************************************************  */
   /* NAME:			 staging.Load_Forecast														        */
   /* PURPOSE:		 Transform and Load Forecast Data Staged into fact.ForecastTran                     */
   /* ************************************************************************************************  */
   /* AUTHOR:		 Robin Perotti																	    */
   /* CREATED:		 2026-08-20																		    */
   /* ************************************************************************************************  */
   /* DEPENDENCIES:	 [List any tables, views, or other databases required]							    */
   /* ************************************************************************************************  */
   /* PARAMETERS:	 [List of inputs if this is a Stored Procedure]									    */
   /* ************************************************************************************************  */
   /* MODIFICATION HISTORY:																			    */
   /* Date			 |	Developer				|  Description										    */
   /* -------------- |	----------------------	|  ---------------------------------------------------  */
   /* 2026-05-27	 |	Robin Perotti			|  Initial creation.								    */
   /* ************************************************************************************************  */

create procedure [staging].[usp_Forecast_Load]

as
begin
    set nocount on;

    begin try
        begin transaction;

        drop table if exists #FinalData
        drop table if exists #CCE
        drop table if exists #CC
        drop table if exists #CE

        ;with Base AS
        (
            select      [Scenario],
                        [Year],
                        [Version],
                        [Entity],
                        [Entity_Alias],
                        [Account],
                        isnull([Account_Alias],concat([Account],' - ',[Account])) [Account_Alias],
                        [Customer],
                        [ProductServices],
                        [PlanElement],
                        [Currency],
                        try_convert(int, right([Scenario], len([Scenario]) - charindex('_', [Scenario]))) AS Fcst_Number,
                        isnull([Jan],0) [Jan],
                        isnull([Feb],0) [Feb],
                        isnull([Mar],0) [Mar],
                        isnull([Apr],0) [Apr],
                        isnull([May],0) [May],
                        isnull([Jun],0) [Jun],
                        isnull([Jul],0) [Jul],
                        isnull([Aug],0) [Aug],
                        isnull([Sep],0) [Sep],
                        isnull([Oct],0) [Oct],
                        isnull([Nov],0) [Nov],
                        isnull([Dec],0) [Dec]
            from        [staging].[ForecastRawData]
            where       [Scenario] like 'Fcst_%'
        ),
        Unpivoted as
        (
            select      [Scenario],
                        [Year],
                        [Version],
                        [Entity],
                        [Entity_Alias],
                        [Account],
                        [Account_Alias],
                        [Customer],
                        [ProductServices],
                        [PlanElement],
                        [Currency],
                        [Month],
                        Amount,
                        case [Month]    when 'Jan' then 1
                                        when 'Feb' then 2
                                        when 'Mar' then 3
                                        when 'Apr' then 4
                                        when 'May' then 5
                                        when 'Jun' then 6
                                        when 'Jul' then 7
                                        when 'Aug' then 8
                                        when 'Sep' then 9
                                        when 'Oct' then 10
                                        when 'Nov' then 11
                                        when 'Dec' then 12
                        end as MonthNumber,
                        Fcst_Number
            from
            (
                select  [Scenario],
                        [Year],
                        [Version],
                        [Entity],
                        [Entity_Alias],
                        [Account],
                        [Account_Alias],
                        [Customer],
                        [ProductServices],
                        [PlanElement],
                        [Currency],
                        Fcst_Number,
                        [Jan],
                        [Feb],
                        [Mar],
                        [Apr],
                        [May],
                        [Jun],
                        [Jul],
                        [Aug],
                        [Sep],
                        [Oct],
                        [Nov],
                        [Dec]
                from    Base
            ) src
            unpivot
            (
                Amount for [Month] in
                (
                    [Jan], [Feb], [Mar], [Apr], [May], [Jun],
                    [Jul], [Aug], [Sep], [Oct], [Nov], [Dec]
                )
            ) up
        ),
        FinalData AS
    (
        select      case when Entity like 'B%' then 'BC01'
                         when Entity like 'G%' then 'GG01'
                         when Entity like 'E%' then 'EMC1'
                         when Entity like 'L%' then 'LP01'
                         else 'UN01'
                    end [CompanyCode]
                    ,case when Entity like 'B%' then 'BEL'
                          when Entity like 'G%' then 'GGC'
                          when Entity like 'E%' then 'MAT'
                          when Entity like 'L%' then 'LPN'
                          else 'UNA'
                     end [BusinessUnit]
                    ,[Scenario]
                    ,[Year]
                    ,[Version]
                    ,rtrim(ltrim([Entity])) [CostCentre]
                    ,replace([Entity_Alias], concat(rtrim(ltrim([Entity])),' - '), '') CostCentreName
                    ,concat('0000',rtrim(ltrim([Account]))) CostElement
                    ,replace([Account_Alias], concat(rtrim(ltrim([Account])),' - '), '') CostElementName
                    ,[Customer]
                    ,[ProductServices]
                    ,[PlanElement]
                    ,[Currency]
                    ,[Month]
                    ,Amount
                    ,MonthNumber
                    ,Fcst_Number
                    ,try_convert(int, [Year])                     [Year_Int]
        from        Unpivoted
    )
        -- Create Temp Table for Ensuring Cost Centre/Element Existance
        select      [CompanyCode],
                    [BusinessUnit],
                    [Scenario],
                    [Year],
                    [Version],
                    [CostCentre],
                    [CostCentreName],
                    [CostElement],
                    [CostElementName],
                    [Customer],
                    [ProductServices],
                    [PlanElement],
                    [Currency],
                    [Month],
                    [Amount],
                    [MonthNumber],
                    [Fcst_Number],
                    [Year_Int]
        into        #FinalData
        from        FinalData

        -- Update Invalid Cost Element
        update          #FinalData
        set             CostElement =   '0000000000', 
                        CostElementName = 'Forecast Cost Element'
        where           CostElement =   '0000'

        -- Check for Missing Cost Centres
        select distinct CostCentre, CostCentreName
        into            #CC
        from            #FinalData F
        
        insert into     [dim].[CostCentre]
                        (CostCentre, CostCentreName, CC_Node)
        select          CC.CostCentre, CC.CostCentreName, CC.CostCentre CC_Node
        from            #CC CC
        left outer join [dim].[CostCentre] C
            on          CC.CostCentre = C.CostCentre
        where           C.CostCentre is null

        -- Check for Missing Cost Elements
        select distinct CostElement, CostElementName
        into            #CE
        from            #FinalData F
        
        -- Update Invalid Cost Elements
        update          #CE
        set             CostElement =   '0000000000', 
                        CostElementName = 'Forecast Cost Element'
        where           CostElement =   '0000'

        -- Insert Missing Cost Elements
        insert into     [dim].[CostElement]
                        (CostElement, CostElementName, CE_Node)
        select          CE.CostElement, CE.CostElementName, CE.CostElement CC_Node
        from            #CE CE
        left outer join [dim].[CostElement] E
            on          CE.CostElement = E.CostElement
        where           E.CostElement is null
        
        -- Check for Missing Cost Centre - Element Combination
        select distinct CostCentre, CostCentreName, CostElement, CostElementName
        into            #CCE
        from            #FinalData F
        
        update          #CCE
        set             CostElement =   '0000000000'
        where           CostElement =   '0000'

        -- Insert Cost Centre/Element Missing Combinations
        insert into     [dim].[CostCentreElement]
                        ([CostCentreID], [CC_Node], [CC_Level1], [CC_Level1_Name], [CC_Level2], [CC_Level2_Name], [CC_Level3], [CC_Level3_Name],
                        [CC_Level4], [CC_Level4_Name], [CC_Level5], [CC_Level5_Name], [CC_Level6], [CC_Level6_Name],
                        [CC_Level7], [CC_Level7_Name], [CC_Level8], [CC_Level8_Name], [CC_Level9], [CC_Level9_Name],
                        [CC_Level10], [CC_Level10_Name], [CC_Level11], [CC_Level11_Name],
                        [CostElementID], [CE_Node], [CE_Level1], [CE_Level1_Name], [CE_Level2], [CE_Level2_Name], [CE_Level3], [CE_Level3_Name],
                        [CE_Level4], [CE_Level4_Name], [CE_Level5], [CE_Level5_Name], [CE_Level6], [CE_Level6_Name],
                        [CE_Level7], [CE_Level7_Name], [CE_Level8], [CE_Level8_Name], [CE_Level9], [CE_Level9_Name],
                        [CE_Level10], [CE_Level10_Name], [CE_Level11], [CE_Level11_Name])
        select          C.[CostCentreID], isnull(C.[CC_Node],C.[CostCentre]) , C.[CC_Level1], C.[CC_Level1_Name], C.[CC_Level2], C.[CC_Level2_Name], C.[CC_Level3], C.[CC_Level3_Name],
                        C.[CC_Level4], C.[CC_Level4_Name], C.[CC_Level5], C.[CC_Level5_Name], C.[CC_Level6], C.[CC_Level6_Name],
                        C.[CC_Level7], C.[CC_Level7_Name], C.[CC_Level8], C.[CC_Level8_Name], C.[CC_Level9], C.[CC_Level9_Name],
                        C.[CC_Level10], C.[CC_Level10_Name], C.[CC_Level11], C.[CC_Level11_Name],
                        E.[CostElementID], isnull(E.[CE_Node],E.[CostElement]) , E.[CE_Level1], E.[CE_Level1_Name], E.[CE_Level2], E.[CE_Level2_Name], E.[CE_Level3], E.[CE_Level3_Name],
                        E.[CE_Level4], E.[CE_Level4_Name], E.[CE_Level5], E.[CE_Level5_Name], E.[CE_Level6], E.[CE_Level6_Name],
                        E.[CE_Level7], E.[CE_Level7_Name], E.[CE_Level8], E.[CE_Level8_Name], E.[CE_Level9], E.[CE_Level9_Name],
                        E.[CE_Level10], E.[CE_Level10_Name], E.[CE_Level11], E.[CE_Level11_Name]
        from            #CCE CCE
        left outer join [dim].[CostCentre] C
            on          CCE.CostCentre = C.CostCentre
        left outer join [dim].[CostElement] E
            on          CCE.CostElement = E.CostElement
        left outer join [dim].[CostCentreElement] CCCE
            on          C.CostCentreID = CCCE.CostCentreID
            and         E.CostElementID = CCCE.CostElementID
        where           CCCE.CC_CE_ID is null

        -- Insert Forecast
        insert into     fact.ForecastTran
                        ([CompanyID]
                        ,[BusinessUnitID]
                        ,[ScenarioID]
                        ,[Version]
                        ,[CostCentreID]
                        ,[CostElementID]
                        ,[CC_CE_ID]
                        ,[CurrencyID]
                        ,[ForecastDate]
                        ,[ForecastNumber]
                        ,[Amount]
                        ,[Type]
                        ,[Load_Date]
                        )
        select          C.CompanyID,
                        B.BusinessUnitID,
                        S.ScenarioID,
                        F.[Version],
                        CC.CostCentreID,
                        CE.CostElementID,
                        CCE.CC_CE_ID,
                        Cu.CurrencyID,
                        cast(concat(cast([Year_Int] as nvarchar(4)),'-',case when len([MonthNumber]) = 1 then '0' else '' end,
                                    cast([MonthNumber] as nvarchar(2)),'-', 
                                    case when [Month] in ('Jan','Mar','May','Jul','Aug','Oct','Dec') then '31'
                                         when [Month] in ('Apr','Jun','Sep','Nov') then '30'
                                         else '28' end) as datetime) [ForecastDate],
                        F.Fcst_Number,
                        F.Amount,
                        case when Fcst_Number is not null and MonthNumber is not null and (Fcst_Number + 1) between 1 and 12 and MonthNumber >= (Fcst_Number + 1) then 'Forecast'
                             when Fcst_Number is not null and MonthNumber is not null and (Fcst_Number + 1) between 1 and 12 and MonthNumber < (Fcst_Number + 1)  then 'Actual'
                             else null end as [Type],
                        convert(date, getdate()) as Load_date
        from            #FinalData F
        left outer join [dim].[Company] C
            on          F.CompanyCode               =   C.CompanyCode
        left outer join [dim].[BusinessUnit] B
            on          F.BusinessUnit              =   B.BusinessUnit
        left outer join [dim].[Scenario] S
            on          F.Scenario                  =   S.ScenarioShort
        left outer join [dim].[CostCentre] CC
            on          F.CostCentre                =   CC.CostCentre
        left outer join [dim].[CostElement] CE
            on          F.CostElement               =   CE.CostElement
        left outer join [dim].[CostCentreElement] CCE
            on          CC.CostCentreID             =   CCE.CostCentreID
            and         CE.CostElementID            =   CCE.CostElementID
        left outer join [dim].[Currency] Cu
            on          isnull(F.Currency,'UNA')    =   Cu.CurrencyCode

        commit transaction;
    end try
    begin catch
        if @@trancount > 0
            rollback transaction;

        throw;
    end catch
end;
