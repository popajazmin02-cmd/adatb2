CREATE OR REPLACE TYPE ty_eload IS OBJECT(
id number,
darab_name varchar2(100)
);
/

CREATE OR REPLACE TYPE ty_eload_l IS TABLE OF ty_eload;
/

CREATE OR REPLACE FUNCTION list_szindarab_by_bemutato(p_bemutato_date    IN DATE
                                                  ,p_darab_name_like IN VARCHAR2)
  RETURN ty_eload_l IS

  v_sql  VARCHAR2(4000);
  v_darabok ty_eload_l;
BEGIN
  v_sql := 'SELECT ty_eload(sz.id, sz.cim) FROM szindarab sz' ||
          ' CROSS JOIN ' ||
           '(SELECT :1 AS bemutato_datum, :2 AS cim FROM dual) b WHERE 1 = 1';

  IF p_bemutato_date IS NOT NULL
  THEN
    v_sql := v_sql || ' AND sz.bemutato_datum > b.bemutato_datum';
  END IF;

  IF p_darab_name_like IS NOT NULL
  THEN
    v_sql := v_sql || ' AND UPPER(sz.cim) LIKE ''%'' || UPPER(b.cim) || ''%''';
  END IF;

  EXECUTE IMMEDIATE v_sql BULK COLLECT
    INTO v_darabok
    USING p_bemutato_date, p_darab_name_like;

  RETURN v_darabok;
EXCEPTION
  WHEN OTHERS THEN
    dbms_output.put_line('error occured: ' || SQLERRM);
  
    RAISE;
END;
/
