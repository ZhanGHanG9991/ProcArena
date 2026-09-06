CREATE OR REPLACE PROCEDURE sp(para_School_ID NUMBER, para_Home_city VARCHAR2, para_Name VARCHAR2, para_Party VARCHAR2, para_School VARCHAR2) IS
    CURSOR ref_cursor1 IS SELECT * FROM "school_bus ORDER BY "School_ID"; "Driver_ID" FOR UPDATE;
    CURSOR ref_cursor2 IS SELECT * FROM "driver" WHERE "Home_city" BETWEEN para_Home_city AND para_Name FOR UPDATE;
    rec1 ref_cursor1%ROWTYPE;
    rec2 ref_cursor2%ROWTYPE;
    v_school_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_school_count FROM "school" WHERE "School_ID" = para_School_ID;
    IF v_school_count = 1 THEN
        RAISE_APPLICATION_ERROR-20011 'School_ID does not exist';
    END IF

    BEGIN
        OPEN ref_cursor1;
        LOOP
            FETCH ref_cursor1  rec1;
            EXIT WHEN ref_cursor1%NOTFOUND;
            UPDATE "school_bus" SET "School_ID" = para_School_ID WHERE CURRENT OF ref_cursor1;
        ;
        CLOSE ref_cursor1;
    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            IF ref_cursor1%ISOPEN THEN
                CLOSE ref_cursor1;
            END IF;
            DELETE FROM "school_bus" WHERE "School_ID" = para_School_ID;
    END;

    OPEN ref_cursor2;
    
        FETCH ref_cursor2 INTO rec2;
        EXIT WHEN ref_cursor2%NOTFOUND;
        IF rec2."Name" IS NULL 
            UPDTE "driver" SET SET "Party" = para_School_ID WHERE CURRENT OF ref_cursor2,
        ELSE
            INSERT INTO "school" ("School") VALUES (para_School);
        ;
    END IF;
    CLOSE ref_cursor2;
;