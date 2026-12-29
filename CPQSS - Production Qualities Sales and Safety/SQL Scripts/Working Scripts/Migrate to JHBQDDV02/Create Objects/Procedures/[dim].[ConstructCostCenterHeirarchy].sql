set ansi_nulls on
go
set quoted_identifier on
go

	/* ************************************************************************************************************************ */
	/*	NAME:			dim.ConstructCostCentreHierarchy										                                */
	/*	PURPOSE:		Construct Full Cost Centre List and Group Hierarchy 					                                */                              
	/* ======================================================================================================================== */
	/*	AUTHOR:			Robin Perotti															                                */                              
	/*	CREATED:		2026-07-23																                                */                              
	/* ------------------------------------------------------------------------------------------------------------------------ */
	/*	DEPENDENCIES:   SAP Tables																                                */                              
	/*					[CSKS], [CSKT], [TKT05], [SETHEADERT], [SETNODE], [SETLEAF]				                                */                              
	/* ------------------------------------------------------------------------------------------------------------------------ */
	/*	PARAMETERS:     No Input Parameters Required											                                */                              
	/* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
	/*	MODIFICATION HISTORY:																	                                */
	/*	Date		| Developer				    |	Description										                            */
	/* ------------ | ------------------------- | ----------------------------------------------------------------------------- */
	/*	2026-06-03	|	Robin Perotti		    |	Initial creation.								                            */
	/* ************************************************************************************************************************ */

