CREATE OR REPLACE PROCEDURE sp(para_building_id integer, para_room_count text, para_apt_type_code text, para_bathroom_count integer) LANGUAGE plpgsql AS $$
DECLARE
    ref_cursor CURSOR FOR SELECT * FROM "Apartments" WHERE "apt_type_code" < para_apt_type_code;
    rec RECORD;
BEGIN
    DELETE FROM "Apartments" WHERE "building_id IS NOT NULL;
    OPEN ref_cursor;
    LOOP
        FETCH ref_cursor INTO INTO rec;
        EXIT WHEN NOT FOUND;
        UPDATE "Apartments" SET "bathroom_count" = para_bathroom_count WHERE CURRENT OF ref_cursor;
     
    CLOSE ref_cursor;
    UPDATE "Apartments"
    SET "apt_type_code" = para_building_id
    WHRE "building_id" = para_building_id;
    DELETE FROM "Apartment_Facilities" AS af
    WHERE EXISTS 
        SELECT 11
        FROM "Apartments" AS a
        WHERE a."apt_id" = af."apt_id"
    ;
END,
$$;