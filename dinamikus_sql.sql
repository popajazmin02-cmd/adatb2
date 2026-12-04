DECLARE
  v_bemutato_date DATE := DATE '2025-05-12';

  v_query    VARCHAR2(4000);
  v_cursor   INTEGER;
  v_eloadas_name szindarab.cim%TYPE;

  v_ret_val NUMBER;
BEGIN
  v_query := 'SELECT sz.cim FROM szindarab sz WHERE sz.bemutato_datum > :bemutato_datum';

  v_cursor := dbms_sql.open_cursor;

  BEGIN
    dbms_sql.parse(v_cursor, v_query, dbms_sql.native);
    dbms_sql.bind_variable(v_cursor, 'bemutato_datum', v_bemutato_date);
    dbms_sql.define_column(v_cursor, 1, v_eloadas_name, 100);
  
    v_ret_val := dbms_sql.execute(v_cursor);
  
    WHILE dbms_sql.fetch_rows(v_cursor) > 0
    LOOP
      dbms_sql.column_value(v_cursor, 1, v_eloadas_name);
    
      dbms_output.put_line(v_eloadas_name);
    END LOOP;
  
    dbms_sql.close_cursor(v_cursor);
  EXCEPTION
    WHEN OTHERS THEN
      dbms_output.put_line('error occured: ' || SQLERRM);
    
  IF dbms_sql.is_open(v_cursor) THEN
        dbms_sql.close_cursor(v_cursor);
      END IF;
      RAISE;
  END;
END;
