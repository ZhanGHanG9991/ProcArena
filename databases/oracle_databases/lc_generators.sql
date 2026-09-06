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

CREATE TABLE "generators" (
    "generatorid" NUMBER NOT NULL,
    "generatorname" VARCHAR2(255 CHAR),
    "generatortype" VARCHAR2(255 CHAR),
    "ratedpower" NUMBER,
    "status" NUMBER,
    "manufacturedate" TIMESTAMP,
    "installationdate" TIMESTAMP,
    "manufacturerid" NUMBER,
    "maxpower" NUMBER,
    "continualtime" NUMBER,
    "ratedvoltage" NUMBER,
    "ratedrotationspeed" NUMBER,
    "flux" VARCHAR2(255 CHAR),
    PRIMARY KEY ("generatorid")
);

CREATE TABLE "generatorstationassociation" (
    "associationid" NUMBER NOT NULL,
    "generatorid" NUMBER,
    "stationid" NUMBER
);

CREATE TABLE "manufacturers" (
    "manufacturerid" NUMBER NOT NULL,
    "manufacturername" VARCHAR2(255 CHAR),
    "revenue" NUMBER,
    "profit" NUMBER,
    "address" VARCHAR2(255 CHAR),
    "pricewater" NUMBER,
    "priceturbo" NUMBER,
    PRIMARY KEY ("manufacturerid")
);

CREATE TABLE "operationrecords" (
    "recordid" NUMBER NOT NULL,
    "generatorid" NUMBER,
    "starttime" TIMESTAMP,
    "endtime" TIMESTAMP,
    "powergenerated" VARCHAR2(255 CHAR),
    "operationstatus" NUMBER,
    PRIMARY KEY ("recordid")
);

CREATE TABLE "powerstations" (
    "stationid" NUMBER NOT NULL,
    "stationname" VARCHAR2(255 CHAR),
    "location" VARCHAR2(255 CHAR),
    "totalcapacity" VARCHAR2(255 CHAR),
    "status" NUMBER,
    "flux" NUMBER,
    PRIMARY KEY ("stationid")
);

CREATE TABLE "sensordata" (
    "dataid" NUMBER NOT NULL,
    "sensorid" NUMBER,
    "collectiontime" TIMESTAMP,
    "datavalue" BINARY_DOUBLE,
    PRIMARY KEY ("dataid")
);

CREATE TABLE "sensors" (
    "sensorid" NUMBER NOT NULL,
    "generatorid" NUMBER,
    "sensortype" VARCHAR2(255 CHAR),
    "sensorname" VARCHAR2(255 CHAR),
    PRIMARY KEY ("sensorid")
);

INSERT INTO "generators" VALUES (1, NULL, NULL, 1000, NULL, NULL, NULL, NULL, 1000, 100, NULL, 3000, '500');

