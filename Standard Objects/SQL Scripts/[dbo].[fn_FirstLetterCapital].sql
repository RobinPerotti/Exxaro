
set ansi_nulls on
go
set quoted_identifier on
go
   /* **********************************************************************************************  */
   /* NAME:          [dbo].[fn_FirstLetterCapital] 														         */
   /* PURPOSE:       Change sting case to Capital forst letter and Lower case rest of word 				*/
   /* **********************************************************************************************  */
   /* AUTHOR:        Robin Perotti																	                  */
   /* CREATED:       2026-08-16																		                  */
   /* **********************************************************************************************  */
   /* DEPENDENCIES:  The Supplied String must be less that 4000 characters.							      */
   /* **********************************************************************************************  */
   /* PARAMETERS:    @String - Character String to be converted into sentence case					      */
   /* USAGE:         select [dbo].[fn_FirstLetterCapital] (@String)					                     */
   /* **********************************************************************************************  */
   /* MODIFICATION HISTORY:																			                  */
   /* Date			   |	Developer				   |  Description										            */
   /* -------------- |	----------------------	|  -------------------------------------------------  */
   /* 2026-08-16	   |	Robin Perotti			   |  Initial creation.								            */
   /* **********************************************************************************************  */
create function [dbo].[fn_FirstLetterCapital] 
(
@String nvarchar(max)
)
returns nvarchar(max)
as
begin
   declare  @Sentance   nvarchar(max)

      select @Sentance  =  string_agg(upper(left(value, 1)) +
                                      lower(substring(value, 2, len(value))),' ') within group (order by ordinal)
      from                 string_split(@String, ' ', 1)

	-- Return the result of the function
	return @Sentance

end
go

