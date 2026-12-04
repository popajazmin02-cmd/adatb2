CREATE OR REPLACE PACKAGE pkg_jegy_kezelo IS

  PROCEDURE jegy_tulaj_modositas(p_jegy_id    IN NUMBER
                                ,p_uj_nezo_id IN NUMBER);

  FUNCTION is_valid_change RETURN BOOLEAN;

END pkg_jegy_kezelo;
/

CREATE OR REPLACE PACKAGE BODY pkg_jegy_kezelo IS

  gv_change_valid BOOLEAN;

  PROCEDURE jegy_tulaj_modositas(p_jegy_id    IN NUMBER
                                ,p_uj_nezo_id IN NUMBER) IS
    v_aktualis_nezo_id NUMBER;
  BEGIN
    gv_change_valid := TRUE;

    SELECT j.nezo_id
      INTO v_aktualis_nezo_id
      FROM jegyvasarlas j
     WHERE j.id = p_jegy_id;

    UPDATE jegyvasarlas j
       SET j.nezo_id = p_uj_nezo_id
     WHERE j.id = p_jegy_id;

    INSERT INTO jegy_tulajdonos_hist (jegy_id, nezo_id, tr_time)
    VALUES (p_jegy_id, v_aktualis_nezo_id, SYSDATE);

    gv_change_valid := FALSE;
  EXCEPTION
    WHEN OTHERS THEN
      gv_change_valid := FALSE;
      RAISE;
  END jegy_tulaj_modositas;

  FUNCTION is_valid_change RETURN BOOLEAN IS
  BEGIN
    RETURN gv_change_valid;
  END is_valid_change;

BEGIN
  gv_change_valid := FALSE;
END pkg_jegy_kezelo;
/
