create table jegy_tulajdonos_hist(
  jegy_id    NUMBER    NOT NULL
 ,nezo_id NUMBER    NOT NULL
 ,tr_time   TIMESTAMP NOT NULL
);

CREATE OR REPLACE PROCEDURE jegy_atruhaz(p_jegy_id       NUMBER
                                        ,p_uj_nezo_id NUMBER) IS
  l_jelenlegi_nezo_id NUMBER;
BEGIN
  SELECT j.nezo_id
    INTO l_jelenlegi_nezo_id
    FROM jegyvasarlas j
   WHERE j.id = p_jegy_id;

  UPDATE jegyvasarlas t SET t.nezo_id = p_uj_nezo_id WHERE t.id = p_jegy_id;

  INSERT INTO jegy_tulajdonos_hist
    (jegy_id
    ,nezo_id
    ,tr_time)
  VALUES
    (p_jegy_id
    ,l_jelenlegi_nezo_id
    ,SYSDATE);
END;
/
