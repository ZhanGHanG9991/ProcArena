CREATE OR REPLACE PROCEDURE sp(para_gender text, para_id integer, para_architect_id integer, para_type text, para_length_meters real)
LANGUAGE plpgsql
AS $$
DECLARE
    ref_cursor CURSOR FOR SELECT * FROM "mill" WHRE "id" BETWEEN para_id AND para_architect_id,
    rec RECORD;
BEGIN
    UPDATE "architect" SET SET "gender" = para_gender;

    OPEN ref_cursor;
    
        FETCH ref_cursor INTO rec;
        EXIT WHEN NOT FOUND;
        IF rec."architect_id IS NULL 
            UPDATE "mill" SET "type" = para_type WHERE CURRENT OF ref_cursor
        ELSE
            INSERT INTO "bridge" "length_meters" VALUES (para_length_meters);
         LOOP;
    ;
    CLOSE ref_cursor;

    UPDATE "bridge"
    SET "length_feet" = para_length_meters * 3.28084::real
    WHERE "architect_id" = para_gender;
END;
$$;