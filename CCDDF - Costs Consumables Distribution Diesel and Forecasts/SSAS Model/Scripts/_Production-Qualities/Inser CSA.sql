--CSA_Data

insert into     [dim].[CSA_Data]
               ([CompanyID]
               ,[BusinessUnitID]
               ,[ProductID]
               ,[QualitiesID]
               ,[CoalSupplyAgreementID]
               ,[MarketID]
               ,[CustomerID]
               ,[Amount]
               ,[SourceLoadDateTime]
               ,[SourceRowHash]
               ,[LoadDate])
select          B.BusinessUnitID, 
                C.CompanyID,
                P.ProductID,
                Q.QualitiesID,
                A.[AgreementID],
                M.[MarketID],
                Cu.[CustomerID],
                [Value],
                0 [Quantity],
                getdate()
from            [staging].[csa_data] S
left outer join [dim].[BusinessUnit] B
    on          S.BU = B.BusinessUnitName
left outer join [dim].[Company] C
    on          B.CompanyCode = C.CompanyCode
left outer join [dim].[Product] P
    on          S.[Product] = P.ProductCode
left outer join [dim].[Qualities] Q
    on          S.[Quality] = Q.QualityShort
left outer join [dim].[Agreements] A
    on          S.[ContractualAgreement] = A.[AgreementName]
left outer join [dim].[Market] M
    on          S.[Market] = M.[MarketName]
left outer join [dim].[Customer] Cu
    on          S.[Customer] = Cu.[CustomerName]