BEGIN
  dbms_scheduler.drop_job(job_name => 'pnsz_napi_ellenorzes_job', force => TRUE);
EXCEPTION
  WHEN OTHERS THEN
    NULL;
END;
/

BEGIN
  dbms_scheduler.create_job(
    job_name   => 'pnsz_napi_ellenorzes_job',
    job_type   => 'PLSQL_BLOCK',
    job_action => '
      DECLARE
        v_act_vasarlo NUMBER;
        v_nezo_id     NUMBER := 1;
      BEGIN
        SELECT j.nezo_id
          INTO v_act_vasarlo
          FROM jegyvasarlas j
         WHERE j.nezo_id = v_nezo_id;
      EXCEPTION
        WHEN OTHERS THEN
          INSERT INTO log_service (function_name, params, status)
          VALUES (''pnsz_napi_ellenorzes_job'',
                  ''v_nezo_id = '' || v_nezo_id || '' | '' || dbms_utility.format_error_backtrace,
                  ''ERROR'');
          COMMIT;
      END;'
  );
END;
/


BEGIN
  dbms_scheduler.run_job(job_name => 'pnsz_napi_ellenorzes_job');
END;
/

SELECT job_name, state, last_start_date FROM user_scheduler_jobs;
SELECT job_name, status, log_date FROM user_scheduler_job_log;
SELECT * FROM log_service;
