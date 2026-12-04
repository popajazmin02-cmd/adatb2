CREATE TABLE log_service (
  function_name VARCHAR2(200),
  params        VARCHAR2(4000),
  status        VARCHAR2(50),
  log_time      TIMESTAMP DEFAULT SYSTIMESTAMP
);
