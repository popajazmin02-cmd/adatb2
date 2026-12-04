select n.vezetek_nev, n.kereszt_nev, count(*) as jegyek_szama, listagg(sz.cim, ', ') within group(order by sz.cim) as szindarabok, SUM(CASE
             WHEN sz.cim LIKE '%a%' THEN
              1
             ELSE
              0
           END)
from nezo n
join jegyvasarlas j on j.nezo_id = n.id
join eloadas e on e.id = j.eloadas_id
join szindarab sz on e.darab_id = sz.id
group by n.vezetek_nev, n.kereszt_nev
HAVING SUM(CASE
  WHEN sz.cim LIKE '%a%' THEN
   1
  ELSE
   0
END) > 0;
