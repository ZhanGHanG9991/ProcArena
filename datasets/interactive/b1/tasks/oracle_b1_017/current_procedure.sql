CREATE OR REPLACE PROCEDURE sp(para_Highest_Position IN BINARY_FLOAT, para_Sales IN BINARY_FLOAT, para_Singer_ID IN NUMBER, para_Citizenship IN VARCHAR2) IS CURSOR cur IS SELECT "Singer_ID", "Citizenship" FROM "singer" WHERE "Singer_ID" > para_Singer_ID;
rec cur % ROWTYPE;
var1 NUMBER(10);
var2 VARCHAR2(4000);
BEGIN
    var1 := ROUND(para_Highest_Position * 2);
    var2 := CAST(para_Sales AS VARCHAR2);
    IF para_Highest_Position < 10 THEN
        UPDATE "song" SET "Highest_Position" = "Highest_Position" + para_Sales WHERE "Highest_Position" < var1;
    ELSIF para_Highest_Position < 20 THEN
        OPEN cur;
        LOOP
            FETCH cur INTO rec;
            EXIT WHEN cur % NOTFOUND;
            UPDATE "song" SET "Sales" = rec."Citizenship" WHERE "Highest_Position" = rec."Singer_ID";
            var1 := ROUND(var1 + 1);
        END LOOP;
        CLOSE cur;
    ELSIF para_Highest_Position < 30 THEN
        UPDATE "song" SET "Sales" = CONCAT("Sales", '_updated');
    ELSIF para_Highest_Position < 40 THEN
        IF para_Sales > 50 THEN
            UPDATE "song" SET "Highest_Position" = "Highest_Position" / 2;
        ELSE
            UPDATE "song" SET "Highest_Position" = "Highest_Position" * 3;
        END IF;
        DELETE FROM "singer" WHERE "Citizenship" IS NULL;
    ELSE
        UPDATE "song" SET "Sales" = 'final_state' WHERE "Highest_Position" > 100;
    END IF;
END sp;