DECLARE
  v_list ty_mufaj_l;
BEGIN
  SELECT ty_mufaj(t.mufaj_kod,
                      t.mufaj_nev
                      )
    BULK COLLECT
    INTO v_list
    FROM mufaj t;

  FOR i IN 1 .. v_list.count
  LOOP
    dbms_output.put_line('type kod = ' || v_list(i).mufaj_type_kod ||
                         ', name = ' || v_list(i).mufaj_type_nev);
  END LOOP;
END;
