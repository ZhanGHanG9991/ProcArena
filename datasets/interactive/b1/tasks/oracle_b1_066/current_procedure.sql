CREATE OR REPLACE PROCEDURE sp(para_Country_ID NUMBER, para_Name VARCHAR2) IS CURSOR ref_cursor IS SELECT * FROM "roller_coaster" WHERE "Country_ID" >= para_Country_ID FOR UPDATE;
rec "roller_coaster" % ROWTYPE;
BEGIN
    OPEN ref_cursor;
    LOOP
        FETCH ref_cursor INTO rec;
        EXIT WHEN ref_cursor % NOTFOUND;
        UPDATE "roller_coaster" SET "Name" = para_Name WHERE CURRENT OF ref_cursor;
    END LOOP;
    CLOSE ref_cursor;
    UPDATE "roller_coaster" SET "Name" = 'Default' WHERE "Country_ID" <= para_Country_ID;
END;