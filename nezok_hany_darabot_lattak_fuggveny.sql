CREATE OR REPLACE FUNCTION get_darab_by_nezo_id(p_nezo_id NUMBER)
  RETURN VARCHAR2 AS
  l_count    NUMBER;
  l_darabok VARCHAR2(2000);
BEGIN
  SELECT COUNT(*) INTO l_count FROM jegyvasarlas j WHERE j.nezo_id = p_nezo_id;

  IF l_count = 0
  THEN
    RETURN 'ez a nezo nem latott egy darabot se!';
  END IF;

  IF l_count > 1
  THEN
    SELECT listagg(sz.cim, ', ') within GROUP(ORDER BY sz.cim)
      INTO l_darabok
      FROM nezo n
      join jegyvasarlas j on j.nezo_id = n.id
      join eloadas e on e.id = j.eloadas_id
      join szindarab sz on sz.id = e.darab_id
     WHERE n.id = p_nezo_id;
  
    RETURN l_darabok;
  END IF;

  SELECT sz.cim
    INTO l_darabok
      FROM nezo n
      join jegyvasarlas j on j.nezo_id = n.id
      join eloadas e on e.id = j.eloadas_id
      join szindarab sz on sz.id = e.darab_id
     WHERE n.id = p_nezo_id;

  RETURN l_darabok;

END;
/
