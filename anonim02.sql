DECLARE
  v_list1 ty_mufaj_l;
  v_list2 ty_mufaj_l;

  v_result ty_mufaj_l;
BEGIN
  SELECT ty_mufaj(t.mufaj_kod, 
                      t.mufaj_nev
                      )
    BULK COLLECT
    INTO v_list1
    FROM mufaj  t
   WHERE t.mufaj_nev LIKE '%M%';

  SELECT ty_mufaj(t.mufaj_kod, 
                      t.mufaj_nev
                      )
    BULK COLLECT
    INTO v_list2
    FROM mufaj t
   WHERE t.mufaj_nev LIKE '%D%';

  v_result := v_list1 MULTISET UNION ALL v_list2;

  FOR i IN 1 .. v_result.count
  LOOP
    dbms_output.put_line('type kod = ' || v_result(i).mufaj_type_kod ||
                         ', name = ' || v_result(i).mufaj_type_nev);
  END LOOP;
END;
