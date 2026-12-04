DECLARE
  v_mufaj_type_list ty_mufaj_l;
BEGIN
  SELECT ty_mufaj(mufaj_kod, mufaj_nev)
    BULK COLLECT
    INTO v_mufaj_type_list
    FROM mufaj;

  dbms_output.put_line(regexp_replace(srcstr     => xmltype(anydata.convertcollection(v_mufaj_type_list)).extract('/*')
                                                    .getstringval(),
                                      pattern    => '([[:space:]]+)<([A-Z0-9_]+)>(.*)</\2>',
                                      replacestr => '\1\2 = \3'));
END;
/

ALTER TABLE szindarab ADD (szinopszis CLOB);

UPDATE szindarab SET szinopszis = 'Verona -ban a Montague- és a Capulet-család között állandó a gyûlölet és az erõszak. Rómeó (Montague) barátjaival, Mercutióval és Benvolióval álarcosbálba szökik a Capuletek házába, ahol meglátja és azonnal beleszeret Júliába, akit a szülei Paris grófhoz akarnak adni' WHERE id = 2;
COMMIT;
SELECT * FROM szindarab;
SELECT dbms_lob.substr(szinopszis, 1000)
      ,dbms_lob.getlength(szinopszis) 
      ,dbms_lob.instr(szinopszis, 'Verona')
  FROM szindarab a;

         
DECLARE
  v_eloadas_id eloadas.id%TYPE;
  v_eloadas_row eloadas%ROWTYPE;
BEGIN
  SELECT MAX(id) INTO v_eloadas_id FROM eloadas;

  dbms_output.put_line(chr(9) || chr(9) || 'id: ' || v_eloadas_id);

  SELECT *
    INTO v_eloadas_row 
    FROM eloadas
   WHERE id = v_eloadas_id;

  v_eloadas_row.id := v_eloadas_row.id +1;
  v_eloadas_row.idopont    := v_eloadas_row.idopont +7;

  dbms_output.put_line(chr(9) || chr(9) || 'új id: ' ||
                       v_eloadas_row.id);

  INSERT INTO eloadas VALUES v_eloadas_row;
END;
/

SELECT * FROM eloadas; 
