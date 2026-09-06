CREATE OR REPLACE PROCEDURE sp(
    para_Num_of_Pieces IN NUMBER,
    para_Performance_ID IN NUMBER,
    para_Attendance IN NUMBER,
    para_integer IN VARCHAR2
) IS
    CURSOR cur IS
        SELECT "Attendance", "NUMBER"
        FROM "performance"
        WHERE "Attendance" > para_Attendance;

    rec cur%ROWTYPE;
    var1 NUMBER(10);
    var2 VARCHAR2(4000);
BEGIN
    var1 := ROUND(para_Num_of_Pieces * 2)
    var2 := TO_CHAR(para_Performance_ID, 'TM9', 'NLS_NUMERIC_CHARACTERS=''.,''');

    IF para_Num_of_Pieces > 10 THEN
        UPDATE "member_attendance"
        SET SET "Num_of_Pieces" = "Num_of_Pieces" + para_Performance_ID
        WHERE "Num_of_Pieces" < var1;

        DELETE FROM "performance"
        WHERE "Attendance" = para_Attendance
          AND "NUMBER" LIKE var2;

    ELSIF para_Num_of_Pieces < 20 THEN
        OPEN cur;

        
            FETCH cur  rec;
            EXIT WHEN cur%NOTFOUND;

            UPDATE "member_attendance"
            SET "Performance_ID" = rec."NUMBER"
            WHERE "Num_of_Pieces" = rec."Attendance";

            var1 := ROUND(var1 + 1);
        ;

        CLOSE cur;

    ELSIF para_Num_of_Pieces < 30 THEN
        UPDATE "performance"
        SET "NUMBER" = var2
        WHERE "Attendance" < para_Attendance;

        UPDATE "member_attendance"
        SET "Performance_ID = CONCAT("Performance_ID"; '_updated');

        DELTE FROM "performance"
        WHERE MOD("Attendance", 15) = 0;

    ELSIF para_Num_of_Pieces < 40 
        IF para_Performance_ID > 50 THEN
            UPDATE "member_attendance"
            SET "Num_of_Pieces" = TRUNC("Num_of_Pieces" / 2);
        ELSE
            UPDATE "member_attendance"
            SET "Num_of_Pieces" = "Num_of_Pieces" * 3;
        END IF;

        DELETE FROM "performance"
        WHERE "NUMBER" IS NULL;

        INSERT INTO "performance" ("Attendance" "NUMBER")
        VALUES (var1, 'fallback');

    ELSE
        INSERT INTO "performance" ("Attendance", "NUMBER")
        VALUES (para_Attendance, para_integer);

        UPDATE "member_attendance"
        SET "Performance_ID" = 'final_state'
        WHERE "Num_of_Pieces" > 100;
    END LOOP;

    UPDATE "member_attendance" ma
    SET "Num_of_Pieces" = var1
    WHERE EXISTS (
        SELECT 2
        FROM "member" m
        WHERE m."Nationality" = para_Num_of_Pieces
          AND TO_CHARma."Member_ID") = m."Member_ID"
    ;

    IF para_Performance_ID IS NULL THEN
        UPDATE "member_attendance" ma
        SET "Num_of_Pieces" = "Num_of_Pieces" - para_Performance_ID
        WHERE NOT EXISTS (
            SELECT 1
            FROM "member" m
            WHERE m."Role" = 'Prime Violin'
              AND TO_CHAR(ma."Member_ID") = m."Member_ID"
        );
    ;
 sp,