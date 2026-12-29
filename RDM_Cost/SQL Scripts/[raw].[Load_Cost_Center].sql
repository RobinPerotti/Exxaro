set ansi_nulls on
go 

set quoted_identifier on
go

create procedure [raw].[Load_Cost_Center]
                @SetName                nvarchar(256)       =       NULL,         -- NULL = all roots; else one
                @SetClass               nvarchar(10)        =       '0101',
                @SubClass               nvarchar(10)        =       'IM01',
                @ControllingArea        nvarchar(10)        =       'IM01'
as
begin
  set nocount on;

    /****************************************************************************************************************************/
    /*	NAME:       raw.Load_Cost_Center    													                                */
    /*	PURPOSE:	To Transpose and transfor raw Source Data from SAP and store the required results in a Dimesion Table.      */
    /****************************************************************************************************************************/
    /*	AUTHOR:          Robin Perotti															                                */
    /*	CREATED:         2026-06-17																                                */
    /****************************************************************************************************************************/
    /*	DEPENDENCIES:   SAP Data which is loaded on Prod Server (ent-prd-ssv-001) in the LAKE_SAP_ECC DB and RDM_Finance DB.    */
    /*	LAKE_SAP_ECC:   [dbo].[SETNODE]                 RDM_Finance:    [raw].[SETNODE]                					        */
    /*	                [dbo].[SETLEAF]    								[raw].[SETLEAF]							                */
    /*	                [dbo].[CSKS]    								[raw].[CSKS]	(Cost Center Master Data)				*/
    /*	                    																	                                */
    /*	                    																	                                */
    /*	                    																	                                */
    /*	                    											[dbo].[Process_Log]						                */
    /*	                    											[dbo].[Process_Log_Steps]				                */
    /****************************************************************************************************************************/
    /*	PARAMETERS:     There are no Parameters Required to execute the procedure.							                    */
    /*	NOTE            Make sure to update the Parameters used for the process Log.        									*/
    /*	                (@ProcessName, @ProcessDesc, @StartStep, @TotalSteps) The rest of the parameters are calculated.   		*/
    /*	                    																	                                */
    /*==========================================================================================================================*/
    /*	MODIFICATION HISTORY:																	                                */
    /*	Date		|	Developer			|	Description											                            */
    /* ------------ |----------------------	|-----------------------------------------------------------------------------------*/
    /* 2026-05-27	|	Robin Perotti		|	Initial creation.									                            */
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
            select  @Start          =   getdate()                          ,@RowsInserted   =   0                       
                   ,@Name           =   'exec [raw].[Load_Cost_Center]'    ,@RowsUpdated    =   0                      
                   ,@Desc           =   'Execute SQL Script.'              ,@RowsDeleted    =   0   
                   ,@StepName       =   ''                                 ,@Status         =   1   
                   ,@StepDesc       =   ''                                 ,@User           =   user_name()                              
                                                                      
            -- Insert Process Log Entry
            exec [raw].[Insert_Process_Log] @Name, @Desc, @Start, @LastStep, @StartStep, @User, @ProcessID output


    /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ =========== @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */


    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 1 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Temp Tables',
            @StepDesc       =   'Delete Temp Table if They exist. ',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate()

                              /* ---------- ROOTS (explicit schema + trimmed) ---------- */
                              if object_id('tempdb..#roots') is not null drop table #roots;
          
                              -- Create Temp Table
                              set @StepDesc     = @StepDesc     + ' Create New Tep Table #roots with correct structure. '
                              set @StepComment  = @StepComment  + ' SETNODE.'

                              create table #roots   (
                                        MANDT       varchar(10)     not null,
                                        GROUP_NODE  varchar(256)    not null
                                                    )

                              -- Insert SETNODE Rows into Temp Table.
                              insert into   #roots
                                            (MANDT, GROUP_NODE)
                              select distinct
                                            cast(n.MANDT as varchar(10)),
                                            rtrim(ltrim(cast(n.SETNAME as varchar(256))))
                              from          [raw].[SETNODE] n
                              where         n.SETCLASS      = @SetClass 
                                and         n.SUBCLASS      = @SubClass
                                and         (@SetName is null or n.SETNAME = @SetName)
            
                                -- Set Inserted Rowcount
                                select @RowsInserted = @RowsInserted + @@rowcount 

                                -- Insert SETLEAF Rows into Temp Table.
                                insert into     #roots
                                                (MANDT, GROUP_NODE)
                                select distinct
                                                cast(l.MANDT as varchar(10)),
                                                rtrim(ltrim(cast(l.SETNAME as varchar(256))))
                                from            [raw].[SETLEAF] l
                                where           l.SETCLASS      = @SetClass 
                                  and           l.SUBCLASS      = @SubClass
                                  and           (@SetName is null or l.SETNAME = @SetName)
                                  and not exists (  select  1 
                                                    from    #roots r
                                                    where   r.MANDT         =   cast(l.MANDT as varchar(10))
                                                      and   r.GROUP_NODE    =   rtrim(ltrim(cast(l.SETNAME as varchar(256))))
                                                  )

            -- Set Inserted Rowcount and Descriptions
            select  @RowsInserted = @RowsInserted + @@rowcount
            set     @StepDesc     = @StepDesc     + ' Add in details from SETLEAF. '
            set     @StepComment  = @StepComment  + ' SETLEAF '
            set     @End          = getdate()

            -- Insert Step Row
            exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                  @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep                                                  



    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 2 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Cost Center Heirarchy ',
            @StepDesc       =   'Delete Temp Table if They exist. ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1


                          /* ---------- EDGES (explicit schema + trimmed) ---------- */
                          if object_id('tempdb..#edges') is not null drop table #edges;
                          create table #edges(
                              MANDT   varchar(10)  not null,
                              PARENT  varchar(256) not null,
                              CHILD   varchar(256) not null
                          );

                          insert into #edges
                                    (MANDT, PARENT, CHILD)
                          select distinct
                                    cast(e.MANDT as varchar(10)),
                                    rtrim(ltrim(cast(e.SETNAME    as varchar(256)))),
                                    rtrim(ltrim(cast(e.SUBSETNAME as varchar(256))))
                          from      [raw].[SETNODE] e
                          where     e.SETCLASS  =   @SetClass 
                            and     e.SUBCLASS  =   @SubClass;

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' Created Table #Edges and inserted from SETNODE. '
          set       @StepComment    =   @StepComment    +   ' SETNODE '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep  

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 3 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Cost Center Heirarchy Levels ',
            @StepDesc       =   'Initiate Cursor to Build Heirarchy. ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1


                              /* ---------- HIERARCHY via recursive CTE (types aligned) ---------- */
                              ;with H as (
                                -- anchor
                                        select  r.MANDT,
                                                PARENT      = cast(null as varchar(256)),
                                                GROUP_NODE  = r.GROUP_NODE,
                                                [LEVEL]     = cast(1 as int)
                                        from    #roots r
                                        union all
                                        -- recursive
                                        selecT  h.MANDT,
                                                PARENT      = cast(e.PARENT as varchar(256)),
                                                GROUP_NODE  = cast(e.CHILD  as varchar(256)),
                                                [LEVEL]     = h.[LEVEL] + 1
                                        from    H
                                        join    #edges e
                                          on    e.MANDT = h.MANDT
                                         and    e.PARENT = h.GROUP_NODE
                                      )
                                      select    h.MANDT, h.PARENT, h.GROUP_NODE, h.[LEVEL]
                                      into      #hier
                                      from      H
                                      option    (MAXRECURSION 32767);

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' Created Table #Edges and inserted from SETNODE. '
          set       @StepComment    =   @StepComment    +   ' SETNODE '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep  


    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 4 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */

    -- Set Step Details
    select  @StepName       =   'Create LEAF rules',
            @StepDesc       =   ' LEAF RULES (group -> CC specs) ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1


                          /* ---------- LEAF RULES (group -> CC specs) ---------- */
                          if object_id('tempdb..#leaf_rules') is not null drop table #leaf_rules;
                          create table #leaf_rules(
                              MANDT      varchar(10)  not null,
                              GROUP_NODE varchar(256) not null,
                              VALOPTION  varchar(10)  null,
                              VALFROM    varchar(40)  null,
                              VALTO      varchar(40)  null
                          );

                          insert into       #leaf_rules
                                            (MANDT, GROUP_NODE, VALOPTION, VALFROM, VALTO)
                          select distinct   cast(l.MANDT as varchar(10)),
                                            rtrim(ltrim(cast(l.SETNAME as varchar(256)))),
                                            cast(l.VALOPTION as varchar(10)),
                                            cast(l.VALFROM   as varchar(40)),
                                            cast(l.VALTO     as varchar(40))
                          from              SETLEAF l
                          join              #hier h
                            on              h.MANDT = cast(l.MANDT as varchar(10))
                           and              h.GROUP_NODE = rtrim(ltrim(cast(l.SETNAME as varchar(256))))
                          where             l.SETCLASS = @SetClass AND l.SUBCLASS = @SubClass;

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' Insetr SETLEAF Rules into #leaf_rules '
          set       @StepComment    =   @StepComment    +   ' SETLEAF - #leaf_rules '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 5 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */

    -- Set Step Details
    select  @StepName       =   ' Create Prefilter ',
            @StepDesc       =   ' CSKS PREFILTER (bring BUKRS) ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1  


                  /* ---------- CSKS PREFILTER (bring BUKRS) ---------- */
                  if object_id('tempdb..#c') is not null drop table #c;
                  create table #c(
                      MANDT varchar(10)  not null,
                      KOKRS varchar(10)  not null,
                      BUKRS varchar(10)  not null,
                      KOSTL varchar(40)  not null
                  );

                  insert into   #c
                                (MANDT, KOKRS, BUKRS, KOSTL)
                  select        cast(c.MANDT as varchar(10)),
                                cast(c.KOKRS as varchar(10)),
                                cast(c.BUKRS as varchar(10)),
                                cast(c.KOSTL as varchar(40))
                  from          [raw].[CSKS] c
                  where         c.KOKRS     =   @ControllingArea;

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' Insetr SETLEAF Rules into #c '
          set       @StepComment    =   @StepComment    +   ' CSKS - #c '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 6 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */

    -- Set Step Details
    select  @StepName       =   ' EXPAND LEAVES ',
            @StepDesc       =   ' EXPAND LEAVES: EQ (single values) ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1  


                              /* ---------- EXPAND LEAVES: EQ (single values) ---------- */
                              if object_id('tempdb..#cc_eq') is not null drop table #cc_eq;
                              create table #cc_eq(
                                                    MANDT       varchar(10)  not null,
                                                    PARENT      varchar(256) not null,
                                                    GROUP_NODE  varchar(256) not null,
                                                    COST_CENTER varchar(40)  not null,
                                                    BUKRS       varchar(10)  null
                                                 );

                              insert into   #cc_eq
                                            (MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
                              select        lr.MANDT,
                                            lr.GROUP_NODE,
                                            lr.GROUP_NODE,
                                            cast(lr.VALFROM as varchar(40)),
                                            c.BUKRS
                              from          #leaf_rules lr
                              left join     #c c
                                 on         c.MANDT         =   lr.MANDT
                                and         c.KOSTL         =   lr.VALFROM
                              where         lr.VALOPTION    =   'EQ' 
                                and         lr.VALFROM      is not null;

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' EXPAND LEAVES: EQ (single values) - #cc_eq '
          set       @StepComment    =   @StepComment    +   ' CSKS - #cc_eq '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 7 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */

    -- Set Step Details
    select  @StepName       =   ' EXPAND LEAVES ',
            @StepDesc       =   ' EXPAND LEAVES: ranges (join to CSKS) ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1  

                              /* ---------- EXPAND LEAVES: ranges (join to CSKS) ---------- */
                              if object_id('tempdb..#cc_rg') is not null drop table #cc_rg;
                              create table #cc_rg(
                                                MANDT       varchar(10)  not null,
                                                PARENT      varchar(256) not null,
                                                GROUP_NODE  varchar(256) not null,
                                                COST_CENTER varchar(40)  not null,
                                                BUKRS       varchar(10)  not null
                                                 );

                              insert into   #cc_rg
                                            (MANDT, PARENT, GROUP_NODE, COST_CENTER, BUKRS)
                              select        lr.MANDT,
                                            lr.GROUP_NODE,
                                            lr.GROUP_NODE,
                                            c.KOSTL,
                                            c.BUKRS
                              from          #leaf_rules lr
                              join          #c c
                                 on         c.MANDT         =   lr.MANDT
                                and         c.KOSTL         >=  lr.VALFROM
                                and         c.KOSTL         <=  lr.VALTO
                              where         lr.VALOPTION    in ('BT','GE','LE','NB','NE','BTI','BTO')
                                 or         (lr.VALOPTION is null and lr.VALFROM is not null and lr.VALTO is not null);

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' ranges (join to CSKS) - #cc_rg '
          set       @StepComment    =   @StepComment    +   ' CSKS - #cc_rg '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 


    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 8 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */

    -- Set Step Details
    select  @StepName       =   ' FINAL UNION ',
            @StepDesc       =   ' FINAL UNION (groups + cost-center leaves with BUKRS) ',
            @StepComment    =   '',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate(),
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1  


                              /* ---------- FINAL UNION (groups + cost-center leaves with BUKRS) ---------- */
                              if object_id('tempdb..#out') is not null drop table #out;
                              create table #out(
                                  MANDT            varchar(10),
                                  BUKRS            varchar(10) NULL,
                                  Parent           varchar(256),
                                  GROUP_NODE       varchar(256),
                                  COST_CENTER      varchar(40) NULL,
                                  [LEVEL]          int NULL,
                                  CONTROLLING_AREA varchar(10)
                              );

                              insert into   #out
                                            (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
                              select        h.MANDT,
                                            null       as BUKRS,
                                            h.PARENT,
                                            h.GROUP_NODE,
                                            null       as COST_CENTER,
                                            h.[LEVEL],
                                            @ControllingArea
                              from          #hier h;

                              -- Set Inserted Row Count
                              select    @RowsInserted   =   @RowsInserted   +   @@rowcount

                              insert into   #out
                                            (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
                              select        e.MANDT,
                                            e.BUKRS,
                                            e.PARENT,
                                            e.GROUP_NODE,
                                            e.COST_CENTER,
                                            null        as [LEVEL],
                                            @ControllingArea
                              from          #cc_eq e;

                              -- Set Inserted Row Count
                              select    @RowsInserted   =   @RowsInserted   +   @@rowcount

                              insert into   #out
                                            (MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA)
                              select        r.MANDT,
                                            r.BUKRS,
                                            r.PARENT,
                                            r.GROUP_NODE,
                                            r.COST_CENTER,
                                            null        as [LEVEL],
                                            @ControllingArea
                              from          #cc_rg r;

          -- Set Step Details.
          set       @StepDesc       =   @StepDesc       +   ' ranges (join to CSKS) - #cc_rg '
          set       @StepComment    =   @StepComment    +   ' CSKS - #out '
          select    @RowsInserted   =   @RowsInserted   +   @@rowcount 
          set       @End            =   getdate()

          -- Insert Step Row
          exec [raw].[Insert_Process_Log_Steps] @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 9 >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */

          /* ---------- RESULT ---------- */
          insert into		[raw].[CostCenter]
				            (Mandt, Parent, Group_Node, Cost_Center, [Level], Controlling_Area)
          select distinct   MANDT, BUKRS, Parent, GROUP_NODE, COST_CENTER, [LEVEL], CONTROLLING_AREA
          from              #out
          where             GROUP_NODE is not null or COST_CENTER is not null
          order by          CONTROLLING_AREA, GROUP_NODE, [LEVEL] desc, COST_CENTER;

  -- Set Final Parameters
  set   @End        =   getdate()

  -- Complete the Process
  exec [raw].[Update_Process_Log] @ProcessID, @End, @RowsInserted, @RowsUpdated, @RowsDeleted

end
go


