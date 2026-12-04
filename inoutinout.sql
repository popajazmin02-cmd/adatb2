
DECLARE
  v_jegyar NUMBER;

  PROCEDURE test_proc(p_jegyar IN NUMBER) IS
  BEGIN
    dbms_output.put_line('p_jegyar: '|| p_jegyar);
    v_jegyar := 5000;
    dbms_output.put_line('p_jegyar after: '|| p_jegyar);
  END test_proc;

BEGIN
  v_jegyar := 3000;
  test_proc(v_jegyar);
END;
/

DECLARE
  v_jegyar NUMBER;

  PROCEDURE test_proc2(p_jegyar OUT NUMBER) IS
  BEGIN
    p_jegyar := 2000;
    dbms_output.put_line('v_jegyar in proc: ' || v_jegyar);
  END test_proc2;
BEGIN
  dbms_output.put_line('v_jegyar: ' || v_jegyar);
  test_proc2(v_jegyar);
  dbms_output.put_line('v_jegyar: ' || v_jegyar);

END;
/

DECLARE
  v_jegyar NUMBER;

  PROCEDURE test_proc3(p_jegyar IN OUT NUMBER) IS
  BEGIN
    p_jegyar := p_jegyar + 1000;
    dbms_output.put_line('v_jegyar in proc: ' || v_jegyar);
  END test_proc3;
BEGIN
  v_jegyar := 5000;
  dbms_output.put_line('v_jegyar: ' || v_jegyar);
  test_proc3(v_jegyar);
  dbms_output.put_line('v_jegyar: ' || v_jegyar);

END;
/
