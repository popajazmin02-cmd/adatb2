CREATE OR REPLACE PROCEDURE print_all_szindarab IS
  CURSOR cur IS
    SELECT sz.cim FROM szindarab sz;
BEGIN
  FOR i IN cur
  LOOP
    dbms_output.put_line(i.cim);
  END LOOP;
END print_all_szindarab;
/
