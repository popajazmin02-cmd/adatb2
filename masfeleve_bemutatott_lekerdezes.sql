SELECT sz.cim || ' (' || sz.katalogus_kod || ') '
  FROM szindarab sz
 WHERE sz.bemutato_datum < add_months(SYSDATE, -18);
