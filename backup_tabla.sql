create table jegyvasarlas_bck as select * from jegyvasarlas;

SELECT * FROM jegyvasarlas_bck;

drop table jegyvasarlas_bck;



create table jegyvasarlas_bck as select * from jegyvasarlas t where 1 = 2;

select * from jegyvasarlas_bck;

INSERT INTO jegyvasarlas_bck
  (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye, created)
  SELECT id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye, created
    FROM jegyvasarlas;

TRUNCATE TABLE jegyvasarlas;

SELECT * FROM  jegyvasarlas;

insert all
INTO jegyvasarlas (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (1, 1, 200, 4, 12, 6500, TO_DATE('01-03-2026', 'dd-mm-yyyy'), 'Pécs')

INTO jegyvasarlas (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (2, 3, 201, 2, 8, 7200, TO_DATE('15-03-2026', 'dd-mm-yyyy'), 'Online')

INTO jegyvasarlas (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (3, 4, 201, 6, 15, 5500, TO_DATE('20-03-2026', 'dd-mm-yyyy'), 'Online')

INTO jegyvasarlas (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (4, 2, 202, 3, 5, 4800, TO_DATE('05-03-2026', 'dd-mm-yyyy'), 'Pécs')

INTO jegyvasarlas (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (5, 5, 203, 1, 10, 4200, TO_DATE('10-04-2026', 'dd-mm-yyyy'), 'Partner')

INTO jegyvasarlas (id, eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (6, 6, 204, 5, 11, 6800, TO_DATE('22-04-2026', 'dd-mm-yyyy'), 'Mohács')


SELECT * FROM dual;

SELECT * FROM jegyvasarlas;

commit;
