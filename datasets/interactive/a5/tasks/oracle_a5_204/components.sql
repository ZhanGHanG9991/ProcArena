-- These procedures already exist in the database. Call them.
-- Do not recreate them, and do not change them.

CREATE OR REPLACE PROCEDURE sp_part1(para_Fname VARCHAR2, para_Major NUMBER, para_Treasurer_Vote NUMBER, para_Secretary_Vote NUMBER) IS CURSOR ref_cursor IS SELECT * FROM "Student" FOR UPDATE;
rec "Student" % ROWTYPE;
CURSOR ref_cursor2 IS SELECT * FROM "Voting_record" FOR UPDATE;
rec2 "Voting_record" % ROWTYPE;
BEGIN
    OPEN ref_cursor;
    LOOP
        FETCH ref_cursor INTO rec;
        EXIT WHEN ref_cursor % NOTFOUND;
        IF(rec."Fname" = para_Fname) THEN
            UPDATE "Student" SET "Major" = para_Major WHERE CURRENT OF ref_cursor;
        END IF;
    END LOOP;
    CLOSE ref_cursor;
    OPEN ref_cursor2;
    LOOP
        FETCH ref_cursor2 INTO rec2;
        EXIT WHEN ref_cursor2 % NOTFOUND;
        IF(rec2."Treasurer_Vote" = para_Treasurer_Vote) THEN
            UPDATE "Voting_record" SET "Secretary_Vote" = para_Secretary_Vote WHERE CURRENT OF ref_cursor2;
        END IF;
    END LOOP;
    CLOSE ref_cursor2;
END;

CREATE OR REPLACE PROCEDURE sp_part2(para_Treasurer_Vote NUMBER) IS BEGIN
    UPDATE "Voting_record" SET "Treasurer_Vote" = para_Treasurer_Vote;
END;