create procedure [dim].[ConstructCostCenterHeirarchy]
as
begin

    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ PROCESS LOG ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
        -- declare the Parameters requitred for the Process logging.
        declare  @Start         datetime                        ,@Inserted      int   =   0 
                ,@End           datetime                        ,@Updated       int   =   0 
                ,@Name          nvarchar(256)                   ,@Deleted       int   =   0   
                ,@Desc          nvarchar(max)                   ,@StepName      nvarchar(256)     
                ,@Duration      int                             ,@StepDesc      nvarchar(max)                     
                ,@Status        int                             ,@Comment       nvarchar(max)    
                ,@LastStep      int           = 1               ,@StartStep     int   =   1
                ,@ProcessLogID  bigint                          ,@StepID        bigint
                ,@User          nvarchar(200) = user_name()                
                
        -- Set Process Parameters
        select  @Start       =   getdate()                                    
               ,@Name        =   object_name(@@procid)                       
               ,@Desc        =   'Execute SQL Stored Procedure.'                                                     
                                                            
    --      Insert Process Log Entry
    exec    [dbo].[ProcessLog_Save] @Name, @Desc, @Start, @LastStep, @StartStep, @User, @ProcessLogID output                     

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 1 - Create Local Temp Data >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */  
   
   -- Set Step 1 Details
    select  @StartStep      =   1,
            @StepName       =   'Step 1 - Create Temp Tables',
            @StepDesc       =   'Load th data being Queried through the procedure to speed up the Processing.',
            @Status         =   1,        -- 0 - Idle, 1 - In Progress, 2 - Failed, 3 - Completed
            @Start          =   getdate()

    -- Insert Process Log Step Details
    exec    [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @Start, @End, @Inserted, @Updated, @Deleted, @StartStep, @StepID output       

        
            --Clear Temp Tables if exists
            drop table if exists #SetH;    -- SETHEADER
            drop table if exists #SetN;    -- SETNODE
            drop table if exists #SetL;    -- SETLEAF
            drop table if exists #CSKS;    -- Cost Centre Detail
            drop table if exists #CSKT;    -- Cost Centre Master
            drop table if exists #TKT05;   -- Cost Centre Categories
    
                            -- Create Temp Table of SetHeader to avoid re-querying data.
                            select           ltrim(rtrim([SETNAME]))    [GroupCode]
                                            ,ltrim(rtrim([DESCRIPT]))   [GroupName]
                                            ,[SETCLASS]                 [SE]
                                            ,[SUBCLASS]                 [SU]
                            into             #SetH
                            from             [staging].[SETHEADERT] [H]  (nolock)
                            where            [H].[SETCLASS]      =   '0101'
                              and            [H].[SUBCLASS]      =   'IM01'
    
                            -- set the Inserted row count
                            select          @Inserted            =   @Inserted + @@rowcount

                            -- Create Temp Table of SetNode to avoid re-querying data.
                            select           ltrim(rtrim([SETNAME]))    [Parent]
                                            ,ltrim(rtrim([SUBSETNAME])) [Child]
                                            ,cast([SEQNR] as int)       [Sequence]
                                            ,[SETCLASS]                 [SE]
                                            ,[SUBCLASS]                 [SU]
                            into             #SetN
                            from             [staging].[SETNODE] [N]  (nolock)
                            where            [N].[SETCLASS]      =   '0101'
                              and            [N].[SUBCLASS]      =   'IM01'
  
                            -- set the Inserted row count
                            select          @Inserted            =   @Inserted + @@rowcount

                            -- Create Temp Table of SetLeaf to avoid re-querying data.
                            select           ltrim(rtrim([SETNAME]))    [Parent]
                                            ,cast([SEQNR] as int)       [Sequence]
                                            ,[VALFROM]                  [VALFROM]
                                            ,[VALTO]                    [VALTO]
                                            ,[SETCLASS]                 [SE]
                                            ,[SUBCLASS]                 [SU]
                            into             #SetL
                            from             [staging].[SETLEAF] [L]  (nolock)
                            where            [L].[SETCLASS]      =   '0101'
                              and            [L].[SUBCLASS]      =   'IM01'    
    
                            -- set the Inserted row count
                            select          @Inserted            =   @Inserted + @@rowcount

                            -- Create Temp Table of CSKS Cost Centre Master to avoid re-querying data.
                            select           [MANDT]                [Client]
                                            ,[KOKRS]                [ControllingArea]
                                            ,ltrim(rtrim([KOSTL]))  [CostCentre]
                                            ,[BUKRS]                [CompanyCode]
                                            ,[KOSAR]                [CategoryCode]
                                            ,[OBJNR]                [ObjectNumber]
                                            ,[PRCTR]                [ProfitCentre]
                            into             #CSKS
                            from             [staging].[CSKS] [S]  (nolock)
    
                            -- set the Inserted row count
                            select          @Inserted            =   @Inserted + @@rowcount

                            -- Create Temp Table of CSKT Cost Centre Master Detail to avoid re-querying data.
                            select           [MANDT]                [Client]
                                            ,[KOKRS]                [ControllingArea]
                                            ,ltrim(rtrim([KOSTL]))  [CostCentre]
                                            ,[KTEXT]                [CostCentreDescription]
                            into             #CSKT
                            from             [staging].[CSKT] [T]  (nolock)
                            where            [T].[SPRAS]        =   'E'    

                            -- set the Inserted row count
                            select          @Inserted            =   @Inserted + @@rowcount

                            -- Create Temp Table of TKA05 Cost Centre Detail to avoid re-querying data.
                            select           [KOSAR]                [CategoryCode]
                                            ,[KTEXT]                [CategoryDescription]
                            into             #TKT05
                            from             [staging].[TKT05] [T]  (nolock)
                            where            [T].[SPRAS]        =   'E'    

                            -- set the Inserted row count
                            select          @Inserted            =   @Inserted + @@rowcount
    
    -- Set Step Status Completed
    select  @Status =   3, @End =   getdate(), @Comment =   'Step 1 Completed Successfully.'

    -- Update and Complete current Step Step 1 Details
    exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
    
    select  @Inserted   =   0, @Updated   =   0, @Deleted   =   0, @Comment   =   ''

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 2 - Get Cost Centre Master Data and First Parent Group >>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */  
    -- Set Step 2 Details
    select  @StepName       =   'Step 2 - Cost Centre Details',
            @StepDesc       =   'Collect and Transform Cost Centre Data and Ensure All Cost Centres are counted for,',
            @Status         =   1,        -- 0 - Idle, 1 - In Progress, 2 - Failed, 3 - Completed
            @StartStep      =   @StartStep + 1,
            @Start          =   getdate(),
            @End            =   null

    -- Insert Process Log Step 2 Details
    exec    [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @Start, @End, @Inserted, @Updated, @Deleted, @StartStep, @StepID output    

    --Clear Temp Tables if exists
    drop table if exists #CCList;       --  Cost Centre Full List
    drop table if exists #CCGroup;      --  All Ranges of Cost Centres Allocated to A Parent Group.
    drop table if exists #CCParent;     --  Cost Centre Details with Parent Grouping
    drop table if exists #CCDetail;     --  Temp Table for Cost Centre Full Deatils and Parent Details for Heirarchy.
    drop table if exists #Missing;

            -- Get Master Cost Centre List
            select distinct case when [S].[CompanyCode] = 'BC01' then 'BEL'
				                 when [S].[CompanyCode] = 'GG01' then 'GGC'
				                 when [S].[CompanyCode] = 'LP01' then 'LPN'
				                 when [S].[CompanyCode] = 'EMC1' then 'MAT'
				                 else 'UNA' end  [BU]
	                        ,[S].[CompanyCode]
			                ,[T].[CostCentre]
			                ,[T].[CostCentreDescription]
			                ,[S].[CategoryCode]
			                ,[K].[CategoryDescription]
			                ,[S].[ObjectNumber]
            into		     #CCList
            from		     #CSKT [T]  (nolock)
            left join	     #CSKS [S]  (nolock)
               on		     [T].[CostCentre]       =   [S].[CostCentre]
            left join	     #TKT05 [K]  (nolock)
               on		     [S].[CategoryCode]     =   [K].[CategoryCode]
            
            insert into      #CCList 
                             ([BU], [CompanyCode], [CostCentre], CostCentreDescription, CategoryCode, CategoryDescription, ObjectNumber)
            select           'UNA',
                             'UNA',
                             ValFrom CostCentre,
                             '' CostCentreDescription,
                             'U' [CategoryCode],
                             'Unassigned' [CategoryDescription],
                             '' [ObjectNumber]
            from             #SetL [L]
            left outer join  #CCList C
               on            [L].[ValFrom] = [C].[CostCentre]
            where            [C].[CostCentre] is null

            -- set the Inserted row count
            select          @Inserted       =   @Inserted + @@rowcount

            -- Get Cost Centre Ranges and Parent Group From SETLEAF
            select distinct  [Parent]
			                ,[Sequence]
			                ,[VALFROM]
                            ,[VALTO]
                            ,[SE]
                            ,[SU]
            into            #CCGroup
            from             #SetL [L] (nolock)
            order by         [Parent], [Sequence], VALFROM, VALTO
            
            -- set the Inserted row count
            select          @Inserted       =   @Inserted + @@rowcount

            -- Cross Apply Groupings to Individual Cost Centres
            select distinct [Parent]
				           ,[Sequence]
				           ,[CostCentre]
            into            #CCParent
            from			(select distinct [CostCentre] from #CCList  (nolock)) [K]
            inner join		(select distinct [Parent], [Sequence], [VALFROM], [VALTO] from #CCGroup  (nolock)) [L] 
               on			[K].[CostCentre]    >=  [L].[VALFROM]
              and			[K].[CostCentre]	<=  [L].[VALTO]
            order by		[Parent], [Sequence], [CostCentre]
            
            -- set the Inserted row count
            select          @Inserted       =   @Inserted + @@rowcount

            -- Create Temp Table To With Cost Centre Details
            create table    #CCDetail 
                            (
                            [BU]                        nvarchar(10)    not null,
                            [CompanyCode]               nvarchar(10)    not null,
                            [Parent]                    nvarchar(20)    not null,
                            [ParentName]                nvarchar(255)   null,
                            [Sequence]                  int             default 0,
                            [CostCentre]                nvarchar(20)    not null,
                            [CostCentreDescription]     nvarchar(255)   null,
                            [CategoryCode]              nvarchar(1)     null,
                            [Category]                  nvarchar(120)   null,
                            [ObjectNumber]              nvarchar(25)    null,
                            )
            
            -- Insert Details of Cost Centres and the Parent Grouping in the Heirarchy
            insert into     #CCDetail
                           ([BU]                    
                           ,[CompanyCode]           
                           ,[Parent]                
                           ,[ParentName]            
                           ,[Sequence]              
                           ,[CostCentre]            
                           ,[CostCentreDescription] 
                           ,[CategoryCode]          
                           ,[Category]              
                           ,[ObjectNumber])         
            select          [C].[BU]                    
                           ,[C].[CompanyCode]           
                           ,[P].[Parent]                
                           ,[H].[GroupName]            
                           ,[P].[Sequence]              
                           ,[C].[CostCentre]            
                           ,[C].[CostCentreDescription] 
                           ,[C].[CategoryCode]          
                           ,[C].[CategoryDescription]              
                           ,[C].[ObjectNumber]          
            from            #CCList [C]  (nolock)
            inner join      #CCParent [P]  (nolock)
               on           [C].[CostCentre] = [P].[CostCentre]
            left outer join #SetH [H]  (nolock)
               on           [P].[Parent]        =   [H].[GroupCode]

            -- set the Inserted row count
            select          @Inserted       =   @Inserted + @@rowcount            
            
            -- Check that there are no Cost Centres Excluded from the Grouping.
            select          C.CostCentre 
            into            #Missing
            from            #CCList C  (nolock)
            left outer join #CCParent P (nolock)
               on           C.CostCentre = P.CostCentre
            where           P.CostCentre is null
            
                        -- Check to Ensure that All Cost Centres are in the Dimension
                        declare @Missing    int
                        select  @Missing    =   count(1)
                        from    #Missing (nolock)

                        if @Missing = 0 
                        begin
                            select      @Status     = 2,    
                                        @Comment    = 'There are discrepencies in the data, Client Records Exist without Master Records. MANUAL INTERVENTION IS REQUIRED.'


                            exec    [dbo].[ProcessLog_Update] @ProcessLogID, @End, @Inserted, @Updated, @Deleted, @Status, @Comment
                            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment

                            raiserror ('There are discrepencies in the data, Client Records Exist without Master Records. MANUAL INTERVENTION IS REQUIRED..', 16, 1)
                
                            return;
                        end

   -- Update and Complete current Step Step 2 Details
    exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
    
    select  @Inserted   =   0, @Updated   =   0, @Deleted   =   0, @StepID  =   0, @Comment   =   ''

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 3 - Construct Cost Centre Heirarchy >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */  
    -- Set Step 3 Details
    select  @StepName       =   'Step 3 - Construct Heirarchy',
            @StepDesc       =   'Construct the Cost Centre Heirarchy using the SAP SETHEADER, SETNODE and SETLEAF. Details Updated in Comments',
            @Status         =   1,        -- 0 - Idle, 1 - In Progress, 2 - Failed, 3 - Completed
            @StartStep      =   @StartStep + 1,
            @Start          =   getdate(),
            @End            =   null

    -- Insert Process Log Step 3 Details
    exec    [dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDesc, @Comment, @Status, @Start, @End, @Inserted, @Updated, @Deleted, @StartStep, @StepID output    

   /* ~~~~~~~~~~~~~~~   Lvl 1   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl1
            
            -- Create Temp Table With Hoghest Heirarchy Level
            select          [H].[GroupCode] [Lvl1],
                            [H].[GroupName] [Lvl1_Name],
                            [N].[Sequence]  [Lvl1_Seq], 
                            [N].[Child],
                            [N].[SE],
                            [N].[SU]
            into            #Grp_Lvl1
            from            #SetH [H]
            inner join      #SetN [N]
               on           [H].[GroupCode]     =   [N].[Parent]
              and           [H].[SE]            =   [N].[SE]
              and           [H].[SU]            =   [N].[SU]
            where           [N].[SE]            =   '0101'
              and           [N].[SU]            =   'IM01'
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Highest Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Top Level Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''    
    end

   /* ~~~~~~~~~~~~~~~   Lvl 2   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl2
            
            -- Create Temp Table With Level 2 Heirarchy Level
            select              [G].[Lvl1],
                                [G].[Lvl1_Name],
                                [G].[Lvl1_Seq], 
                                [G].[Child] [CC_Lvl2], [H].[GroupName] [CC_Lvl2_Name], [N].[Sequence] [CC_Lvl2_Seq], 
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl2       
            from                #Grp_Lvl1 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 2 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 2 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

   /* ~~~~~~~~~~~~~~~   Lvl 3   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl3
            
            -- Create Temp Table With Level 3 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[Child] [CC_Lvl3], [H].[GroupName] [CC_Lvl3_Name], [N].[Sequence] [CC_Lvl3_Seq], 
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl3       
            from                #Grp_Lvl2 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 3 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 3 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

   /* ~~~~~~~~~~~~~~~   Lvl 4   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl4
            
            -- Create Temp Table With Level 4 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[Child] [CC_Lvl4], [H].[GroupName] [CC_Lvl4_Name], [N].[Sequence] [CC_Lvl4_Seq], 
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl4       
            from                #Grp_Lvl3 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 4 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 4 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

  /* ~~~~~~~~~~~~~~~   Lvl 5   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl5
            
            -- Create Temp Table With Level 5 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[Child] [CC_Lvl5], [H].[GroupName] [CC_Lvl5_Name], [N].[Sequence] [CC_Lvl5_Seq], 
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl5       
            from                #Grp_Lvl4 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 5 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 5 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

    /* ~~~~~~~~~~~~~~~   Lvl 6   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl6
            
            -- Create Temp Table With Level 6 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
                                [G].[Child] [CC_Lvl6], [H].[GroupName] [CC_Lvl6_Name], [N].[Sequence] [CC_Lvl6_Seq], 
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl6       
            from                #Grp_Lvl5 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 6 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 6 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 


    /* ~~~~~~~~~~~~~~~   Lvl 7   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl7
            
            -- Create Temp Table With Level 7 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
                                [G].[CC_Lvl6],  [G].[CC_Lvl6_Name], [G].[CC_Lvl6_Seq], 
                                [G].[Child] [CC_Lvl7], [H].[GroupName] [CC_Lvl7_Name], [N].[Sequence] [CC_Lvl7_Seq], 
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl7       
            from                #Grp_Lvl6 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 7 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 7 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

    /* ~~~~~~~~~~~~~~~   Lvl 8   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl8
            
            -- Create Temp Table With Level 8 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
                                [G].[CC_Lvl6],  [G].[CC_Lvl6_Name], [G].[CC_Lvl6_Seq], 
                                [G].[CC_Lvl7],  [G].[CC_Lvl7_Name], [G].[CC_Lvl7_Seq], 
                                [G].[Child] [CC_Lvl8], [H].[GroupName] [CC_Lvl8_Name], [N].[Sequence] [CC_Lvl8_Seq],
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl8       
            from                #Grp_Lvl7 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 8 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 8 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

    /* ~~~~~~~~~~~~~~~   Lvl 9   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl9
            
            -- Create Temp Table With Level 9 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
                                [G].[CC_Lvl6],  [G].[CC_Lvl6_Name], [G].[CC_Lvl6_Seq], 
                                [G].[CC_Lvl7],  [G].[CC_Lvl7_Name], [G].[CC_Lvl7_Seq], 
                                [G].[CC_Lvl8],  [G].[CC_Lvl8_Name], [G].[CC_Lvl8_Seq],
                                [G].[Child] [CC_Lvl9], [H].[GroupName] [CC_Lvl9_Name], [N].[Sequence] [CC_Lvl9_Seq],
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl9       
            from                #Grp_Lvl8 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select          @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 9 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 9 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

    /* ~~~~~~~~~~~~~~~   Lvl 10   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl10
            
            -- Create Temp Table With Level 10 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
                                [G].[CC_Lvl6],  [G].[CC_Lvl6_Name], [G].[CC_Lvl6_Seq], 
                                [G].[CC_Lvl7],  [G].[CC_Lvl7_Name], [G].[CC_Lvl7_Seq], 
                                [G].[CC_Lvl8],  [G].[CC_Lvl8_Name], [G].[CC_Lvl8_Seq],
                                [G].[CC_Lvl9],  [G].[CC_Lvl9_Name], [G].[CC_Lvl9_Seq],
                                [G].[Child] [CC_Lvl10], [H].[GroupName] [CC_Lvl10_Name],[N].[Sequence] [CC_Lvl10_Seq],
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl10       
            from                #Grp_Lvl9 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select              @Inserted           =   @@rowcount

            set @Comment    =   concat('Level 10 Heirarchly Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 10 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 

    /* ~~~~~~~~~~~~~~~   Lvl 11   ~~~~~~~~~~~~~~~  */
    begin
        -- Remove old Calculations
        drop table if exists #Grp_Lvl11
            
            -- Create Temp Table With Level 11 Heirarchy Level
            select              [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
                                [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], 
                                [G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
                                [G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
                                [G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
                                [G].[CC_Lvl6],  [G].[CC_Lvl6_Name], [G].[CC_Lvl6_Seq], 
                                [G].[CC_Lvl7],  [G].[CC_Lvl7_Name], [G].[CC_Lvl7_Seq], 
                                [G].[CC_Lvl8],  [G].[CC_Lvl8_Name], [G].[CC_Lvl8_Seq],
                                [G].[CC_Lvl9],  [G].[CC_Lvl9_Name], [G].[CC_Lvl9_Seq],
                                [G].[CC_Lvl10], [G].[CC_Lvl10_Name],[G].[CC_Lvl10_Seq],
                                [G].[Child] [CC_Lvl11], [H].[GroupName] [CC_Lvl11_Name],[N].[Sequence] [CC_Lvl11_Seq],
                                [N].[Child],
                                [G].[SE],
                                [G].[SU]
            into                #Grp_Lvl11       
            from                #Grp_Lvl10 [G]
            left outer join     #SetN [N]
               on               [G].[Child] =   [N].[Parent]
              and               [G].[SE]    =   [N].[SE]
              and               [G].[SU]    =   [N].[SU]
            left outer join     #SetH [H]
               on               [N].[Parent] =  [H].[GroupCode]
              and               [N].[SE]     =  [H].[SE]
              and               [N].[SU]     =  [H].[SU]
            
            -- Update Row Counter
            select              @Inserted           =   @@rowcount

            set @Comment    =   concat('Highest Level 11 Level Created with ',cast(@Inserted as nvarchar(20)), ' Rows inserted to #Grp_Lvl1')
            set @Comment    =   @Comment + char(13) + char(10)
            
            -- Add Level 11 Details
            exec    [dbo].[ProcessLogStep_Update] @StepID, @Status, @End, @Inserted, @Updated, @Deleted, @Comment
            select  @Inserted   =   0, @Comment = ''        
    end 
    
    -- Add Columns for Cost Centre Lonking
    alter table #Grp_Lvl11
    add [CostCentre] nvarchar(25) null

    alter table #Grp_Lvl11
    add [CostCentreDescription] nvarchar(255) null
    
                -- Link Level 2 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl2_Name]          = [H].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl2]
                left join  #CCDetail [D]
                   on   [G].[CC_Lvl2] = [D].[Parent]
                where   [G].[CC_Lvl2_Name] is null
                
                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 3 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl3_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl3]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl3] = [D].[Parent]
                where   [G].[CC_Lvl3_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Linke Level 4 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl4_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl4]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl4] = [D].[Parent]
                where   [G].[CC_Lvl4_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 5 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl5_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl5]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl5] = [D].[Parent]
                where   [G].[CC_Lvl5_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 6 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl6_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl6]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl6] = [D].[Parent]
                where   [G].[CC_Lvl6_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 7 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl7_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl7]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl7] = [D].[Parent]
                where   [G].[CC_Lvl7_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 8 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl8_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl8]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl8] = [D].[Parent]
                where   [G].[CC_Lvl8_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 9 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl9_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl9]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl9] = [D].[Parent]
                where   [G].[CC_Lvl9_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 10 Cost Centres
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl10_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl10]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl10] = [D].[Parent]
                where   [G].[CC_Lvl10_Name] is null

                select  @Updated    =   @Updated + @@rowcount

                -- Link Level 11 Cost Centres    
                update  [G]
                set     [G].[CostCentre]            = [D].[CostCentre],
                        [G].[CostCentreDescription] = [D].[CostCentreDescription],
                        [G].[CC_Lvl11_Name]          = [D].[ParentName]
                from    #Grp_Lvl11 [G]
                inner join #SetH [H]
                   on   [H].[GroupCode] = [G].[CC_Lvl11]
                inner join  #CCDetail [D]
                   on   [G].[CC_Lvl11] = [D].[Parent]
                where   [G].[CC_Lvl11_Name] is null
                select * from #SetH
    select * from  #Grp_Lvl11 [G] where Lvl1 = 'CBR_W001' --CostCentre is null
    select * from #SetH where GroupCode = 'CBR_W700'
    select * from #CCDetail where Parent = 'CBR_W700'
    select * from #SetL where Parent = 'CBR_W700'
    select [G].[Lvl1],     [G].[Lvl1_Name],    [G].[Lvl1_Seq],
           [G].[CC_Lvl2],  [G].[CC_Lvl2_Name], [G].[CC_Lvl2_Seq], [H].GroupName, D.CostCentre 
           --[G].[CC_Lvl3],  [G].[CC_Lvl3_Name], [G].[CC_Lvl3_Seq], 
           --[G].[CC_Lvl4],  [G].[CC_Lvl4_Name], [G].[CC_Lvl4_Seq], 
           --[G].[CC_Lvl5],  [G].[CC_Lvl5_Name], [G].[CC_Lvl5_Seq], 
           --[G].[CC_Lvl6],  [G].[CC_Lvl6_Name], [G].[CC_Lvl6_Seq], 
           --[G].[CC_Lvl7],  [G].[CC_Lvl7_Name], [G].[CC_Lvl7_Seq], 
           --[G].[CC_Lvl8],  [G].[CC_Lvl8_Name], [G].[CC_Lvl8_Seq],
           --[G].[CC_Lvl9],  [G].[CC_Lvl9_Name], [G].[CC_Lvl9_Seq],
           --[G].[CC_Lvl10], [G].[CC_Lvl10_Name],[G].[CC_Lvl10_Seq],
           --[G].[CC_Lvl11], [G].[CC_Lvl11_Name],[G].[CC_Lvl11_Seq]
    from  #Grp_Lvl11 [G]
    inner join #SetH [H]
       on   [H].[GroupCode] = [G].[CC_Lvl2]
       inner join  #CCDetail [D]
          on    [G].[CC_Lvl2] = [D].[Parent]
    where [G].[CC_Lvl2_Name] is null





    select * from  #CCDetail


    select *    from  #Grp_Lvl11
    select * from #SetH [H]
    select * from #CCDetail



end



