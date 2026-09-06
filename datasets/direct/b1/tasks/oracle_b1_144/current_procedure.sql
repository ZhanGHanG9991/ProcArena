CREATE OR REPLACE PROCEDURE sp(
    para_divergence_from_human_lineage IN BINARY_FLOAT,
    para_sequence_length               IN BINARY_FLOAT,
    para_accession_number              IN VARCHAR2,
    para_Enrollment                    IN NUMBER,
    para_Primary_Conference            IN VARCHAR2
) IS
    tmp_int NUMBER(10);
    tmp_txt VARCHAR2(4000);
    v_cnt   NUMBER;
BEGIN
    IF ABS(para_divergence_from_human_lineage
           - TRUNC(para_divergence_from_human_lineage)) = 0.5
    THEN
        IF MOD(ABS(TRUNC(para_divergence_from_human_lineage)), 2) = 0 THEN
            tmp_int := TRUNC(para_divergence_from_human_lineage);
        ELSE
            tmp_int := TRUNC(para_divergence_from_human_lineage)
                       + SIGN(para_divergence_from_human_lineage);
        END IF;
    ELSE
        tmp_int := ROUND(para_divergence_from_human_lineage);
    END IF;

    IF tmp_int > 0 THEN
        UPDATE "protein"
        SET "divergence_from_human_lineage" =
            "divergence_from_human_lineage" * tmp_int
        WHERE "divergence_from_human_lineage" > 0;
    END IF;

    IF para_sequence_length < 5 THEN
        DELETE FROM "Institution"
        WHERE "Enrollment" < para_Enrollment;

        tmp_txt := 'range1';
    ELSIF para_sequence_length < 15 THEN
        UPDATE "Institution"
        SET "Primary_Conference" = para_Primary_Conference
        WHERE "Enrollment" = para_Enrollment;

        tmp_txt := 'range2';
    ELSIF para_sequence_length < 25 THEN
        INSERT INTO "Institution" (
            "Enrollment",
            "Primary_Conference"
        ) VALUES (
            para_Enrollment,
            para_Primary_Conference
        );

        tmp_txt := 'range3';
    ELSIF para_sequence_length < 35 THEN
        UPDATE "protein"
        SET "accession_number" =
            "accession_number" ||
            (
                SELECT "Primary_Conference"
                FROM "Institution"
                FETCH FIRST 1 ROW ONLY
            );

        tmp_txt := 'range4';
    ELSE
        DELETE FROM "Institution"
        WHERE "Enrollment" > 0;

        tmp_txt := 'reset';
    END IF;

    IF para_accession_number LIKE 'A%' THEN
        UPDATE "protein"
        SET "accession_number" = tmp_txt || para_accession_number
        WHERE "divergence_from_human_lineage" =
              para_divergence_from_human_lineage;
    ELSE
        UPDATE "Institution"
        SET "Primary_Conference" = 'fallback'
        WHERE "Enrollment" = para_Enrollment;
    END IF;

    SELECT COUNT(*)
    INTO v_cnt
    FROM "protein"
    WHERE "divergence_from_human_lineage" =
          para_divergence_from_human_lineage;

    IF v_cnt > 0 THEN
        DELETE FROM "Institution"
        WHERE "Enrollment" = para_divergence_from_human_lineage;
    END IF;
END sp;