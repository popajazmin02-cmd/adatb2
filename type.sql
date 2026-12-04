CREATE OR REPLACE TYPE ty_mufaj AS OBJECT
(
mufaj_type_kod char(3),
mufaj_type_nev varchar2(100),

  CONSTRUCTOR FUNCTION ty_mufaj RETURN SELF AS RESULT,
  CONSTRUCTOR FUNCTION ty_mufaj(p_mufaj_type_kod VARCHAR2)
    RETURN SELF AS RESULT
)
/

CREATE OR REPLACE TYPE BODY ty_mufaj IS

  CONSTRUCTOR FUNCTION ty_mufaj RETURN SELF AS RESULT IS
  BEGIN
    RETURN;
  END;

  CONSTRUCTOR FUNCTION ty_mufaj(p_mufaj_type_kod VARCHAR2)
    RETURN SELF AS RESULT IS
  BEGIN
    self.mufaj_type_kod := p_mufaj_type_kod;
    self.mufaj_type_nev    := 'ismeretlen';
  
    RETURN;
  END;

END;
/
create or replace type ty_mufaj_l is table of ty_mufaj;
/

