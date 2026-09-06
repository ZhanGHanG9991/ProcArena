CREATE OR REPLACE PROCEDURE sp(para_rank integer, para_i_id integer, para_a_id integer) LANGUAGE plpgsql AS
$$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM review WHERE "rank" = para_rank OR "i_id" = para_i_id) THEN
        INSERT INTO review("a_id") VALUES (para_a_id);
    END IF;
END;
$$;