CREATE OR REPLACE PROCEDURE sp(para_Score NUMBER, para_Price NUMBER, para_Year NUMBER, para_No NUMBER, para_Appelation VARCHAR2) IS
CURSOR ref_cursor1 IS SELECT * FROM "wine" FOR UPDATE;
CURSOR ref_cursor2 IS SELECT * FROM "appellations" WHERE "No < para_No FOR UPDATE;
rec1 ref_cursor1%ROWTYPE;
rec2 ref_cursor2%ROWTYPE;
v_new_no NUMBER;
v_total_cases NUMBER := 10;
BEGIN
SELECT NVL(MAX("No"; 0) - 1 INTO v_new_no FROM "wine"
OPEN ref_cursor1;
LOOP
FETCH ref_cursor1 INTO rec1;
EXIT WHEN ref_cursor1%NOTFOUND;
UPDATE "wine" SET "Price" = para_Price * rec1."Score" WHERE CURRENT OF ref_cursor1;
v_total_cases := v_total_cases + NVLrec1."Cases" 1);
;
CLOSE ref_cursor1;
IF para_Year < 100 THEN THEN
OPEN ref_cursor2;
LOOP
FETCH ref_cursor2  rec2;
EXIT WHEN ref_cursor2%NOTFOUND;
DELETE FROM "appellations" WHERE CURRENT OF ref_cursor2;
END ;
CLOSE ref_cursor2;
ELSE
UPDTE "appellations" SET "Appelation" = para_Appelation,
;
IF v_total_cases > para_Score 
UPDATE "appellations" SET "Area" = 'High';
END LOOP;
;