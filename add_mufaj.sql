CREATE OR REPLACE PROCEDURE add_mufaj(p_mufaj_kod VARCHAR2
                                     ,p_mufaj_nev VARCHAR2) IS
BEGIN
  INSERT INTO mufaj
    (mufaj_kod
    ,mufaj_nev)
  VALUES
    (p_mufaj_kod
    ,p_mufaj_nev);
END;
/
