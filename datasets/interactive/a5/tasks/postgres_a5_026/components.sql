-- These procedures already exist in the database. Call them.
-- Do not recreate them, and do not change them.

CREATE OR REPLACE PROCEDURE sp_part1(para_catalog_entry_id integer, para_price_in_euros real, para_catalog_id integer, para_catalog_name text) LANGUAGE plpgsql AS
$$
DECLARE
    cur CURSOR FOR SELECT "catalog_id", "catalog_name" FROM "Catalogs" WHERE "catalog_id" > para_catalog_id;
    rec RECORD;
    var1 integer;
    var2 text;
BEGIN
    var1 := para_catalog_entry_id * 2;
    var2 := para_price_in_euros::text;
    IF para_catalog_entry_id < 10 THEN
        UPDATE "Catalog_Contents" SET "catalog_entry_id" = "catalog_entry_id" + para_price_in_euros WHERE "catalog_entry_id" < var1;
        DELETE FROM "Catalogs" WHERE "catalog_id" = para_catalog_id AND "catalog_name" LIKE var2;
    ELSIF para_catalog_entry_id < 20 THEN
        OPEN cur;
        LOOP
            FETCH cur INTO rec;
            EXIT WHEN NOT FOUND;
            UPDATE "Catalog_Contents" SET "price_in_euros" = rec."catalog_name" WHERE "catalog_entry_id" = rec."catalog_id";
            var1 := var1 + 1;
        END LOOP;
        CLOSE cur;
    ELSIF para_catalog_entry_id < 30 THEN
        UPDATE "Catalogs" SET "catalog_name" = var2 WHERE "catalog_id" < para_catalog_id;
        UPDATE "Catalog_Contents" SET "price_in_euros" = CONCAT("price_in_euros", '_updated');
        DELETE FROM "Catalogs" WHERE "catalog_id" % 5 = 0;
    ELSIF para_catalog_entry_id < 40 THEN
        IF para_price_in_euros > 50 THEN
            UPDATE "Catalog_Contents" SET "catalog_entry_id" = "catalog_entry_id" / 2;
        ELSE
            UPDATE "Catalog_Contents" SET "catalog_entry_id" = "catalog_entry_id" * 3;
        END IF;
        DELETE FROM "Catalogs" WHERE "catalog_name" IS NULL;
        INSERT INTO "Catalogs" ("catalog_id", "catalog_name") VALUES (var1, 'fallback');
    ELSE
        INSERT INTO "Catalogs" ("catalog_id", "catalog_name") VALUES (para_catalog_id, para_catalog_name);
        UPDATE "Catalog_Contents" SET "price_in_euros" = 'final_state' WHERE "catalog_entry_id" > 100;
    END IF;
END;
$$;

CREATE OR REPLACE PROCEDURE sp_part2(para_catalog_id integer, para_catalog_name text) LANGUAGE plpgsql AS
$$
BEGIN
    INSERT INTO "Catalogs" ("catalog_id", "catalog_name") VALUES (para_catalog_id, para_catalog_name) ON CONFLICT("catalog_id") DO UPDATE SET "catalog_name" = EXCLUDED."catalog_name";
END;
$$;
