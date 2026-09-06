CREATE TABLE "calculations" (
    "calculationid" NUMBER NOT NULL,
    "experimentid" NUMBER,
    "formula" CLOB NOT NULL,
    "inputdata" CLOB,
    "result" NUMBER(10,2) NOT NULL,
    "unit" VARCHAR2(50 CHAR),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("calculationid")
);

CREATE TABLE "constraints" (
    "constraintid" NUMBER NOT NULL,
    "experimentid" NUMBER,
    "constrainttext" CLOB NOT NULL,
    "constrainttype" VARCHAR2(255 CHAR) DEFAULT '等式',
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("constraintid")
);

CREATE TABLE "devicetypes" (
    "devicetype" VARCHAR2(255 CHAR) NOT NULL,
    "maintenancecost" NUMBER(10,2),
    PRIMARY KEY ("devicetype")
);

CREATE TABLE "devices" (
    "deviceid" NUMBER NOT NULL,
    "devicename" VARCHAR2(255 CHAR) NOT NULL,
    "devicetype" VARCHAR2(255 CHAR) DEFAULT '其他',
    "calibrationdate" TIMESTAMP,
    "status" VARCHAR2(255 CHAR) DEFAULT '正常',
    "labid" NUMBER,
    "supplierid" NUMBER,
    "warrantyenddate" DATE,
    "purchasedate" DATE,
    "itemname" VARCHAR2(255 CHAR),
    "specifications" VARCHAR2(255 CHAR),
    "storagelocation" VARCHAR2(255 CHAR),
    "itemid" NUMBER,
    "placeid" NUMBER,
    "serialnumber" VARCHAR2(255 CHAR),
    "warrantyperiod" NUMBER,
    "energyconsumption" NUMBER(10,2),
    "power" NUMBER,
    "powerrating" NUMBER,
    "current" NUMBER(10,2),
    "installationdate" DATE,
    "locationid" NUMBER,
    "weightkg" NUMBER(10,2),
    "lastmaintenancedate" DATE,
    "flemid" NUMBER,
    PRIMARY KEY ("deviceid")
);

CREATE TABLE "energyconsumption" (
    "deviceid" NUMBER,
    "energyconsumed" NUMBER(10,2),
    "consumptiondate" DATE
);

CREATE TABLE "experimentdata" (
    "dataid" NUMBER NOT NULL,
    "experimentid" NUMBER,
    "deviceid" NUMBER,
    "timestamp" TIMESTAMP NOT NULL,
    "measurementvalue" NUMBER(10,2) NOT NULL,
    "unit" VARCHAR2(50 CHAR),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    "environmentalconditions" CLOB,
    PRIMARY KEY ("dataid")
);

CREATE TABLE "experiments" (
    "experimentid" NUMBER NOT NULL,
    "experimentname" VARCHAR2(255 CHAR) NOT NULL,
    "description" CLOB,
    "startdate" TIMESTAMP NOT NULL,
    "enddate" TIMESTAMP,
    "status" VARCHAR2(255 CHAR) DEFAULT '进行中',
    "hypothesis" CLOB,
    "objective" CLOB,
    "researcherid" NUMBER,
    "labid" NUMBER,
    PRIMARY KEY ("experimentid")
);

CREATE TABLE "hypotheses" (
    "hypothesisid" NUMBER NOT NULL,
    "experimentid" NUMBER,
    "hypothesistext" CLOB NOT NULL,
    "status" VARCHAR2(255 CHAR) DEFAULT '未验证',
    "verificationdate" TIMESTAMP,
    "verificationresult" VARCHAR2(255 CHAR),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("hypothesisid")
);

CREATE TABLE "labs" (
    "labid" NUMBER NOT NULL,
    "labname" VARCHAR2(255 CHAR) NOT NULL,
    "location" VARCHAR2(255 CHAR),
    "capacity" NUMBER,
    "equipmentcount" NUMBER,
    "status" VARCHAR2(255 CHAR) DEFAULT '开放',
    PRIMARY KEY ("labid")
);

CREATE TABLE "maintenancerecords" (
    "maintenanceid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "maintenancedate" DATE,
    "description" VARCHAR2(255 CHAR),
    PRIMARY KEY ("maintenanceid")
);

CREATE TABLE "places" (
    "placeid" NUMBER NOT NULL,
    "country" VARCHAR2(255 CHAR),
    PRIMARY KEY ("placeid")
);

CREATE TABLE "researchers" (
    "researcherid" NUMBER NOT NULL,
    "researchername" VARCHAR2(255 CHAR) NOT NULL,
    "email" VARCHAR2(255 CHAR),
    "phone" VARCHAR2(20 CHAR),
    "department" VARCHAR2(100 CHAR),
    "role" VARCHAR2(255 CHAR) DEFAULT '实验员',
    "joindate" TIMESTAMP NOT NULL,
    PRIMARY KEY ("researcherid")
);

