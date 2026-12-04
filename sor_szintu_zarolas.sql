DECLARE
  l_szindarab_id NUMBER;
BEGIN
  SELECT sz.id INTO l_szindarab_id FROM szindarab sz WHERE sz.id = 3 FOR UPDATE;

  dbms_lock.sleep(5);

  ROLLBACK;
END;
/
