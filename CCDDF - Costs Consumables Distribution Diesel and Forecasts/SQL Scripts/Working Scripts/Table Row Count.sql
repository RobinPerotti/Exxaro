select *
from (  SELECT 
            QUOTENAME(SCHEMA_NAME(t.schema_id)) + '.' + QUOTENAME(t.name) AS [TableName],
            SUM(p.rows) AS [RowCount]
        FROM 
            sys.tables AS t
        INNER JOIN 
            sys.partitions AS p ON t.object_id = p.object_id
        WHERE 
            p.index_id IN (0, 1) -- 0 = Heap (no PK), 1 = Clustered Index
        GROUP BY 
            t.schema_id, t.name
    ) as TR
where [TableName] in (  '[dbo].[COSP]', 
                        '[dbo].[COSP_VTYPE]', 
                        '[dbo].[COSS]',
                        '[dbo].[TKA09]',
                        '[dbo].[CSKU]',
                        '[dbo].[CSKT]',
                        '[dbo].[CSKS]',
                        '[dbo].[CSKA]',
                        '[dbo].[SETLEAF]',
                        '[dbo].[SETNODE]',
                        '[dbo].[SETHEADERT]'
                     )
order by [TableName]