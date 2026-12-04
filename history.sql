create table mufaj_h (
id number,
mufaj_kod char(3),
mufaj_nev varchar2(100),
mod_user varchar2(300),
created_on timestamp,
last_mod timestamp,
DML_FLAG varchar2(1),
VERSION number
) tablespace USERS;

CREATE OR REPLACE TRIGGER mufaj_h_trg
  AFTER INSERT OR UPDATE OR DELETE ON mufaj
  FOR EACH ROW
DECLARE
  v_mod_user mufaj_h.mod_user%TYPE;
  v_mod_time mufaj_h.last_mod%TYPE;
BEGIN
  v_mod_user := sys_context('USERENV', 'OS_USER');
  v_mod_time := SYSDATE;

  IF deleting
  THEN
    INSERT INTO mufaj_h
      (id,
mufaj_kod,
mufaj_nev,
mod_user,
created_on,
last_mod,
DML_FLAG,
VERSION)
    VALUES
      (:old.id
      ,:old.mufaj_kod
      ,:old.mufaj_nev
      ,v_mod_user
      ,:old.created_on
      ,v_mod_time
      ,'D'
      ,:old.version + 1);
  ELSE
    INSERT INTO mufaj_h
      (id,
mufaj_kod,
mufaj_nev,
mod_user,
created_on,
last_mod,
DML_FLAG,
VERSION)
    VALUES
      (:new.id
      ,:new.mufaj_kod
      ,:new.mufaj_nev
      ,:new.mod_user
      ,:new.created_on
      ,:new.last_mod
      ,:new.dml_flag
      ,:new.version);
  END IF;
END;
/
