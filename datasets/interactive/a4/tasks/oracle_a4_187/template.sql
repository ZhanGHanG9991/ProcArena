CREATE OR REPLACE PROCEDURE sp(
    para_gauge_id NUMBER,
    para_current_total_rainfall_mm NUMBER,
    para_current_intensity_mmh NUMBER,
    para_drought_threshold_mm NUMBER,
    para_data_retention_days NUMBER
) IS
    v_hist_sum_rain NUMBER;
    v_hist_avg_rain NUMBER;
    v_hist_avg_intensity NUMBER;
    v_hist_max_intensity NUMBER;
    v_hist_count NUMBER;
    v_live_count NUMBER;
    v_live_avg_rain NUMBER;
    v_live_avg_intensity NUMBER;
    v_live_max_intensity NUMBER;
    v_avg_energy_saved NUMBER;
    v_energy_readings NUMBER;
    v_avg_emissions NUMBER;
    v_min_emissions NUMBER;
    v_gauge_elevation NUMBER;
    v_gauge_status VARCHAR2(30);
    v_installation_location VARCHAR2(100);
    v_rain_ratio NUMBER;
    v_intensity_ratio NUMBER;
    v_elevation_penalty NUMBER;
    v_energy_factor NUMBER;
    v_emission_factor NUMBER;
    v_risk_score NUMBER;
    v_avg_threshold NUMBER;
    v_avg_severity NUMBER;
    v_warning_threshold NUMBER;
    v_scale_factor NUMBER;
    v_offset NUMBER;
    v_flood_risk_label VARCHAR2(30);
    v_membership_level VARCHAR2(10);
    v_cutoff_date DATE;
    v_row_rain_ratio NUMBER;
    v_row_intensity_ratio NUMBER;
    v_row_risk NUMBER;
    v_wind_note VARCHAR2(40);
    v_pressure_note VARCHAR2(40);
    CURSOR c_rain IS
        SELECT "id", "gaugeid", "rainfallmm", "rainfallintensitymmh", "temperaturecelsius", "humiditypercent", "windspeedmps", "atmosphericpressurehpa"
        FROM "rainfalldata"
        WHERE "gaugeid" = para_gauge_id
        FOR UPDATE;
    rec c_rain%ROWTYPE;
BEGIN
    SELECT NVL(SUM("totalrainfallmm"), 0), NVL(AVG("averagerainfallintensitymmh"), 0), NVL(MAX("maxrainfallintensitymmh"), 0), COUNT(*)
      INTO v_hist_sum_rain, v_hist_avg_intensity, v_hist_max_intensity, v_hist_count
      FROM "historicalrainfallanalysis"
     WHERE {SLOT_1};

    v_hist_avg_rain := {SLOT_2};

    SELECT COUNT(*), NVL(AVG("rainfallmm"), 0), NVL(AVG("rainfallintensitymmh"), 0), NVL(MAX("rainfallintensitymmh"), 0)
      INTO v_live_count, v_live_avg_rain, v_live_avg_intensity, v_live_max_intensity
      FROM "rainfalldata"
     WHERE {SLOT_3};

    SELECT NVL(AVG("energy_saved"), 0), COUNT(*)
      INTO v_avg_energy_saved, v_energy_readings
      FROM "energy_data";

    SELECT NVL(AVG("annual_emissions_tonnes"), 0), NVL(MIN("annual_emissions_tonnes"), 0)
      INTO v_avg_emissions, v_min_emissions
      FROM "carbon_emissions";

    BEGIN
        SELECT "elevationmeters", "status", "installationlocation"
          INTO v_gauge_elevation, v_gauge_status, v_installation_location
          FROM "raingauge"
         WHERE {SLOT_4};
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_gauge_elevation := {SLOT_5};
            v_gauge_status := {SLOT_6};
            v_installation_location := {SLOT_7};
    END;

    SELECT NVL(AVG("thresholdvalue"), 1), NVL(AVG("severitylevel"), 5)
      INTO v_avg_threshold, v_avg_severity
      FROM "rainfallwarningrule"
     WHERE {SLOT_8};

    v_warning_threshold := {SLOT_9};

    v_rain_ratio := {SLOT_10};
    v_intensity_ratio := {SLOT_11};
    v_elevation_penalty := {SLOT_12};
    v_energy_factor := {SLOT_13};
    v_emission_factor := {SLOT_14};
    v_risk_score := {SLOT_15};

    IF {SLOT_16} THEN
        v_risk_score := {SLOT_17};
    END IF;

    IF {SLOT_18} THEN
        v_risk_score := {SLOT_19};
    END IF;

    SELECT MAX(TO_DATE("analysistime", 'YYYY-MM-DD HH24:MI:SS'))
      INTO v_cutoff_date
      FROM "historicalrainfallanalysis";

    IF {SLOT_20} THEN
        v_cutoff_date := {SLOT_21};
    END IF;

    IF {SLOT_22} THEN
        v_flood_risk_label := {SLOT_23};
        v_membership_level := {SLOT_24};
        v_scale_factor := {SLOT_25};
        v_offset := {SLOT_26};
        UPDATE "rainfallwarningrule"
           SET {SLOT_27} = {SLOT_28},
               {SLOT_29} = {SLOT_30}
         WHERE {SLOT_31};

        UPDATE "rainfallwarningrule"
           SET {SLOT_32} = {SLOT_33}
         WHERE {SLOT_34};

        UPDATE "raingauge"
           SET {SLOT_35} = {SLOT_36}
         WHERE {SLOT_37};

    ELSIF {SLOT_38} THEN
        v_flood_risk_label := {SLOT_39};
        v_membership_level := {SLOT_40};
        v_scale_factor := {SLOT_41};
        v_offset := {SLOT_42};
        UPDATE "raingauge"
           SET {SLOT_43} = {SLOT_44},
               {SLOT_45} = {SLOT_46}
         WHERE {SLOT_47};

    ELSE
        v_flood_risk_label := {SLOT_48};
        v_membership_level := {SLOT_49};
        v_scale_factor := {SLOT_50};
        v_offset := {SLOT_51};
        DELETE FROM "rainfalldata"
         WHERE {SLOT_52};
    END IF;

    INSERT INTO "fuzzy_membership" ("id", "variable_name", "membership_level", "threshold_value")
    VALUES ((SELECT NVL(MAX("id"), 0) + 1 FROM "fuzzy_membership"), 'FloodRisk', v_membership_level, v_risk_score);

    DELETE FROM "historicalrainfallanalysis"
     WHERE {SLOT_53};

    OPEN c_rain;
    LOOP
        FETCH c_rain INTO rec;
        EXIT WHEN c_rain%NOTFOUND;

        v_row_rain_ratio := {SLOT_54};
        v_row_intensity_ratio := {SLOT_55};
        v_row_risk := {SLOT_56};

        IF {SLOT_57} THEN
            v_row_risk := {SLOT_58};
        END IF;

        IF {SLOT_59} THEN
            DELETE FROM "rainfalldata" WHERE CURRENT OF c_rain;
        ELSE
            v_wind_note := {SLOT_60};
            v_pressure_note := {SLOT_61};
            IF {SLOT_62} THEN
                v_row_risk := {SLOT_63};
                v_wind_note := {SLOT_64};
            END IF;
            IF {SLOT_65} THEN
                v_row_risk := {SLOT_66};
                v_pressure_note := {SLOT_67};
            END IF;
            UPDATE "rainfalldata"
               SET {SLOT_68} = {SLOT_69}
             WHERE CURRENT OF c_rain;
        END IF;
    END LOOP;
    CLOSE c_rain;

    COMMIT;
END;