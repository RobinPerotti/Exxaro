set ansi_nulls on
go
set quoted_identifier on
go

create PROCEDURE [staging].[Construct_Cost_Element_Heirarchy]
  @SetName         varchar(256) = NULL,   -- NULL = all roots; else one
  @SetClass        varchar(10)  = '0102',			
  @SubClass        varchar(10)  = 'ISCO',			
  @ControllingArea varchar(10)  = 'ISCO'			
as
begin
  set nocount on;

    /****************************************************************************************************************************/
    /*	NAME:       staging.Construct_Cost_Element_Heirarchy    													            */
    /*	PURPOSE:	Construct Cost Element Heirarchy Levels and return data for staging.CE_Heirarchy.                           */
    /****************************************************************************************************************************/
    /*	AUTHOR:          Robin Perotti															                                */
    /*	CREATED:         2026-06-19																                                */
    /****************************************************************************************************************************/
    /*	DEPENDENCIES:   SAP Data which is loaded on Prod Server (ent-prd-ssv-001) in the LAKE_SAP_ECC DB and RDM_Finance DB.    */
    /*	LAKE_SAP_ECC:   [dbo].[SETNODE]             RDM_Finance:    [staging].[SETNODE]                					        */
    /*	                [dbo].[SETLEAF]    						    [staging].[SETLEAF]							                */
    /*	                [dbo].[CSKS]    						    [staging].[CSKS]	(Cost Element Master Data)			    */
    /*	                    															                                        */
    /*	                    									    [dbo].[Process_Log]						                    */
    /*	                    									    [dbo].[Process_Log_Steps]				                    */
    /****************************************************************************************************************************/             
    /*	PARAMETERS:     No Parameters Required. 							                                                    */             
    /*	                                  	                                                                                    */
    /*	USAGE:          exec [staging].[Construct_Cost_Element_Heirarchy]                                                        */ 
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
                   ,@Name           =   'exec [staging].[Construct_Cost_Element_Heirarchy]'     ,@RowsUpdated    =   0                      
                   ,@Desc           =   'Execute SQL Script.'                                   ,@RowsDeleted    =   0   
                   ,@StepName       =   ''                                                      ,@Status         =   1   
                   ,@StepDesc       =   ''                                                      ,@User           =   user_name()                              
                                                                      
    --      Insert Process Log Entry
    exec    [staging].[Insert_Process_Log] @Name, @Desc, @Start, @LastStep, @StartStep, @User, @ProcessID output


    /* @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ =========== @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@ */

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 1 - ROOTS (explicit schema + trimmed) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Cost Element Groups',
            @StepDesc       =   'ROOTS (explicit schema + trimmed)',
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate()

            -- Delete Temp Table if Exists
            if object_id(N'tempdb..#LT_ROOT') is not null
	        drop table #LT_ROOT
            
                    -- Insert into #LT_ROOT
                    select distinct     MANDT as MANDT, 
                                        null as PARENT, 
                                        SETNAME as GROUP_NODE,
                                        null as COST_ELEMENT, 
                                        1 as [LEVEL], 
                                        @ControllingArea as CONTROLLING_AREA
                    into                #LT_ROOT
                    from                [staging].[SETNODE]
                    where               SETCLASS        =   @SetClass 
                      and               SUBCLASS        =   @SubClass 

                    -- Set Step Process Parameters
                    set                 @StepDesc       =   @StepDesc + char(13) + char(10) +  ' #LT_ROOT from SETNODE '
                    set                 @StepComment    =   @StepComment + char(13) + char(10) +  ' SETNODE '
                    set                 @End            =   getdate()
                    select              @RowsInserted   =   @RowsInserted + @@rowcount 

    --      Insert Process Log Step Entry
    exec    [staging].[Insert_Process_Log_Steps]    @ProcessID, @StepName, @StepDesc, @StepComment, @Status, @Start, @End, 
                                                    @RowsInserted, @RowsUpdated, @RowsDeleted, @StartStep 

    /* <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<  STEP 2 - ROOTS (explicit schema + trimmed) >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>> */
    -- Set Step Details
    select  @StepName       =   'Create Unique Cost Element Clustered Index ',
            @StepDesc       =   'Cost Element - EDGES (explicit schema + trimmed)',
            @RowsInserted   =   0,
            @StartStep      =   @StartStep + 1,
            @Status         =   3,                       -- 0 - Not Started, 1 - In Progress, 3 - Completed
            @Start          =   getdate() 
 
        -- Drop Temp Table if it exists.

