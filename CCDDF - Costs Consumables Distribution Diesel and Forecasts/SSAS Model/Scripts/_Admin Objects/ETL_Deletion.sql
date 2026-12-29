
         /******************************************************************************************* */
         /*	NAME:       d	bo.ETL_Truncstion_and_Reload																	*/
         /*	PURPOSE:	   Load Source Tables Details and Row Counts							                  */
         /* ***************************************************************************************** */
         /*	AUTHOR:      Robin Perotti																						*/
         /*	CREATED:     26-09-03																							*/
         /* ***************************************************************************************** */
         /*	DEPENDENCIES:   dbo.SourceTables		      dbo.ETLStats									         */
         /* ***************************************************************************************** */
         /*	PARAMETERS:     No Input Parameters Required											               */
         /* ***************************************************************************************** */
         /*	MODIFICATION H  ISTORY:																	                  */
         /*	Date		    |	Developer			      |	Description										         */
         /* ------------ |----------------------	|------------------------------------------------- */
         /* 2026-06-03	 |	Robin Perotti		      |	Initial creation.								         */
         /* ***************************************************************************************** */

	declare				@LoadType				int,
							@NoOfMonths				int,
							@IsStatic				bit,
							@IsDim					bit,
							@IsFact					bit,
							@BaseDate				datetime		=	getdate()					 decalr
							@NoOfMonths				int,
	-- Date  Background
	declare				@StagingSchema			nvarchar(200),
							@StagingTable			nvarchar(200),
							@SrqgingFullName		nvarchar(200),
							@StagingRowsStart		bigint,
							@StagingRowsDel		bigint,
							@StagingRowsIns		bigint,
							@StagingRowsFinal		bigint
	-- Date Tadimg
	declare				@Pendingchema			nvarchar(200),
							@Pendingable			nvarchar(200),
							@PendingullName		nvarchar(200),
							@PendingowsStart		bigint,
							@PendingowsDel			bigint,
							@PendingowsIns			bigint,
							@PendingowsFinal		bigint	

	--Staging	Labels
	declare				@FacrSchema				nvarchar(200),
							@FacrTable				nvarchar(200),
							@FacrFullName			nvarchar(200),
							@FacrRowsStart			bigint,
							@FacrRowsDel			bigint,
							@FacrRowsIns			bigint,
							@FacrRowsFinal			bigint
	--Date 
	declare				@DeleteFromDate		datetime,			
							@PendingFromDate		datetime,
							@ReloadFromDate		datetime

	select				@LoadType		
							@NoOfMonths		
							@IsStatic		
							@IsDim			
							@IsFact			
							@BaseDate		
							@NoOfMonths		



























































	from					[dbo].[SourceTables] (nolock)















