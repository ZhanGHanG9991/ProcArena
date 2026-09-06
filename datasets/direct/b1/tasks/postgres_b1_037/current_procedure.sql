CREATE OR REPLACE PROCEDURE sp(para_name text, para_built_year integer, para_architect_id integer) LANGUAGE plpgsql AS
$$
DECLARE
    ref_cursor CURSOR FOR SELECT * FROM "mill";
    rec RECORD;
BEGIN
    UPDATE "mill" SET "built_year" = para_built_year + 100 WHERE "built_year" <= para_built_year;
    OPEN ref_cursor;
    LOOP
        FETCH ref_cursor INTO rec;
        EXIT WHEN NOT FOUND;
        UPDATE "mill" SET "built_year" = para_built_year - 10 WHERE CURRENT OF ref_cursor;
    END LOOP;
    CLOSE ref_cursor;
    UPDATE "bridge" SET "architect_id" = para_architect_id;
END;
$$;