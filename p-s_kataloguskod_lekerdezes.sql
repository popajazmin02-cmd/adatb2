SELECT rownum
      ,t.*
  FROM (SELECT ROWID
              ,sz.*
          FROM szindarab sz
         WHERE upper(sz.katalogus_kod) LIKE 'P%'
         ORDER BY sz.katalogus_kod DESC) t
 WHERE rownum = 1;
