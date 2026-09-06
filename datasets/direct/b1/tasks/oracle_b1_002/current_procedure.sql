CREATE OR REPLACE PROCEDURE sp(para_Club_ID IN NUMBER, para_Club_name IN VARCHAR2, para_Votes IN NUMBER, para_Residence IN VARCHAR2, para_Points IN NUMBER) IS CURSOR c2 IS SELECT "Votes", "Residence" FROM "player" WHERE "Votes" > para_Votes AND "Residence" LIKE para_Residence FOR UPDATE;
CURSOR c3 IS SELECT "Points" FROM "match_result" WHERE "Points" BETWEEN para_Points AND para_Points * 2;
CURSOR c4 IS SELECT "Club_ID", "Club_name" FROM "club" WHERE "Club_ID" > TRUNC(para_Club_ID / 2);
rec2 c2 % ROWTYPE;
rec3 c3 % ROWTYPE;
rec4 c4 % ROWTYPE;
temp_num NUMBER(10);
temp_text VARCHAR2(4000);
row_count NUMBER(10);
flag NUMBER(10);
BEGIN
    temp_num := 0;
    temp_text := '';
    row_count := 0;
    flag := 0;
    IF para_Club_ID < 10 THEN
        UPDATE "club" SET "Club_name" = 'INACTIVE' WHERE "Club_ID" < para_Club_ID;
        flag := 1;
    ELSIF para_Club_ID < 25 THEN
        OPEN c2;
        flag := 2;
    ELSIF para_Club_ID < 40 THEN
        OPEN c3;
        flag := 3;
    ELSE
        OPEN c4;
        flag := 4;
    END IF;
    IF flag = 2 OR flag = 3 OR flag = 4 THEN
        IF flag = 2 THEN
            LOOP
                FETCH c2 INTO rec2;
                EXIT WHEN c2 % NOTFOUND;
                row_count := ROUND(row_count + 1);
                IF rec2."Votes" < 50 THEN
                    UPDATE "player" SET "Residence" = 'COMPLETED' WHERE CURRENT OF c2;
                ELSE
                    temp_num := ROUND(temp_num + rec2."Votes");
                END IF;
            END LOOP;
            CLOSE c2;
        ELSIF flag = 3 THEN
            LOOP
                FETCH c3 INTO rec3;
                EXIT WHEN c3 % NOTFOUND;
                row_count := ROUND(row_count + 1);
                IF rec3."Points" > 100 THEN
                    temp_text := 'OVER_LIMIT';
                ELSIF rec3."Points" > 50 THEN
                    temp_text := 'WITHIN_RANGE';
                ELSE
                    temp_text := 'BELOW_MIN';
                END IF;
            END LOOP;
            CLOSE c3;
        ELSIF flag = 4 THEN
            LOOP
                FETCH c4 INTO rec4;
                EXIT WHEN c4 % NOTFOUND;
                row_count := ROUND(row_count + 1);
                IF MOD(rec4."Club_ID", 2) = 0 THEN
                    temp_num := ROUND(temp_num + 1);
                END IF;
            END LOOP;
            CLOSE c4;
        END IF;
    END IF;
    IF flag = 1 THEN
        DELETE FROM "club" WHERE "Club_ID" < para_Club_ID AND MOD("Club_ID", 2) = 0;
    ELSIF flag = 2 AND temp_num > 100 THEN
        UPDATE "match_result" SET "Points" = "Points" - 10 WHERE "Points" > 200;
    ELSIF flag = 3 AND temp_text = 'OVER_LIMIT' THEN
        DELETE FROM "match_result" WHERE "Points" > 150;
    ELSIF flag = 4 AND temp_num > 5 THEN
        UPDATE "club" SET "Club_name" = 'PROCESSED' WHERE "Club_ID" < para_Club_ID;
    ELSE
        UPDATE "player" SET "Residence" = 'DEFAULT' WHERE "Votes" IS NULL;
    END IF;
END sp;