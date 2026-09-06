CREATE OR REPLACE PROCEDURE sp(para_membership_amount VARCHAR2, para_Open_year VARCHAR2, para_Branch_ID VARCHAR2, para_Year VARCHAR2) IS
    CURSOR ref_cursor IS SELECT * FROM "branch" FOR UPDATE;
    rec "branch"%ROWTYPE;
    v_membership_amount VARCHAR2(4000);
    v_max_membership_amount NUMBER := 100;
    v_member_count NUMBER := 0;
    v_total_purchase_amount NUMBER := 0;
    CURSOR ref_cursor2 IS SELECT * FROM "purchase" FOR UPDATE;
    rec2 "purchase"%ROWTYPE;
BEGIN
    OPEN ref_cursor;
    LOOP
        FETCH ref_cursor INTO rec;
        EXIT WHEN ref_cursor%NOTFOUND;
        IF {SLOT_1} THEN
            v_membership_amount := {SLOT_2};
            IF {SLOT_3} THEN
                v_membership_amount := {SLOT_4};
                IF {SLOT_5} THEN
                    v_membership_amount := {SLOT_6};
                END IF;
            ELSIF {SLOT_7} THEN
                IF {SLOT_8} THEN
                    v_membership_amount := {SLOT_9};
                ELSE
                    v_membership_amount := {SLOT_10};
                END IF;
            END IF;
            UPDATE "branch"
               SET {SLOT_11} = {SLOT_12},
                   {SLOT_13} = {SLOT_14}
             WHERE CURRENT OF ref_cursor;
        END IF;
    END LOOP;
    CLOSE ref_cursor;

    OPEN ref_cursor2;
    LOOP
        FETCH ref_cursor2 INTO rec2;
        EXIT WHEN ref_cursor2%NOTFOUND;
        IF {SLOT_15} THEN
            SELECT COUNT(*) INTO v_member_count
              FROM "member" m
             WHERE {SLOT_16};
            IF {SLOT_17} THEN
                v_total_purchase_amount := {SLOT_18};
                UPDATE "purchase" SET {SLOT_19} = {SLOT_20} WHERE CURRENT OF ref_cursor2;
                UPDATE "membership_register_branch"
                   SET {SLOT_21} = {SLOT_22}
                 WHERE {SLOT_23};
            END IF;
        END IF;
    END LOOP;
    CLOSE ref_cursor2;

    IF {SLOT_24} THEN
        UPDATE "branch"
           SET {SLOT_25} = {SLOT_26}
         WHERE {SLOT_27};
    END IF;
END;