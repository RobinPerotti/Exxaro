
set ansi_nulls on
go
set quoted_identifier on
go

   /* **********************************************************************************************  */
   /* NAME:			 schemaname.procedure etc														  */
   /* PURPOSE:		 xxx																			  */
   /* **********************************************************************************************  */
   /* AUTHOR:		 Robin Perotti																	  */
   /* CREATED:		 2026-05-27																		  */
   /* **********************************************************************************************  */
   /* DEPENDENCIES:	 [List any tables, views, or other databases required]							  */
   /* **********************************************************************************************  */
   /* PARAMETERS:	 [List of inputs if this is a Stored Procedure]									  */
   /* **********************************************************************************************  */
   /* MODIFICATION HISTORY:																			  */
   /* Date			 |	Developer				|  Description										  */
   /* -------------- |	----------------------	|  -------------------------------------------------  */
   /* 2026-05-27	 |	Robin Perotti			|  Initial creation.								  */
   /* **********************************************************************************************  */

CREATE FUNCTION <Scalar_Function_Name, sysname, FunctionName> 
(
	-- Add the parameters for the function here
	<@Param1, sysname, @p1> <Data_Type_For_Param1, , int>
)
RETURNS <Function_Data_Type, ,int>
AS
BEGIN
	-- Declare the return variable here
	DECLARE <@ResultVar, sysname, @Result> <Function_Data_Type, ,int>

	-- Add the T-SQL statements to compute the return value here
	SELECT <@ResultVar, sysname, @Result> = <@Param1, sysname, @p1>

	-- Return the result of the function
	RETURN <@ResultVar, sysname, @Result>

END
GO

