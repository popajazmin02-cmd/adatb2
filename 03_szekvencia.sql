create sequence nezo_seq start with 200;
create sequence jegyvasarlas_seq start with 500;
create sequence mufaj_seq start with 50;


CREATE OR REPLACE TRIGGER nezo_seq_trg
  BEFORE INSERT ON nezo
  FOR EACH ROW
BEGIN
  IF :new.id IS NULL
  THEN
    :new.id := nezo_seq.nextval;
  END IF;
END;
/

CREATE OR REPLACE TRIGGER jegyvasarlas_seq_trg
  BEFORE INSERT ON jegyvasarlas
  FOR EACH ROW
BEGIN
  IF :new.id IS NULL
  THEN
    :new.id := jegyvasarlas_seq.nextval;
  END IF;
END;
/

CREATE OR REPLACE TRIGGER mufaj_seq_trg
  BEFORE INSERT OR UPDATE ON mufaj
  FOR EACH ROW
BEGIN
IF inserting
  THEN
    IF :new.id IS NULL
    THEN
      :new.id := mufaj_seq.nextval;
    END IF;
  
    :new.created_on := SYSDATE;
    :new.dml_flag   := 'I';
    :new.version    := 1;
  ELSE
    IF nvl(:new.dml_flag, 'U') <> 'D'
    THEN
      :new.dml_flag := 'U';
    END IF;
  
    :new.version := :old.version + 1;
  END IF;

  :new.last_mod := SYSDATE;
  :new.mod_user := sys_context('USERENV', 'OS_USER');
END;
/
