select left(OBJNR,2), OBJNR, substring([OBJNR], 3, 4) [KOKRS], [BUKRS] [CompanyCode], [KSTAR] CostElement
from        [dbo].[COSS]
group by left(OBJNR,2)


/*
KS
PR
OR
KL
*/