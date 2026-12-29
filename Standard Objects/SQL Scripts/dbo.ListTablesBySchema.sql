
set ansi_nulls on
go
set quoted_identifier on
go
   /* *********************************************************************************************** */
   /* NAME:          [dbo].[ListTablesBySchema]														               */
   /* PURPOSE:		   Get List of Tables per Schema, parse Schema Name or 'All' for All Scemas.			*/
   /* *********************************************************************************************** */
   /* AUTHOR:		   Robin Perotti																	                  */
   /* CREATED:		   2026-10-16																		                  */
   /* *********************************************************************************************** */
   /* DEPENDENCIES:  Schema Name or 'All'							                                          */
   /* *********************************************************************************************** */
   /* PARAMETERS:	   Only @Schema Schema Name, but 'All' Returns All Schemas.									*/
   /* *********************************************************************************************** */
   /* MODIFICATION HISTORY:																			                  */
   /* Date			   |	Developer				   |  Description										            */
   /* -------------- |	----------------------	|  -------------------------------------------------- */
   /* 2026-10-16	   |	Robin Perotti			   |  Initial creation.								            */
   /* *********************************************************************************************** */

create procedure [dbo].[ListTablesBySchema]  (
                                             @Schema  nvarchar(255)
                                             )
as
begin
	set nocount on;

         if @Schema is null
            begin
               set @Schema = 'All'
            end

         select         s.[name]          [SchemaName],
                        t.[name]          [TableName],
                        sum(p.[rows])     [RowCount]
         from           [sys].[tables] t
         inner join     [sys].[partitions] p 
            on          t.[object_id]     =     p.[object_id]
         inner join     [sys].[schemas] s 
            on          t.[schema_id]     =     s.[schema_id]
         where          p.[index_id]      in    (0, 1) -- 0 = Heap, 1 = Clustered Index
           and          t.[is_ms_shipped] =     0
           and          case when @Schema = 'All' then @Schema else s.[name] end = @Schema
         group by       s.[name], t.[name]
         order by       s.[name], t.[name], [RowCount]

end
go
