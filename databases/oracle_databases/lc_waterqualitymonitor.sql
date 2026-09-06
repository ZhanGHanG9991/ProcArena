CREATE TABLE "waterqualitydata" (
    "id" NUMBER NOT NULL,
    "monitorid" NUMBER,
    "collectiontime" VARCHAR2(20 CHAR),
    "phvalue" NUMBER(5,2),
    "dissolvedoxygenmgl" NUMBER(10,2),
    "turbidityntu" NUMBER(10,2),
    "temperaturecelsius" NUMBER(10,2),
    "conductivityuscm" NUMBER(10,2),
    "totaldissolvedsolidsmgl" NUMBER(10,2),
    "ammonianitrogenmgl" NUMBER(10,2),
    "nitratenitrogenmgl" NUMBER(10,2),
    "notes" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "waterqualitymonitor" (
    "id" NUMBER NOT NULL,
    "monitormodel" VARCHAR2(100 CHAR),
    "installationlocation" VARCHAR2(255 CHAR),
    "manufacturedate" VARCHAR2(20 CHAR),
    "installationdate" VARCHAR2(20 CHAR),
    "manufacturer" VARCHAR2(100 CHAR),
    "status" VARCHAR2(50 CHAR),
    "latitude" NUMBER(10,6),
    "longitude" NUMBER(10,6),
    "watersourcetype" VARCHAR2(100 CHAR),
    "notes" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "waterqualitywarningrule" (
    "id" NUMBER NOT NULL,
    "rulename" VARCHAR2(100 CHAR),
    "parametertype" VARCHAR2(100 CHAR),
    "thresholdvalue" NUMBER(15,2),
    "thresholdunit" VARCHAR2(50 CHAR),
    "conditionoperator" VARCHAR2(10 CHAR),
    "severitylevel" NUMBER,
    "actiontype" VARCHAR2(100 CHAR),
    "ruledescription" CLOB,
    "isactive" NUMBER,
    PRIMARY KEY ("id")
);

CREATE TABLE "waterqualitywarningtriggerrecord" (
    "id" NUMBER NOT NULL,
    "monitorid" NUMBER,
    "ruleid" NUMBER,
    "triggertime" VARCHAR2(20 CHAR),
    "triggervalue" NUMBER(15,2),
    "triggerunit" VARCHAR2(50 CHAR),
    "severitylevel" NUMBER,
    "actiontaken" VARCHAR2(255 CHAR),
    "isfalsealarm" NUMBER,
    "triggerdescription" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "carbon_emissions" (
    "id" NUMBER NOT NULL,
    "emission_factor" NUMBER(10,2),
    "annual_emissions_tonnes" NUMBER(10,2),
    PRIMARY KEY ("id")
);

CREATE TABLE "energy_data" (
    "device_id" NUMBER,
    "energy_saved" NUMBER(10,2),
    "timestamp" TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE TABLE "fuzzy_membership" (
    "id" NUMBER NOT NULL,
    "variable_name" VARCHAR2(50 CHAR),
    "membership_level" VARCHAR2(50 CHAR),
    "threshold_value" NUMBER(10,2),
    PRIMARY KEY ("id")
);

INSERT INTO "waterqualitydata" VALUES (1, 1, '2023-10-01 08:00:00', 7.20, 8.50, 5.30, 22.50, 450.00, 300.00, 0.15, 1.20, TO_CLOB('Normal water quality parameters.'));

INSERT INTO "waterqualitydata" VALUES (2, 2, '2023-10-01 09:00:00', 6.80, 7.80, 10.50, 24.00, 500.00, 350.00, 0.20, 1.50, TO_CLOB('Slightly elevated turbidity and ammonia levels.'));

INSERT INTO "waterqualitydata" VALUES (3, 3, '2023-10-01 10:00:00', 7.50, 9.00, 3.20, 21.00, 400.00, 280.00, 0.10, 1.00, TO_CLOB('Optimal water quality conditions.'));

INSERT INTO "waterqualitydata" VALUES (4, 4, '2023-10-01 11:00:00', 6.90, 6.50, 15.00, 25.50, 600.00, 400.00, 0.30, 2.00, TO_CLOB('High turbidity and temperature observed.'));

INSERT INTO "waterqualitydata" VALUES (5, 5, '2023-10-01 12:00:00', 7.10, 8.00, 8.00, 23.00, 480.00, 320.00, 0.18, 1.30, TO_CLOB('Moderate water quality with slight variations.'));

INSERT INTO "waterqualitydata" VALUES (6, 6, '2023-10-01 13:00:00', 7.30, 8.20, 6.50, 22.00, 470.00, 310.00, 0.16, 1.25, TO_CLOB('Stable water quality parameters.'));

INSERT INTO "waterqualitydata" VALUES (7, 7, '2023-10-01 14:00:00', 7.00, 7.50, 12.00, 24.50, 550.00, 380.00, 0.25, 1.80, TO_CLOB('Increased turbidity and ammonia levels detected.'));

INSERT INTO "waterqualitydata" VALUES (12, 1, '2023-10-01', 7.00, 8.50, 2.00, 15.00, 300.00, 200.00, 0.10, 1.00, TO_CLOB('Matching sample data for query test'));

INSERT INTO "waterqualitydata" VALUES (13, 1, '2023-10-01', 15.00, 1000.00, 10000.00, 25.00, 400.00, 300.00, 0.10, 1.00, TO_CLOB('第十三条测试数据，用于验证查询'));

INSERT INTO "waterqualitydata" VALUES (14, 1, '2023-10-01 00:00:00', 6.80, 8.50, 5.30, 22.50, 450.00, 300.00, 0.15, 1.20, TO_CLOB('用于验证 PHValue = 6.8 的查询'));

INSERT INTO "waterqualitydata" VALUES (15, 1, '2023-10-01', 7.00, 2000.00, 1000.00, 22.50, 450.00, 300.00, 0.15, 1.20, TO_CLOB('用于验证 CASE WHEN 条件查询'));

INSERT INTO "waterqualitydata" VALUES (17, 1, '2023-10-01 00:00:00', 6.20, 8.50, 5.30, 20.00, 450.00, 300.00, 0.15, 1.20, TO_CLOB('用于验证 IonStrength 和 IonStrengthCategory 计算'));

INSERT INTO "waterqualitydata" VALUES (18, 1, '2023-10-01 00:00:00', 8.00, 9.00, 4.50, 30.00, 800.00, 500.00, 0.20, 1.50, TO_CLOB('用于验证复杂 IonStrength 公式'));

INSERT INTO "waterqualitydata" VALUES (19, 1, '2023-10-01 12:00:00', 7.50, 8.00, 2.00, 25.00, 400.00, 250.00, 0.10, 1.00, TO_CLOB('用于验证溶解氧是否达到饱和状态'));

INSERT INTO "waterqualitydata" VALUES (20, 1, '2023-10-01 14:00:00', 7.00, 8.00, 50.00, 22.00, 420.00, 280.00, 0.05, 1.10, TO_CLOB('用于验证浊度是否适合直接饮用'));

INSERT INTO "waterqualitydata" VALUES (21, 1, '2023-10-01 16:00:00', 7.20, 8.50, 10.00, 30.00, 2000.00, 300.00, 0.10, 1.00, TO_CLOB('用于验证电导率估算总溶解固体'));

INSERT INTO "waterqualitydata" VALUES (22, 1, '2023-10-01 18:00:00', 7.40, 9.00, 6.00, 25.00, 460.00, 310.00, 2.50, 10.00, TO_CLOB('用于验证氮类污染物是否超过安全限值'));

INSERT INTO "waterqualitydata" VALUES (23, 1, '2023-10-01 20:00:00', 7.00, 2.00, 4.00, 50.00, 500.00, 320.00, 0.08, 0.90, TO_CLOB('用于验证氧气亏损计算'));

INSERT INTO "waterqualitydata" VALUES (24, 1, '2023-10-01 22:00:00', 7.50, 8.00, 5.00, 25.00, 3000.00, 2000.00, 0.10, 1.00, TO_CLOB('用于验证总溶解固体与电导率合理性'));

INSERT INTO "waterqualitydata" VALUES (25, 1, '2023-10-01 23:00:00', 7.00, 1.00, 2.00, 80.00, 600.00, 400.00, 0.05, 0.80, TO_CLOB('用于验证氧气亏损计算'));

INSERT INTO "waterqualitydata" VALUES (26, 1, '2023-10-02 08:00:00', 7.20, 8.50, 3.00, 22.00, 450.00, 300.00, 10.00, 100.00, TO_CLOB('用于验证氮类污染物是否超过安全限值'));

INSERT INTO "waterqualitydata" VALUES (27, 1, '2023-10-02 09:00:00', 7.40, 4.00, 2.50, 35.00, 480.00, 310.00, 0.06, 0.95, TO_CLOB('用于验证氧气亏损计算'));

INSERT INTO "waterqualitydata" VALUES (28, 1, '2023-10-02 10:00:00', 7.00, 8.00, 4.00, 25.00, 2000.00, 1500.00, 0.07, 1.10, TO_CLOB('用于验证总溶解固体与电导率合理性'));

INSERT INTO "waterqualitydata" VALUES (29, 1, '2023-10-02 11:00:00', 7.60, 6.00, 2.00, 20.00, 420.00, 280.00, 0.04, 0.70, TO_CLOB('用于验证氧气亏损计算'));

INSERT INTO "waterqualitydata" VALUES (30, 1, '2023-10-02 12:00:00', 7.80, 9.00, 1.50, 10.00, 400.00, 260.00, 0.03, 0.60, TO_CLOB('用于验证氧气亏损计算'));

INSERT INTO "waterqualitydata" VALUES (31, 1, '2023-10-02 13:00:00', 7.50, 8.20, 2.00, 22.00, 430.00, 290.00, 0.30, 10.00, TO_CLOB('用于验证氮类污染物安全限值状态'));

INSERT INTO "waterqualitydata" VALUES (32, 1, '2023-10-02 14:00:00', 6.50, 8.00, 3.00, 25.00, 410.00, 270.00, 0.05, 0.90, TO_CLOB('用于验证氢离子浓度计算'));

INSERT INTO "waterqualitydata" VALUES (33, 1, '2023-10-02 15:00:00', 7.40, 8.00, 2.00, 20.00, 420.00, 280.00, 0.06, 1.00, TO_CLOB('用于验证饱和溶解氧与氧气亏损计算'));

INSERT INTO "waterqualitydata" VALUES (34, 1, '2023-10-02 16:00:00', 7.20, 8.40, 50.00, 15.00, 400.00, 260.00, 0.04, 0.80, TO_CLOB('用于验证悬浮物浓度计算'));

INSERT INTO "waterqualitydata" VALUES (35, 1, '2023-10-02 17:00:00', 7.00, 8.60, 100.00, 24.00, 430.00, 290.00, 0.07, 1.20, TO_CLOB('用于验证浊度是否适合直接饮用'));

INSERT INTO "waterqualitydata" VALUES (36, 1, '2023-10-02 18:00:00', 7.30, 8.30, 4.00, 25.00, 500.00, 337.00, 0.05, 0.90, TO_CLOB('用于验证电导率估算总溶解固体'));

INSERT INTO "waterqualitydata" VALUES (37, 1, '2023-10-02 19:00:00', 7.10, 8.70, 3.50, 26.00, 1000.00, 670.00, 0.06, 1.10, TO_CLOB('用于验证电导率是否适合直接饮用'));

INSERT INTO "waterqualitydata" VALUES (38, 1, '2023-10-02 20:00:00', 7.00, 8.50, 2.80, 24.00, 750.00, 500.00, 0.04, 0.95, TO_CLOB('用于验证总溶解固体与电导率关系'));

INSERT INTO "waterqualitydata" VALUES (39, 1, '2023-10-02 21:00:00', 7.40, 8.20, 5.00, 23.00, 1800.00, 1200.00, 0.08, 1.30, TO_CLOB('用于验证总溶解固体是否适合直接饮用'));

INSERT INTO "waterqualitydata" VALUES (40, 1, '2023-10-02 22:00:00', 7.20, 8.60, 3.00, 25.00, 450.00, 300.00, 2.00, 10.00, TO_CLOB('用于验证总氮含量计算'));

INSERT INTO "waterqualitydata" VALUES (2001, 1, '2023-12-01 14:30:00', 6.50, 7.80, 12.30, 18.50, 520.00, 380.00, 1.50, 10.00, TO_CLOB('Routine monitoring - meets query conditions'));

INSERT INTO "waterqualitydata" VALUES (3001, 1, '2023-12-05 11:00:00', 8.50, 8.20, 2.10, 15.50, 350.00, 220.00, 0.80, 20.00, TO_CLOB('Drinking water suitability test sample'));

INSERT INTO "waterqualitydata" VALUES (4001, 1, '2023-12-10 09:30:00', 9.00, 7.50, 5.20, 22.00, 600.00, 420.00, 0.30, 15.00, TO_CLOB('Alkaline water sample with pH 9.0'));

INSERT INTO "waterqualitydata" VALUES (5001, 1, '2023-12-15 13:45:00', 7.20, 5.80, 25.60, 25.00, 1200.00, 850.00, 0.60, 18.00, TO_CLOB('高电导率工业区下游水样'));

INSERT INTO "waterqualitymonitor" VALUES (1, 'WQM-100', 'Yangtze River, Wuhan', '2022-01-15', '2022-02-10', 'AquaTech', 'Running', 30.584356, 114.298572, 'River', TO_CLOB('Monitoring water quality in the Yangtze River.'));

INSERT INTO "waterqualitymonitor" VALUES (2, 'WQM-200', 'West Lake, Hangzhou', '2021-11-20', '2021-12-05', 'HydroSense', 'Maintenance', 30.248593, 120.152791, 'Lake', TO_CLOB('Currently under maintenance for sensor calibration.'));

INSERT INTO "waterqualitymonitor" VALUES (3, 'WQM-150', 'Yellow River, Lanzhou', '2023-03-01', '2023-03-20', 'AquaTech', 'Running', 36.061089, 103.834305, 'River', TO_CLOB('Monitoring water quality in the Yellow River.'));

INSERT INTO "waterqualitymonitor" VALUES (4, 'WQM-300', 'Groundwater Station, Beijing', '2020-09-12', '2020-10-01', 'HydroSense', 'Stopped', 39.904202, 116.407394, 'Groundwater', TO_CLOB('Station temporarily stopped due to low water levels.'));

INSERT INTO "waterqualitymonitor" VALUES (5, 'WQM-250', 'Taihu Lake, Wuxi', '2022-05-18', '2022-06-05', 'AquaTech', 'Running', 31.230416, 120.137566, 'Lake', TO_CLOB('Monitoring water quality in Taihu Lake.'));

INSERT INTO "waterqualitymonitor" VALUES (6, 'WQM-400', 'Pearl River, Guangzhou', '2023-07-22', '2023-08-10', 'HydroSense', 'Running', 23.129110, 113.264385, 'River', TO_CLOB('Monitoring water quality in the Pearl River.'));

INSERT INTO "waterqualitymonitor" VALUES (7, 'WQM-350', 'Groundwater Station, Chengdu', '2021-04-30', '2021-05-15', 'AquaTech', 'Running', 30.658601, 104.064762, 'Groundwater', TO_CLOB('Monitoring groundwater quality in Chengdu.'));

INSERT INTO "waterqualitywarningrule" VALUES (1, 'pH High Alert', 'pH', 8.50, 'pH', '>', 8, 'Notify Authorities', TO_CLOB('Triggered when pH exceeds 8.5. Indicates potential alkalinity issues.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (2, 'Low Dissolved Oxygen', 'Dissolved Oxygen', 4.00, 'mg/L', '<', 7, 'Aerate Water', TO_CLOB('Triggered when dissolved oxygen drops below 4 mg/L. Indicates poor water quality.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (3, 'High Turbidity Alert', 'Turbidity', 50.00, 'NTU', '>', 9, 'Issue Public Warning', TO_CLOB('Triggered when turbidity exceeds 50 NTU. Indicates potential contamination.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (4, 'Low pH Alert', 'pH', 6.00, 'pH', '<', 7, 'Add Alkaline Agents', TO_CLOB('Triggered when pH drops below 6.0. Indicates potential acidity issues.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (5, 'High Nitrate Alert', 'Nitrate', 10.00, 'mg/L', '>', 8, 'Notify Environmental Agency', TO_CLOB('Triggered when nitrate levels exceed 10 mg/L. Indicates potential pollution.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (6, 'High Ammonia Alert', 'Ammonia', 0.50, 'mg/L', '>', 9, 'Issue Immediate Warning', TO_CLOB('Triggered when ammonia levels exceed 0.5 mg/L. Indicates toxic conditions.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (7, 'Low Chlorine Alert', 'Chlorine', 0.20, 'mg/L', '<', 6, 'Add Chlorine', TO_CLOB('Triggered when chlorine levels drop below 0.2 mg/L. Indicates insufficient disinfection.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (8, 'Low dissolved oxygen alert', 'Dissolved oxygen warning', 5.00, 'mg/L', '<', 7, 'Activate aeration equipment', TO_CLOB('Trigger an alert when dissolved oxygen falls below 5 mg/L.'), 1);

INSERT INTO "waterqualitywarningrule" VALUES (9, 'Ammonia-nitrogen exceedance warning', 'ammonia nitrogen', 0.50, 'mg/L', '>', 8, 'Start the purification system.', TO_CLOB('Trigger an alert when the concentration of ammonia-nitrogen exceeds 0.5 mg/L.'), 1);

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (1, 1, 1, '2023-10-01 14:30:00', 8.75, 'pH', 8, 'Notified local authorities and initiated water treatment.', 0, TO_CLOB('pH level exceeded the threshold of 8.5.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (2, 2, 2, '2023-09-25 08:15:00', 3.80, 'mg/L', 7, 'Aeration system activated to increase dissolved oxygen levels.', 0, TO_CLOB('Dissolved oxygen dropped below 4 mg/L.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (3, 3, 3, '2023-08-15 12:45:00', 55.00, 'NTU', 9, 'Public warning issued and water intake temporarily halted.', 0, TO_CLOB('Turbidity exceeded 50 NTU.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (4, 4, 4, '2023-07-10 16:20:00', 5.80, 'pH', 7, 'Alkaline agents added to water to raise pH levels.', 0, TO_CLOB('pH level dropped below 6.0.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (5, 5, 5, '2023-06-05 09:00:00', 12.50, 'mg/L', 8, 'Environmental agency notified for further investigation.', 0, TO_CLOB('Nitrate levels exceeded 10 mg/L.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (6, 6, 6, '2023-05-20 11:10:00', 0.60, 'mg/L', 9, 'Immediate warning issued and water treatment initiated.', 0, TO_CLOB('Ammonia levels exceeded 0.5 mg/L.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (7, 7, 7, '2023-04-15 18:30:00', 0.15, 'mg/L', 6, 'Chlorine added to water to restore disinfection levels.', 0, TO_CLOB('Chlorine levels dropped below 0.2 mg/L.'));

INSERT INTO "waterqualitywarningtriggerrecord" VALUES (10, 1, 1, '2023-10-01 12:00:00', 7.50, 'pH', 5, 'Adjusted pH levels', 0, TO_CLOB('pH slightly alkaline'));
