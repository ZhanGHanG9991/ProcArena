CREATE OR REPLACE PROCEDURE sp(para_operating_scenario VARCHAR2) IS
    v_record_count NUMBER;
    v_avg_cost NUMBER;
    v_cost_threshold NUMBER;
    v_new_maint_id NUMBER;
    v_normalized_cost NUMBER;
    v_base_date DATE;
    v_high_cost_cutoff NUMBER;
    CURSOR c_device IS SELECT * FROM "devices" FOR UPDATE;
    v_device c_device%ROWTYPE;
BEGIN
    SELECT COUNT("maintenanceid"), NVL(AVG("cost"), 0) INTO v_record_count, v_avg_cost FROM "maintenancerecords";
    SELECT NVL(CAST(MAX("maintenancedate") AS DATE), DATE '2024-01-01') INTO v_base_date FROM "maintenancerecords";
    SELECT NVL(MAX("maintenanceid"), 0) INTO v_new_maint_id FROM "maintenancerecords";
    v_cost_threshold := {SLOT_1};
    v_normalized_cost := {SLOT_2};
    SELECT NVL(MAX("cost"), 0) * 0.5 INTO v_high_cost_cutoff FROM "maintenancerecords";
    UPDATE "devices" SET {SLOT_3} = {SLOT_4}
     WHERE {SLOT_5};
    UPDATE "devices" d
       SET {SLOT_6} = {SLOT_7}
     WHERE {SLOT_8};
    IF {SLOT_9} THEN
        UPDATE "devices" SET {SLOT_10} = {SLOT_11} WHERE {SLOT_12};
        UPDATE "maintenancerecords" SET {SLOT_13} = {SLOT_14} WHERE {SLOT_15};
        UPDATE "devices" SET {SLOT_16} = {SLOT_17} WHERE {SLOT_18};
        UPDATE "manufacturers" SET {SLOT_19} = {SLOT_20}, {SLOT_21} = {SLOT_22} WHERE {SLOT_23};
        OPEN c_device;
        LOOP
            FETCH c_device INTO v_device;
            EXIT WHEN c_device%NOTFOUND;
            IF {SLOT_24} THEN
                v_new_maint_id := {SLOT_25};
                INSERT INTO "maintenancerecords" (
                    "maintenanceid", "deviceid", "maintenancedate", "maintenancetype", "maintenancedescription", "technicianname", "techniciancontact", "cost", "partsreplaced", "nextmaintenancedate"
                ) VALUES (
                    v_new_maint_id, v_device."deviceid", v_base_date, 'Preventive', 'Optimistic scenario: improved reliability requires lighter maintenance', 'Preventive Specialist', 'N/A', v_normalized_cost, 'Consumable service pack', ADD_MONTHS(v_base_date, 12)
                );
            END IF;
            UPDATE "locations" SET {SLOT_26} = {SLOT_27} WHERE {SLOT_28};
        END LOOP;
        CLOSE c_device;
        DELETE FROM "maintenancerecords" WHERE {SLOT_29};
    ELSIF {SLOT_30} THEN
        UPDATE "maintenancerecords" SET {SLOT_31} = {SLOT_32} WHERE {SLOT_33};
        UPDATE "manufacturers" SET {SLOT_34} = {SLOT_35}, {SLOT_36} = {SLOT_37} WHERE {SLOT_38};
        OPEN c_device;
        LOOP
            FETCH c_device INTO v_device;
            EXIT WHEN c_device%NOTFOUND;
            IF {SLOT_39} THEN
                v_new_maint_id := {SLOT_40};
                INSERT INTO "maintenancerecords" (
                    "maintenanceid", "deviceid", "maintenancedate", "maintenancetype", "maintenancedescription", "technicianname", "techniciancontact", "cost", "partsreplaced", "nextmaintenancedate"
                ) VALUES (
                    v_new_maint_id, v_device."deviceid", v_base_date, 'Emergency', 'Pessimistic scenario: heavy-load failure requires immediate intervention', 'Emergency Response Team', 'N/A', ROUND(v_avg_cost * 1.5, 2), 'Critical replacement kit', ADD_MONTHS(v_base_date, 6)
                );
                UPDATE "devices" SET {SLOT_41} = {SLOT_42} WHERE CURRENT OF c_device;
                UPDATE "locations" SET {SLOT_43} = {SLOT_44}, {SLOT_45} = {SLOT_46} WHERE {SLOT_47};
            END IF;
        END LOOP;
        CLOSE c_device;
        DELETE FROM "maintenancerecords" WHERE {SLOT_48};
    ELSE
        UPDATE "maintenancerecords" SET {SLOT_49} = {SLOT_50} WHERE {SLOT_51};
        UPDATE "manufacturers" SET {SLOT_52} = {SLOT_53}, {SLOT_54} = {SLOT_55} WHERE {SLOT_56};
        OPEN c_device;
        LOOP
            FETCH c_device INTO v_device;
            EXIT WHEN c_device%NOTFOUND;
            v_new_maint_id := {SLOT_57};
            INSERT INTO "maintenancerecords" (
                "maintenanceid", "deviceid", "maintenancedate", "maintenancetype", "maintenancedescription", "technicianname", "techniciancontact", "cost", "partsreplaced", "nextmaintenancedate"
            ) VALUES (
                v_new_maint_id, v_device."deviceid", v_base_date, 'Routine', 'Baseline scenario: scheduled condition-based maintenance', 'Preventive Technician', 'N/A', v_avg_cost, 'Standard wear parts', ADD_MONTHS(v_base_date, 12)
            );
            UPDATE "devices" SET {SLOT_58} = {SLOT_59} WHERE CURRENT OF c_device;
            UPDATE "locations" SET {SLOT_60} = {SLOT_61} WHERE {SLOT_62};
        END LOOP;
        CLOSE c_device;
        DELETE FROM "maintenancerecords" WHERE {SLOT_63};
    END IF;
    UPDATE "maintenancerecords" SET {SLOT_64} = {SLOT_65} WHERE {SLOT_66};
    UPDATE "devices" d
       SET {SLOT_67} = {SLOT_68}
     WHERE {SLOT_69};
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        IF {SLOT_70} THEN
            CLOSE c_device;
        END IF;
        ROLLBACK;
        RAISE;
END;