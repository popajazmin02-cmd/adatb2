create or replace view vw_nezo_jegyek as
select n.vezetek_nev, n.kereszt_nev, j.id, j.vasarlas_datum, count(*) over(partition by n.id) as jegyek, row_number() over(partition by n.id order by j.vasarlas_datum, j.id) as sorsszam
from jegyvasarlas j
join nezo n on n.id = j.nezo_id;