INSERT INTO "generators" VALUES (2, NULL, NULL, 500, NULL, NULL, NULL, NULL, NULL, 100, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (3, NULL, NULL, 1000, NULL, NULL, NULL, NULL, 1000, NULL, NULL, 3000, '500');

INSERT INTO "generators" VALUES (4, NULL, NULL, 500, NULL, NULL, NULL, NULL, NULL, NULL, 10, 1500, '50');

INSERT INTO "generators" VALUES (5, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1000, 200, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (6, 'Generator_Maintenance', NULL, NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (7, 'EnvironmentalImpactGen', NULL, 1000, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (1001, '发电机1', '水轮机', 150000, 0, TO_TIMESTAMP('2006-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2016-02-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2001, 180000, 12, 14400, 900, '24');

INSERT INTO "generators" VALUES (1002, '发电机2', '涡轮机', 150000, 0, TO_TIMESTAMP('2004-02-01 17:28:26', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2009-07-01 17:28:37', 'YYYY-MM-DD HH24:MI:SS'), 2001, 180000, 12, 12400, 900, '24');

INSERT INTO "generators" VALUES (1003, '发电机3', '水轮机', 150000, 0, TO_TIMESTAMP('2015-03-01 17:31:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2019-03-09 17:31:16', 'YYYY-MM-DD HH24:MI:SS'), 2002, 180000, 12, 14400, 900, '24');

INSERT INTO "generators" VALUES (1004, '发电机4', '水轮机', 150000, 1, TO_TIMESTAMP('2015-02-09 17:32:27', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2016-11-01 17:32:38', 'YYYY-MM-DD HH24:MI:SS'), 2002, 180000, 12, 12400, 900, '24');

INSERT INTO "generators" VALUES (1005, '发电机5', '涡轮机', 150000, 0, TO_TIMESTAMP('2018-02-09 19:21:53', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2020-02-01 19:21:59', 'YYYY-MM-DD HH24:MI:SS'), 2001, 180000, 12, 12400, 800, '24');

INSERT INTO "generators" VALUES (1006, '发电机5', '涡轮机', 150000, 1, TO_TIMESTAMP('2017-03-02 19:22:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2020-02-06 19:22:12', 'YYYY-MM-DD HH24:MI:SS'), 2002, 180000, 12, 14400, 800, '24');

INSERT INTO "generators" VALUES (1007, 'Generator A', 'Hydro', 200, 1, NULL, NULL, NULL, 220, 100, 400, 1500, '15');

INSERT INTO "generators" VALUES (1008, 'Generator B', 'Hydro', 300, 1, NULL, NULL, NULL, 330, 100, 400, 1500, '20');

INSERT INTO "generators" VALUES (1009, 'Generator C', 'Hydro', 150, 1, NULL, NULL, NULL, 165, 100, 400, 1500, '12');

INSERT INTO "generators" VALUES (1010, 'Generator D', 'Hydro', 250, 1, NULL, NULL, NULL, 275, 100, 400, 1500, '18');

INSERT INTO "generators" VALUES (1011, 'Generator E', 'Hydro', 100, 1, NULL, NULL, NULL, 110, 100, 400, 1500, '10');

INSERT INTO "generators" VALUES (1012, 'Continuous Generator', 'Hydro', 500, 1, NULL, NULL, NULL, NULL, 100, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (1013, 'High Power Generator', 'Thermal', 10000, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (1014, 'Current Test Generator', 'Hydro', 500, NULL, NULL, NULL, NULL, NULL, NULL, 10, NULL, NULL);

INSERT INTO "generators" VALUES (1015, 'Maintenance Generator', 'Hydro', NULL, 2, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (1016, 'Power Calc Generator', 'Hydro', NULL, NULL, NULL, NULL, NULL, 1000, NULL, NULL, 3000, '1000');

INSERT INTO "generators" VALUES (1017, 'Test Generator Name', 'Hydro', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "generators" VALUES (1018, 'Generator18', 'Turbine', 1000, 1, TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-02-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2001, 1000, 100, 10, 3000, '1000');

INSERT INTO "generators" VALUES (1019, 'Test Generator', 'Turbine', 500, 1, TO_TIMESTAMP('2023-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-02-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2001, 600, 100, 10, 3000, '50');

INSERT INTO "generatorstationassociation" VALUES (101, 1001, 3001);

INSERT INTO "generatorstationassociation" VALUES (102, 1002, 3001);

INSERT INTO "generatorstationassociation" VALUES (103, 1003, 3001);

INSERT INTO "generatorstationassociation" VALUES (104, 1004, 3001);

INSERT INTO "generatorstationassociation" VALUES (105, 1005, 3001);

INSERT INTO "generatorstationassociation" VALUES (106, 1006, 3001);

INSERT INTO "generatorstationassociation" VALUES (107, 1007, 3001);

INSERT INTO "generatorstationassociation" VALUES (108, 1008, 3001);

INSERT INTO "generatorstationassociation" VALUES (109, 1009, 3001);

INSERT INTO "generatorstationassociation" VALUES (110, 1010, 3001);

INSERT INTO "generatorstationassociation" VALUES (111, 1011, 3001);

INSERT INTO "generatorstationassociation" VALUES (107, 1008, 3003);

INSERT INTO "generatorstationassociation" VALUES (108, 1009, 3003);

INSERT INTO "generatorstationassociation" VALUES (109, 1010, 3003);

INSERT INTO "generatorstationassociation" VALUES (110, 1011, 3003);

INSERT INTO "generatorstationassociation" VALUES (111, 1012, 3003);

INSERT INTO "manufacturers" VALUES (1, NULL, NULL, 5000, NULL, NULL, 200);

INSERT INTO "manufacturers" VALUES (2001, '中国重工水电集团', 135610, 56410, '中国北京', 1100, 1200);

INSERT INTO "manufacturers" VALUES (2002, '中国葛洲坝集团', 339011, 15320, '中国上海', 1050, 1150);

INSERT INTO "operationrecords" VALUES (60001, 1001, TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2880000', 1);

INSERT INTO "operationrecords" VALUES (60002, 1002, TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2880000', 1);

INSERT INTO "operationrecords" VALUES (60003, 1003, TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2880000', 1);

INSERT INTO "operationrecords" VALUES (60004, 1004, TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2880000', 1);

INSERT INTO "operationrecords" VALUES (60005, 1005, TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2880000', 1);

INSERT INTO "operationrecords" VALUES (60006, 1006, TO_TIMESTAMP('2024-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2880000', 1);

INSERT INTO "operationrecords" VALUES (60007, 1001, TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2580000', 1);

INSERT INTO "operationrecords" VALUES (60008, 1002, TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2580000', 1);

INSERT INTO "operationrecords" VALUES (60009, 1003, TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2580000', 1);

INSERT INTO "operationrecords" VALUES (60010, 1004, TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2580000', 1);

INSERT INTO "operationrecords" VALUES (60011, 1005, TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2580000', 1);

INSERT INTO "operationrecords" VALUES (60012, 1006, TO_TIMESTAMP('2024-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2580000', 1);

INSERT INTO "powerstations" VALUES (3001, '西江', '西江', '12', 1, 648);

INSERT INTO "powerstations" VALUES (3002, '东江', '东江', '12', 2, 520);

INSERT INTO "powerstations" VALUES (3003, 'Test Station', 'Test Location', '1000', 1, 100);

INSERT INTO "sensordata" VALUES (1, 101, TO_TIMESTAMP('2025-11-26 13:40:50', 'YYYY-MM-DD HH24:MI:SS'), 50);

INSERT INTO "sensordata" VALUES (2, 2, NULL, 150);

INSERT INTO "sensordata" VALUES (3, 3, NULL, 150);

INSERT INTO "sensordata" VALUES (4, 4, NULL, 50);

INSERT INTO "sensordata" VALUES (5, 5, NULL, 50);

INSERT INTO "sensordata" VALUES (7, 104, TO_TIMESTAMP('2025-11-26 13:42:47', 'YYYY-MM-DD HH24:MI:SS'), 50);

INSERT INTO "sensordata" VALUES (9, 9, NULL, 200);

INSERT INTO "sensordata" VALUES (11, 11, NULL, 1000000);

INSERT INTO "sensordata" VALUES (12, 12, NULL, 2000);

INSERT INTO "sensordata" VALUES (50001, 40001, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 700);

INSERT INTO "sensordata" VALUES (50002, 40002, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 700);

INSERT INTO "sensordata" VALUES (50003, 40003, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 13);

INSERT INTO "sensordata" VALUES (50004, 40004, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1399);

INSERT INTO "sensordata" VALUES (50005, 40005, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1399);

INSERT INTO "sensordata" VALUES (50006, 40006, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "sensordata" VALUES (50007, 40007, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 670);

INSERT INTO "sensordata" VALUES (50008, 40008, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 670);

INSERT INTO "sensordata" VALUES (50009, 40009, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 12);

INSERT INTO "sensordata" VALUES (50010, 40010, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1359);

INSERT INTO "sensordata" VALUES (50011, 40011, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1359);

INSERT INTO "sensordata" VALUES (50012, 40012, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "sensordata" VALUES (50013, 40013, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 800);

INSERT INTO "sensordata" VALUES (50014, 40014, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 801);

INSERT INTO "sensordata" VALUES (50015, 40015, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 17);

INSERT INTO "sensordata" VALUES (50016, 40016, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1656);

INSERT INTO "sensordata" VALUES (50017, 40017, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1656);

INSERT INTO "sensordata" VALUES (50018, 40018, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "sensordata" VALUES (50019, 40019, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 672);

INSERT INTO "sensordata" VALUES (50020, 40020, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 672);

INSERT INTO "sensordata" VALUES (50021, 40021, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 11);

INSERT INTO "sensordata" VALUES (50022, 40022, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1345);

INSERT INTO "sensordata" VALUES (50023, 40023, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1345);

INSERT INTO "sensordata" VALUES (50024, 40024, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "sensordata" VALUES (50025, 40025, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 509);

INSERT INTO "sensordata" VALUES (50026, 40026, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 509);

INSERT INTO "sensordata" VALUES (50027, 40027, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 11);

INSERT INTO "sensordata" VALUES (50028, 40028, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 903);

INSERT INTO "sensordata" VALUES (50029, 40029, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 903);

INSERT INTO "sensordata" VALUES (50030, 40030, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "sensordata" VALUES (50031, 40031, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 701);

INSERT INTO "sensordata" VALUES (50032, 40032, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 702);

INSERT INTO "sensordata" VALUES (50033, 40033, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 13);

INSERT INTO "sensordata" VALUES (50034, 40034, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1378);

INSERT INTO "sensordata" VALUES (50035, 40035, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1378);

INSERT INTO "sensordata" VALUES (50036, 40036, TO_TIMESTAMP('2019-03-27 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "sensordata" VALUES (50037, 40001, TO_TIMESTAMP('2024-01-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 20);

INSERT INTO "sensordata" VALUES (50038, 40001, TO_TIMESTAMP('2024-01-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 80);

INSERT INTO "sensordata" VALUES (50039, 40002, TO_TIMESTAMP('2024-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), -273.15);

INSERT INTO "sensordata" VALUES (50040, 40002, TO_TIMESTAMP('2024-01-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1000);

INSERT INTO "sensordata" VALUES (50041, 40037, TO_TIMESTAMP('2024-01-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50);

INSERT INTO "sensordata" VALUES (50042, 40038, TO_TIMESTAMP('2024-01-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200);

INSERT INTO "sensordata" VALUES (50043, 40039, TO_TIMESTAMP('2024-01-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50);

INSERT INTO "sensors" VALUES (1, NULL, 'TemperatureSensor', NULL);

INSERT INTO "sensors" VALUES (2, NULL, 'TemperatureSensor', NULL);

INSERT INTO "sensors" VALUES (3, NULL, 'TemperatureSensor', NULL);

INSERT INTO "sensors" VALUES (4, NULL, 'PressureSensor', NULL);

INSERT INTO "sensors" VALUES (5, NULL, 'PressureSensor', NULL);

INSERT INTO "sensors" VALUES (9, NULL, 'VibrationSensor', NULL);

INSERT INTO "sensors" VALUES (11, NULL, 'FlowSensor', NULL);

INSERT INTO "sensors" VALUES (12, NULL, 'TemperatureSensor', NULL);

INSERT INTO "sensors" VALUES (101, NULL, 'PressureSensor', NULL);

INSERT INTO "sensors" VALUES (102, NULL, 'PressureSensor', NULL);

INSERT INTO "sensors" VALUES (103, NULL, 'VibrationSensor', NULL);

INSERT INTO "sensors" VALUES (104, NULL, 'PressureSensor', NULL);

INSERT INTO "sensors" VALUES (106, NULL, 'VibrationSensor', NULL);

INSERT INTO "sensors" VALUES (107, NULL, 'PressureSensor', NULL);

INSERT INTO "sensors" VALUES (109, NULL, 'VibrationSensor', NULL);

INSERT INTO "sensors" VALUES (40001, 1001, '温度传感器', '温度传感器1');

INSERT INTO "sensors" VALUES (40002, 1001, '温度传感器', '温度传感器2');

INSERT INTO "sensors" VALUES (40003, 1001, '流量传感器', '流量传感器1');

INSERT INTO "sensors" VALUES (40004, 1001, '振动传感器', '振动传感器1');

INSERT INTO "sensors" VALUES (40005, 1001, '振动传感器', '振动传感器2');

INSERT INTO "sensors" VALUES (40006, 1001, '压力传感器', '压力传感器1');

INSERT INTO "sensors" VALUES (40007, 1002, '温度传感器', '温度传感器1');

INSERT INTO "sensors" VALUES (40008, 1002, '温度传感器', '温度传感器2');

INSERT INTO "sensors" VALUES (40009, 1002, '流量传感器', '流量传感器1');

INSERT INTO "sensors" VALUES (40010, 1002, '振动传感器', '振动传感器1');

INSERT INTO "sensors" VALUES (40011, 1002, '振动传感器', '振动传感器2');

INSERT INTO "sensors" VALUES (40012, 1002, '压力传感器', '压力传感器1');

INSERT INTO "sensors" VALUES (40013, 1003, '温度传感器', '温度传感器1');

INSERT INTO "sensors" VALUES (40014, 1003, '温度传感器', '温度传感器2');

INSERT INTO "sensors" VALUES (40015, 1003, '流量传感器', '流量传感器1');

INSERT INTO "sensors" VALUES (40016, 1003, '振动传感器', '振动传感器1');

INSERT INTO "sensors" VALUES (40017, 1003, '振动传感器', '振动传感器2');

INSERT INTO "sensors" VALUES (40018, 1003, '压力传感器', '压力传感器1');

INSERT INTO "sensors" VALUES (40019, 1004, '温度传感器', '温度传感器1');

INSERT INTO "sensors" VALUES (40020, 1004, '温度传感器', '温度传感器2');

INSERT INTO "sensors" VALUES (40021, 1004, '流量传感器', '流量传感器1');

INSERT INTO "sensors" VALUES (40022, 1004, '振动传感器', '振动传感器1');

INSERT INTO "sensors" VALUES (40023, 1004, '振动传感器', '振动传感器2');

INSERT INTO "sensors" VALUES (40024, 1004, '压力传感器', '压力传感器1');

INSERT INTO "sensors" VALUES (40025, 1005, '温度传感器', '温度传感器1');

INSERT INTO "sensors" VALUES (40026, 1005, '温度传感器', '温度传感器2');

INSERT INTO "sensors" VALUES (40027, 1005, '流量传感器', '流量传感器1');

INSERT INTO "sensors" VALUES (40028, 1005, '振动传感器', '振动传感器1');

INSERT INTO "sensors" VALUES (40029, 1005, '振动传感器', '振动传感器2');

INSERT INTO "sensors" VALUES (40030, 1005, '压力传感器', '压力传感器1');

INSERT INTO "sensors" VALUES (40031, 1006, '温度传感器', '温度传感器1');

INSERT INTO "sensors" VALUES (40032, 1006, '温度传感器', '温度传感器2');

INSERT INTO "sensors" VALUES (40033, 1006, '流量传感器', '流量传感器1');

INSERT INTO "sensors" VALUES (40034, 1006, '振动传感器', '振动传感器1');

INSERT INTO "sensors" VALUES (40035, 1006, '振动传感器', '振动传感器2');

INSERT INTO "sensors" VALUES (40036, 1006, '压力传感器', '压力传感器1');

INSERT INTO "sensors" VALUES (40037, 1001, 'Flow Sensor', 'Flow Sensor Test');

INSERT INTO "sensors" VALUES (40038, 1017, 'Temperature Sensor', 'Temp Sensor Test');

INSERT INTO "sensors" VALUES (40039, 1001, 'Pressure Sensor', 'Pressure Sensor Test');

INSERT INTO "sensors" VALUES (40040, 1019, 'Temperature Sensor', 'Temperature Sensor1');

INSERT INTO "sensors" VALUES (40041, 1001, 'Pressure Sensor', 'Pressure Sensor2');
