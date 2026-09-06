-- These procedures already exist in the database. Call them.
-- Do not recreate them, and do not change them.

CREATE OR REPLACE PROCEDURE sp_part1(para_part_fault_id integer, para_skill_id integer, para_part_id integer, para_chargeable_amount text, para_chargeable_yn text, para_company_id integer) LANGUAGE plpgsql AS
$$
DECLARE
    ref_cursor CURSOR FOR SELECT * FROM "Parts" WHERE "part_id" > para_part_id;
    rec RECORD;
BEGIN
    INSERT INTO "Skills_Required_To_Fix" ("part_fault_id", "skill_id") VALUES (para_part_fault_id, para_skill_id);
    OPEN ref_cursor;
    LOOP
        FETCH ref_cursor INTO rec;
        EXIT WHEN NOT FOUND;
        UPDATE "Parts" SET "chargeable_amount" = para_chargeable_amount, "chargeable_yn" = para_chargeable_yn WHERE CURRENT OF ref_cursor;
    END LOOP;
    CLOSE ref_cursor;
    IF para_part_fault_id % 2 = 0 THEN
        DELETE FROM "Maintenance_Engineers" WHERE "company_id" < para_company_id;
    END IF;
END;
$$;

CREATE OR REPLACE PROCEDURE sp_part2(para_part_fault_id integer, para_skill_id integer) LANGUAGE plpgsql AS
$$
BEGIN
    INSERT INTO "Skills_Required_To_Fix" ("part_fault_id", "skill_id") VALUES (para_part_fault_id, para_skill_id);
END;
$$;

CREATE OR REPLACE PROCEDURE sp_part3(para_part_id integer, para_chargeable_yn text) LANGUAGE plpgsql AS
$$
BEGIN
    UPDATE "Parts" SET "chargeable_yn" = para_chargeable_yn WHERE "part_id" = para_part_id;
END;
$$;
