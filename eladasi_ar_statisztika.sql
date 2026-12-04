CREATE OR REPLACE PROCEDURE eladasi_ar_statisztika(p_min_jegyar OUT NUMBER
                                           ,p_max_jegyar OUT NUMBER
                                           ,p_avg_jegyar OUT NUMBER) IS                                       
BEGIN
  SELECT MIN(e.jegyar)
        ,MAX(e.jegyar)
        ,AVG(e.jegyar)
    INTO p_min_jegyar
        ,p_max_jegyar
        ,p_avg_jegyar
    FROM eloadas e;
END eladasi_ar_statisztika;
/


DECLARE
  v_min NUMBER;
  v_max NUMBER;
  v_avg NUMBER;
BEGIN
  eladasi_ar_statisztika(p_min_jegyar => v_min,
                  p_max_jegyar => v_max,
                  p_avg_jegyar => v_avg);

  dbms_output.put_line('min: ' || v_min || chr(10) || 'max: ' || v_max ||
                       chr(10) || 'avg: ' || v_avg);
END;
