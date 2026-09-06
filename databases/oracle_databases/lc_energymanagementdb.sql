CREATE TABLE "energyaudits" (
    "auditid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "auditdate" TIMESTAMP NOT NULL,
    "auditorname" VARCHAR2(255 CHAR),
    "auditresult" VARCHAR2(255 CHAR) NOT NULL,
    "recommendations" CLOB,
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("auditid")
);

CREATE TABLE "energyconsumption" (
    "consumptionid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "timestamp" TIMESTAMP NOT NULL,
    "energyconsumed" NUMBER(10,2) NOT NULL,
    "powerusage" NUMBER(10,2) NOT NULL,
    "voltage" NUMBER(10,2),
    "current" NUMBER(10,2),
    "temperature" NUMBER(5,2),
    "humidity" NUMBER(5,2),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("consumptionid")
);

CREATE TABLE "energydevices" (
    "deviceid" NUMBER NOT NULL,
    "devicename" VARCHAR2(255 CHAR) NOT NULL,
    "devicetype" VARCHAR2(255 CHAR) NOT NULL,
    "powerrating" NUMBER(10,2) NOT NULL,
    "efficiency" NUMBER(5,2) NOT NULL,
    "installationdate" TIMESTAMP NOT NULL,
    "status" VARCHAR2(255 CHAR) DEFAULT '运行中',
    "location" VARCHAR2(255 CHAR),
    "manufacturerid" NUMBER,
    "lastmaintenancedate" TIMESTAMP,
    "nextmaintenancedate" TIMESTAMP,
    "humidity" BINARY_DOUBLE,
    "voltage" NUMBER(10,2),
    "current" NUMBER(10,2),
    PRIMARY KEY ("deviceid")
);

CREATE TABLE "energyefficiency" (
    "efficiencyid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "timestamp" TIMESTAMP NOT NULL,
    "efficiency" NUMBER(5,2) NOT NULL,
    "energysaved" NUMBER(10,2) NOT NULL,
    "costsavings" NUMBER(10,2) NOT NULL,
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("efficiencyid")
);

CREATE TABLE "energyforecasts" (
    "forecastid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "timestamp" TIMESTAMP NOT NULL,
    "forecasttype" VARCHAR2(255 CHAR) NOT NULL,
    "forecastvalue" NUMBER(10,2) NOT NULL,
    "confidencelevel" NUMBER(5,2) NOT NULL,
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("forecastid")
);

CREATE TABLE "energypolicies" (
    "policyid" NUMBER NOT NULL,
    "policyname" VARCHAR2(255 CHAR) NOT NULL,
    "description" CLOB,
    "effectivedate" TIMESTAMP NOT NULL,
    "expirydate" TIMESTAMP,
    "targetefficiency" NUMBER(5,2) NOT NULL,
    "targetcarbonfootprint" NUMBER(10,2) NOT NULL,
    "status" VARCHAR2(255 CHAR) DEFAULT '启用',
    PRIMARY KEY ("policyid")
);

CREATE TABLE "environmentalimpact" (
    "impactid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "timestamp" TIMESTAMP NOT NULL,
    "carbonfootprint" NUMBER(10,2) NOT NULL,
    "energysource" VARCHAR2(255 CHAR) NOT NULL,
    "pollutionlevel" NUMBER(10,2),
    "waterusage" NUMBER(10,2),
    "landusage" NUMBER(10,2),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("impactid")
);

CREATE TABLE "hypotheses" (
    "hypothesisid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "hypothesistext" CLOB NOT NULL,
    "status" VARCHAR2(255 CHAR) DEFAULT '未验证',
    "verificationdate" TIMESTAMP,
    "verificationresult" VARCHAR2(255 CHAR),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("hypothesisid")
);

CREATE TABLE "maintenancerecords" (
    "maintenanceid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "maintenancedate" TIMESTAMP NOT NULL,
    "maintenancetype" VARCHAR2(255 CHAR) NOT NULL,
    "technicianname" VARCHAR2(255 CHAR),
    "techniciancontact" VARCHAR2(20 CHAR),
    "cost" NUMBER(10,2) NOT NULL,
    "partsreplaced" CLOB,
    "maintenancedescription" CLOB,
    "nextmaintenancedate" TIMESTAMP,
    PRIMARY KEY ("maintenanceid")
);

