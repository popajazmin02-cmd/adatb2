create or replace view vw_eloadas_adatok as
select sz.cim, sz.katalogus_kod, e.idopont, m.mufaj_nev, 'Rendezõ: ' || r.vezetek_nev || ' ' || r.kereszt_nev as rendezo_neve
from szindarab sz 
join eloadas e on e.darab_id = sz.id
join mufaj m on sz.mufaj_kod = m.mufaj_kod
join muvesz r on r.id = sz.rendezo_id 
where e.idopont >= DATE '2025-01-01'
order by  sz.cim, e.idopont;
