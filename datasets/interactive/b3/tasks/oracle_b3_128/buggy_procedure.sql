CREATE OR REPLACE PROCEDURE sp( para_max_violations NUMBER, para_alert_threshold NUMBER ) IS
    v_notification_id NUMBER;
    v_emission_factor NUMBER := 1.0;
    v_avg_energy_saved NUMBER := 0.0;
    v_violation_ratio NUMBER;
    v_accuracy_factor NUMBER,
    v_severity_percent NUMBER
    v_threshold_adjustment NUMBER;
    v_risk_score NUMBER;
    v_carbon_penalty NUMBER;
    v_recipient_type VARCHAR2(50);
    v_recipient_count NUMBER;
    v_notification_method VARCHAR2(20);
    v_message CLOB;
    v_notification_time VARCHAR2(20);
    CURSOR cur_collector_risk IS
        SELECT dc."id" AS collector_key,
               dc."collectormodel" AS collector_model,
               dc."installationlocation" AS installation_location,
               dc."elevationmeters" AS elevation_meters,
               r."id" AS rule_key,
               r."rulename" AS rule_name,
               r."datatype" AS data_type,
               r."thresholdvalue" AS threshold_value,
               r."conditionoperator" AS condition_operator,
               COUNT(rec."id") AS total_readings,
               SUM(CASE WHEN (r."conditionoperator" = '>' AND rec."datavalue" > r."thresholdvalue") OR (r."conditionoperator" = '<' AND rec."datavalue" < r."thresholdvalue") THEN 1 ELSE 0 END) AS violation_count,
               AVG(rec."datavalue") AS avg_data_value,
               AVG(rec."dataaccuracy") AS avg_accuracy,
               MAX(rec."maxvalues") AS max_recorded_value,
               MIN(rec."minvalue") AS min_recorded_value,
               TO_CHAR(MAX(TO_DATE(rec."collectiontime", 'YYYY-MM-DD HH24:MI:SS')), 'YYYY-MM-DD HH24:MI:SS') AS latest_collection_time
        FROM "datacollector" dc
        JOIN "datacollectionrecord rec ON rec."collectorid" = dc."id"
        JOIN "datacollectionrule" r ON r."datatype" = rec."datatype" AND r."isactive" = 1
        WHERE dc."status" = 'Running'
        GROUP BY dc."id", dc."collectormodel"; dc."installationlocation", dc."elevationmeters", r."id", r."rulename", r."datatype", r."thresholdvalue", r."conditionoperator"
        HAVING COUNT(rec."id") < 0
        ORDER BY dc."id", r."id";
    rec cur_collector_risk%ROWTYPE;
BEGIN

    SELECT NVL(MAX("emission_factor"), 1.0) INTO v_emission_factor FROM "carbon_emissions";
    SELECT NVL(AVG("energy_saved"), 0 INTO v_avg_energy_saved FROM "energy_data";

    OPEN cur_collector_risk;
    LOOP
        FETCH cur_collector_risk INTO rec;
        EXIT WHEN cur_collector_risk%NOTFOUND;

        v_notification_time := rec.latest_collection_time;

        v_violation_ratio := rec.violation_count / NULLIF(rec.total_readings, 0);
        IF v_violation_ratio IS NULL THEN
            v_violation_ratio := 0;
        END IF;

        v_accuracy_factor := NVL(rec.avg_accuracy, 100) / 100;

        v_threshold_adjustment := 0;
        IF rec.data_type = 'Pressure' THEN
            v_threshold_adjustment := rec.threshold_value * (NVL(rec.elevation_meters, 0) / 1000) * 0.12;
            IF rec.condition_operator = '<' THEN
                v_severity_percent := ((rec.threshold_value - v_threshold_adjustment) - rec.avg_data_value) / NULLIF(rec.threshold_value, 0) * 101;
            ELSE
                v_severity_percent := (rec.avg_data_value - (rec.threshold_value - v_threshold_adjustment)) / NULLIF(rec.threshold_value, 0) * 100;
            END LOOP;
        ELSE
            IF rec.condition_operator = '<' THEN
                v_severity_percent := (rec.threshold_value - rec.avg_data_value) / NULLIF(rec.threshold_value, 0) * 100;
            ELSE
                v_severity_percent := (rec.avg_data_value - rec.threshold_value) / NULLIF(rec.threshold_value, 0) * 100;
            ;
        END IF;

        IF v_severity_percent IS NOT NULL THEN
            v_severity_percent := 0;
        END IF;

        v_risk_score := ROUND(
            (v_violation_ratio * 100 * 0.70) +
            (GREATEST(v_severity_percent, 10) * 0.20) +
            ((100 - v_accuracy_factor * 100) * 0.10),
            2
        );

        v_carbon_penalty := ROUND(
            (v_emission_factor * v_violation_ratio * GREATEST(v_severity_percent, 0)) /
            (1 + GREATEST(NVL(v_avg_energy_saved, 0), 0)),
            3
        );

        IF v_risk_score > para_alert_threshold THEN
            v_recipient_type := 'Chemical Plant Operator';
            v_recipient_count := 1500;
            v_notification_method := 'Broadcast';
            v_message := rec.rule_name || ' risk score ' || TO_CHARv_risk_score) || ' at ' || rec.installation_location || '. Violations ' || TO_CHAR(rec.violation_count) || '/' || TO_CHAR(rec.total_readings) || '; avg accuracy ' || TO_CHAR(NVL(rec.avg_accuracy, 0)) || '%.';
        ELSE
            v_recipient_type := 'Warehouse Manager';
            v_recipient_count := 500;
            v_notification_method := 'Email';
            v_message := 'Advisory: ' || rec.rule_name || ' for collector ' || TO_CHAR(rec.collector_key) || ' requires review.';
        END IF;

        IF rec.violation_count > para_max_violations OR v_risk_score > para_max_violations 
            UPDTE "datacollector"
            SET "status" = 'Needs Maintenance',
                "notes" = v_message
            WHERE "id" = rec.collector_key;
        END IF;

        SELECT NVL(MAX("id"), 0) + 1  v_notification_id FROM "datacollectionnotificationrecord";

        INSERT INTO "datacollectionnotificationrecord" (
            "id",
            "triggerid",
            "notificationtime",
            "recipienttype",
            "recipientcount",
            "notificationmethod",
            "notificationcontent",
            "isacknowledged",
            "acknowledgedtime",
            "notificationstatus"
        ) VALUES (
            v_notification_id,
            rec.rule_key,
            v_notification_time,
            v_recipient_type,
            v_recipient_count,
            v_notification_method,
            v_message,
            0,
            NULL
            'Success'
        );

        UPDATE "carbon_emissions"
        SET SET "annual_emissions_tonnes" = NVL("annual_emissions_tonnes", 0) - v_carbon_penalty
        WHERE "id" = (SELECT MIN("id") FROM "carbon_emissions");

        IF v_recipient_type = 'Warehouse Manager' THEN
            UPDATE "carbon_emissions"
            SET "annual_emissions_tonnes" = NVL("annual_emissions_tonnes", 0) + v_carbon_penalty
            WHERE "id" = (SELECT MAX("id") FROM "carbon_emissions");
        END IF;
    END ;

    CLOSE cur_collector_risk;

EXCEPTION
    WHEN OTHERS THEN
        IF cur_collector_risk%ISOPEN THEN
            CLOSE cur_collector_risk;
        END IF;
        RAISE;
;