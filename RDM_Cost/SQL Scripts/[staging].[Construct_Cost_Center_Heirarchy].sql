
set ansi_nulls on
go
set quoted_identifier on
go

create procedure [staging].[Construct_Cost_Center_Heirarchy]
  @SetName         varchar(256) = NULL,   -- NULL = all roots; else one
  @SetClass        varchar(10)  = '0101',			
  @SubClass        varchar(10)  = 'IM01',			
  @ControllingArea varchar(10)  = 'IM01'			
as
begin
  set nocount on;

    /****************************************************************************************************************************/
    /*	NAME:       staging.Construct_Cost_Center_Heirarchy    													                */
    /*	PURPOSE:	Construct Cost Center Heirarchy Levels and return data for staging.CostCenter_Heirarchy.                    */
    /****************************************************************************************************************************/
    /*	AUTHOR:          Robin Perotti															                                */
    /*	CREATED:         2026-06-19																                                */
    /****************************************************************************************************************************/
    /*	DEPENDENCIES:   SAP Data which is loaded on Prod Server (ent-prd-ssv-001) in the LAKE_SAP_ECC DB and RDM_Finance DB.    */
    /*	LAKE_SAP_ECC:   [dbo].[SETNODE]                 RDM_Finance:    [raw].[SETNODE]                					        */
    /*	                [dbo].[SETLEAF]    								[raw].[SETLEAF]							                */
    /*	                [dbo].[CSKS]    								[raw].[CSKS]	(Cost Center Master Data)				*/
    /*	                    																	                                */
    /*	                    											[dbo].[Process_Log]						                */
    /*	                    											[dbo].[Process_Log_Steps]				                */
    /****************************************************************************************************************************/             
    /*	PARAMETERS:     No Parameters Required. 							                                                    */             
    /*	                                  	                                                                                    */
    /*	USAGE:          exec [staging].[Construct_Cost_Center_Heirarchy]                                                        */ 
    /*  RETURNS:        MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA                                */
    /*==========================================================================================================================*/          
    /*	MODIFICATION HISTORY:																	                                */          
    /*	Date		|	Developer			|	Description											                            */          
    /* ------------ |----------------------	|-----------------------------------------------------------------------------------*/          
    /* 2026-06-19	|	Robin Perotti		|	Initial creation.									                            */          
    /****************************************************************************************************************************/          

    /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ PROCESS LOG @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */

            -- declare the Parameters requitred for the Process logging.
            declare  @Start      datetime             ,@RowsInserted    int 
                    ,@End        datetime             ,@RowsUpdated     int 
                    ,@Name       nvarchar(256)        ,@RowsDeleted     int   
                    ,@Desc       nvarchar(max)        ,@StepName        nvarchar(256)     
                    ,@Duration   int                  ,@StepDesc        nvarchar(max)                     
                    ,@Status     int                  ,@StepComment     nvarchar(max)    
                    ,@LastStep   int =   1            ,@StartStep       int =   1
                    ,@ProcessID  bigint               ,@StepID          bigint
                    ,@User       nvarchar(200)                
                    
            -- Set Process Parameters
            select  @Start          =   getdate()                                               ,@RowsInserted   =   0                       
                   ,@Name           =   'exec [staging].[Construct_Cost_Center_Heirarchy]'      ,@RowsUpdated    =   0                      
                   ,@Desc           =   'Execute SQL Script.'                                   ,@RowsDeleted    =   0   
                   ,@StepName       =   ''                                                      ,@Status         =   1   
                   ,@StepDesc       =   ''                                                      ,@User           =   user_name()                              
                                                                      
    --      Insert Process Log Entry
    exec    [staging].[Insert_Process_Log] @Name, @Desc, @Start, @LastStep, @StartStep, @User, @ProcessID output


    /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ =========== @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 1 - ROOTS (explicit schema + trimmed) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Cost Center Groups',
            @StepDesc       =   'ROOTS (explicit schema + trimmed)',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate()

        -- Drop Temp Table if it exists.
        if object_id('tempdb..#roots') is not null drop table #roots
            
            -- Create Temp Table
            create table #roots (
                                MANDT               nvarchar(10)    not null,
                                GROUP_NODE          nvarchar(256)   not null
                                )

                                -- Insert Cost Center Groups from SETNODE
                                insert into         #roots
                                                    (MANDT, GROUP_NODE)
                                select distinct     cast(n.MANDT as varchar(10)),
                                                    rtrim(ltrim(cast(n.SETNAME as nvarchar(256))))
                                from                [staging].[SETNODE] n
                                where               n.SETCLASS      =   @SetClass 
                                  and               n.SUBCLASS      =   @SubClass
                                  and               (@SetName is null or n.SETNAME = @SetName)

                                -- Set Step Process Parameters
                                set                 @StepDesc       =   @StepDesc + char(13) + char(10) +  ' insert into #roots from SETNODE '
                                set                 @StepComment    =   @StepComment + char(13) + char(10) +  ' SETNODE '
                                select              @RowsInserted   =   @RowsInserted + @@rowcount 

                                -- Insert Cost Center Groups from SETLEAF
                                insert into         #roots
                                                    (MANDT, GROUP_NODE)
                                select distinct     cast(l.MANDT as nvarchar(10)),
                                                    rtrim(ltrim(cast(l.SETNAME as nvarchar(256))))
                                from                [staging].[SETLEAF] l
                                where               l.SETCLASS      =   @SetClass 
                                  and               l.SUBCLASS      =   @SubClass
                                  and               (@SetName is null or l.SETNAME = @SetName)
                                  and not exists    (select     1 
                                                     from       #roots r
                                                     where      r.MANDT         =   cast(l.MANDT as nvarchar(10))
                                                       and      r.GROUP_NODE    =   rtrim(ltrim(cast(l.SETNAME as nvarchar(256))))
                                                     )

                                -- Set Step Process Parameters
                                set                 @StepDesc       =   @StepDesc + char(13) + char(10) +  ' insert into #roots from SETLEAF '
                                set                 @StepComment    =   @StepComment + char(13) + char(10) +  ' SETLEAF '
                                set                 @End            =   getdate()
                                select              @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 2 - ROOTS (explicit schema + trimmed) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Unique Clustered Index ',
            @StepDesc       =   'EDGES (explicit schema + trimmed)',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 
 
        -- Drop Temp Table if it exists.
        if object_id('tempdb..#edges') is not null drop table #edges
            
            -- Create Temp Table
            create table    #edges  (
                                    MANDT   nvarchar(10)    not null,
                                    PARENT  nvarchar(256)   not null,
                                    CHILD   nvarchar(256)   not null
                                    )

                                -- Insert Cost Center Groups from SETNODE
                                insert into         #edges
                                                    (MANDT, PARENT, CHILD)
                                select distinct     cast(e.MANDT as nvarchar(10)),
                                                    rtrim(ltrim(cast(e.SETNAME    as nvarchar(256)))),
                                                    rtrim(ltrim(cast(e.SUBSETNAME as nvarchar(256))))
                                from                [staging].[SETNODE] e
                                where               e.SETCLASS  =   @SetClass 
                                  and               e.SUBCLASS  =   @SubClass

                                -- Set Step Process Parameters
                                set                 @StepDesc       =   @StepDesc + char(13) + char(10) +  ' insert into #roots from SETLEAF '
                                set                 @StepComment    =   @StepComment + char(13) + char(10) +  ' SETLEAF '
                                set                 @End            =   getdate()
                                select              @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 3 - HIERARCHY via recursive CTE (types aligned) >>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Unique Clustered Index ',
            @StepDesc       =   'HIERARCHY via recursive CTE (types aligned',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 

            -- Use recursive cursor to build Cost Center Heirarchy.
            ;with H as  (   -- anchor
                            select      r.MANDT,
                                        PARENT      =   cast(null as nvarchar(256)),
                                        GROUP_NODE  =   r.GROUP_NODE,
                                        [LEVEL]     =   cast(1 as int)
                            from        #roots r
                            union all
                            -- recursive
                            select      h.MANDT,
                                        PARENT      =   cast(e.PARENT as nvarchar(256)),
                                        GROUP_NODE  =   cast(e.CHILD  as nvarchar(256)),
                                        [LEVEL]     =   h.[LEVEL] + 1
                            from        H
                            inner join  #edges e
                               on       e.MANDT     =   h.MANDT
                              and       e.PARENT    =   h.GROUP_NODE
                        )
                            select      h.MANDT, h.PARENT, h.GROUP_NODE, h.[LEVEL]
                            into        #hier
                            from        H
                            option      (MAXRECURSION 32767)

                            -- Set Step Process Parameters
                            set         @StepDesc       =   @StepDesc + char(13) + char(10) +  ' insert from #edges '
                            set         @StepComment    =   @StepComment + char(13) + char(10) +  ' CURSOR '
                            set         @End            =   getdate()
                            select      @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 4 - LEAF RULES (group -> CC specs) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Unique Clustered Index (MANDT, GROUP_NODE, [LEVEL]) ',
            @StepDesc       =   'CX_hier ON #hier (MANDT, GROUP_NODE, [LEVEL])',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 


        -- Drop Temp Table if it exists.
        if object_id('tempdb..#leaf_rules') is not null drop table #leaf_rules
            
            -- Create Temp Table
            create table    #leaf_rules (
                                        MANDT           nvarchar(10)    not null,
                                        GROUP_NODE      nvarchar(256)   not null,
                                        VALOPTION       nvarchar(10)    null,
                                        VALFROM         nvarchar(40)    null,
                                        VALTO           nvarchar(40)    null
                                        )

                    -- Insert Leaf Rules
                    insert into         #leaf_rules
                                        (MANDT, GROUP_NODE, VALOPTION, VALFROM, VALTO)
                    select distinct     cast(l.MANDT as nvarchar(10)),
                                        rtrim(ltrim(cast(l.SETNAME as nvarchar(256)))),
                                        cast(l.VALOPTION as nvarchar(10)),
                                        cast(l.VALFROM   as nvarchar(40)),
                                        cast(l.VALTO     as nvarchar(40))
                    from                [staging].[SETLEAF] l
                    inner join          #hier h
                       on               h.MANDT         =   cast(l.MANDT as nvarchar(10))
                      and               h.GROUP_NODE    =   rtrim(ltrim(cast(l.SETNAME as nvarchar(256))))
                    where               l.SETCLASS      =   @SetClass 
                      and               l.SUBCLASS      =   @SubClass

                    -- Set Step Process Parameters
                    set                 @StepDesc       =   @StepDesc + char(13) + char(10) +  ' LEAF RULES (group -> CC specs) '
                    set                 @StepComment    =   @StepComment + char(13) + char(10) +  ' #leaf_rules '
                    set                 @End            =   getdate()
                    select              @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 5 - IX_leaf_rules ON #leaf_rules >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'IX_leaf_rules ON #leaf_rules (MANDT, GROUP_NODE) INCLUDE (VALOPTION, VALFROM, VALTO); ',
            @StepDesc       =   'CSKS PREFILTER (bring BUKRS)',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 

        -- Drop Temp Table if it exists.
        if object_id('tempdb..#c') is not null drop table #c
            
            -- Create Temp Table
            create table    #c  (
                                MANDT nvarchar(10)  not null,
                                KOKRS nvarchar(10)  not null,
                                BUKRS nvarchar(10)  not null,
                                KOSTL nvarchar(40)  not null
                                )

                    -- Insert IX_leaf_rules for Leaf Rules from CSKS
                    insert into     #c
                                    (MANDT, KOKRS, BUKRS, KOSTL)
                    select          cast(c.MANDT as nvarchar(10)),
                                    cast(c.KOKRS as nvarchar(10)),
                                    cast(c.BUKRS as nvarchar(10)),
                                    cast(c.KOSTL as nvarchar(40))
                    from            [staging].[CSKS] c
                    where           c.KOKRS         =   @ControllingArea

                    -- Set Step Process Parameters
                    set             @StepDesc       =   @StepDesc + char(13) + char(10) +  ' IX_leaf_rules ON #leaf_rules '
                    set             @StepComment    =   @StepComment + char(13) + char(10) +  ' IX_leaf_rules #c '
                    set             @End            =   getdate()
                    select          @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 6 - EXPAND LEAVES: EQ (single values) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'CREATE NONCLUSTERED INDEX IX_c ON #c (MANDT, KOSTL) INCLUDE (BUKRS) ',
            @StepDesc       =   'EXPAND LEAVES: EQ (single values)',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 

        -- Drop Temp Table if it exists.
        if object_id('tempdb..#cc_eq') is not null drop table #cc_eq
            
            -- Create Temp Table
            create table    #cc_eq  (
                                    MANDT       nvarchar(10)    not null,
                                    PARENT      nvarchar(256)   not null,
                                    GROUP_NODE  nvarchar(256)   not null,
                                    COST_CENTER nvarchar(40)    not null,
                                    BUKRS       nvarchar(10)    null
                                    )

                            -- Insert into #cc_eq
                            insert into     #cc_eq
                                            (MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
                            select          lr.MANDT,
                                            lr.GROUP_NODE,
                                            lr.GROUP_NODE,
                                            cast(lr.VALFROM as nvarchar(40)),
                                            c.BUKRS
                            from            #leaf_rules lr
                            left join       #c c
                               on           c.MANDT         =   lr.MANDT
                              and           c.KOSTL         =   lr.VALFROM
                            where           lr.VALOPTION    =   'EQ' 
                              and           lr.VALFROM is not null

                            -- Set Step Process Parameters
                            set             @StepDesc       =   @StepDesc + char(13) + char(10) +  ' IX_leaf_rules ON #leaf_rules '
                            set             @StepComment    =   @StepComment + char(13) + char(10) +  ' IX_leaf_rules #c '
                            set             @End            =   getdate()
                            select          @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 7 - EXPAND LEAVES: ranges (join to CSKS) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'CREATE NONCLUSTERED INDEX EXPAND LEAVES: ranges (join to CSKS) ',
            @StepDesc       =   'EXPAND LEAVES: ranges (join to CSKS)',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 

        -- Drop Temp Table if it exists.
        if object_id('tempdb..#cc_rg') is not null drop table #cc_rg
            
            -- Create Temp Table
            create table    #cc_rg  (
                                    MANDT       nvarchar(10)  not null,
                                    PARENT      nvarchar(256) not null,
                                    GROUP_NODE  nvarchar(256) not null,
                                    COST_CENTER nvarchar(40)  not null,
                                    BUKRS       nvarchar(10)  not null
                                    )

                        -- Insert Data into #cc_rg
                        insert into     #cc_rg
                                        (MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
                        select          lr.MANDT,
                                        lr.GROUP_NODE,
                                        lr.GROUP_NODE,
                                        c.KOSTL,
                                        c.BUKRS
                        from            #leaf_rules lr
                        join            #c c
                           on           c.MANDT         =   lr.MANDT
                          and           c.KOSTL         >=  lr.VALFROM
                          and           c.KOSTL         <=  lr.VALTO
                        where           lr.VALOPTION    in  ('BT','GE','LE','NB','NE','BTI','BTO')
                           or           (lr.VALOPTION   is null and lr.VALFROM is not null and lr.VALTO is not null)

                        -- Set Step Process Parameters
                        set             @StepDesc       =   @StepDesc + char(13) + char(10) +  ' EXPAND LEAVES: ranges (join to CSKS) '
                        set             @StepComment    =   @StepComment + char(13) + char(10) +  ' IX_leaf_rules #cc_rg '
                        set             @End            =   getdate()
                        select          @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 8 - FINAL UNION (groups + cost-center leaves with BUKRS) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'FINAL UNION IX_cc_rg ON #cc_rg (MANDT, GROUP_NODE, COST_CENTER) INCLUDE (BUKRS) ',
            @StepDesc       =   'EXPAND LEAVES: ranges (join to CSKS)',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 



        /* ---------- FINAL UNION (groups + cost-center leaves with BUKRS) ---------- */
        -- Drop Temp Table if it exists.
        if object_id('tempdb..#out') is not null drop table #out
            
            -- Create Temp Table
            create table    #out    (
                                    MANDT               nvarchar(10),
                                    BUKRS               nvarchar(10)    null,
                                    Parent              nvarchar(256),
                                    GROUP_NODE          nvarchar(256),
                                    COST_CENTER         nvarchar(40)    null,
                                    [LEVEL]             int             null,
                                    CONTROLLING_AREA    nvarchar(10)
                                    )
                            
                            -- Insert Final Data into #out from #hier
                            insert into     #out
                                            (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
                            select          h.MANDT,
                                            null       as BUKRS,
                                            h.PARENT,
                                            h.GROUP_NODE,
                                            null       as COST_CENTER,
                                            h.[LEVEL],
                                            @ControllingArea
                            from            #hier h

                            --  Set Step Details
                            set             @StepDesc       =   @StepDesc + char(13) + char(10) +  ' Insert into #out from #hier '

                            -- Insert Final Data into #out from #cc_eq
                            insert into     #out
                                            (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
                            select          e.MANDT,
                                            e.BUKRS,
                                            e.PARENT,
                                            e.GROUP_NODE,
                                            e.COST_CENTER,
                                            null        as [LEVEL],
                                            @ControllingArea
                            from            #cc_eq e

                            --  Set Step Details
                            set             @StepDesc       =   @StepDesc + char(13) + char(10) +  ' Insert into #out from #cc_eq '
                            
                            -- Insert Final Data into #out from #cc_rg
                            insert into     #out
                                            (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
                            select          r.MANDT,
                                            r.BUKRS,
                                            r.PARENT,
                                            r.GROUP_NODE,
                                            r.COST_CENTER,
                                            null        as [LEVEL],
                                            @ControllingArea
                            from            #cc_rg r

                            -- Set Step Process Parameters
                            set             @StepDesc       =   @StepDesc + char(13) + char(10) +  ' Insert into #out from #cc_rg '
                            set             @StepComment    =   @StepComment + char(13) + char(10) +  ' IX_leaf_rules #cc_rg '
                            set             @End            =   getdate()
                            select          @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    --      Close the Process
    exec    [staging].[Update_Process_Log]          @ProcessID, @End, @RowsInserted, @RowsUpdated, @RowsDeleted

    /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ RESULT @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */

            /* ---------- RETURN RESULT FOR COST CENTER HEIRARCHY [staging].[CC_Hierarchy] ---------- */
            select distinct     MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA
            from                #out
            where               GROUP_NODE is not null or COST_CENTER is not null
            order by            CONTROLLING_AREA, GROUP_NODE, [LEVEL] desc, COST_CENTER

end
