CREATE OR REPLACE FUNCTION get_utolso_modositas(p_tabla_kod IN NUMBER)
  RETURN DATE IS
  v_max_mod_date DATE;
BEGIN
  CASE
    WHEN  p_tabla_kod = 1 THEN
      SELECT MAX(n.last_modified) INTO v_max_mod_date FROM nezo n;
    WHEN  p_tabla_kod= 2 THEN
      SELECT MAX(e.last_modified) INTO v_max_mod_date FROM eloadas e;
    WHEN  p_tabla_kod = 3 THEN
      SELECT MAX(j.created) INTO v_max_mod_date FROM jegyvasarlas j;
    ELSE
      v_max_mod_date := NULL;
  END CASE;

  RETURN v_max_mod_date;
END get_utolso_modositas;
/