CREATE TABLE "sensitivityanalysis" (
    "analysisid" NUMBER NOT NULL,
    "experimentid" NUMBER,
    "variableid" NUMBER,
    "sensitivityvalue" NUMBER(10,2) NOT NULL,
    "impact" VARCHAR2(255 CHAR) DEFAULT '中',
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("analysisid")
);

CREATE TABLE "sensors" (
    "sensorid" NUMBER NOT NULL,
    "sensortype" VARCHAR2(255 CHAR),
    "datacollectionfrequency" NUMBER,
    PRIMARY KEY ("sensorid")
);

CREATE TABLE "suppliers" (
    "supplierid" NUMBER NOT NULL,
    "suppliername" VARCHAR2(255 CHAR) NOT NULL,
    "contactinfo" VARCHAR2(255 CHAR),
    PRIMARY KEY ("supplierid")
);

CREATE TABLE "temperaturereadings" (
    "recordid" NUMBER NOT NULL,
    "sensorid" NUMBER,
    "recordedat" TIMESTAMP,
    "temperature" BINARY_DOUBLE,
    PRIMARY KEY ("recordid")
);

CREATE TABLE "variables" (
    "variableid" NUMBER NOT NULL,
    "experimentid" NUMBER,
    "variablename" VARCHAR2(255 CHAR) NOT NULL,
    "initialvalue" NUMBER(10,2) NOT NULL,
    "unit" VARCHAR2(50 CHAR),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("variableid")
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

INSERT INTO "calculations" VALUES (1, 1, TO_CLOB('V = IR'), TO_CLOB('I=2A, R=6Ω'), 12.00, 'V', '高');

INSERT INTO "calculations" VALUES (2, 2, TO_CLOB('E = hν'), TO_CLOB('h=6.626e-34, ν=1e14'), 0.00, 'J', '中');

INSERT INTO "calculations" VALUES (3, 3, TO_CLOB('F = qvB'), TO_CLOB('q=1.6e-19, v=1e6, B=0.5'), 0.00, 'N', '高');

INSERT INTO "calculations" VALUES (4, 4, TO_CLOB('Q = mcΔT'), TO_CLOB('m=1kg, c=4200, ΔT=10'), 42000.00, 'J', '中');

INSERT INTO "calculations" VALUES (5, 1013, TO_CLOB('并联电阻公式: 1/Req = Σ(1/Ri)'), TO_CLOB('R1=10.00Ω, R2=20.00Ω, R3=30.00Ω, R4=40.00Ω, R5=50.00Ω'), 4.38, 'Ω', '高');

INSERT INTO "calculations" VALUES (6, 1015, TO_CLOB('F = m × a'), TO_CLOB('质量=5.00kg, 加速度=9.81m/s²'), 49.05, 'N', '高');

INSERT INTO "calculations" VALUES (7, 4, TO_CLOB('Q = mcΔT'), TO_CLOB('m=1kg, c=4200, ΔT=10'), 42000.00, 'J', '高');

INSERT INTO "calculations" VALUES (119, NULL, TO_CLOB('1/Req = 1/R1 + 1/R2 + 1/R3 + 1/R4 + 1/R5'), TO_CLOB('R1=10Ω, R2=20Ω, R3=30Ω, R4=40Ω, R5=50Ω'), 4.38, 'Ω', '高');

INSERT INTO "calculations" VALUES (4001, 1014, TO_CLOB('P = V * I (I=2A)'), TO_CLOB('电压=12.80V, 电流=2A'), 25.60, 'W', '高');

INSERT INTO "calculations" VALUES (4002, 1014, TO_CLOB('P = V * I (I=2A)'), TO_CLOB('电压=24.20V, 电流=2A'), 48.40, 'W', '高');

INSERT INTO "calculations" VALUES (4003, 1014, TO_CLOB('P = V * I (I=2A)'), TO_CLOB('电压=5.10V, 电流=2A'), 10.20, 'W', '高');

INSERT INTO "calculations" VALUES (4004, 1, TO_CLOB('F = m * a'), TO_CLOB('m=5kg, a=9.8m/s²'), 49.00, 'N', '高');

INSERT INTO "constraints" VALUES (1, 1, TO_CLOB('光强 >= 50 lux'), '不等式', '高');

INSERT INTO "constraints" VALUES (2, 2, TO_CLOB('量子态总和 = 1'), '等式', '中');

INSERT INTO "constraints" VALUES (3, 3, TO_CLOB('磁场强度 <= 1 T'), '不等式', '高');

INSERT INTO "constraints" VALUES (4, 4, TO_CLOB('温差 >= 5 °C'), '不等式', '中');

INSERT INTO "devicetypes" VALUES ('光设备', 1000.00);

INSERT INTO "devicetypes" VALUES ('光谱仪', 800.00);

INSERT INTO "devicetypes" VALUES ('其他', 300.00);

INSERT INTO "devicetypes" VALUES ('示波器', 500.00);

INSERT INTO "devices" VALUES (1, '示波器1', '示波器', TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', 1, NULL, NULL, TO_DATE('2025-07-01', 'YYYY-MM-DD'), NULL, NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, TO_DATE('2030-07-01', 'YYYY-MM-DD'), 1, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (2, '光谱仪1', '光谱仪', TO_TIMESTAMP('2023-02-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '故障', 2, 1, TO_DATE('2035-06-17', 'YYYY-MM-DD'), TO_DATE('2030-03-17', 'YYYY-MM-DD'), '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (3, '电磁场测量仪1', '其他', TO_TIMESTAMP('2023-03-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (4, '温度传感器1', '其他', TO_TIMESTAMP('2023-04-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (5, '示波器1', '示波器', TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (100, 'SpectroMax Pro光谱仪', '光谱仪', TO_TIMESTAMP('2023-06-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 6, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (101, '超精密光速测量仪', '其他', TO_TIMESTAMP('2023-11-30 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', 3, NULL, TO_DATE('2025-06-17', 'YYYY-MM-DD'), NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (102, '光谱仪-A1', '其他', TO_TIMESTAMP('2022-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 110, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (103, '光谱仪', '其他', TO_TIMESTAMP('2020-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 150, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (104, '光密仪 A1', '光谱仪', TO_TIMESTAMP('2010-06-17 22:46:42', 'YYYY-MM-DD HH24:MI:SS'), '正常', 111, NULL, TO_DATE('2025-06-17', 'YYYY-MM-DD'), NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 120, NULL, NULL, TO_DATE('2019-06-17', 'YYYY-MM-DD'), NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (105, '光密仪 A2', '其他', NULL, '正常', NULL, 502, TO_DATE('2025-06-15', 'YYYY-MM-DD'), TO_DATE('2023-06-15', 'YYYY-MM-DD'), '光密仪 A1', NULL, NULL, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (1001, '光密仪 A1', '其他', TO_TIMESTAMP('2023-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '故障', 1, 501, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "devices" VALUES (1002, '未来设备X', '其他', NULL, '故障', NULL, NULL, NULL, TO_DATE('2028-12-31', 'YYYY-MM-DD'), NULL, NULL, NULL, NULL, NULL, 'SN-FUT2025XYZ', NULL, NULL, NULL, NULL, NULL, NULL, 1, NULL, TO_DATE('2024-12-01', 'YYYY-MM-DD'), NULL);

INSERT INTO "experimentdata" VALUES (1, 1, 1, TO_TIMESTAMP('2023-03-02 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), 12.34, 'V', '高', TO_CLOB('温度: 25°C, 湿度: 50%'));

INSERT INTO "experimentdata" VALUES (2, 2, 2, TO_TIMESTAMP('2023-04-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 56.78, 'nm', '中', TO_CLOB('温度: 22°C, 湿度: 45%'));

INSERT INTO "experimentdata" VALUES (3, 3, 3, TO_TIMESTAMP('2023-05-02 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 0.45, 'T', '高', TO_CLOB('温度: 20°C, 湿度: 40%'));

INSERT INTO "experimentdata" VALUES (4, 4, 4, TO_TIMESTAMP('2023-06-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 98.76, '°C', '中', TO_CLOB('温度: 23°C, 湿度: 55%'));

INSERT INTO "experimentdata" VALUES (2001, 1002, 3, TO_TIMESTAMP('2023-09-15 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 1.75, 'mV', '高', TO_CLOB('温度25°C,湿度40%'));

INSERT INTO "experimentdata" VALUES (2002, 1, 100, TO_TIMESTAMP('2023-10-10 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 500.00, '纳米', '高', TO_CLOB('温度:23.5°C,湿度:45%,气压:101.3kPa'));

INSERT INTO "experimentdata" VALUES (3001, 1004, 2, TO_TIMESTAMP('2024-03-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 700.50, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3002, 1004, 2, TO_TIMESTAMP('2024-03-01 10:01:00', 'YYYY-MM-DD HH24:MI:SS'), 650.20, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3003, 1004, 2, TO_TIMESTAMP('2024-03-01 10:02:00', 'YYYY-MM-DD HH24:MI:SS'), 600.80, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3004, 1004, 2, TO_TIMESTAMP('2024-03-01 10:03:00', 'YYYY-MM-DD HH24:MI:SS'), 550.30, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3005, 1004, 2, TO_TIMESTAMP('2024-03-01 10:04:00', 'YYYY-MM-DD HH24:MI:SS'), 520.70, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3006, 1004, 2, TO_TIMESTAMP('2024-03-01 10:05:00', 'YYYY-MM-DD HH24:MI:SS'), 450.10, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3007, 1004, 2, TO_TIMESTAMP('2024-03-01 10:06:00', 'YYYY-MM-DD HH24:MI:SS'), 420.90, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3008, 1004, 2, TO_TIMESTAMP('2024-03-01 10:07:00', 'YYYY-MM-DD HH24:MI:SS'), 380.40, 'nm', '中', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3009, 1004, 2, TO_TIMESTAMP('2024-03-01 10:08:00', 'YYYY-MM-DD HH24:MI:SS'), 350.60, 'nm', '中', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3010, 1004, 2, TO_TIMESTAMP('2024-03-01 10:09:00', 'YYYY-MM-DD HH24:MI:SS'), 320.20, 'nm', '中', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3011, 1004, 2, TO_TIMESTAMP('2024-03-01 10:10:00', 'YYYY-MM-DD HH24:MI:SS'), 800.30, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3012, 1004, 2, TO_TIMESTAMP('2024-03-01 10:11:00', 'YYYY-MM-DD HH24:MI:SS'), 850.70, 'nm', '高', TO_CLOB('温度:25°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3013, 1005, 1, TO_TIMESTAMP('2023-09-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 35000.00, 'K', '高', TO_CLOB('温度:35°C,湿度:45%'));

INSERT INTO "experimentdata" VALUES (3014, 1005, 2, TO_TIMESTAMP('2023-09-07 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), 9500.00, 'kPa', '高', NULL);

INSERT INTO "experimentdata" VALUES (3015, 1006, 3, TO_TIMESTAMP('2023-08-18 09:15:00', 'YYYY-MM-DD HH24:MI:SS'), 550.00, 'T', '高', NULL);

INSERT INTO "experimentdata" VALUES (3016, 1006, 4, TO_TIMESTAMP('2023-08-19 11:20:00', 'YYYY-MM-DD HH24:MI:SS'), 5200.00, 'μSv/h', '高', NULL);

INSERT INTO "experimentdata" VALUES (3017, 1007, 1, TO_TIMESTAMP('2023-11-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 15000.00, 'T', '高', NULL);

INSERT INTO "experimentdata" VALUES (3018, 1007, 2, TO_TIMESTAMP('2023-11-02 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), 9800.00, 'K', '高', NULL);

INSERT INTO "experimentdata" VALUES (3019, 1007, 3, TO_TIMESTAMP('2023-11-03 09:15:00', 'YYYY-MM-DD HH24:MI:SS'), 12500.00, 'T', '高', NULL);

INSERT INTO "experimentdata" VALUES (3020, 1008, 4, TO_TIMESTAMP('2023-09-10 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 9.78, 'm/s²', '高', TO_CLOB('温度24°C,湿度44%'));

INSERT INTO "experimentdata" VALUES (3021, 1008, 4, TO_TIMESTAMP('2023-09-10 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 9.79, 'm/s²', '高', TO_CLOB('温度25°C,湿度42%'));

INSERT INTO "experimentdata" VALUES (3022, 1009, 2, TO_TIMESTAMP('2023-11-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5.00, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3023, 1009, 2, TO_TIMESTAMP('2023-11-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0.05, 'A', '高', NULL);

INSERT INTO "experimentdata" VALUES (3024, 1009, 2, TO_TIMESTAMP('2023-11-15 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 10.01, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3025, 1009, 2, TO_TIMESTAMP('2023-11-15 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 0.05, 'A', '高', NULL);

INSERT INTO "experimentdata" VALUES (3026, 1009, 2, TO_TIMESTAMP('2023-11-15 13:45:00', 'YYYY-MM-DD HH24:MI:SS'), 2.50, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3027, 1009, 2, TO_TIMESTAMP('2023-11-15 13:45:00', 'YYYY-MM-DD HH24:MI:SS'), 0.05, 'A', '高', NULL);

INSERT INTO "experimentdata" VALUES (3028, 1009, 2, TO_TIMESTAMP('2023-11-15 15:15:00', 'YYYY-MM-DD HH24:MI:SS'), 7.50, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3029, 1009, 2, TO_TIMESTAMP('2023-11-15 15:15:00', 'YYYY-MM-DD HH24:MI:SS'), 0.05, 'A', '高', NULL);

INSERT INTO "experimentdata" VALUES (3030, 1010, 4, TO_TIMESTAMP('2023-12-05 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 25.20, 'Celsius', '高', TO_CLOB('温度25°C,湿度40%'));

INSERT INTO "experimentdata" VALUES (3031, 1010, 4, TO_TIMESTAMP('2023-12-05 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 26.00, 'Celsius', '高', TO_CLOB('温度26°C,湿度38%'));

INSERT INTO "experimentdata" VALUES (3032, 1010, 4, TO_TIMESTAMP('2023-12-05 11:15:00', 'YYYY-MM-DD HH24:MI:SS'), 85.00, 'Celsius', '高', TO_CLOB('温度85°C,湿度25%'));

INSERT INTO "experimentdata" VALUES (3033, 1010, 4, TO_TIMESTAMP('2023-12-05 12:45:00', 'YYYY-MM-DD HH24:MI:SS'), 120.50, 'Celsius', '高', TO_CLOB('温度120°C,湿度15%'));

INSERT INTO "experimentdata" VALUES (3034, 1010, 4, TO_TIMESTAMP('2023-12-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150.00, 'Celsius', '高', TO_CLOB('温度150°C,湿度10%'));

INSERT INTO "experimentdata" VALUES (3035, 1010, 4, TO_TIMESTAMP('2023-12-05 15:30:00', 'YYYY-MM-DD HH24:MI:SS'), 175.30, 'Celsius', '高', TO_CLOB('温度175°C,湿度8%'));

INSERT INTO "experimentdata" VALUES (3036, 1010, 4, TO_TIMESTAMP('2023-12-05 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 180.00, 'Celsius', '高', TO_CLOB('温度180°C,湿度5%'));

INSERT INTO "experimentdata" VALUES (3037, 1010, 4, TO_TIMESTAMP('2023-12-05 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), 95.50, 'Celsius', '高', TO_CLOB('温度95°C,湿度20%'));

INSERT INTO "experimentdata" VALUES (3038, 1011, 101, TO_TIMESTAMP('2023-12-12 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 1250000.42, 'm/s', '高', TO_CLOB('真空度1e-7Pa,温度21°C'));

INSERT INTO "experimentdata" VALUES (3039, 1011, 101, TO_TIMESTAMP('2023-12-12 11:15:00', 'YYYY-MM-DD HH24:MI:SS'), 1520000.37, 'm/s', '高', TO_CLOB('真空度5e-8Pa,温度20.5°C'));

INSERT INTO "experimentdata" VALUES (3040, 1011, 101, TO_TIMESTAMP('2023-12-12 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2100000.15, 'm/s', '高', TO_CLOB('真空度2e-8Pa,温度20°C'));

INSERT INTO "experimentdata" VALUES (3041, 1011, 101, TO_TIMESTAMP('2023-12-12 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), 980000.88, 'm/s', '中', TO_CLOB('真空度1e-6Pa,温度22°C'));

INSERT INTO "experimentdata" VALUES (3042, 1011, 101, TO_TIMESTAMP('2023-12-12 18:45:00', 'YYYY-MM-DD HH24:MI:SS'), 1750000.64, 'm/s', '高', TO_CLOB('真空度1e-7Pa,温度21°C'));

INSERT INTO "experimentdata" VALUES (3043, 1012, 100, TO_TIMESTAMP('2023-12-15 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), 5.00, '10^14 Hz', '高', NULL);

INSERT INTO "experimentdata" VALUES (3044, 1014, 4, TO_TIMESTAMP('2023-12-25 10:15:00', 'YYYY-MM-DD HH24:MI:SS'), 12.80, 'V', '高', TO_CLOB('温度25°C,湿度45%'));

INSERT INTO "experimentdata" VALUES (3045, 1014, 4, TO_TIMESTAMP('2023-12-25 11:30:00', 'YYYY-MM-DD HH24:MI:SS'), 24.20, 'V', '高', TO_CLOB('温度25°C,湿度43%'));

INSERT INTO "experimentdata" VALUES (3046, 1014, 4, TO_TIMESTAMP('2023-12-25 13:45:00', 'YYYY-MM-DD HH24:MI:SS'), 5.10, 'V', '高', TO_CLOB('温度25°C,湿度47%'));

INSERT INTO "experimentdata" VALUES (3047, 1014, 4, TO_TIMESTAMP('2023-12-25 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 36.50, 'V', '高', TO_CLOB('温度28°C,湿度40%'));

INSERT INTO "experimentdata" VALUES (3048, 1016, 4, TO_TIMESTAMP('2024-01-05 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 220.50, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3049, 1016, 4, TO_TIMESTAMP('2024-01-05 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 230.10, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3050, 1017, 4, TO_TIMESTAMP('2024-01-07 11:15:00', 'YYYY-MM-DD HH24:MI:SS'), 8500.00, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3051, 1017, 4, TO_TIMESTAMP('2024-01-07 15:45:00', 'YYYY-MM-DD HH24:MI:SS'), 9200.00, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3052, 1018, 4, TO_TIMESTAMP('2024-01-09 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 15000.00, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3053, 1018, 4, TO_TIMESTAMP('2024-01-09 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), 12500.00, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3054, 1018, 4, TO_TIMESTAMP('2024-01-09 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), 18000.00, 'V', '高', NULL);

INSERT INTO "experimentdata" VALUES (3055, 1016, 1, TO_TIMESTAMP('2025-06-15 21:04:18', 'YYYY-MM-DD HH24:MI:SS'), 5.00, 'V', '高', TO_CLOB('温度25°C，湿度50%，气压1013hPa'));

INSERT INTO "experimentdata" VALUES (3056, 1016, 1, TO_TIMESTAMP('2025-06-15 21:04:18', 'YYYY-MM-DD HH24:MI:SS'), 3.00, 'V', '高', TO_CLOB('温度30°C，湿度60%'));

INSERT INTO "experimentdata" VALUES (3057, 1010, 1, TO_TIMESTAMP('2025-06-15 21:04:18', 'YYYY-MM-DD HH24:MI:SS'), 3.00, 'V', '低', TO_CLOB('温度30°C，湿度60%'));

INSERT INTO "experiments" VALUES (1, '双缝实验', TO_CLOB('研究光的波动性'), TO_TIMESTAMP('2023-03-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-03-15 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', TO_CLOB('光具有波动性'), TO_CLOB('验证光的波动性'), 1, 1);

INSERT INTO "experiments" VALUES (2, '量子纠缠实验', TO_CLOB('研究量子纠缠现象'), TO_TIMESTAMP('2023-04-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '进行中', TO_CLOB('量子纠缠存在'), TO_CLOB('验证量子纠缠'), 2, 2);

INSERT INTO "experiments" VALUES (3, '电磁感应实验', TO_CLOB('研究电磁感应现象'), TO_TIMESTAMP('2023-05-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-05-10 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', TO_CLOB('电磁感应与磁场变化相关'), TO_CLOB('验证法拉第定律'), 3, 3);

INSERT INTO "experiments" VALUES (4, '热传导实验', TO_CLOB('研究热传导规律'), TO_TIMESTAMP('2023-06-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '进行中', TO_CLOB('热传导速率与温差成正比'), TO_CLOB('验证傅里叶定律'), 4, 4);

INSERT INTO "experiments" VALUES (101, '极端条件模拟实验', NULL, TO_TIMESTAMP('2023-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '进行中', NULL, NULL, 1, 1);

INSERT INTO "experiments" VALUES (1001, '暗物质探测实验', TO_CLOB('使用新型探测器寻找暗物质粒子'), TO_TIMESTAMP('2023-06-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '进行中', TO_CLOB('新型探测器灵敏度更高'), TO_CLOB('验证暗物质存在'), 2, 101);

INSERT INTO "experiments" VALUES (1002, '量子缠实验', TO_CLOB('验证量子纠缠现象'), TO_TIMESTAMP('2023-09-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', TO_CLOB('量子态可被远距离保持'), TO_CLOB('验证量子通信理论'), 1, 1);

INSERT INTO "experiments" VALUES (1003, '某个实验', TO_CLOB('变量A和B相互计算的实验'), TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', TO_CLOB('变量A和B存在相互依赖关系'), TO_CLOB('研究变量间的数学关系'), 1, 1);

INSERT INTO "experiments" VALUES (1004, '光谱分析实验', TO_CLOB('使用光谱仪测量不同波长的光强数据'), TO_TIMESTAMP('2024-03-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', TO_CLOB('不同波长具有不同的光强特征'), TO_CLOB('分析光谱特性并计算能量值'), 1, 1);

INSERT INTO "experiments" VALUES (1005, '超常条件验证实验', NULL, TO_TIMESTAMP('2023-09-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '进行中', NULL, NULL, NULL, NULL);

INSERT INTO "experiments" VALUES (1006, '极端压力测试', NULL, TO_TIMESTAMP('2023-08-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-06-17 23:13:11', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, TO_CLOB('energy'), NULL, NULL);

INSERT INTO "experiments" VALUES (1007, '超导材料极限测试', NULL, TO_TIMESTAMP('2023-11-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '进行中', NULL, NULL, NULL, 102);

INSERT INTO "experiments" VALUES (1008, '测量重力加速度', TO_CLOB('使用自由落体法测量本地重力加速度'), TO_TIMESTAMP('2023-09-10 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-09-10 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 1, 1);

INSERT INTO "experiments" VALUES (1009, '精密电阻测量实验', TO_CLOB('使用四线法测量标准电阻器的电压电流特性'), TO_TIMESTAMP('2023-11-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-15 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 1, 1);

INSERT INTO "experiments" VALUES (1010, '材料高温性能测试', TO_CLOB('测量材料在升温过程中的性能变化，使用设备ID4的温度传感器'), TO_TIMESTAMP('2023-12-05 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-05 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 1, 1);

INSERT INTO "experiments" VALUES (1011, '测量光速实验', TO_CLOB('使用设备ID101测量异常光速值'), TO_TIMESTAMP('2023-12-12 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-12 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 3, 3);

INSERT INTO "experiments" VALUES (1012, '光谱仪测量实验', TO_CLOB('使用高分辨率光谱仪测量光波特性'), TO_TIMESTAMP('2023-12-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-15 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 4, 2);

INSERT INTO "experiments" VALUES (1013, '精密电阻网络实验', TO_CLOB('测量五电阻并联电路的等效电阻'), TO_TIMESTAMP('2023-12-20 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 2, 2);

INSERT INTO "experiments" VALUES (1014, '电路功率特性分析', TO_CLOB('使用设备ID4测量电压并计算功率'), TO_TIMESTAMP('2023-12-25 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-25 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 3, 2);

INSERT INTO "experiments" VALUES (1015, '基础力学实验', TO_CLOB('牛顿第二定律验证实验'), TO_TIMESTAMP('2023-12-28 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-28 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, NULL, NULL);

INSERT INTO "experiments" VALUES (1016, '标准电压测试', TO_CLOB('常规电路电压测量'), TO_TIMESTAMP('2024-01-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 1, 1);

INSERT INTO "experiments" VALUES (1017, '高压绝缘实验', TO_CLOB('绝缘材料耐压测试'), TO_TIMESTAMP('2024-01-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 2, 1);

INSERT INTO "experiments" VALUES (1018, '超高压极限测试', TO_CLOB('设备极限电压测试'), TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 3, 2);

INSERT INTO "experiments" VALUES (1019, '基因编辑效果验证', NULL, TO_TIMESTAMP('2021-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2021-06-30 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已完成', NULL, NULL, 5, 1);

INSERT INTO "hypotheses" VALUES (1, 1, TO_CLOB('光具有波动性'), '已验证', TO_TIMESTAMP('2023-03-15 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), '真', '高');

INSERT INTO "hypotheses" VALUES (2, 2, TO_CLOB('量子纠缠存在'), '未验证', NULL, NULL, '中');

INSERT INTO "hypotheses" VALUES (3, 3, TO_CLOB('电磁感应与磁场变化相关'), '已验证', TO_TIMESTAMP('2023-05-10 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '真', '高');

INSERT INTO "hypotheses" VALUES (4, 4, TO_CLOB('热传导速率与温差成正比'), '未验证', NULL, NULL, '中');

INSERT INTO "hypotheses" VALUES (5, 1005, TO_CLOB('温度超过30000K时材料会汽化'), '已验证', TO_TIMESTAMP('2023-09-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '假', '高');

INSERT INTO "hypotheses" VALUES (6, 1005, TO_CLOB('压力超过10000kPa时结构会坍塌'), '已验证', TO_TIMESTAMP('2023-09-12 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '真', '高');

INSERT INTO "hypotheses" VALUES (7, 1006, TO_CLOB('磁场超过500T时会出现超导现象'), '已验证', TO_TIMESTAMP('2023-08-20 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '假', '中');

INSERT INTO "hypotheses" VALUES (8, 1006, TO_CLOB('辐射超过5000μSv/h会破坏样本'), '已验证', TO_TIMESTAMP('2023-08-22 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '假', '高');

INSERT INTO "hypotheses" VALUES (9, 1011, TO_CLOB('光速在真空中是恒定不变的'), '已验证', TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '真', '高');

INSERT INTO "hypotheses" VALUES (10, 1019, TO_CLOB('CRISPR能精确编辑目标基因'), '未验证', NULL, '真', '高');

INSERT INTO "labs" VALUES (1, '光学实验室', '物理楼101', 20, 15, '开放');

INSERT INTO "labs" VALUES (2, '量子物理实验室', '物理楼202', 10, 8, '关闭');

INSERT INTO "labs" VALUES (3, '电磁学实验室', '物理楼303', 15, 12, '开放');

INSERT INTO "labs" VALUES (4, '热力学实验室', '物理楼404', 12, 10, '开放');

INSERT INTO "labs" VALUES (101, '高级物理实验室', '科学楼5层', 50, 100, '开放');

INSERT INTO "labs" VALUES (102, '国家高能物理实验室', '科研中心东区', 1000, 1200, '开放');

INSERT INTO "labs" VALUES (103, '量子物理实验室', '北京', 1500, 40, '开放');

INSERT INTO "labs" VALUES (104, '国家级物理实验室', '北京', 150, 2500, '开放');

INSERT INTO "labs" VALUES (105, '人工智能研究中心', '北京', 114, 1800, '开放');

INSERT INTO "labs" VALUES (106, '国家超级计算中心', '北京', 1500000, 50, '开放');

INSERT INTO "labs" VALUES (107, '量子研究基地', '上海', 1200000, 30, '开放');

INSERT INTO "labs" VALUES (108, '高能物理园区', '合肥', 1100000, 22, '开放');

INSERT INTO "labs" VALUES (109, '人工智能实验城', '深圳', 1050000, 44, '开放');

INSERT INTO "labs" VALUES (110, '生物科技综合体', '广州', 1020000, 22, '开放');

INSERT INTO "labs" VALUES (111, '物理实验室', '特定区域', 454, 55, '开放');

INSERT INTO "researchers" VALUES (1, '张三', 'zhangsan@example.com', '1234567890', '物理系', '实验员', TO_TIMESTAMP('2023-01-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "researchers" VALUES (2, '李四', 'lisi@example.com', '0987654321', '物理系', '数据分析师', TO_TIMESTAMP('2023-02-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "researchers" VALUES (3, '王五', 'wangwu@example.com', '1122334455', '物理系', '实验员', TO_TIMESTAMP('2023-03-10 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "researchers" VALUES (4, '赵六', 'zhaoliu@example.com', '5566778899', '物理系', '数据分析师', TO_TIMESTAMP('2023-04-20 11:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "researchers" VALUES (5, '王研究员', '11@qq.com', '111100000', '物理系', '实验员', TO_TIMESTAMP('2025-06-15 21:02:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "sensitivityanalysis" VALUES (1, 1, 1, 0.75, '高', '高');

INSERT INTO "sensitivityanalysis" VALUES (2, 2, 2, 0.25, '中', '中');

INSERT INTO "sensitivityanalysis" VALUES (3, 3, 3, 0.60, '高', '高');

INSERT INTO "sensitivityanalysis" VALUES (4, 4, 4, 0.40, '中', '中');

INSERT INTO "sensitivityanalysis" VALUES (5, NULL, 24, 1000.00, '高', '高');

INSERT INTO "sensitivityanalysis" VALUES (6, NULL, 24, 800.00, '中', '高');

INSERT INTO "sensors" VALUES (101, '环境温度传感器', 24);

INSERT INTO "suppliers" VALUES (1, '光学设备公司', NULL);

INSERT INTO "suppliers" VALUES (501, '华科仪器有限公司', '联系人：张经理，电话：13800001111');

INSERT INTO "suppliers" VALUES (502, '某供应商', '联系人：张经理，电话：13800001111');

INSERT INTO "temperaturereadings" VALUES (1, NULL, NULL, NULL);

INSERT INTO "temperaturereadings" VALUES (2001, 101, TO_TIMESTAMP('2025-06-17 23:44:59', 'YYYY-MM-DD HH24:MI:SS'), 65);

INSERT INTO "temperaturereadings" VALUES (2002, 101, TO_TIMESTAMP('2025-06-17 23:44:59', 'YYYY-MM-DD HH24:MI:SS'), -25);

INSERT INTO "variables" VALUES (1, 1, '光强', 100.00, 'lux', '高');

INSERT INTO "variables" VALUES (2, 2, '量子态', 0.50, 'probability', '中');

INSERT INTO "variables" VALUES (3, 3, '磁场强度', 0.50, 'T', '高');

INSERT INTO "variables" VALUES (4, 4, '温差', 10.00, '°C', '中');

INSERT INTO "variables" VALUES (5, 1003, 'A', 10.00, '无量纲', '高');

INSERT INTO "variables" VALUES (6, 1003, 'B', 20.00, '无量纲', '高');

INSERT INTO "variables" VALUES (7, 101, '超高温', 28750.00, 'K', '高');

INSERT INTO "variables" VALUES (8, 101, '超高压', 21500.00, 'GPa', '高');

INSERT INTO "variables" VALUES (9, 101, '等离子体流', 18500.00, 'A/m²', '高');

INSERT INTO "variables" VALUES (10, 101, '强磁场', 16200.00, 'T', '高');

INSERT INTO "variables" VALUES (11, 101, 'X射线强度', 14200.00, 'W/m²', '中');

INSERT INTO "variables" VALUES (12, 101, '中子通量', 12500.00, 'n/cm²s', '高');

INSERT INTO "variables" VALUES (13, 101, '临界压力', 11200.00, 'MPa', '中');

INSERT INTO "variables" VALUES (14, 1005, '正常温度', 300.00, 'K', '高');

INSERT INTO "variables" VALUES (15, 1005, '正常压力', 100.00, 'kPa', '高');

INSERT INTO "variables" VALUES (16, 1006, '正常磁场', 5.00, 'T', '高');

INSERT INTO "variables" VALUES (17, 1006, '正常辐射', 50.00, 'μSv/h', '高');

INSERT INTO "variables" VALUES (18, 1013, 'R1', 10.00, 'Ω', '高');

INSERT INTO "variables" VALUES (19, 1013, 'R2', 20.00, 'Ω', '高');

INSERT INTO "variables" VALUES (20, 1013, 'R3', 30.00, 'Ω', '高');

INSERT INTO "variables" VALUES (21, 1013, 'R4', 40.00, 'Ω', '高');

INSERT INTO "variables" VALUES (22, 1013, 'R5', 50.00, 'Ω', '高');

INSERT INTO "variables" VALUES (23, 4, '温度梯度', 1500.50, 'K/m', '高');

INSERT INTO "variables" VALUES (24, 1, '地震波振幅', 1000.00, '米(m)', '高');

INSERT INTO "variables" VALUES (25, 1, '海啸高度', 500.00, '米(m)', '高');
