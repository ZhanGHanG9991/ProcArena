CREATE OR REPLACE PROCEDURE sp(para_SurfaceArea NUMBER, para_GNPOld NUMBER, para_Name VARCHAR2, para_LocalName VARCHAR2) IS
CURSOR ref_cursor IS
  SELECT * FROM "country"
  WHERE "SurfaceArea" > para_SurfaceArea
    AND "Continent" = 'Africa'
    AND "GovernmentForm" = 'Republic'
  FOR UPDATE;
rec "country"%ROWTYPE;
BEGIN
  DELETE FROM "country"
  WHERE {SLOT_1};
  OPEN ref_cursor;
  LOOP
    FETCH ref_cursor INTO rec;
    EXIT WHEN ref_cursor%NOTFOUND;
    IF {SLOT_2} THEN
      UPDATE "country"
      SET {SLOT_3} = {SLOT_4},
          {SLOT_5} = {SLOT_6}
      WHERE CURRENT OF ref_cursor;
    ELSIF {SLOT_7} THEN
      DELETE FROM "country" WHERE CURRENT OF ref_cursor;
    ELSIF {SLOT_8} THEN
      DELETE FROM "country" WHERE CURRENT OF ref_cursor;
    END IF;
  END LOOP;
  CLOSE ref_cursor;
END;