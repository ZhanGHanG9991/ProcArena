CREATE OR REPLACE PROCEDURE sp(para_Song_ID NUMBER, para_Sales NUMBER) IS
CURSOR ref_cursor IS SELECT * FROM "song" WHERE "Song_ID" > para_Song_ID FOR UPDATE;
rec "song"%ROWTYPE;
v_processed_count NUMBER := 0;
BEGIN
  SAVEPOINT sp_savepoint;
  IF {SLOT_1} THEN
    RAISE_APPLICATION_ERROR(-20001, 'para_Sales must not be negative');
  END IF;
  OPEN ref_cursor;
  LOOP
    FETCH ref_cursor INTO rec;
    EXIT WHEN ref_cursor%NOTFOUND;
    v_processed_count := {SLOT_2};
    IF {SLOT_3} THEN
      UPDATE "song" SET {SLOT_4} = {SLOT_5} WHERE CURRENT OF ref_cursor;
    END IF;
  END LOOP;
  CLOSE ref_cursor;
  IF {SLOT_6} THEN
    RAISE_APPLICATION_ERROR(-20002, 'No song rows processed for the given parameters');
  END IF;
  UPDATE "song" s SET {SLOT_7} = {SLOT_8} WHERE {SLOT_9};
  UPDATE "singer" s SET {SLOT_10} = {SLOT_11} WHERE {SLOT_12};
EXCEPTION
  WHEN OTHERS THEN
    ROLLBACK TO sp_savepoint;
    RAISE;
END;