CREATE TABLE "manufacturers" (
    "manufacturerid" NUMBER NOT NULL,
    "manufacturername" VARCHAR2(255 CHAR) NOT NULL,
    "contactperson" VARCHAR2(255 CHAR),
    "contactemail" VARCHAR2(255 CHAR),
    "contactphone" VARCHAR2(20 CHAR),
    "address" VARCHAR2(255 CHAR),
    "city" VARCHAR2(100 CHAR),
    "country" VARCHAR2(100 CHAR),
    "website" VARCHAR2(255 CHAR),
    "revenue" NUMBER(15,2),
    "profit" NUMBER(15,2),
    PRIMARY KEY ("manufacturerid")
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

INSERT INTO "energyaudits" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'David Auditor', '合规', TO_CLOB('继续保持高效运行'), '高');

INSERT INTO "energyaudits" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Eva Inspector', '合规', TO_CLOB('定期检查叶片'), '中');

INSERT INTO "energyaudits" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Frank Analyst', '不合规', TO_CLOB('减少碳排放'), '低');

INSERT INTO "energyconsumption" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50.00, 100.00, 220.00, 0.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 500.00, 380.00, 1.30, 20.00, 60.00, '中');

INSERT INTO "energyconsumption" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 500.00, 1000.00, 400.00, 2.50, 30.00, 40.00, '低');

