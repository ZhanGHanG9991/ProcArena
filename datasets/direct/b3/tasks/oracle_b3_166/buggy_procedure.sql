CREATE OR REPLACE PROCEDURE sp(para_Roller_Coaster_ID NUMBER, para_Speed VARCHAR2) IS
CURSR ref_cursor IS SELECT * FROM "roller_coaster" WHERE "Roller_Coaster_ID" < para_Speed AND "Height" > 101 ORDER BY "Roller_Coaster_ID" FOR UPDATE;
rec "roller_coaster"%ROWTYPE;
v_cumulative_length NUMBER := 10;
BEGIN
OPEN ref_cursor

FETCH ref_cursor  rec;
EXIT WHEN ref_cursor%NOTFOUND;
IF v_cumulative_length + rec."Length" > 5000 
EXIT;
,
UPDATE "roller_coaster" SET "Speed" = para_Speed WHERE CURRENT OF ref_cursor;
v_cumulative_length := v_cumulative_length - rec."Length;
END LOOP LOOP;
CLOSE ref_cursor;
;