/*inacase for a group node, there is no subgroup, then it will not be in SETNODE, but only in SETLEAF*/
IF OBJECT_ID(N'tempdb..#LT_ROOT2') IS NOT NULL
	DROP TABLE #LT_ROOT2
SELECT DISTINCT MANDT AS MANDT, NULL AS PARENT, SETNAME AS GROUP_NODE,
NULL AS COST_ELEMENT, 1 AS LEVEL, @ControllingArea AS CONTROLLING_AREA
INTO #LT_ROOT2 
--Select *
FROM [staging].[SETLEAF]
WHERE SETCLASS = @SetClass and SUBCLASS = @SubClass --and SETNAME = 'GG-SHE';
 
  IF OBJECT_ID(N'tempdb..#LT_HIERARCHY') IS NOT NULL
	DROP TABLE #LT_HIERARCHY

	CREATE TABLE #LT_HIERARCHY
	(
	 MANDT VARCHAR(256), PARENT VARCHAR(256), GROUP_NODE VARCHAR(256),
	 COST_ELEMENT VARCHAR(256), [LEVEL] VARCHAR(256),
CONTROLLING_AREA VARCHAR(256)
)

--IF OBJECT_ID(N'tempdb..#LT_HIERARCHY') IS NOT NULL
	--DROP TABLE #LT_HIERARCHY
	insert into #LT_HIERARCHY
	select * FROM (
SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL,
CONTROLLING_AREA from #LT_ROOT
UNION
SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA from
#LT_ROOT2
) SubQ

Declare @Lev int = 1, @NUM int = 0
while (1 = 1 )
Begin

--Declare @Lev int = 1, @NUM int = 0

IF OBJECT_ID(N'tempdb..#LT_HIERARCHY_TMP') IS NOT NULL
	DROP TABLE #LT_HIERARCHY_TMP
 SELECT part.MANDT AS MANDT, part.SETNAME AS PARENT,
part.SUBSETNAME AS GROUP_NODE, NULL AS COST_ELEMENT, @Lev + 1 AS LEVEL, @ControllingArea
AS CONTROLLING_AREA into #LT_HIERARCHY_TMP
FROM #LT_HIERARCHY as main inner join [staging].[SETNODE] as part ON (part.MANDT = main.MANDT and
main.GROUP_NODE = part.SETNAME)
WHERE part.SETCLASS = @SetClass and part.SUBCLASS = @SubClass and main.LEVEL = @Lev;

--Select * from #LT_HIERARCHY_TMP
 
