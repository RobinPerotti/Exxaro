
set ansi_nulls on
go
set quoted_identifier on
go

   /* **********************************************************************************************  */
   /* NAME:			 schemaname.procedure etc														  */
   /* PURPOSE:		 xxx																			  */
   /* **********************************************************************************************  */
   /* AUTHOR:		 Robin Perotti																	  */
   /* CREATED:		 2026-08-16																		  */
   /* **********************************************************************************************  */
   /* DEPENDENCIES:	 The Supplied String must be less that 4000 characters.							  */
   /* **********************************************************************************************  */
   /* PARAMETERS:	 @String - Character String to be converted into sentence case					  */
   /* **********************************************************************************************  */
   /* MODIFICATION HISTORY:																			  */
   /* Date			 |	Developer				|  Description										  */
   /* -------------- |	----------------------	|  -------------------------------------------------  */
   /* 2026-08-16	 |	Robin Perotti			|  Initial creation.								  */
   /* **********************************************************************************************  */

create function fn_SentenceCase
(
	-- Add the parameters for the function here
	@String	   nvarchar(4000)
)
returns nvarchar(4000)
as
begin
	-- Declare the return variable here
	declare @SentenceCase  nvarchar(4000)

	-- Add the T-SQL statements to compute the return value here
	select @SentenceCase = upper(left(@String, 1)) + lower(substring(@String, 2, len(@String)))

	-- Return the result of the function
	return @SentenceCase

end
go

