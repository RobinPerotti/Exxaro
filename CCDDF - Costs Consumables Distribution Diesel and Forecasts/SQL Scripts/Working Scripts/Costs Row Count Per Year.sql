select [GJAHR], count([GJAHR]) as NumberOfLines
from staging.COSS
group by [GJAHR]

select [GJAHR], count([GJAHR]) as NumberOfLines
from staging.COSP
group by [GJAHR]