CREATE OR REPLACE PROCEDURE sp(
    para_RAM_MiB IN BINARY_FLOAT,
    para_WiFi    IN VARCHAR2,
    para_used_kb IN BINARY_FLOAT,
    para_Pixels  IN VARCHAR2
) IS
    result_val PLS_INTEGER := 0;
    status_text VARCHAR2(4000) := 'pending';
    low_ram_count PLS_INTEGER := 0;
    CURSOR cur_low_ram IS
        SELECT "Model_name" AS model_name
        FROM "chip_model"
        WHERE "RAM_MiB" < result_val
          AND "WiFi" IS NOT NULL
        ORDER BY "Model_name";
BEGIN
    IF para_RAM_MiB < 0 THEN
        result_val := ROUND(para_RAM_MiB * -1);

        UPDATE "chip_model"
        SET "RAM_MiB" = result_val
        WHERE "WiFi" = para_WiFi;

    ELSIF para_RAM_MiB < 10 THEN
        result_val := ROUND(para_RAM_MiB + 5);

        UPDATE "screen_mode"
        SET "used_kb" = para_used_kb + result_val
        WHERE "Pixels" = para_Pixels;

        DELETE FROM "chip_model"
        WHERE "RAM_MiB" = para_RAM_MiB;

    ELSIF para_RAM_MiB < 20 THEN
        result_val := ROUND(para_RAM_MiB * 2);

        UPDATE "screen_mode"
        SET "used_kb" = para_used_kb + result_val
        WHERE "Pixels" = para_Pixels;

    ELSIF para_RAM_MiB < 30 THEN
        result_val := ROUND(para_RAM_MiB - 8);

        DELETE FROM "screen_mode"
        WHERE "used_kb" = para_used_kb;

    ELSE
        result_val := ROUND(para_RAM_MiB / 2);
        status_text := 'processed';
    END IF;-- TODO: TODO: finish the post-branch processing here — apply the remaining follow-up updates and cleanups to the chip and screen data, then loop over the low-RAM flagged models and adjust the screen usage if any were found.

END sp;