CREATE OR REPLACE PROCEDURE sp(para_Secretary_Vote NUMBER, para_Class_Senator_Vote NUMBER, para_President_Vote NUMBER, para_Registration_integer VARCHAR2) IS sum_val NUMBER;
BEGIN-- TODO: TODO: finish the pre-delete housekeeping: aggregate the secretary votes, clean up orphaned president-vote rows tied to students, handle the conditional senator cleanup/insert, and update registrations from the parameter where secretary votes align, before the main deletes below.

    DELETE FROM "Voting_record" WHERE "President_Vote" < para_President_Vote;
    DELETE FROM "Voting_record" WHERE "Registration_integer" = para_Registration_integer AND "Class_Senator_Vote" > para_Class_Senator_Vote;
END;