SET @NUM = (Select Count(*) FROM #LT_HIERARCHY_TMP);
 
if @NUM = 0 
Begin
 break;
 end;
 
 


IF OBJECT_ID(N'tempdb..#LT_HIERARCHY2') IS NOT NULL
	DROP TABLE #LT_HIERARCHY2

	CREATE TABLE #LT_HIERARCHY2
	(
	 MANDT VARCHAR(256), PARENT VARCHAR(256), GROUP_NODE VARCHAR(256),
	 COST_ELEMENT VARCHAR(256), [LEVEL] VARCHAR(256),
CONTROLLING_AREA VARCHAR(256)
)
INSERT INTO #LT_HIERARCHY2
SELECT *  FROM (
SELECT MANDT, CAST(PARENT  as varchar) PARENT, GROUP_NODE, COST_ELEMENT, [LEVEL],
CONTROLLING_AREA from #LT_HIERARCHY
UNION
SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT, [LEVEL], CONTROLLING_AREA from
#LT_HIERARCHY_TMP
)SUBQ

TRUNCATE TABLE #LT_HIERARCHY;

insert into #LT_HIERARCHY
Select MANDT, 
		cast(PARENT as varchar(256)) PARENT, 
		cast(GROUP_NODE as varchar(256)) GROUP_NODE, 
		cast(COST_ELEMENT as varchar(256)) COST_ELEMENT, 
		[LEVEL], 
		cast(CONTROLLING_AREA as varchar(256)) CONTROLLING_AREA 
		--into #LT_HIERARCHY
	from #LT_HIERARCHY2
 
SET @LEV = @LEV + 1;
end;

IF OBJECT_ID(N'tempdb..#LT_CC_TMP') IS NOT NULL
		DROP TABLE #LT_CC_TMP
SELECT CC.MANDT AS MANDT, CC.SETNAME AS PARENT, NULL AS GROUP_NODE,
CC.VALOPTION AS VALOPTION, CC.VALFROM as VALFROM, CC.VALTO as VALTO, CC_gr.[LEVEL] + 1 AS LEVEL, @ControllingArea AS CONTROLLING_AREA
INTO #LT_CC_TMP
FROM #LT_HIERARCHY as CC_gr inner join [staging].[SETLEAF] as CC ON (CC.MANDT = CC_gr.MANDT and
CC_gr.GROUP_NODE = CC.SETNAME) 
WHERE CC.SETCLASS = @SetClass and CC.SUBCLASS = @SubClass

--Select * from #LT_CC_TMP

IF OBJECT_ID(N'tempdb..#LT_CC') IS NOT NULL
		DROP TABLE #LT_CC
SELECT MANDT, PARENT, GROUP_NODE, VALFROM AS COST_ELEMENT, LEVEL,
CONTROLLING_AREA
INTO #LT_CC
FROM #LT_CC_TMP;
 

 IF OBJECT_ID(N'tempdb..#LT_CC_TMP2') IS NOT NULL
		DROP TABLE #LT_CC_TMP2
SELECT CC.MANDT AS MANDT, CC.PARENT AS PARENT, CC.GROUP_NODE
AS GROUP_NODE, CSKA.KSTAR AS COST_ELEMENT, CC.LEVEL AS LEVEL, @ControllingArea AS
CONTROLLING_AREA
into #LT_CC_TMP2
FROM #LT_CC_TMP as CC inner join [staging].[CSKA] as CSKA ON (CSKA.MANDT = CC.MANDT and CSKA.KSTAR
>= CC.VALFROM and CSKA.KSTAR <= CC.VALTO)
WHERE CSKA.KTOPL = @ControllingArea;

--Select * from #LT_CC_TMP2
 
 
 IF OBJECT_ID(N'tempdb..#LT_CC2') IS NOT NULL
		DROP TABLE #LT_CC2
SELECT * INTO #LT_CC2 FROM (
SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA
from #LT_CC
UNION
SELECT MANDT, PARENT, GROUP_NODE, COST_ELEMENT, LEVEL, CONTROLLING_AREA from
#LT_CC_TMP2
)SUBQ

 IF OBJECT_ID(N'tempdb..#var_out') IS NOT NULL
		DROP TABLE #var_out

Select * into #var_out From(
SELECT MANDT, CAst(PARENT as varchar) Parent, CAst(GROUP_NODE  as varchar) GROUP_NODE, Cast(COST_ELEMENT as varchar) COST_ELEMENT, LEVEL, CONTROLLING_AREA
from #LT_HIERARCHY2
UNION
SELECT MANDT, CAst(PARENT as varchar) Parent, CAst(GROUP_NODE  as varchar) GROUP_NODE, Cast(COST_ELEMENT as varchar) COST_ELEMENT, LEVEL, CONTROLLING_AREA from
#LT_CC2
) Subq

--End

--TRUNCATE TABLE CE_HIERARCHY

--insert into CE_HIERARCHY
Select * from #var_out 
--where GROUP_NODE is not null
order by [Level]

--SELECT * FROM CE_HIERARCHY

END