INSERT INTO "energyconsumption" VALUES (4, 1, TO_TIMESTAMP('2023-10-28 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 6000.00, 600.00, 220.00, 0.50, 60.00, 10.00, '高');

INSERT INTO "energyconsumption" VALUES (2001, 1001, TO_TIMESTAMP('2024-01-10 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 15.50, 300.00, 220.00, 1.50, 25.00, 60.00, '高');

INSERT INTO "energyconsumption" VALUES (2002, 1001, TO_TIMESTAMP('2025-02-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 12.30, 300.00, 220.00, 1.50, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2003, 1001, TO_TIMESTAMP('2025-03-20 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 10.20, 300.00, 220.00, 1.50, 27.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2004, 1, TO_TIMESTAMP('2023-03-15 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 200.00, 220.00, 0.90, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2005, 1, TO_TIMESTAMP('2023-06-20 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150.00, 250.00, 220.00, 1.00, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2006, 2, TO_TIMESTAMP('2023-05-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300.00, 400.00, 380.00, 1.20, 24.00, 60.00, '中');

INSERT INTO "energyconsumption" VALUES (2007, 2, TO_TIMESTAMP('2023-09-12 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 350.00, 450.00, 380.00, 1.30, 23.00, 58.00, '中');

INSERT INTO "energyconsumption" VALUES (2008, 3, TO_TIMESTAMP('2023-02-05 07:00:00', 'YYYY-MM-DD HH24:MI:SS'), 500.00, 600.00, 400.00, 2.00, 30.00, 40.00, '低');

INSERT INTO "energyconsumption" VALUES (2009, 3, TO_TIMESTAMP('2023-11-25 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 550.00, 650.00, 400.00, 2.10, 29.00, 42.00, '低');

INSERT INTO "energyconsumption" VALUES (2010, 1001, TO_TIMESTAMP('2023-07-18 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 300.00, 220.00, 1.50, 28.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2011, 1001, TO_TIMESTAMP('2023-12-05 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 220.00, 320.00, 220.00, 1.60, 27.00, 52.00, '高');

INSERT INTO "energyconsumption" VALUES (2012, 1, TO_TIMESTAMP('2023-05-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 120.00, 220.00, 220.00, 1.00, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2013, 1, TO_TIMESTAMP('2023-08-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 130.00, 230.00, 220.00, 1.10, 26.00, 52.00, '高');

INSERT INTO "energyconsumption" VALUES (2014, 2, TO_TIMESTAMP('2023-06-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300.00, 400.00, 380.00, 1.20, 24.00, 55.00, '中');

INSERT INTO "energyconsumption" VALUES (2015, 2, TO_TIMESTAMP('2023-09-10 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 320.00, 420.00, 380.00, 1.30, 23.00, 53.00, '中');

INSERT INTO "energyconsumption" VALUES (2016, 3, TO_TIMESTAMP('2023-04-20 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 500.00, 600.00, 400.00, 2.00, 30.00, 40.00, '低');

INSERT INTO "energyconsumption" VALUES (2017, 3, TO_TIMESTAMP('2023-12-10 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 520.00, 620.00, 400.00, 2.10, 29.00, 42.00, '低');

INSERT INTO "energyconsumption" VALUES (2018, 1, TO_TIMESTAMP('2023-05-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 500.00, 220.00, 2.27, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2019, 11, TO_TIMESTAMP('2023-06-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 500.00, 220.00, 2.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2020, 11, TO_TIMESTAMP('2023-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2021, 2, TO_TIMESTAMP('2025-03-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 500.00, 600.00, 380.00, 1.30, 22.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2022, 2, TO_TIMESTAMP('2025-05-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300.00, 550.00, 380.00, 1.20, 23.00, 60.00, '高');

INSERT INTO "energyconsumption" VALUES (2023, 200, TO_TIMESTAMP('2025-05-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300.00, 500.00, 220.00, 2.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2024, 201, TO_TIMESTAMP('2025-05-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 500.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2025, 201, TO_TIMESTAMP('2025-05-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 400.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2026, 1, TO_TIMESTAMP('2025-03-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 500.00, 220.00, 2.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2027, 1, TO_TIMESTAMP('2025-05-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2028, 1, TO_TIMESTAMP('2025-03-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 500.00, 220.00, 2.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2029, 1, TO_TIMESTAMP('2025-05-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2030, 123, TO_TIMESTAMP('2023-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300.00, 500.00, 220.00, 2.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2031, 123, TO_TIMESTAMP('2023-08-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 400.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2032, 123, TO_TIMESTAMP('2023-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300.00, 500.00, 220.00, 2.50, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2033, 123, TO_TIMESTAMP('2023-08-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 400.00, 600.00, 220.00, 2.70, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2034, 1, TO_TIMESTAMP('2023-01-05 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50.00, 100.00, 220.00, 0.50, 20.00, 40.00, '高');

INSERT INTO "energyconsumption" VALUES (2035, 1, TO_TIMESTAMP('2023-01-25 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 150.00, 220.00, 0.60, 22.00, 45.00, '高');

INSERT INTO "energyconsumption" VALUES (2036, 10, TO_TIMESTAMP('2022-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100.00, 300.00, 380.00, 1.30, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2037, 10, TO_TIMESTAMP('2022-12-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150.00, 400.00, 380.00, 1.50, 26.00, 55.00, '高');

INSERT INTO "energyconsumption" VALUES (2038, 401, TO_TIMESTAMP('2025-06-25 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5000.00, 15000.00, 400.00, 40.00, 30.00, 60.00, '高');

INSERT INTO "energydevices" VALUES (1, 'Solar Panel 1', '太阳能', 100.00, 95.00, TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Sun City, USA', 1, TO_TIMESTAMP('2023-06-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (2, 'Wind Turbine 1', '风能', 500.00, 90.00, TO_TIMESTAMP('2023-02-20 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Wind Town, Canada', 2, TO_TIMESTAMP('2023-07-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (3, 'Gas Generator 1', '化石燃料', 1000.00, 85.00, TO_TIMESTAMP('2023-03-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '维修中', 'Energy City, UK', 3, TO_TIMESTAMP('2023-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 10, 100.00, 20.00);

INSERT INTO "energydevices" VALUES (6, 'TestDevice6', '风能', 1000.00, 85.00, TO_TIMESTAMP('2025-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试地点', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (10, 'TestWindTurbine', '风能', 500.00, 90.00, TO_TIMESTAMP('2021-12-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试地点', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (11, 'ExtremeDeviceX', '化石燃料', 1000.00, 80.00, TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Test Location', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (20, '太阳能板', '太阳能', 500.00, 90.00, TO_TIMESTAMP('2022-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '示例位置', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (30, '1', '风能', 1000.00, 85.00, TO_TIMESTAMP('2022-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试场', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (100, 'TestDeviceLow', '太阳能', 100.00, 80.00, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Test Location', 10, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (101, 'TestDeviceHigh', '太阳能', 100.00, 95.00, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Test Location', 10, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (123, 'TestDevice123', '风能', 1000000.00, 85.00, TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Test Site', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (200, '某制造商设备A', '风能', 500.00, 90.00, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '示例地点', 20, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (201, '某制造商设备B', '风能', 600.00, 85.00, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '示例地点', 20, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (300, '某制造商设备X', '风能', 500.00, 88.00, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试地点', 30, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (301, '某制造商设备Y', '风能', 600.00, 85.00, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试地点', 30, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (401, 'FutureDeviceA', '风能', 2000.00, 92.00, TO_TIMESTAMP('2024-05-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试基地A', 888, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (402, 'FutureDeviceB', '太阳能', 1800.00, 90.00, TO_TIMESTAMP('2024-06-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试基地B', 888, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (403, 'FutureDeviceC', '风能', 2200.00, 93.00, TO_TIMESTAMP('2024-07-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '测试基地C', 888, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (1001, 'Solar Panel A', '太阳能', 300.00, 0.92, TO_TIMESTAMP('2022-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', '屋顶A区', 3, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energydevices" VALUES (12345, 'TestExtremeDevice', '化石燃料', 1000000.00, 50.00, TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '运行中', 'Test Location', 1, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "energyefficiency" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 95.00, 5.00, 50.00, '高');

INSERT INTO "energyefficiency" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 90.00, 50.00, 500.00, '中');

INSERT INTO "energyefficiency" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 85.00, 150.00, 1500.00, '低');

INSERT INTO "energyefficiency" VALUES (11, 1, TO_TIMESTAMP('2025-01-10 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 95.00, 60.00, 600.00, '高');

INSERT INTO "energyefficiency" VALUES (12, 2, TO_TIMESTAMP('2025-03-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 90.00, 50.00, 500.00, '中');

INSERT INTO "energyefficiency" VALUES (13, 3, TO_TIMESTAMP('2025-05-20 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 85.00, 75.00, 750.00, '低');

INSERT INTO "energyefficiency" VALUES (14, 123, TO_TIMESTAMP('2025-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 90.00, 100.00, 1000.00, '高');

INSERT INTO "energyforecasts" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), '能耗预测', 55.00, 95.00, '高');

INSERT INTO "energyforecasts" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '发电量预测', 550.00, 90.00, '中');

INSERT INTO "energyforecasts" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '能耗预测', 600.00, 85.00, '低');

INSERT INTO "energyforecasts" VALUES (4, 2, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), '能耗预测', 56.00, 99.00, '高');

INSERT INTO "energypolicies" VALUES (1, '绿色能源政策', TO_CLOB('提高可再生能源使用比例'), TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-12-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 95.00, 0.00, '启用');

INSERT INTO "energypolicies" VALUES (2, '碳排放限制政策', TO_CLOB('限制化石燃料的碳排放'), TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-12-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 85.00, 100.00, '启用');

INSERT INTO "environmentalimpact" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0.00, '太阳能', 0.00, 0.00, 10.00, '高');

INSERT INTO "environmentalimpact" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0.00, '风能', 0.00, 0.00, 50.00, '中');

INSERT INTO "environmentalimpact" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, '化石燃料', 50.00, 10.00, 100.00, '低');

INSERT INTO "environmentalimpact" VALUES (4, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 10000.00, '太阳能', 60.00, 0.00, 10.00, '高');

INSERT INTO "environmentalimpact" VALUES (5, 123, TO_TIMESTAMP('2023-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 8500000.00, '风能', 50.00, 1000.00, 500.00, '高');

INSERT INTO "environmentalimpact" VALUES (6, 123, TO_TIMESTAMP('2023-08-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 9000000.00, '风能', 55.00, 1100.00, 550.00, '高');

INSERT INTO "environmentalimpact" VALUES (7, 123, TO_TIMESTAMP('2023-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0.85, '风能', 10.00, 5.00, 2.00, '高');

INSERT INTO "environmentalimpact" VALUES (8, 123, TO_TIMESTAMP('2025-06-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0.85, '风能', 10.00, 5.00, 2.00, '高');

INSERT INTO "hypotheses" VALUES (1, 1, TO_CLOB('提高太阳能板效率可减少碳排放'), '已验证', TO_TIMESTAMP('2023-10-05 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '真', '高');

INSERT INTO "hypotheses" VALUES (2, 2, TO_CLOB('增加风力发电机的叶片数量可提高发电量'), '未验证', NULL, NULL, '中');

INSERT INTO "hypotheses" VALUES (3, 3, TO_CLOB('使用更高效的化石燃料发电机可降低碳排放'), '已验证', TO_TIMESTAMP('2023-10-10 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '假', '低');

INSERT INTO "hypotheses" VALUES (4, NULL, TO_CLOB('假设风力发电机的叶片半径增加到1000米，风速为50米/秒，输出功率将极大增加。然而，这种极端情况可能导致叶片材料无法承受巨大的风压，发电机过热，甚至结构崩溃。'), '未验证', NULL, NULL, '高');

INSERT INTO "maintenancerecords" VALUES (1, 1, TO_TIMESTAMP('2023-06-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', 'Bob Builder', '+1234567890', 499.00, TO_CLOB('太阳能板'), TO_CLOB('清洁太阳能板'), TO_TIMESTAMP('2023-12-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (2, 2, TO_TIMESTAMP('2023-07-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', 'Alice Engineer', '+0987654321', 1000.00, TO_CLOB('叶片'), TO_CLOB('检查叶片'), TO_TIMESTAMP('2024-01-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (3, 3, TO_TIMESTAMP('2023-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '紧急维修', 'Charlie Mechanic', '+1122334455', 2000.00, TO_CLOB('发电机'), TO_CLOB('修复发电机'), TO_TIMESTAMP('2024-02-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (4, 3, TO_TIMESTAMP('2023-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '紧急维修', 'Charlie Mechanic', '+1122334489', 10000.00, TO_CLOB('发电机'), TO_CLOB('修复发电机'), TO_TIMESTAMP('2024-02-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (5, 3, TO_TIMESTAMP('2019-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '紧急维修', 'Charlie Mechanic', '+1122334489', 10000.00, TO_CLOB('发电机'), TO_CLOB('修复发电机'), TO_TIMESTAMP('2019-01-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (7, 300, TO_TIMESTAMP('2025-05-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', '技师A', '+1111111111', 500.00, TO_CLOB('部件A'), TO_CLOB('检查与维护'), TO_TIMESTAMP('2025-11-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (8, 301, TO_TIMESTAMP('2025-05-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', '技师B', '+2222222222', 1500.00, TO_CLOB('部件B'), TO_CLOB('检查与维护'), TO_TIMESTAMP('2025-11-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (9, 401, TO_TIMESTAMP('2025-06-20 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', 'Alice Tech', '+1234567890', 2000.00, TO_CLOB('高压部件'), TO_CLOB('更换高压部件'), TO_TIMESTAMP('2025-12-20 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "manufacturers" VALUES (1, 'SolarTech', 'John Doe', 'john.doe@solartech.com', '+1234567890', '123 Solar Street', 'Sun City', 'USA', 'www.solartech.com', 5000000.00, 1000000.00);

INSERT INTO "manufacturers" VALUES (2, 'WindPower Inc.', 'Jane Smith', 'jane.smith@windpower.com', '+0987654321', '456 Wind Avenue', 'Wind Town', 'Canada', 'www.windpower.com', 3000000.00, 600000.00);

INSERT INTO "manufacturers" VALUES (3, 'FossilEnergy', 'Alice Johnson', 'alice.johnson@fossilenergy.com', '+1122334455', '789 Fossil Lane', 'Energy City', 'UK', 'www.fossilenergy.com', 8000000.00, 2000000.00);

INSERT INTO "manufacturers" VALUES (4, '制造商E', 'Test Person', 'test@e.com', '+000000000', 'No Address', 'No City', 'No Country', 'www.e.com', 5000000.00, 500000.00);

INSERT INTO "manufacturers" VALUES (10, '某制造商名称', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000000.00, 100000.00);

INSERT INTO "manufacturers" VALUES (20, '某制造商名称', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5000000.00, 1000000.00);

INSERT INTO "manufacturers" VALUES (30, '某制造商名称', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 8000000.00, 2000000.00);

INSERT INTO "manufacturers" VALUES (50, 'EcoPower', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10000000.00, 2000000.00);

INSERT INTO "manufacturers" VALUES (888, 'FutureEnergy', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 50000000.00, 10000000.00);

INSERT INTO "manufacturers" VALUES (999, 'EcoPower', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10000000.00, 2000000.00);

CREATE TABLE "deviceconsumption" AS select "ec"."deviceid" AS "特定设备的id",sum("ec"."energyconsumed") AS "totalenergyconsumed",avg("ec"."powerusage") AS "avgpowerusage",avg("ec"."voltage") AS "avgvoltage",avg("ec"."current") AS "avgcurrent" from "energyconsumption" "ec" where ("ec"."timestamp" between TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS') and TO_TIMESTAMP('2023-12-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS')) group by "ec"."deviceid";
