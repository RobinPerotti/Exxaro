insert into ecc.RD_CostElementDescription
    ([MANDT]
      ,[SPRAS]
      ,[KTOPL]
      ,[KSTAR]
      ,[KTEXT]
      ,[LTEXT]
      ,[MCTXT]
      ,[LOAD_DATE])
SELECT [MANDT]
      ,[SPRAS]
      ,[KTOPL]
      ,[KSTAR]
      ,[KTEXT]
      ,[LTEXT]
      ,[MCTXT]
      ,[LOAD_DATE]
  FROM [staging].[CSKU]
where spras = 'E'
