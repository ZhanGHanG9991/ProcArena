CREATE TABLE "historicalrainfallanalysis" (
    "id" NUMBER NOT NULL,
    "gaugeid" NUMBER,
    "analysistime" VARCHAR2(20 CHAR),
    "datastarttime" VARCHAR2(20 CHAR),
    "dataendtime" VARCHAR2(20 CHAR),
    "totalrainfallmm" NUMBER(15,2),
    "averagerainfallintensitymmh" NUMBER(10,2),
    "maxrainfallintensitymmh" NUMBER(10,2),
    "minrainfallintensitymmh" NUMBER(10,2),
    "analysisresult" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "raingauge" (
    "id" NUMBER NOT NULL,
    "gaugemodel" VARCHAR2(100 CHAR),
    "installationlocation" VARCHAR2(255 CHAR),
    "manufacturedate" VARCHAR2(20 CHAR),
    "installationdate" VARCHAR2(20 CHAR),
    "manufacturer" VARCHAR2(100 CHAR),
    "status" VARCHAR2(50 CHAR),
    "latitude" NUMBER(10,6),
    "longitude" NUMBER(10,6),
    "elevationmeters" NUMBER(10,2),
    "notes" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "rainfalldata" (
    "id" NUMBER NOT NULL,
    "gaugeid" NUMBER,
    "collectiontime" VARCHAR2(20 CHAR),
    "rainfallmm" NUMBER(10,2),
    "rainfallintensitymmh" NUMBER(10,2),
    "temperaturecelsius" NUMBER(10,2),
    "humiditypercent" NUMBER(10,2),
    "windspeedmps" NUMBER(10,2),
    "winddirectiondegrees" NUMBER(10,2),
    "atmosphericpressurehpa" NUMBER(10,2),
    "notes" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "rainfallwarningrule" (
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

INSERT INTO "historicalrainfallanalysis" VALUES (1, 1, '2023-10-01 14:30:00', '2023-09-01 00:00:00', '2023-09-30 23:59:59', 150.50, 5.20, 15.00, 0.50, TO_CLOB('September rainfall analysis: Moderate rainfall with occasional heavy downpours.'));

INSERT INTO "historicalrainfallanalysis" VALUES (2, 2, '2023-09-25 08:15:00', '2023-08-01 00:00:00', '2023-08-31 23:59:59', 200.75, 6.80, 20.00, 1.00, TO_CLOB('August rainfall analysis: Heavy rainfall with consistent intensity.'));

INSERT INTO "historicalrainfallanalysis" VALUES (3, 3, '2023-08-15 12:45:00', '2023-07-01 00:00:00', '2023-07-31 23:59:59', 300.20, 10.50, 25.00, 2.00, TO_CLOB('July rainfall analysis: Extreme rainfall with high intensity.'));

INSERT INTO "historicalrainfallanalysis" VALUES (4, 4, '2023-07-10 16:20:00', '2023-06-01 00:00:00', '2023-06-30 23:59:59', 100.00, 3.50, 12.00, 0.20, TO_CLOB('June rainfall analysis: Moderate rainfall with light intensity.'));

INSERT INTO "historicalrainfallanalysis" VALUES (5, 5, '2023-06-05 09:00:00', '2023-05-01 00:00:00', '2023-05-31 23:59:59', 50.00, 1.80, 8.00, 0.10, TO_CLOB('May rainfall analysis: Light rainfall with low intensity.'));

INSERT INTO "historicalrainfallanalysis" VALUES (6, 6, '2023-05-20 11:10:00', '2023-04-01 00:00:00', '2023-04-30 23:59:59', 120.30, 4.00, 10.00, 0.50, TO_CLOB('April rainfall analysis: Moderate rainfall with occasional heavy downpours.'));

INSERT INTO "historicalrainfallanalysis" VALUES (7, 7, '2023-04-15 18:30:00', '2023-03-01 00:00:00', '2023-03-31 23:59:59', 80.00, 2.70, 7.00, 0.30, TO_CLOB('March rainfall analysis: Light rainfall with consistent intensity.'));

INSERT INTO "historicalrainfallanalysis" VALUES (8, 1, '2023-11-01 10:00:00', '2023-10-01 00:00:00', '2023-10-31 23:59:59', 10500.00, 15.20, 35.00, 2.50, TO_CLOB('Extreme rainfall in October'));

INSERT INTO "historicalrainfallanalysis" VALUES (9, 1, '2023-12-01 10:00:00', '2023-11-01 00:00:00', '2023-11-30 23:59:59', 12000.00, 18.80, 40.00, 3.00, TO_CLOB('Record-breaking November rainfall'));

INSERT INTO "historicalrainfallanalysis" VALUES (11, 8, '2023-12-31 23:59:59', '2023-01-01 00:00:00', '2023-12-31 23:59:59', 1600.00, 5.00, 100.00, 0.00, TO_CLOB('High annual rainfall'));

INSERT INTO "historicalrainfallanalysis" VALUES (12, 8, '2022-12-31 23:59:59', '2022-01-01 00:00:00', '2022-12-31 23:59:59', 1550.00, 4.80, 95.00, 0.00, TO_CLOB('High annual rainfall'));

INSERT INTO "historicalrainfallanalysis" VALUES (13, 8, '2021-12-31 23:59:59', '2021-01-01 00:00:00', '2021-12-31 23:59:59', 1520.00, 4.60, 90.00, 0.00, TO_CLOB('High annual rainfall'));

INSERT INTO "historicalrainfallanalysis" VALUES (16, 2, '2023-07-05 15:00:00', '2023-07-01 00:00:00', '2023-07-04 23:59:59', 850.00, 120.50, 1050.00, 15.00, TO_CLOB('Extreme rainfall event in July'));

INSERT INTO "historicalrainfallanalysis" VALUES (17, 2, '2023-08-10 09:30:00', '2023-08-05 00:00:00', '2023-08-09 23:59:59', 920.00, 135.75, 1200.00, 20.00, TO_CLOB('Record-breaking rainfall intensity'));

INSERT INTO "historicalrainfallanalysis" VALUES (18, 2, '2023-09-15 14:45:00', '2023-09-10 00:00:00', '2023-09-14 23:59:59', 780.00, 110.25, 1500.00, 18.00, TO_CLOB('Typhoon-induced heavy rainfall'));

INSERT INTO "raingauge" VALUES (1, 'RG-100', 'Mountainside, Sichuan', '2022-03-15', '2022-04-10', 'RainTech', 'Running', 30.658601, 104.064762, 1200.50, TO_CLOB('Monitoring rainfall in mountainous region.'));

INSERT INTO "raingauge" VALUES (2, 'RG-200', 'Urban Area, Beijing', '2021-05-20', '2021-06-05', 'HydroSense', 'Maintenance', 39.904202, 116.407394, 50.00, TO_CLOB('Currently under maintenance for sensor calibration.'));

INSERT INTO "raingauge" VALUES (3, 'RG-150', 'Coastal Area, Shanghai', '2023-01-10', '2023-02-01', 'RainTech', 'Running', 31.230416, 121.473701, 10.00, TO_CLOB('Monitoring rainfall in coastal region.'));

INSERT INTO "raingauge" VALUES (4, 'RG-300', 'Plateau, Tibet', '2020-08-12', '2020-09-01', 'HydroSense', 'Stopped', 29.654084, 91.110221, 4500.00, TO_CLOB('Station temporarily stopped due to extreme weather conditions.'));

INSERT INTO "raingauge" VALUES (5, 'RG-250', 'Forest Area, Yunnan', '2022-07-18', '2022-08-05', 'RainTech', 'Running', 25.045806, 102.709999, 1800.00, TO_CLOB('Monitoring rainfall in forested region.'));

INSERT INTO "raingauge" VALUES (6, 'RG-400', 'Desert Area, Xinjiang', '2023-05-22', '2023-06-10', 'HydroSense', 'Running', 41.112900, 85.240104, 800.00, TO_CLOB('Monitoring rainfall in desert region.'));

INSERT INTO "raingauge" VALUES (7, 'RG-350', 'Rural Area, Henan', '2021-04-30', '2021-05-15', 'RainTech', 'Running', 34.747847, 113.624931, 200.00, TO_CLOB('Monitoring rainfall in rural region.'));

INSERT INTO "raingauge" VALUES (8, 'RG-800', 'Mountainous Area, Yunnan', '2020-06-15', '2020-07-01', 'RainTech', 'Running', 25.045806, 102.709999, 1000.00, TO_CLOB('Potential long-term monitoring site'));

INSERT INTO "rainfalldata" VALUES (1, 1, '2023-10-01 14:30:00', 15.50, 5.20, 22.30, 65.00, 3.50, 120.00, 1013.25, TO_CLOB('Moderate rainfall with light wind.'));

INSERT INTO "rainfalldata" VALUES (2, 2, '2023-09-25 08:15:00', 8.75, 2.10, 18.50, 70.00, 2.00, 90.00, 1012.50, TO_CLOB('Light rainfall with calm wind.'));

INSERT INTO "rainfalldata" VALUES (3, 3, '2023-08-15 12:45:00', 30.20, 10.50, 25.00, 80.00, 5.00, 150.00, 1010.00, TO_CLOB('Heavy rainfall with moderate wind.'));

INSERT INTO "rainfalldata" VALUES (4, 4, '2023-07-10 16:20:00', 5.00, 1.50, 20.00, 60.00, 1.50, 180.00, 1014.00, TO_CLOB('Light rainfall with calm wind.'));

INSERT INTO "rainfalldata" VALUES (5, 5, '2023-06-05 09:00:00', 50.00, 15.00, 28.00, 85.00, 7.00, 200.00, 1008.00, TO_CLOB('Extreme rainfall with strong wind.'));

INSERT INTO "rainfalldata" VALUES (6, 6, '2023-05-20 11:10:00', 12.30, 3.80, 19.50, 75.00, 4.00, 100.00, 1011.50, TO_CLOB('Moderate rainfall with light wind.'));

INSERT INTO "rainfalldata" VALUES (7, 7, '2023-04-15 18:30:00', 25.00, 8.00, 24.00, 78.00, 6.00, 170.00, 1009.00, TO_CLOB('Heavy rainfall with moderate wind.'));

INSERT INTO "rainfalldata" VALUES (10, 1, '2023-06-01 08:00:00', 15.00, 5.00, 22.00, 65.00, 3.50, 120.00, 1013.25, TO_CLOB('Morning rainfall'));

INSERT INTO "rainfalldata" VALUES (11, 1, '2023-06-01 10:00:00', 25.00, 8.00, 23.00, 68.00, 4.00, 125.00, 1012.50, TO_CLOB('Increasing intensity'));

INSERT INTO "rainfalldata" VALUES (12, 1, '2023-07-15 14:00:00', 10.00, 3.00, 26.00, 70.00, 2.50, 110.00, 1011.00, TO_CLOB('Afternoon light rain'));

INSERT INTO "rainfalldata" VALUES (13, 1, '2023-07-15 17:00:00', 30.00, 10.00, 24.00, 75.00, 5.00, 130.00, 1010.00, TO_CLOB('Heavy rain later'));

INSERT INTO "rainfalldata" VALUES (14, 1, '2023-09-01 09:30:00', 8.00, 2.50, 20.00, 60.00, 3.00, 100.00, 1014.00, TO_CLOB('Early September rain'));

INSERT INTO "rainfalldata" VALUES (15, 1, '2023-09-01 11:00:00', 20.00, 6.50, 21.00, 65.00, 4.50, 115.00, 1013.00, TO_CLOB('Intensity increased'));

INSERT INTO "rainfalldata" VALUES (20, 3, '2023-08-15 14:30:00', 0.00, 0.00, 105.50, 220.00, 0.00, 0.00, 1010.00, TO_CLOB('Sensor malfunction during heat wave'));

INSERT INTO "rainfalldata" VALUES (21, 4, '2023-07-20 12:45:00', 0.00, 0.00, 120.00, 250.00, 0.00, 0.00, 1008.00, TO_CLOB('Extreme conditions - possible sensor failure'));

INSERT INTO "rainfalldata" VALUES (22, 5, '2023-09-05 16:20:00', 0.00, 0.00, 110.20, 210.00, 0.00, 0.00, 1012.00, TO_CLOB('Abnormal readings after lightning strike'));

INSERT INTO "rainfalldata" VALUES (23, 3, '2023-08-16 15:00:00', 0.00, 0.00, 102.00, 205.00, 0.00, 0.00, 1011.00, TO_CLOB('Continued sensor issues'));

INSERT INTO "rainfalldata" VALUES (24, 2, '2023-07-28 18:00:00', 10500.00, 350.00, 25.00, 95.00, 12.00, 180.00, 1005.00, TO_CLOB('Extreme flood event - typhoon rainfall'));

INSERT INTO "rainfalldata" VALUES (25, 2, '2023-08-15 12:00:00', 12000.00, 400.00, 24.50, 98.00, 15.00, 170.00, 1003.00, TO_CLOB('Record-breaking rainfall - station flooded'));

INSERT INTO "rainfalldata" VALUES (26, 2, '2023-09-02 06:00:00', 15000.00, 500.00, 23.00, 99.00, 18.00, 160.00, 1002.00, TO_CLOB('Catastrophic rainfall - sensor damage suspected'));

INSERT INTO "rainfalldata" VALUES (30, 3, '2023-03-10 08:00:00', 12.00, 4.00, 18.00, 75.00, 3.00, 120.00, 1012.00, TO_CLOB('Morning light rain'));

INSERT INTO "rainfalldata" VALUES (31, 3, '2023-03-10 10:30:00', 25.00, 8.50, 19.00, 80.00, 4.50, 130.00, 1011.00, TO_CLOB('Increasing intensity'));

INSERT INTO "rainfalldata" VALUES (32, 3, '2023-06-15 14:00:00', 8.00, 2.50, 26.00, 85.00, 8.00, 150.00, 1005.00, TO_CLOB('Pre-typhoon rain'));

INSERT INTO "rainfalldata" VALUES (33, 3, '2023-06-15 16:45:00', 50.00, 20.00, 24.00, 90.00, 15.00, 160.00, 1002.00, TO_CLOB('Typhoon heavy rain'));

INSERT INTO "rainfalldata" VALUES (34, 3, '2023-09-05 09:15:00', 15.00, 5.00, 22.00, 78.00, 4.00, 110.00, 1010.00, TO_CLOB('September shower'));

INSERT INTO "rainfalldata" VALUES (35, 3, '2023-09-05 12:00:00', 10.00, 3.00, 23.00, 75.00, 5.00, 120.00, 1009.00, TO_CLOB('Rain decreasing'));

INSERT INTO "rainfalldata" VALUES (40, 3, '2023-07-10 14:30:00', 150.00, 1000.00, 25.00, 95.00, 15.00, 180.00, 1000.00, TO_CLOB('Extreme rainfall intensity - typhoon event'));

INSERT INTO "rainfalldata" VALUES (41, 3, '2023-08-05 18:45:00', 200.00, 1000.00, 24.00, 98.00, 18.00, 170.00, 998.00, TO_CLOB('Record rainfall intensity - sensor check needed'));

INSERT INTO "rainfalldata" VALUES (42, 3, '2023-09-12 16:20:00', 180.00, 1000.00, 23.50, 97.00, 16.00, 160.00, 1001.00, TO_CLOB('Catastrophic rainfall - possible sensor error'));

INSERT INTO "rainfalldata" VALUES (43, 2, '2024-01-15 02:30:00', 0.00, 0.00, -220.00, 5.00, 0.80, 270.00, 1012.00, TO_CLOB('极寒天气测试数据'));

INSERT INTO "rainfalldata" VALUES (46, 1, '2024-02-01 10:00:00', 55.00, 10.00, 25.00, 80.00, 4.50, 180.00, 1008.00, TO_CLOB('Exceeds threshold'));

INSERT INTO "rainfalldata" VALUES (47, 2, '2024-02-01 12:00:00', 60.00, 12.00, 24.00, 85.00, 5.00, 200.00, 1006.50, TO_CLOB('Exceeds threshold'));

INSERT INTO "rainfalldata" VALUES (48, 3, '2024-02-01 14:00:00', 70.00, 15.00, 26.00, 90.00, 6.00, 220.00, 1005.00, TO_CLOB('Exceeds threshold'));

INSERT INTO "rainfalldata" VALUES (49, 1, '2024-03-01 10:00:00', 10000.00, 500.00, 25.00, 80.00, 6.00, 180.00, 1000.00, TO_CLOB('Extreme rainfall event'));

INSERT INTO "rainfalldata" VALUES (50, 2, '2024-03-01 12:00:00', 12000.00, 600.00, 24.00, 85.00, 7.00, 200.00, 995.00, TO_CLOB('Record-breaking rainfall'));

INSERT INTO "rainfalldata" VALUES (51, 3, '2024-03-01 14:00:00', 15000.00, 750.00, 26.00, 90.00, 8.00, 220.00, 990.00, TO_CLOB('Historical flood level'));

INSERT INTO "rainfalldata" VALUES (52, 1, '2024-04-01 10:00:00', 50.00, 5.00, 25.00, 80.00, 120.00, 180.00, 1005.00, TO_CLOB('High wind speed'));

INSERT INTO "rainfalldata" VALUES (53, 2, '2024-04-01 12:00:00', 60.00, 6.00, 24.00, 85.00, 150.00, 200.00, 1003.50, TO_CLOB('Extreme wind event'));

INSERT INTO "rainfalldata" VALUES (54, 3, '2024-04-01 14:00:00', 70.00, 7.00, 26.00, 90.00, 90.00, 800.00, 1002.00, TO_CLOB('Abnormal wind direction'));

INSERT INTO "rainfalldata" VALUES (61, 3, '2024-07-01 10:00:00', 60.00, 100.00, 25.00, 80.00, 5.00, 180.00, 1010.00, TO_CLOB('Exceeds threshold'));

INSERT INTO "rainfalldata" VALUES (62, 3, '2024-07-01 12:00:00', 70.00, 100.00, 24.00, 85.00, 6.00, 200.00, 1008.00, TO_CLOB('Exceeds threshold'));

INSERT INTO "rainfalldata" VALUES (63, 3, '2024-07-01 14:00:00', 80.00, 100.00, 26.00, 90.00, 7.00, 220.00, 1005.00, TO_CLOB('Exceeds threshold'));

INSERT INTO "rainfallwarningrule" VALUES (1, 'Heavy Rainfall Alert', 'Rainfall', 50.00, 'mm', '>', 9, 'Issue Public Warning', TO_CLOB('Triggered when rainfall exceeds 50 mm. Indicates potential flooding risk.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (2, 'High Rainfall Intensity Alert', 'Rainfall Intensity', 10.00, 'mm/h', '>', 8, 'Notify Authorities', TO_CLOB('Triggered when rainfall intensity exceeds 10 mm/h. Indicates heavy downpour.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (3, 'Low Rainfall Alert', 'Rainfall', 5.00, 'mm', '<', 6, 'Monitor Drought Conditions', TO_CLOB('Triggered when rainfall drops below 5 mm. Indicates potential drought.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (4, 'Extreme Rainfall Alert', 'Rainfall', 100.00, 'mm', '>', 10, 'Evacuate Affected Areas', TO_CLOB('Triggered when rainfall exceeds 100 mm. Indicates severe flooding risk.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (5, 'Moderate Rainfall Intensity Alert', 'Rainfall Intensity', 5.00, 'mm/h', '>', 7, 'Issue Local Warning', TO_CLOB('Triggered when rainfall intensity exceeds 5 mm/h. Indicates moderate rain.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (6, 'Light Rainfall Alert', 'Rainfall', 1.00, 'mm', '<', 5, 'Monitor Water Supply', TO_CLOB('Triggered when rainfall drops below 1 mm. Indicates very dry conditions.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (7, 'High Wind with Rainfall Alert', 'Wind Speed', 10.00, 'm/s', '>', 8, 'Issue Storm Warning', TO_CLOB('Triggered when wind speed exceeds 10 m/s during rainfall. Indicates storm conditions.'), 1);

INSERT INTO "rainfallwarningrule" VALUES (8, 'Heavy Rainfall Alert', 'Rainfall', 50.00, 'mm', '>', 9, 'Issue Public Warning', TO_CLOB('Triggered when rainfall exceeds 50 mm'), 1);

INSERT INTO "rainfallwarningrule" VALUES (9, 'Extreme Rainfall Alert', 'Rainfall', 5000.00, 'mm', '>', 10, 'Evacuate Affected Areas', TO_CLOB('Triggered when rainfall exceeds 5000 mm'), 1);

INSERT INTO "rainfallwarningrule" VALUES (10, 'High Rainfall Alert', 'Rainfall', 50.00, 'mm', '>', 8, 'Notify Authorities', TO_CLOB('Triggered when rainfall exceeds 50 mm'), 1);
