CREATE OR REPLACE PACKAGE pkg_my_package IS

  gv_kedvezmeny_szazalek NUMBER;

function get_kedvezmenyes_ar(p_eloadas_id NUMBER) RETURN NUMBER;
function get_eloadas_bevetel(p_eloadas_id NUMBER) RETURN NUMBER;
procedure jegy_eladas(p_eloadas_id number, p_nezo_id number, p_szek_sor number, p_szek_szam number, p_vasarlas_datum date, p_ertekesites_helye varchar2);
function get_session_eladas_db RETURN NUMBER;
END pkg_my_package;
/
CREATE OR REPLACE PACKAGE BODY pkg_my_package IS

  gv_eladas_szamlalo NUMBER;

function get_kedvezmenyes_ar(p_eloadas_id NUMBER) RETURN NUMBER is
 p_jegyar number;
  BEGIN
    
  select e.jegyar into p_jegyar from eloadas e where e.id = p_eloadas_id;
  
  p_jegyar := p_jegyar /100* (100-gv_kedvezmeny_szazalek);
    RETURN p_jegyar;
  END get_kedvezmenyes_ar;
  
function get_eloadas_bevetel(p_eloadas_id NUMBER) RETURN NUMBER is
  p_ossz number;
  begin
    select NVL(sum(j.vetel_ar),0) into p_ossz from jegyvasarlas j where j.eloadas_id = p_eloadas_id;
    
    return p_ossz;
  end get_eloadas_bevetel;
  
  
procedure jegy_eladas (p_eloadas_id number, p_nezo_id number, p_szek_sor number, p_szek_szam number,p_vasarlas_datum date, p_ertekesites_helye varchar2) is
  p_tenyleges_vetel_ar number;
begin
  p_tenyleges_vetel_ar := get_kedvezmenyes_ar(p_eloadas_id);
insert into jegyvasarlas (eloadas_id, nezo_id, szek_sor, szek_szam, vetel_ar,vasarlas_datum,ertekesites_helye, created)
  values (p_eloadas_id, p_nezo_id, p_szek_sor, p_szek_szam, p_tenyleges_vetel_ar, p_vasarlas_datum, p_ertekesites_helye, sysdate);
gv_eladas_szamlalo := gv_eladas_szamlalo +1;
end jegy_eladas;

FUNCTION get_session_eladas_db RETURN NUMBER IS
  BEGIN
    RETURN gv_eladas_szamlalo;
  END get_session_eladas_db;

BEGIN
      dbms_output.put_line('Initializating gv_kedvezmeny_szazalek');
  IF gv_kedvezmeny_szazalek IS NULL
  THEN
    gv_kedvezmeny_szazalek := 10;
  END IF;

  gv_eladas_szamlalo := 0;

END pkg_my_package;
/
