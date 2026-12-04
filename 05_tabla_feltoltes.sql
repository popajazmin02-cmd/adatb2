INSERT INTO terem (id, nev, ferohely, emelet)
VALUES (1, 'Nagyszínház', 560, 0);

INSERT INTO terem (id, nev, ferohely, emelet)
VALUES (2, 'Kamaraszínház', 160, 1);

INSERT INTO terem (id, nev, ferohely, emelet)
VALUES (3, 'N. Szabó Sándor Terem', 90, 2);

INSERT INTO terem (id, nev, ferohely, emelet)
VALUES (4, 'Csontváry Terem', 120, 1);

INSERT INTO terem (id, nev, ferohely, emelet)
VALUES (5, 'Stúdiószínpad', 70, 2);

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (1, 'Vidákovics', 'Szlávko', TO_DATE('14-03-1978', 'dd-mm-yyyy'), 'Pécs', 'vidakovics.sz@pnsz.hu', '06301112233');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (2, 'Lipics', 'Zsolt', TO_DATE('22-05-1966', 'dd-mm-yyyy'), 'Pécs', 'lipics.zsolt@pnsz.hu', '06302223344');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (3, 'Méhes', 'László', TO_DATE('09-11-1961', 'dd-mm-yyyy'), 'Budapest', 'mehes.laszlo@pnsz.hu', '06203334455');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (4, 'Stubendek', 'Katalin', TO_DATE('18-07-1972', 'dd-mm-yyyy'), 'Pécs', 'stubendek.k@pnsz.hu', '06704445566');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (5, 'Böhm', 'György', TO_DATE('03-01-1958', 'dd-mm-yyyy'), 'Budapest', 'bohm.gyorgy@pnsz.hu', '06305556677');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (6, 'Köles', 'Ferenc', TO_DATE('11-09-1975', 'dd-mm-yyyy'), 'Pécs', 'koles.ferenc@pnsz.hu', '06306667788');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (7, 'Darabont', 'Mikold', TO_DATE('27-04-1980', 'dd-mm-yyyy'), 'Pécs', 'darabont.m@pnsz.hu', '06207778899');

INSERT INTO muvesz (id, vezetek_nev, kereszt_nev, szul_datum, varos, email, telefon)
VALUES (8, 'Rázga', 'Miklós', TO_DATE('05-12-1965', 'dd-mm-yyyy'), 'Pécs', 'razga.miklos@pnsz.hu', '06708889900');


INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (1, 'Csárdáskirálynõ', 'OPR', 'PNSZ01', TO_DATE('12-10-2021', 'dd-mm-yyyy'), 165, NULL, 3);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (2, 'Rómeó és Júlia', 'DRA', 'PNSZ02', TO_DATE('18-02-2022', 'dd-mm-yyyy'), 150, NULL, 1);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (3, 'Rómeó és Júlia - Musical', 'MUS', 'PNSZ09', TO_DATE('15-11-2025', 'dd-mm-yyyy'), 140, 2, 5);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (4, 'A dzsungel könyve', 'MUS', 'MUS104', TO_DATE('05-04-2023', 'dd-mm-yyyy'), 135, NULL, 2);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (5, 'Bánk bán', 'DRA', 'DRA205', TO_DATE('20-09-2025', 'dd-mm-yyyy'), 145, NULL, 1);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (6, 'Marica grófnõ', 'OPR', 'PNSZ12', TO_DATE('10-01-2026', 'dd-mm-yyyy'), 160, NULL, 4);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (7, 'A padlás', 'MUS', 'MUS210', TO_DATE('08-11-2022', 'dd-mm-yyyy'), 155, NULL, 8);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (8, 'Hamlet', 'DRA', 'PNSZ15', TO_DATE('22-03-2026', 'dd-mm-yyyy'), 170, NULL, 6);

INSERT INTO szindarab (id, cim, mufaj_kod, katalogus_kod, bemutato_datum, hossz_perc, alapmu_id, rendezo_id)
VALUES (9, 'Mágnás Miska', 'OPR', 'OPR301', TO_DATE('14-02-2024', 'dd-mm-yyyy'), 150, NULL, 7);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (1, 1, 1, TO_DATE('15-03-2026 19:00', 'dd-mm-yyyy hh24:mi'), 6500);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (2, 2, 2, TO_DATE('20-03-2026 19:00', 'dd-mm-yyyy hh24:mi'), 4800);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (3, 3, 1, TO_DATE('10-04-2026 19:00', 'dd-mm-yyyy hh24:mi'), 7200);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (4, 4, 1, TO_DATE('18-04-2026 15:00', 'dd-mm-yyyy hh24:mi'), 5500);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (5, 5, 3, TO_DATE('02-05-2026 19:30', 'dd-mm-yyyy hh24:mi'), 4200);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (6, 6, 1, TO_DATE('14-05-2026 19:00', 'dd-mm-yyyy hh24:mi'), 6800);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (7, 7, 1, TO_DATE('22-05-2026 18:00', 'dd-mm-yyyy hh24:mi'), 5900);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (8, 8, 2, TO_DATE('05-06-2026 19:00', 'dd-mm-yyyy hh24:mi'), 5100);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (9, 9, 1, TO_DATE('12-06-2026 19:00', 'dd-mm-yyyy hh24:mi'), 6200);

INSERT INTO eloadas (id, darab_id, terem_id, idopont, jegyar)
VALUES (10, 1, 1, TO_DATE('19-06-2026 19:00', 'dd-mm-yyyy hh24:mi'), 6500);


INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Kovács', 'István', TO_DATE('19-12-1991', 'dd-mm-yyyy'), 'Pécs', 'HU', 'Pécs', 'Király u. 12.', 'istvan.kovacs@gmail.com', '06307654321');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Nagy', 'Eszter', TO_DATE('04-06-1985', 'dd-mm-yyyy'), 'Komló', 'HU', 'Pécs', 'Rákóczi út 44.', 'nagy.eszter85@freemail.hu', '06209876543');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Tóth', 'László', TO_DATE('23-10-1956', 'dd-mm-yyyy'), 'Mohács', 'HU', 'Mohács', 'Széchenyi tér 5.', 'laszlo.toth@toth.hu', '06701234567');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Szabó', 'Nóra', TO_DATE('10-01-2002', 'dd-mm-yyyy'), 'Pécs', 'HU', 'Budapest', 'Bartók Béla út 18.', 'nora.szabo@gmail.com', '06304567890');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Horváth', 'Bence', TO_DATE('15-08-1998', 'dd-mm-yyyy'), 'Kaposvár', 'HU', 'Pécs', 'Ferencesek utcája 9.', 'bence.horvath@pte.hu', '06205551122');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Varga', 'Anna', TO_DATE('28-02-1994', 'dd-mm-yyyy'), 'Szekszárd', 'HU', 'Pécs', 'Jókai tér 3.', 'varga.anna94@gmail.com', '06309998877');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Molnár', 'Gábor', TO_DATE('11-05-1979', 'dd-mm-yyyy'), 'Siklós', 'HU', 'Siklós', 'Kossuth tér 7.', 'molnar.gabor@citromail.hu', '06703332211');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Kiss', 'Réka', TO_DATE('03-11-2000', 'dd-mm-yyyy'), 'Pécs', 'HU', 'Pécs', 'Hunyadi út 21.', 'kiss.reka@gmail.com', '06204443322');

INSERT INTO nezo (vezetek_nev, kereszt_nev, szul_datum, szul_varos, orszag_kod, varos, cim, email, telefon)
VALUES ('Farkas', 'Péter', TO_DATE('19-07-1988', 'dd-mm-yyyy'), 'Baja', 'HU', 'Baja', 'Petõfi Sándor u. 4.', 'farkas.peter@baja.hu', '06301119988');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (1, (SELECT id FROM nezo WHERE email = 'istvan.kovacs@gmail.com'), 4, 12, 6500, TO_DATE('01-03-2026', 'dd-mm-yyyy'), 'Pécs');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (3, (SELECT id FROM nezo WHERE email = 'istvan.kovacs@gmail.com'), 2, 8, 7200, TO_DATE('15-03-2026', 'dd-mm-yyyy'), 'Online');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (4, (SELECT id FROM nezo WHERE email = 'istvan.kovacs@gmail.com'), 6, 15, 5500, TO_DATE('20-03-2026', 'dd-mm-yyyy'), 'Online');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (2, (SELECT id FROM nezo WHERE email = 'nagy.eszter85@freemail.hu'), 3, 5, 4800, TO_DATE('05-03-2026', 'dd-mm-yyyy'), 'Pécs');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (5, (SELECT id FROM nezo WHERE email = 'laszlo.toth@toth.hu'), 1, 10, 4200, TO_DATE('10-04-2026', 'dd-mm-yyyy'), 'Partner');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (6, (SELECT id FROM nezo WHERE email = 'nora.szabo@gmail.com'), 5, 11, 6800, TO_DATE('22-04-2026', 'dd-mm-yyyy'), 'Mohács');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (7, (SELECT id FROM nezo WHERE email = 'varga.anna94@gmail.com'), 3, 7, 5900, TO_DATE('01-05-2026', 'dd-mm-yyyy'), 'Online');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (8, (SELECT id FROM nezo WHERE email = 'varga.anna94@gmail.com'), 2, 4, 5100, TO_DATE('10-05-2026', 'dd-mm-yyyy'), 'Pécs');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (9, (SELECT id FROM nezo WHERE email = 'molnar.gabor@citromail.hu'), 7, 14, 6200, TO_DATE('15-05-2026', 'dd-mm-yyyy'), 'Partner');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (10, (SELECT id FROM nezo WHERE email = 'kiss.reka@gmail.com'), 4, 9, 6500, TO_DATE('18-05-2026', 'dd-mm-yyyy'), 'Online');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (1, (SELECT id FROM nezo WHERE email = 'kiss.reka@gmail.com'), 4, 10, 6500, TO_DATE('02-03-2026', 'dd-mm-yyyy'), 'Pécs');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (7, (SELECT id FROM nezo WHERE email = 'nagy.eszter85@freemail.hu'), 5, 16, 5900, TO_DATE('03-05-2026', 'dd-mm-yyyy'), 'Online');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (8, (SELECT id FROM nezo WHERE email = 'laszlo.toth@toth.hu'), 1, 2, 5100, TO_DATE('12-05-2026', 'dd-mm-yyyy'), 'Mohács');

INSERT INTO jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar, vasarlas_datum, ertekesites_helye)
VALUES (9, (SELECT id FROM nezo WHERE email = 'nora.szabo@gmail.com'), 6, 3, 6200, TO_DATE('20-05-2026', 'dd-mm-yyyy'), 'Online');

COMMIT;
