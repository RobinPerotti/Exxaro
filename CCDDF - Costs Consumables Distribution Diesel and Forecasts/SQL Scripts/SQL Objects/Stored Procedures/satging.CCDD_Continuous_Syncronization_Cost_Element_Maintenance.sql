			

create procedure [staging].[CCDD_Continuous_Syncronization_Cost_Element_Maintenance]
as
begin

   /* ***************************************************************************************************************************** */
   /* NAME:             staging.CCDD_Continuous_Syncronization_Cost_Element_Maintenance															*/
   /* PURPOSE:          Check Staging Data has matching records in the related Dimension Tables.                                    */
   /* ***************************************************************************************************************************** */
   /* AUTHOR:           Robin Perotti																	                                             */
   /* CREATED:          2026-11-12																		                                             */
   /* ***************************************************************************************************************************** */
   /* DEPENDENCIES:                                                                                                                 */
	/*	[staging].[COBK]	[staging].[COEJ]	[staging].[COEP]	[staging].[COSP]	[staging].[COSS]	[staging].[COVP]							*/
	/*	[staging].[CSKA]	[staging].[CSKB]	[staging].[CSKS]	[staging].[CSKT]	[staging].[CSKU]													*/
   /* ***************************************************************************************************************************** */
   /* PARAMETERS:       None																																			*/
   /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
   /* USAGE:            exec staging.CCDD_Continuous_Syncronization_Cost_Element_Maintenance														*/
   /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
   /* MODIFICATION HISTORY:																			                                                */
   /* Date			      |	Developer				        |   Description										                                 */
   /* ----------------- | ----------------------------  |   ----------------------------------------------------------------------- */
   /* 2026-11-12	      | Robin Perotti			        |   Initial creation.								                                 */
   /* ***************************************************************************************************************************** */
   	

    set nocount on;
         -- Depending on the Source Table, only the required Dimensions will be Maintained.
   /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ DECLARE PARAMETERS FOR PROCESS ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
         -- Declare Parameters for Process Log
         declare  @ProcessName         nvarchar(256)  =	'Initiate Process For Cost ELement Dimension Maintenance'	
                 ,@ProcessDetail       nvarchar(4000) =	'Check the Cost Element Dimension on the Fact Table supplied and confirm that the records exist in the dim Tables. If the Record does not exist it will be inserted.'
                 ,@StepName            nvarchar(256)
                 ,@StepDetail          nvarchar(max)
                 ,@UserName            nvarchar(200)  =  current_user   ,@Comment   nvarchar(200)  =  ''
                 ,@ProcessStart        datetime       =  getdate()      ,@StepStart datetime       =  null
                 ,@ProcessEnd          datetime       =  null           ,@StepEnd   datetime       =  null     
                 ,@StartStepNo         int            =  1              ,@StepNo    int            =  0			
			        ,@RowsIns             int            =  0              ,@RowsDel   int            =  0           ,@RowsUpd   int =   0
                 ,@StatusID            int            =  1   --  0 - Inactive, 1 - In Progress, 2 - Failed, 3 - Successfull, -9 - Maintenance Completed
                 -- Output from creation of Process/Step - used to Create/Update/End Step/Process
                 ,@ProcessLogID        int            =  0              
                 ,@ProcessLogStepID    int            =  0           
                 ,@SourceTablesID      bigint

              --  Create New Process
               exec     [dbo].[ProcessLog_Save] @ProcessName, @ProcessDetail, @ProcessStart, @StartStepNo, @UserName, @ProcessLogID output

									
    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ COST ELEMENT MASTER DATA ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
			begin
			/* COST ELEMENTNMASTER DATA */

				-- Set Details for First Step
				select	@StepName      =  'Cost ELement Master Data Maintenance',
							@StepDetail    =  'Check for New Cost Elements Added, Changed Existing Elements and Build Cost Element Heirarchy.',
							@Comment       =  '',
							@StatusID      =  1,    -- In Progress
							@StepStart		=  getdate(),
							@StepEnd			=  null,
							@RowsIns			=  0,
							@RowsUpd			=  0,
							@RowsDel		   =  0,
							@StepNo			=  @StepNo + 1

				set		@Comment			=	concat('Step No ',cast(@StepNo as nvarchar(2)), ' - Started')
				set		@Comment			=	@Comment + char(13) + char(10) + ''
				-- Create Log Step
				exec		[dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDetail, @Comment, @StatusID, @StepStart, @StepEnd   
																					,@RowsIns, @RowsUpd, @RowsDel, @StepNo, @ProcessLogStepID output

									-- Drop Temp Table if it Exists
									drop table if exists #U

									create table #U		(
											[KSTAR]			nvarchar(10) not null,
											[LTEXT]			nvarchar(100) not null
																)
					
											-- Insert Master Records into Temp Table
											insert into #U
															([KSTAR], [LTEXT])
											select		[KSTAR], [LTEXT]
											from			[staging].[CSKU] (nolock) [U]
											where			[SPRAS]	=	'E'
											and			[KTOPL]	=	'ISCO'

											select @RowsIns		=	@RowsIns	+	@@rowcount;

						-- Update Changed Descriptions
						update		[CE]
						set			[CostElementName]	=	[LTEXT]
						from			[dim].[CostElement] [CE]
						inner join	#U [U]
							on			[CE].[CostElementCode] = [U].[KSTAR]
						where			[CostElementName]	<>	[LTEXT]

						select @RowsUpd	=	@RowsUpd	+	@@rowcount;

						-- Insert New Cost Elements
						insert into			[dim].[CostElement]
												([CostElementCode], 
												[CostElementName],
												[CE_Node],
												[ExistInCSKU],
												[LoadDate])
						select				[KSTAR], 
												[LTEXT],
												[KSTAR],
												1				[ExistInCSKU],
												getdate()	[LoadDateTime]		
						from					#U [U]
						left outer join	[dim].[CostElement] [CE]
							on					[U].[KSTAR] = [CE].[CostElementCode]
						where					[CE].[CostElementCode] is null

						select	@RowsIns		=	@RowsIns	+	@@rowcount;

				/* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
				-- Coomplete Current Log Step
				select	@StatusID	=	3,    -- Complete
							@StepEnd		=  getdate(),
							@Comment		=	@Comment + ' Step No ' + cast(@StepNo as nvarchar(2)) + ' Completed Successfully.'

				exec		[dbo].[ProcessLogStep_Update] @ProcessLogStepID, @StatusID, @StepEnd, @RowsIns, @RowsUpd, @RowsDel, @Comment

			/* COST ELEMENTNMASTER DATA */
			end
		
    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ COST ELEMENT BUILD AND UPDATE HEIRARCHY ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
			begin
			/* COST ELEMENT HEIRARCHY */

				-- Set Details for First Step
				select	@StepName      =  'Cost ELement Heirarchy Maintenance',
							@StepDetail    =  'Build Cost Element Heirarchy and update [dim].[CostCentre] with latest information.',
							@Comment       =  '',
							@StatusID      =  1,    -- In Progress
							@StepStart		=  getdate(),
							@StepEnd			=  null,
							@RowsIns			=  0,
							@RowsUpd			=  0,
							@RowsDel		   =  0,
							@StepNo			=  @StepNo + 1

				set		@Comment			=	concat('Step No ',cast(@StepNo as nvarchar(2)), ' - Started')
				set		@Comment			=	@Comment + char(13) + char(10) + ''
				-- Create Log Step
				exec		[dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDetail, @Comment, @StatusID, @StepStart, @StepEnd   
																					,@RowsIns, @RowsUpd, @RowsDel, @StepNo, @ProcessLogStepID output
						
						-- Count Rows Deleted from Last Heirarchy Build
						select	@RowsDel		=	@RowsDel + count(1)
						from		[staging].[CostElement_Hierarchy] (nolock)

						-- First Rebuild the Cost Element Heirarchy and update the Cost Element Dimension
						truncate table	[staging].[CostElement_Hierarchy]
			
						exec [staging].[Construct_CostElement_Hierarchy]

						-- Count Rows Inserted for New Heirarchy Build
						select	@RowsIns		=	@RowsIns + count(1)
						from		[staging].[CostElement_Hierarchy] (nolock)

										-- Update Master Records with Level 1 Heirarchy
										update			[CE]
										set				[CE_Node]					=		[H].[LevelNode]
														  ,[CE_Level1]					=		[H].[CE_L1]
														  ,[CE_Level1_Name]			=		[H].[CE_L1_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L1],'')	<>		''
										  and				isnull([CE].[CE_Level1],'')	<> 	isnull([H].[CE_L1],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 2 Heirarchy
										update			[CE]
										set				[CE_Level2]					=		[H].[CE_L2]
														  ,[CE_Level2_Name]			=		[H].[CE_L2_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L2],'')	<>		''
										  and				isnull([CE].[CE_Level2],'')	<> 	isnull([H].[CE_L2],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 3 Heirarchy
										update			[CE]
										set				[CE_Level3]					=		[H].[CE_L3]
														  ,[CE_Level3_Name]			=		[H].[CE_L3_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L3],'')	<>		''
										  and				isnull([CE].[CE_Level3],'')	<> 	isnull([H].[CE_L3],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 4 Heirarchy
										update			[CE]
										set				[CE_Level4]					=		[H].[CE_L4]
														  ,[CE_Level4_Name]			=		[H].[CE_L4_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L4],'')	<>		''
										  and				isnull([CE].[CE_Level4],'')	<> 	isnull([H].[CE_L4],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 5 Heirarchy
										update			[CE]
										set				[CE_Level5]					=		[H].[CE_L5]
														  ,[CE_Level5_Name]			=		[H].[CE_L5_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L5],'')	<>		''
										  and				isnull([CE].[CE_Level5],'')	<> 	isnull([H].[CE_L5],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 6 Heirarchy
										update			[CE]
										set				[CE_Level6]					=		[H].[CE_L6]
														  ,[CE_Level6_Name]			=		[H].[CE_L6_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L6],'')	<>		''
										  and				isnull([CE].[CE_Level6],'')	<> 	isnull([H].[CE_L6],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 7 Heirarchy
										update			[CE]
										set				[CE_Level7]					=		[H].[CE_L7]
														  ,[CE_Level7_Name]			=		[H].[CE_L7_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L7],'')	<>		''
										  and				isnull([CE].[CE_Level7],'')	<> 	isnull([H].[CE_L7],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 8 Heirarchy
										update			[CE]
										set				[CE_Level8]					=		[H].[CE_L8]
														  ,[CE_Level8_Name]			=		[H].[CE_L8_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L8],'')	<>		''
										  and				isnull([CE].[CE_Level8],'')	<> 	isnull([H].[CE_L8],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 9 Heirarchy
										update			[CE]
										set				[CE_Level9]					=		[H].[CE_L9]
														  ,[CE_Level9_Name]			=		[H].[CE_L9_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L9],'')	<>		''
										  and				isnull([CE].[CE_Level9],'')	<> 	isnull([H].[CE_L9],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 10 Heirarchy
										update			[CE]
										set				[CE_Level10]				=		[H].[CE_L10]
														  ,[CE_Level10_Name]			=		[H].[CE_L10_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L10],'')	<>		''
										  and				isnull([CE].[CE_Level10],'')	<> 	isnull([H].[CE_L10],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

										-- Update Master Records with Level 11 Heirarchy
										update			[CE]
										set				[CE_Level11]				=		[H].[CE_L11]
														  ,[CE_Level11_Name]			=		[H].[CE_L11_Name]
										from				[dim].[CostElement] [CE]
										inner join		[staging].[CostElement_Hierarchy] [H]
											on				[CE].[CostElementCode]	=		[H].[LevelNode]
										where				isnull([H].[CE_L11],'')	<>		''
										  and				isnull([CE].[CE_Level11],'')	<> 	isnull([H].[CE_L11],'')
										
										select @RowsUpd	=	@RowsUpd	+	@@rowcount;

				/* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
				-- Coomplete CUrrent Log Step
				select	@StatusID	=	3,    -- Complete
							@StepEnd		=  getdate(),
							@Comment		=	@Comment + ' Step No ' + cast(@StepNo as nvarchar(2)) + ' Completed Successfully.'

				exec		[dbo].[ProcessLogStep_Update] @ProcessLogStepID, @StatusID, @StepEnd, @RowsIns, @RowsUpd, @RowsDel, @Comment

			/* COST ELEMENT HEIRARCHY */
			end

    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ COST ELEMENT RECORDS FROM TRANSACTIONAL DATA ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
			begin
			/* COST ELEMENT DATA FROM TRANSACTIONAL DATA */

				-- Set Details for Next Step
				select	@StepName      =  'Cost ELement Transactional Check',
							@StepDetail    =  'Get Cost Elements used on Transactional Data and Ensure the Records Exist in the Master Tables.',
							@Comment       =  '',
							@StatusID      =  1,    -- In Progress
							@StepStart		=  getdate(),
							@StepEnd			=  null,
							@RowsIns			=  0,
							@RowsUpd			=  0,
							@RowsDel		   =  0,
							@StepNo			=  @StepNo + 1

				set		@Comment			=	concat('Step No ',cast(@StepNo as nvarchar(2)), ' - Started')
				set		@Comment			=	@Comment + char(13) + char(10) + ''
				-- Create Log Step
				exec		[dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDetail, @Comment, @StatusID, @StepStart, @StepEnd   
																					,@RowsIns, @RowsUpd, @RowsDel, @StepNo, @ProcessLogStepID output

						drop table if exists #CE

						create table	#CE	(
								[KSTAR]					nvarchar(10)		null,
								[SourceTable]			nvarchar(255)		null,
								[RecordCount]			int					default 0
													)
											
									/* COST ELEMENTS FROM ACTUAL COSTS */
											insert into #CE
															([KSTAR], [SourceTable], [RecordCount])
											select		[EP].[KSTAR], 
															'COEP' [SourceTable], 
															count(*) [RecordCount]
											from			[staging].[COEP] (nolock) [EP]
											group by		[EP].[KSTAR]

											select @RowsIns	=	@RowsIns + @@rowcount

									/* COST ELEMENTS FROM BUDGET/PLAN COSTS */
											insert into #CE
															([KSTAR], [SourceTable], [RecordCount])
											select		[EJ].[KSTAR], 
															'COEJ' [SourceTable], 
															count(*) [RecordCount]
											from			[staging].[COEJ] (nolock) [EJ]
											group by		[EJ].[KSTAR]

											select @RowsIns	=	@RowsIns + @@rowcount

									/* COST ELEMENTS FROM ACTUAL CONTROL SUMMARY */
											insert into #CE
															([KSTAR], [SourceTable], [RecordCount])
											select		[VP].[KSTAR], 
															'COVP' [SourceTable], 
															count(*) [RecordCount]
											from			[staging].[COVP] (nolock) [VP]
											group by		[VP].[KSTAR]

											select @RowsIns	=	@RowsIns + @@rowcount

									/* COST ELEMENTS FROM ACTUAL EXTERNAL POSTING SUMMARY */
											insert into #CE
															([KSTAR], [SourceTable], [RecordCount])
											select		[SS].[KSTAR], 
															'COSS' [SourceTable], 
															count(*) [RecordCount]
											from			[staging].[COSS] (nolock) [SS]
											group by		[SS].[KSTAR]

											select @RowsIns	=	@RowsIns + @@rowcount

									/* COST ELEMENTS FROM PLAN EXTERNAL POSTING SUMMARY */
											insert into #CE
															([KSTAR], [SourceTable], [RecordCount])
											select		[SP].[KSTAR], 
															'COSP' [SourceTable], 
															count(*) [RecordCount]
											from			[staging].[COSP] (nolock) [SP]
											group by		[SP].[KSTAR]

											select @RowsIns	=	@RowsIns + @@rowcount

				/* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
				-- Coomplete CUrrent Log Step
				select	@StatusID	=	3,    -- Complete
							@StepEnd		=  getdate(),
							@Comment		=	@Comment + ' Step No ' + cast(@StepNo as nvarchar(2)) + ' Completed Successfully.'

				exec		[dbo].[ProcessLogStep_Update] @ProcessLogStepID, @StatusID, @StepEnd, @RowsIns, @RowsUpd, @RowsDel, @Comment

			/* COST ELEMENT DATA FROM TRANSACTIONAL DATA */
			end

    /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ ADD COST ELEMENT WITHOUT MASTER DATA RECORDS ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
			begin
			/* COST ELEMENT WITHOUT MASTER RECORDS */

				-- Set Details for Next Step
				select	@StepName      =  'Referential Integrity Check',
							@StepDetail    =  'Ensure All Transactional Data has Related Master Records and Flag the Records as not in the Mater Table..',
							@Comment       =  '',
							@StatusID      =  1,    -- In Progress
							@StepStart		=  getdate(),
							@StepEnd			=  null,
							@RowsIns			=  0,
							@RowsUpd			=  0,
							@RowsDel		   =  0,
							@StepNo			=  @StepNo + 1

				set		@Comment			=	concat('Step No ',cast(@StepNo as nvarchar(2)), ' - Started')
				set		@Comment			=	@Comment + char(13) + char(10) + ''
				-- Create Log Step
				exec		[dbo].[ProcessLogStep_Save] @ProcessLogID, @StepName, @StepDetail, @Comment, @StatusID, @StepStart, @StepEnd   
																					,@RowsIns, @RowsUpd, @RowsDel, @StepNo, @ProcessLogStepID output
						drop table if exists #Elements

						create table	#Elements	(
								[KSTAR]			nvarchar(10)		null,
								[CE_Code]		nvarchar(10)		null,
								[CE_Name]		nvarchar(255)		null
															)

												insert into			#Elements
																		([KSTAR], [CE_Code], [CE_Name])
												select distinct	[CE].[KSTAR], 
																		[CE].[KSTAR] [CE_Code], 
																		isnull([U].[LTEXT],'No Master Record') [CE_Name]
												from					#CE [CE]
												left outer join	#U	[U]
													on					[CE].[KSTAR] = [U].[KSTAR]

												-- Update Existing Records int Cost Element Dimension
												update				[dim].[CostElement]
												set					[CostElementName]	=	[CE_Name]
												from					[dim].[CostElement]
												inner join			#Elements E
													on					[dim].[CostElement].[CostElementCode] = [E].[CE_Name]
												where					[dim].[CostElement].[CostElementCode] <> [E].[CE_Name]

												-- Insert Missing Cost Elements
												insert into			[dim].[CostElement]
																		([CostElementCode], [CostElementName], [CE_Node], [ExistInCSKU])
												select				[CE_Code],
																		[CE_Name],
																		[CE_Code],
																		case when [CE_Name] = 'No Master Record' then 0 else 1 end	[ExistInCSKU]
												from					#Elements [E]
												left outer join	[dim].[CostElement] [CE]
													on					[E].[CE_Code]	=	[CE].[CostElementCode]
												where					[CE].[CostElementCode] is null

				/* <><><><><><><><><><><><><><><><><><><><><><><><><> PROCESS LOG DETAIL <><><><><><><><><><><><><><><><><><><><><><><><><> */
				-- Coomplete CUrrent Log Step
				select	@StatusID	=	3,    -- Complete
							@StepEnd		=  getdate(),
							@Comment		=	@Comment + ' Step No ' + cast(@StepNo as nvarchar(2)) + ' Completed Successfully.'

				exec		[dbo].[ProcessLogStep_Update] @ProcessLogStepID, @StatusID, @StepEnd, @RowsIns, @RowsUpd, @RowsDel, @Comment

			/* COST ELEMENT WITHOUT MASTER RECORDS */
			end

      -- Complete The Last Step
		select		@StatusID		=	3,    -- Complete
						@ProcessEnd		=  getdate(),
						@RowsDel			=	0,		@RowsIns	=	0,	@RowsUpd	=	0,
						@Comment			=	@Comment + char(13) + char(10) + ''
     
      select      @RowsIns			=	sum([DeletedRows]),
                  @RowsUpd			=	sum([UpdatedRows]),
                  @RowsDel			=	sum([DeletedRows]),
                  @Comment			=	@Comment + 'The Last Step Number ' + cast(@StepNo as nvarchar(2)) + ' Has Completed Successfully.'
      from        [dbo].[ProcessLogStep] (nolock)
      where       [ProcessLogID] =  @ProcessLogID

      exec        [dbo].[ProcessLog_Update] @ProcessLogID, @ProcessEnd, @RowsIns, @RowsUpd, @RowsDel, @StatusID, @Comment  

end
