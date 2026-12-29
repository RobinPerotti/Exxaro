select      [TableFullName], [SchemaName], [TableName], [NumberOfRows]
from		(select     quotename(schema_name(t.schema_id)) + '.' + quotename(t.name) as [TableFullName],
                        schema_name(t.schema_id) [SchemaName],
                        t.name [TableName],
                        sum(p.rows) as [NumberOfRows]
            from        sys.tables t
            inner join  sys.partitions p
               on       t.object_id = p.object_id
            where       p.index_id IN (0, 1)
            group by    t.schema_id, t.name
            ) tr
where       [TableName] in  ('COSP',
                            'COSP_VTYPE',
                            'COSS',
                            'CSKA',
                            'CSKS',
                            'CSKT',
                            'CSKU',
                            'SETHEADERT',
                            'SETLEAF',
                            'SETNODE',
                            'TKA09')
order by    [TableName]



