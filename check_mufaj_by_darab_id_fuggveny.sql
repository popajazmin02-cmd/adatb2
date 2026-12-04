CREATE OR REPLACE FUNCTION check_mufaj_by_darab_id(p_darab_id NUMBER)
  RETURN NUMBER AS
  l_mufaj_type mufaj.mufaj_kod%TYPE;
BEGIN
  SELECT m.mufaj_kod
    INTO l_mufaj_type
    FROM szindarab sz
    JOIN mufaj m
      ON m.mufaj_kod = sz.mufaj_kod
   WHERE sz.id = p_darab_id;

  IF l_mufaj_type = 'OPR'
     OR l_mufaj_type = 'MUS'
  THEN
    RETURN 1;
  ELSE
    RETURN 0;
  END IF;

EXCEPTION
  WHEN no_data_found THEN
    RETURN - 1;
  
  WHEN too_many_rows THEN
    RETURN - 2;
  
END;
/
