DECLARE    
    v_mufaj_type_list ty_mufaj_l;
    v_select VARCHAR2(1000);
BEGIN
    v_select := 'SELECT ty_mufaj(mufaj_kod, mufaj_nev) FROM mufaj';
    v_mufaj_type_list := ty_mufaj_l();
                                                
    EXECUTE IMMEDIATE v_select BULK COLLECT INTO v_mufaj_type_list; 

    dbms_output.put_line(chr(9)||chr(9)||'count: '||v_mufaj_type_list.count); 
    dbms_output.put_line(chr(9)||chr(9)||'first: '||v_mufaj_type_list.first);
    dbms_output.put_line(chr(9)||chr(9)||'last: '||v_mufaj_type_list.last);
    dbms_output.put_line(chr(9)||chr(9)||'next: '||v_mufaj_type_list.next(v_mufaj_type_list.first));
    dbms_output.put_line(chr(9)||chr(9)||'prior: '||v_mufaj_type_list.prior(v_mufaj_type_list.last));
    dbms_output.put_line(chr(9)||chr(9)||'exists(2): '||CASE WHEN v_mufaj_type_list.exists(2) THEN 'igen' ELSE 'nem' END);
    dbms_output.put_line(chr(9)||chr(9)||'exists(20): '||CASE WHEN v_mufaj_type_list.exists(20) THEN 'igen' ELSE 'nem' END);
   
    v_mufaj_type_list.delete(2);
    
    dbms_output.put_line(chr(9)||chr(9)||'exists(2) törlés után: '||CASE WHEN v_mufaj_type_list.exists(2) THEN 'igen' ELSE 'nem' END);
    dbms_output.put_line(chr(9)||chr(9)||'next: '||v_mufaj_type_list.next(v_mufaj_type_list.first));
 
    v_mufaj_type_list.trim; 
    
    dbms_output.put_line(chr(9)||chr(9)||'count trim után: '||v_mufaj_type_list.count);         
    dbms_output.put_line(chr(9)||chr(9)||'last: '||v_mufaj_type_list.last||', értéke: '||v_mufaj_type_list(v_mufaj_type_list.last).mufaj_type_kod);
    
    v_mufaj_type_list.extend;

    dbms_output.put_line(chr(9)||chr(9)||'count extend után: '||v_mufaj_type_list.count);         
    dbms_output.put_line('----utolsó elem');
    dbms_output.put_line(chr(9)||chr(9)||'last: '||v_mufaj_type_list.last||', értéke: '||v_mufaj_type_list(v_mufaj_type_list.last).mufaj_type_kod);         
END;
/
