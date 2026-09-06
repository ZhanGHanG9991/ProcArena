CREATE TABLE "bicycle" (
    "bicycleid" NUMBER NOT NULL,
    "manufacturer" VARCHAR2(50 CHAR) NOT NULL,
    "model" VARCHAR2(50 CHAR) NOT NULL,
    "type" VARCHAR2(255 CHAR) NOT NULL,
    "framematerial" VARCHAR2(255 CHAR) NOT NULL,
    "wheelsize" NUMBER(10,1) NOT NULL,
    "weight" NUMBER(10,2) NOT NULL,
    "gearcount" NUMBER NOT NULL,
    "braketype" VARCHAR2(255 CHAR) NOT NULL,
    "suspensiontype" VARCHAR2(255 CHAR) NOT NULL,
    "maxload" NUMBER(10,2) NOT NULL,
    "price" NUMBER(10,2) NOT NULL,
    "framesize" NUMBER(10,1) NOT NULL,
    "handlebarwidth" NUMBER(10,1) NOT NULL,
    "cranklength" NUMBER(10,1) NOT NULL,
    "tirepressure" NUMBER(10,1) NOT NULL,
    PRIMARY KEY ("bicycleid")
);

CREATE TABLE "bicyclecomponents" (
    "componentid" NUMBER NOT NULL,
    "bicycleid" NUMBER NOT NULL,
    "framematerial" VARCHAR2(255 CHAR) NOT NULL,
    "forkmaterial" VARCHAR2(255 CHAR) NOT NULL,
    "handlebarmaterial" VARCHAR2(255 CHAR) NOT NULL,
    "saddlematerial" VARCHAR2(255 CHAR) NOT NULL,
    "chainmaterial" VARCHAR2(255 CHAR) NOT NULL,
    "tiretype" VARCHAR2(255 CHAR) NOT NULL,
    "tirewidth" NUMBER(10,1) NOT NULL,
    "rimmaterial" VARCHAR2(255 CHAR) NOT NULL,
    "spokecount" NUMBER NOT NULL,
    "pedaltype" VARCHAR2(255 CHAR) NOT NULL,
    PRIMARY KEY ("componentid")
);

CREATE TABLE "bicycledynamics" (
    "dynamicsid" NUMBER NOT NULL,
    "bicycleid" NUMBER NOT NULL,
    "centerofgravityheight" NUMBER(10,2) NOT NULL,
    "wheelbase" NUMBER(10,2) NOT NULL,
    "trail" NUMBER(10,2) NOT NULL,
    "steeringangle" NUMBER(10,2) NOT NULL,
    "headtubeangle" NUMBER(10,2) NOT NULL,
    "bottombracketdrop" NUMBER(10,2) NOT NULL,
    "chainstaylength" NUMBER(10,2) NOT NULL,
    PRIMARY KEY ("dynamicsid")
);

CREATE TABLE "bicycleperformance" (
    "performanceid" NUMBER NOT NULL,
    "bicycleid" NUMBER NOT NULL,
    "topspeed" NUMBER(10,2) NOT NULL,
    "acceleration" NUMBER(10,2) NOT NULL,
    "rollingresistance" NUMBER(10,3) NOT NULL,
    "aerodynamicdrag" NUMBER(10,3) NOT NULL,
    "powertransferefficiency" NUMBER(10,2),
    "brakingdistance" NUMBER(10,2) NOT NULL,
    "climbingefficiency" NUMBER(10,2) NOT NULL,
    "corneringstability" NUMBER(10,2) NOT NULL,
    PRIMARY KEY ("performanceid")
);

CREATE TABLE "bicyclerider" (
    "riderid" NUMBER NOT NULL,
    "bicycleid" NUMBER NOT NULL,
    "ridername" VARCHAR2(255 CHAR) NOT NULL,
    "riderweight" NUMBER(10,2) NOT NULL,
    "riderheight" NUMBER(10,2) NOT NULL,
    "ridingstyle" VARCHAR2(255 CHAR) NOT NULL,
    "riderage" NUMBER NOT NULL,
    "riderpoweroutput" NUMBER(10,2),
    "ridercadence" NUMBER(10,2) NOT NULL,
    PRIMARY KEY ("riderid")
);

CREATE TABLE "bicyclethermodynamics" (
    "thermodynamicsid" NUMBER NOT NULL,
    "bicycleid" NUMBER NOT NULL,
    "motorefficiency" NUMBER(10,2) NOT NULL,
    "batterycapacity" NUMBER(10,2) NOT NULL,
    "heatdissipationrate" NUMBER(10,2) NOT NULL,
    "ambienttemperature" NUMBER(10,2) NOT NULL,
    "motortemperature" NUMBER(10,2) NOT NULL,
    "batterytemperature" NUMBER(10,2) NOT NULL,
    PRIMARY KEY ("thermodynamicsid")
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

INSERT INTO "bicycle" VALUES (1, 'Giant', 'TCR Advanced', 'Road', 'Carbon Fiber', 28.0, 7.50, 22, 'Disc', 'None', 120.00, 15000.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (2, 'Trek', 'Fuel EX', 'Mountain', 'Aluminum', 29.0, 13.20, 12, 'Disc', 'Full', 130.00, 12000.00, 56.0, 44.0, 175.0, 30.0);

INSERT INTO "bicycle" VALUES (3, 'Specialized', 'Sirrus X', 'Hybrid', 'Aluminum', 28.0, 11.00, 18, 'Rim', 'None', 110.00, 8000.00, 52.0, 40.0, 170.0, 80.0);

INSERT INTO "bicycle" VALUES (4, 'Cannondale', 'SuperSix EVO', 'Road', 'Carbon Fiber', 28.0, 7.80, 22, 'Disc', 'None', 120.00, 18000.00, 55.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (5, 'Santa Cruz', 'Hightower', 'Mountain', 'Carbon Fiber', 29.0, 14.50, 12, 'Disc', 'Full', 135.00, 25000.00, 58.0, 46.0, 175.0, 30.0);

INSERT INTO "bicycle" VALUES (6, 'Rad Power Bikes', 'RadRover', 'Electric', 'Aluminum', 26.0, 29.00, 7, 'Disc', 'Front', 150.00, 10000.00, 54.0, 42.0, 170.0, 50.0);

INSERT INTO "bicycle" VALUES (7, 'Cervelo', 'S5', 'Road', 'Carbon Fiber', 28.0, 7.20, 22, 'Disc', 'None', 120.00, 20000.00, 56.0, 44.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (8, 'Yeti', 'SB150', 'Mountain', 'Carbon Fiber', 29.0, 14.80, 12, 'Disc', 'Full', 130.00, 30000.00, 57.0, 45.0, 175.0, 30.0);

INSERT INTO "bicycle" VALUES (9, 'VanMoof', 'S3', 'Electric', 'Aluminum', 28.0, 19.00, 4, 'Coaster', 'None', 110.00, 12000.00, 53.0, 41.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (10, 'Scott', 'Addict RC', 'Road', 'Carbon Fiber', 28.0, 7.10, 22, 'Disc', 'None', 120.00, 17000.00, 55.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (11, 'SPECIALIZED', 'S-Works Tarmac', '公路车', '碳纤维', 28.0, 6.70, 12, '碟刹', '无避震', 100.00, 69800.00, 54.0, 42.0, 172.0, 110.0);

INSERT INTO "bicycle" VALUES (12, 'TREK', 'Madone SLR 9', '公路车', '碳纤维', 28.0, 7.20, 11, '碟刹', '无避震', 95.00, 75900.00, 56.0, 40.0, 175.0, 105.0);

INSERT INTO "bicycle" VALUES (13, 'CERVELO', 'S5', '公路车', '碳纤维', 28.0, 7.80, 12, '碟刹', '无避震', 105.00, 82500.00, 58.0, 44.0, 170.0, 115.0);

INSERT INTO "bicycle" VALUES (14, 'SPECIALIZED', 'S-Works Tarmac', '公路车', '碳纤维', 28.0, 6.70, 12, '碟刹', '无避震', 100.00, 69800.00, 54.0, 42.0, 172.0, 110.0);

INSERT INTO "bicycle" VALUES (15, 'SPECIALIZED', 'S-Works Tarmac', '公路车', '碳纤维', 28.0, 6.70, 12, '碟刹', '无避震', 100.00, 69800.00, 54.0, 42.0, 172.0, 110.0);

INSERT INTO "bicycle" VALUES (16, '闪电', 'S-Works Tarmac SL8', '公路车', '碳纤维', 28.0, 6.90, 12, '碟刹', '无避震', 100.00, 128000.00, 54.0, 42.0, 172.0, 110.0);

INSERT INTO "bicycle" VALUES (17, '崔克', 'Madone SLR 9 eTap', '公路车', '碳纤维', 28.0, 7.10, 12, '碟刹', '无避震', 95.00, 135000.00, 56.0, 40.0, 175.0, 105.0);

INSERT INTO "bicycle" VALUES (18, '皮纳瑞罗', 'Dogma F', '公路车', '碳纤维', 28.0, 7.30, 12, '碟刹', '无避震', 105.00, 142000.00, 58.0, 44.0, 170.0, 115.0);

INSERT INTO "bicycle" VALUES (19, '闪电', 'S-Works Tarmac SL8', '公路车', '碳纤维', 28.0, 6.90, 12, '碟刹', '无避震', 100.00, 128000.00, 54.0, 42.0, 172.0, 110.0);

INSERT INTO "bicycle" VALUES (20, '崔克', 'Madone SLR 9 eTap', '公路车', '碳纤维', 28.0, 7.10, 12, '碟刹', '无避震', 95.00, 135000.00, 56.0, 40.0, 175.0, 105.0);

INSERT INTO "bicycle" VALUES (21, '皮纳瑞罗', 'Dogma F', '公路车', '碳纤维', 28.0, 7.30, 12, '碟刹', '无避震', 105.00, 142000.00, 58.0, 44.0, 170.0, 115.0);

INSERT INTO "bicycle" VALUES (23, 'Redline', 'Pro 26', 'BMX', '铝合金', 20.5, 12.80, 18, '脚刹', '无避震', 110.00, 899.00, 50.0, 75.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (24, 'Haro', 'FAT 20', 'BMX', '钛合金', 20.5, 15.00, 18, '脚刹', '无避震', 120.00, 799.00, 48.0, 75.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (25, 'Mongoose', 'Loki Pro', 'BMX', '钢', 20.5, 13.00, 18, '脚刹', '无避震', 100.00, 699.00, 48.0, 78.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (26, 'Tesla', 'EBike X', '电动车', '碳纤维', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (27, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (28, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (29, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (30, 'Canyon', 'Endurace CF SLX', '公路车', '碳纤维', 28.0, 8.90, 22, '碟刹', '无避震', 110.00, 12999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (31, 'Specialized', 'Allez Sprint', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (32, 'Trek', 'FX 2', '混合车', '钢', 28.0, 14.00, 21, '碟刹', '前避震', 130.00, 3999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (33, 'GIANT', 'Escape 3', '混合车', '铝合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4999.00, 50.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (34, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (35, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (36, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 16.00, 24, '碟刹', '全避震', 130.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (37, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (38, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (39, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (40, 'Cervelo', 'S5', '公路车', '碳纤维', 100.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (41, 'Trek', 'FX 2', '混合车', '钢', 100.0, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (42, 'GIANT', 'Defy 1', '公路车', '铝合金', 100.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (43, 'Canyon', 'Nerve CFR', '电动车', '碳纤维', 100.0, 17.20, 21, '碟刹', '全避震', 160.00, 15999.00, 50.0, 80.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (44, 'Specialized', 'Demo 8', '山地车', '钛合金', 100.0, 16.50, 24, '碟刹', '全避震', 150.00, 12999.00, 48.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (45, 'Redline', 'Pro 26', 'BMX', '铝合金', 20.5, 12.80, 18, '脚刹', '无避震', 110.00, 899.00, 50.0, 75.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (46, 'Haro', 'FAT 20', 'BMX', '钛合金', 20.5, 15.00, 18, '脚刹', '无避震', 120.00, 799.00, 48.0, 75.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (47, 'Mongoose', 'Loki Pro', 'BMX', '钢', 20.5, 13.00, 18, '脚刹', '无避震', 100.00, 699.00, 48.0, 78.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (48, 'Tesla', 'EBike X', '电动车', '碳纤维', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (49, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (50, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (51, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (52, 'Canyon', 'Endurace CF SLX', '公路车', '碳纤维', 28.0, 8.90, 22, '碟刹', '无避震', 110.00, 12999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (53, 'Specialized', 'Allez Sprint', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (54, 'Trek', 'FX 2', '混合车', '钢', 28.0, 14.00, 21, '碟刹', '前避震', 130.00, 3999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (55, 'GIANT', 'Escape 3', '混合车', '铝合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4999.00, 50.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (56, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (57, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (58, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 16.00, 24, '碟刹', '全避震', 130.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (59, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (60, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (61, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '全避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (62, 'Cannondale', 'Trail 5', '山地车', '铝合金', 27.5, 12.80, 21, '碟刹', '无避震', 130.00, 4999.00, 48.0, 70.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (63, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 50.0);

INSERT INTO "bicycle" VALUES (64, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (65, 'Canyon', 'Nerve CFR', '山地车', '碳纤维', 29.0, 17.20, 24, '碟刹', '全避震', 160.00, 15999.00, 50.0, 80.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (66, 'Specialized', 'Demo 8', '山地车', '钛合金', 29.0, 16.50, 24, '碟刹', '全避震', 150.00, 12999.00, 48.0, 78.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (67, 'Haro', 'FAT 20', 'BMX', '钛合金', 20.5, 7.30, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (68, 'Redline', 'Pro 26', 'BMX', '铝合金', 20.5, 7.30, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (69, 'Mongoose', 'Loki Pro', 'BMX', '钢', 20.5, 7.30, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (70, 'Tesla', 'EBike X', '电动车', '碳纤维', 29.0, 7.30, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (71, 'Ninebot', 'Max Pro', '电动车', '铝合金', 27.5, 7.30, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (72, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 7.30, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (73, 'Canyon', 'Endurace CF SLX', '公路车', '碳纤维', 28.0, 8.90, 100, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (74, 'Specialized', 'Allez Sprint', '公路车', '铝合金', 28.0, 9.80, 110, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (75, 'Trek', 'FX Sport', '混合车', '碳纤维', 29.0, 13.20, 130, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (76, 'GIANT', 'Escape City', '混合车', '铝合金', 28.0, 14.50, 120, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (77, 'SuperBike', 'UltraMax', '山地车', '钢', 100.0, 35.00, 250, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (78, 'BigWheels Co.', 'TitanWheel X', '山地车', '铝合金', 100.0, 45.00, 280, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (79, 'MonsterBike', 'GigaCycle Pro', '山地车', '铝合金', 100.0, 60.00, 300, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (80, 'SuperBike', 'UltraMax', '电动车', '铝合金', 100.0, 35.00, 250, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (81, 'BigWheels Co.', 'TitanWheel X', '电动车', '铝合金', 100.0, 45.00, 280, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (82, 'MonsterBike', 'GigaCycle Pro', '电动车', '铝合金', 100.0, 60.00, 300, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (83, 'HeavyDuty', 'Hulk E-Bike', '电动车', '钢', 100.0, 70.00, 300, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (84, 'FatFrame', 'XXL Cycle', '特型车', '铝合金', 100.0, 50.00, 270, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (85, 'SuperBike', 'UltraMax', '特型车', '碳纤维', 100.0, 35.00, 250, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (86, 'BigWheels Co.', 'TitanWheel X', '特型车', '钛合金', 100.0, 45.00, 280, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (87, 'MonsterBike', 'GigaCycle Pro', '特型车', '钢', 100.0, 60.00, 300, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (88, 'Custom', 'Big Load E-Bike', '电动车', '钛合金', 26.0, 40.00, 0, '碟刹', '全避震', 300.00, 24999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (89, 'Harley-Davidson', 'Serial 1', '电动车', '钢', 26.0, 35.00, 0, '碟刹', '全避震', 180.00, 19999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (90, 'Tesla', 'EBike X', '电动车', '碳纤维', 29.0, 22.00, 0, '碟刹', '前避震', 140.00, 12999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (91, 'Ninebot', 'Max Pro', '电动车', '铝合金', 27.5, 28.00, 0, '碟刹', '无避震', 160.00, 5999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (92, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 0, '碟刹', '无避震', 150.00, 4999.00, 54.0, 42.0, 172.5, 100.0);

INSERT INTO "bicycle" VALUES (93, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 100.0, 25.00, 0, '碟刹', '无避震', 150.00, 4999.00, 58.0, 60.0, 170.0, 50.0);

INSERT INTO "bicycle" VALUES (94, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 0, '碟刹', '无避震', 150.00, 4999.00, 58.0, 60.0, 170.0, 50.0);

INSERT INTO "bicycle" VALUES (95, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 0, '碟刹', '无避震', 150.00, 4999.00, 58.0, 60.0, 170.0, 50.0);

INSERT INTO "bicycle" VALUES (96, 'Canyon', 'Aeroad CF SLX', '公路车', '碳纤维', 28.0, 7.00, 22, '碟刹', '无避震', 110.00, 85000.00, 54.0, 42.0, 172.5, 120.0);

INSERT INTO "bicycle" VALUES (97, 'Trek', 'Fuel EX 9.8', '山地车', '铝合金', 29.0, 14.20, 22, '碟刹', '全避震', 130.00, 45000.00, 48.0, 780.0, 175.0, 35.0);

INSERT INTO "bicycle" VALUES (98, 'Specialized', 'S-Works Tarmac SL7', '公路车', '碳纤维', 28.0, 6.80, 22, '碟刹', '无避震', 110.00, 98000.00, 54.0, 42.0, 172.5, 120.0);

INSERT INTO "bicycle" VALUES (99, 'Specialized', 'S-Works Tarmac', '公路车', '碳纤维', 28.0, 7.20, 22, '碟刹', '无避震', 110.00, 89999.00, 54.0, 42.0, 172.5, 120.0);

INSERT INTO "bicycle" VALUES (100, 'GIANT', 'Defy 1', '公路车', '铝合金', 100.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (101, 'Trek', 'FX 2', '混合车', '钢', 100.0, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (102, 'Cervelo', 'S5', '公路车', '碳纤维', 100.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (103, 'GIANT', 'Defy 1', '公路车', '铝合金', 100.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (104, 'Trek', 'FX 2', '混合车', '钢', 100.0, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (105, 'Cervelo', 'S5', '公路车', '碳纤维', 100.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (110, 'GIANT', 'Escape 3', '混合车', '铝合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4999.00, 50.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (111, 'Trek', 'FX 2', '混合车', '钢', 28.0, 14.00, 21, '碟刹', '前避震', 130.00, 3999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (112, 'Specialized', 'Allez Sprint', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (113, 'Canyon', 'Endurace CF SLX', '公路车', '碳纤维', 28.0, 8.90, 22, '碟刹', '无避震', 110.00, 12999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (114, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (115, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (116, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (117, 'Tesla', 'EBike X', '电动车', '碳纤维', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (118, 'Mongoose', 'Loki Pro', 'BMX', '钢', 20.5, 13.00, 18, '脚刹', '无避震', 100.00, 699.00, 48.0, 78.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (119, 'Haro', 'FAT 20', 'BMX', '钛合金', 20.5, 15.00, 18, '脚刹', '无避震', 120.00, 799.00, 48.0, 75.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (120, 'Redline', 'Pro 26', 'BMX', '铝合金', 20.5, 12.80, 18, '脚刹', '无避震', 110.00, 899.00, 50.0, 75.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (121, 'Specialized', 'Demo 8', '山地车', '钛合金', 100.0, 16.50, 24, '碟刹', '全避震', 150.00, 12999.00, 48.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (122, 'Canyon', 'Nerve CFR', '电动车', '碳纤维', 100.0, 17.20, 21, '碟刹', '全避震', 160.00, 15999.00, 50.0, 80.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (123, 'GIANT', 'Defy 1', '公路车', '铝合金', 100.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (124, 'Trek', 'FX 2', '混合车', '钢', 100.0, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (125, 'Cervelo', 'S5', '公路车', '碳纤维', 100.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (131, 'Specialized', 'Demo 8', '山地车', '钛合金', 100.0, 16.50, 24, '碟刹', '全避震', 150.00, 12999.00, 48.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (132, 'Canyon', 'Nerve CFR', '电动车', '碳纤维', 100.0, 17.20, 21, '碟刹', '全避震', 160.00, 15999.00, 50.0, 80.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (133, 'GIANT', 'Defy 1', '公路车', '铝合金', 100.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (134, 'Trek', 'FX 2', '混合车', '钢', 100.0, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (135, 'Cervelo', 'S5', '公路车', '碳纤维', 100.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (136, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (137, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (138, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (139, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 16.00, 24, '碟刹', '全避震', 130.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (140, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (141, 'GIANT', 'Escape 3', '混合车', '铝合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4999.00, 50.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (142, 'Trek', 'FX 2', '混合车', '钢', 28.0, 14.00, 21, '碟刹', '前避震', 130.00, 3999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (143, 'Specialized', 'Allez Sprint', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (144, 'Canyon', 'Endurace CF SLX', '公路车', '碳纤维', 28.0, 8.90, 22, '碟刹', '无避震', 110.00, 12999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (145, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (146, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (147, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (148, 'Tesla', 'EBike X', '电动车', '碳纤维', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (149, 'Mongoose', 'Loki Pro', 'BMX', '钢', 20.5, 13.00, 18, '脚刹', '无避震', 100.00, 699.00, 48.0, 78.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (150, 'Haro', 'FAT 20', 'BMX', '钛合金', 20.5, 15.00, 18, '脚刹', '无避震', 120.00, 799.00, 48.0, 75.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (151, 'Redline', 'Pro 26', 'BMX', '铝合金', 20.5, 12.80, 18, '脚刹', '无避震', 110.00, 899.00, 50.0, 75.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (152, 'Specialized', 'Demo 8', '山地车', '钛合金', 27.5, 16.50, 24, '碟刹', '全避震', 150.00, 12999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (153, 'Canyon', 'Nerve CFR', '电动车', '碳纤维', 27.5, 17.20, 18, '碟刹', '全避震', 160.00, 15999.00, 52.0, 80.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (154, 'GIANT', 'Defy 1', '公路车', '铝合金', 27.5, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (155, 'Trek', 'FX 2', '混合车', '钢', 27.5, 13.00, 21, '碟刹', '无避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (156, 'Cervelo', 'S5', '公路车', '碳纤维', 27.5, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (157, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (158, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 54.0, 42.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (159, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (160, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (161, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 16.00, 24, '碟刹', '全避震', 130.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (162, 'GIANT', 'Escape 3', '混合车', '铝合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4999.00, 50.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (163, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 12.00, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (164, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (165, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (166, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (167, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (168, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (169, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (170, 'Trek', 'FX 3', '混合车', '钛合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4299.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (171, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (172, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 15.00, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 65.0);

INSERT INTO "bicycle" VALUES (173, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (174, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (175, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (176, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (177, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (178, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (179, 'Trek', 'FX 3', '混合车', '钛合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4299.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (180, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (181, 'GIANT', 'Defy Mini', '公路车', '铝合金', 28.0, 12.00, 22, '碟刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (182, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (183, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (184, 'Company A', 'Model X', '电动车', '铝合金', 28.0, 20.00, 6, '碟刹', '全避震', 100.00, 4999.00, 50.0, 42.0, 170.0, 70.0);

INSERT INTO "bicycle" VALUES (185, 'Company B', 'Model Y', '电动车', '钢', 28.0, 20.00, 6, '碟刹', '前避震', 200.00, 5999.00, 50.0, 42.0, 170.0, 70.0);

INSERT INTO "bicycle" VALUES (186, 'Company C', 'Model Z', '电动车', '碳纤维', 28.0, 20.00, 6, '碟刹', '无避震', 300.00, 6999.00, 50.0, 42.0, 170.0, 70.0);

INSERT INTO "bicycle" VALUES (187, 'Company D', 'Model XX', '电动车', '钛合金', 28.0, 20.00, 6, '碟刹', '全避震', 400.00, 7999.00, 50.0, 42.0, 170.0, 70.0);

INSERT INTO "bicycle" VALUES (188, 'Company E', 'Model YY', '电动车', '铝合金', 28.0, 20.00, 6, '碟刹', '前避震', 500.00, 8999.00, 50.0, 42.0, 170.0, 70.0);

INSERT INTO "bicycle" VALUES (189, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (190, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (191, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (192, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 110.00, 14999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (193, 'Trek', 'FX 3', '混合车', '钛合金', 28.0, 13.50, 21, '碟刹', '无避震', 120.00, 4299.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (194, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (195, 'GIANT', 'Defy Mini', '公路车', '铝合金', 28.0, 15.00, 22, '碟刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 65.0);

INSERT INTO "bicycle" VALUES (196, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (197, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (198, 'Specialized', 'Enduro', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (199, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (200, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 50.0, 78.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (201, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 60.0);

INSERT INTO "bicycle" VALUES (202, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (203, 'Specialized', 'Tarmac SL7', '公路车', '碳纤维', 28.0, 7.80, 22, '碟刹', '无避震', 90.00, 14999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (204, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 8.20, 22, '碟刹', '无避震', 95.00, 13999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (205, 'GIANT', 'Propel Advanced Pro', '公路车', '碳纤维', 28.0, 8.00, 22, '碟刹', '无避震', 90.00, 12999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (206, 'Trek', 'Madone SLR', '公路车', '碳纤维', 28.0, 8.50, 22, '碟刹', '前避震', 95.00, 16999.00, 54.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (207, 'Colnago', 'V4Rs', '公路车', '碳纤维', 28.0, 7.60, 22, '圈刹', '无避震', 85.00, 11999.00, 51.0, 40.0, 165.0, 125.0);

INSERT INTO "bicycle" VALUES (208, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 25.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (209, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (210, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (211, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (212, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (213, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (214, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (215, 'GIANT', 'Defy 1', '公路车', '铝合金', 28.0, 9.80, 22, '圈刹', '无避震', 100.00, 5999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (216, 'Trek', 'FX 2', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 3999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (217, 'Specialized', 'Enduro Carbon', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (218, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (219, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (221, 'GIANT', 'Defy Advanced Disc', '公路车', '铝合金', 28.0, 10.20, 22, '碟刹', '无避震', 100.00, 6999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (222, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (223, 'Trek', 'Domane ALR', '混合车', '钢', 28.0, 13.00, 21, '碟刹', '前避震', 120.00, 5999.00, 50.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (224, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 50.0, 78.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (225, 'Specialized', 'Tarmac SL7', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 100.00, 14999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (226, 'Specialized', 'Venge', '公路车', '碳纤维', 28.0, 9.00, 22, '碟刹', '无避震', 100.00, 16999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (227, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.00, 22, '碟刹', '无避震', 100.00, 24999.00, 53.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (228, 'Cervelo', 'P5X', '铁三车', '碳纤维', 29.0, 9.20, 22, '碟刹', '无避震', 100.00, 28999.00, 54.0, 44.0, 175.0, 125.0);

INSERT INTO "bicycle" VALUES (229, 'GIANT', 'Defy Advanced Disc', '公路车', '碳纤维', 28.0, 10.20, 22, '碟刹', '无避震', 100.00, 12999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (230, 'GIANT', 'Propel Advanced', '公路车', '碳纤维', 28.0, 10.00, 22, '碟刹', '无避震', 90.00, 15999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (231, 'Specialized', 'Tarmac SL7', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 95.00, 19999.00, 51.0, 40.0, 165.0, 125.0);

INSERT INTO "bicycle" VALUES (232, 'Specialized', 'Venge', '公路车', '碳纤维', 28.0, 9.00, 22, '碟刹', '无避震', 100.00, 22999.00, 52.0, 42.0, 170.0, 120.0);

INSERT INTO "bicycle" VALUES (233, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.00, 22, '碟刹', '无避震', 110.00, 24999.00, 53.0, 42.0, 175.0, 120.0);

INSERT INTO "bicycle" VALUES (234, 'Cervelo', 'P5X', '铁三车', '碳纤维', 29.0, 9.20, 22, '碟刹', '无避震', 120.00, 28999.00, 54.0, 44.0, 175.0, 125.0);

INSERT INTO "bicycle" VALUES (235, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (236, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (237, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (238, 'Trek', 'Fuel EX 9.8', '山地车', '碳纤维', 27.5, 14.20, 24, '碟刹', '全避震', 120.00, 9999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (239, 'Trek', 'Session 9', '山地车', '铝合金', 26.0, 15.00, 12, '碟刹', '全避震', 130.00, 12999.00, 52.0, 80.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (240, 'Specialized', 'Enduro', '山地车', '钛合金', 29.0, 13.80, 24, '碟刹', '全避震', 120.00, 10999.00, 50.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (241, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (242, 'Canyon', 'Grand Cay 8', '山地车', '碳纤维', 27.5, 14.00, 24, '碟刹', '全避震', 120.00, 11999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (243, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (244, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (245, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (246, 'GIANT', 'Defy Advanced Disc', '公路车', '碳纤维', 28.0, 9.80, 22, '碟刹', '无避震', 100.00, 12999.00, 52.0, 42.0, 170.0, 85.0);

INSERT INTO "bicycle" VALUES (247, 'GIANT', 'Propel Advanced Pro', '公路车', '碳纤维', 28.0, 9.50, 22, '碟刹', '无避震', 100.00, 15999.00, 52.0, 42.0, 170.0, 90.0);

INSERT INTO "bicycle" VALUES (248, 'Specialized', 'Tarmac SL7', '公路车', '碳纤维', 28.0, 9.20, 22, '碟刹', '无避震', 100.00, 19999.00, 51.0, 40.0, 165.0, 95.0);

INSERT INTO "bicycle" VALUES (249, 'Specialized', 'Venge', '公路车', '碳纤维', 28.0, 9.00, 22, '碟刹', '无避震', 100.00, 22999.00, 52.0, 42.0, 170.0, 100.0);

INSERT INTO "bicycle" VALUES (250, 'Cervelo', 'S5', '公路车', '碳纤维', 28.0, 9.00, 22, '碟刹', '无避震', 100.00, 24999.00, 53.0, 42.0, 175.0, 105.0);

INSERT INTO "bicycle" VALUES (251, 'Cervelo', 'P5X', '铁三车', '碳纤维', 29.0, 9.20, 22, '碟刹', '无避震', 100.00, 28999.00, 54.0, 44.0, 175.0, 110.0);

INSERT INTO "bicycle" VALUES (252, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (253, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (254, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (255, 'Xiaomi', 'Mi Ebike Pro', '电动车', '铝合金', 27.5, 20.00, 18, '碟刹', '无避震', 150.00, 4999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (256, 'Ninebot', 'Max Pro', '电动车', '钛合金', 27.5, 28.00, 18, '碟刹', '无避震', 160.00, 5999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (257, 'Tesla', 'EBike X', '电动车', '钢', 29.0, 32.00, 18, '碟刹', '前避震', 180.00, 12999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (258, 'GIANT', 'Trance X 2', '山地车', '铝合金', 27.5, 13.80, 24, '碟刹', '全避震', 120.00, 8999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (259, 'Specialized', 'Enduro', '山地车', '碳纤维', 29.0, 14.20, 24, '碟刹', '全避震', 120.00, 10999.00, 50.0, 78.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (260, 'Trek', 'Fuel EX', '山地车', '钛合金', 27.5, 14.00, 24, '碟刹', '全避震', 120.00, 12999.00, 52.0, 76.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (261, 'GIANT', 'Anthem', '山地车', '铝合金', 27.5, 12.80, 24, '碟刹', '前避震', 120.00, 7999.00, 48.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (262, 'Canyon', 'Sedulo', '山地车', '钢', 27.5, 15.00, 24, '碟刹', '无避震', 130.00, 6999.00, 50.0, 78.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (263, 'Cube', 'Reaction', '山地车', '铝合金', 28.0, 13.50, 24, '碟刹', '无避震', 120.00, 6499.00, 50.0, 75.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (264, 'Xiaomi', 'Mi Heavy Duty', '电动车', '钢', 27.5, 45.00, 6, '碟刹', '全避震', 600.00, 18999.00, 50.0, 42.0, 170.0, 55.0);

INSERT INTO "bicycle" VALUES (265, 'Tesla', 'EBike X Pro', '电动车', '钛合金', 29.0, 50.00, 6, '碟刹', '前避震', 700.00, 29999.00, 54.0, 46.0, 175.0, 60.0);

INSERT INTO "bicycle" VALUES (266, 'Ninebot', 'Max XL', '电动车', '碳纤维', 27.5, 48.00, 6, '碟刹', '无避震', 550.00, 22999.00, 52.0, 44.0, 175.0, 55.0);

INSERT INTO "bicycle" VALUES (267, 'Trek', 'Domane SLR', '公路车', '铝合金', 100.0, 9.80, 16, '碟刹', '无避震', 120.00, 10000.00, 54.0, 42.0, 170.0, 35.0);

INSERT INTO "bicycle" VALUES (268, 'Specialized', 'Stumpjumper', '山地车', '碳纤维', 100.0, 12.00, 22, '碟刹', '全避震', 130.00, 15000.00, 44.0, 40.0, 180.0, 36.0);

INSERT INTO "bicycle" VALUES (269, 'Giant', 'Defy', '混合车', '钢', 100.0, 10.50, 18, '圈刹', '无避震', 125.00, 8000.00, 52.0, 41.0, 175.0, 35.0);

INSERT INTO "bicycle" VALUES (270, 'Cannondale', 'Topstone Carbon', '电动车', '钛合金', 100.0, 14.00, 11, '碟刹', '无避震', 130.00, 12000.00, 53.0, 40.0, 180.0, 34.0);

INSERT INTO "bicycle" VALUES (271, 'Trek', 'Domane SLR', '公路车', '铝合金', 28.0, 9.80, 16, '碟刹', '无避震', 120.00, 10000.00, 54.0, 42.0, 170.0, 35.0);

INSERT INTO "bicycle" VALUES (272, 'Specialized', 'Stumpjumper', '山地车', '碳纤维', 29.0, 12.00, 22, '碟刹', '全避震', 130.00, 15000.00, 44.0, 40.0, 180.0, 36.0);

INSERT INTO "bicycle" VALUES (273, 'Giant', 'Defy', '混合车', '钢', 28.0, 10.50, 18, '圈刹', '无避震', 125.00, 8000.00, 52.0, 41.0, 175.0, 35.0);

INSERT INTO "bicycle" VALUES (274, 'Cannondale', 'Topstone Carbon', '混合车', '钛合金', 29.0, 14.00, 11, '碟刹', '前避震', 130.00, 12000.00, 53.0, 40.0, 180.0, 34.0);

INSERT INTO "bicycle" VALUES (275, 'Trek', 'Domane SLR', '公路车', '铝合金', 100.0, 9.80, 16, '碟刹', '无避震', 120.00, 10000.00, 54.0, 42.0, 170.0, 35.0);

INSERT INTO "bicycle" VALUES (276, 'Specialized', 'Stumpjumper', '山地车', '碳纤维', 100.0, 12.00, 22, '碟刹', '全避震', 130.00, 15000.00, 44.0, 40.0, 180.0, 36.0);

INSERT INTO "bicycle" VALUES (278, 'Giant', 'Defy', '混合车', '钢', 100.0, 10.50, 18, '圈刹', '无避震', 125.00, 8000.00, 52.0, 41.0, 175.0, 35.0);

INSERT INTO "bicycle" VALUES (279, 'Cannondale', 'Topstone Carbon', '电动车', '钛合金', 100.0, 14.00, 11, '碟刹', '全避震', 130.00, 12000.00, 53.0, 40.0, 180.0, 34.0);

INSERT INTO "bicycle" VALUES (280, 'Scott', 'Speedster', '公路车', '铝合金', 100.0, 8.50, 11, '圈刹', '无避震', 110.00, 9000.00, 52.0, 40.0, 170.0, 35.0);

INSERT INTO "bicycle" VALUES (281, 'Trek', 'Domane SLR', '公路车', '铝合金', 28.0, 9.80, 16, '碟刹', '无避震', 120.00, 10000.00, 54.0, 42.0, 170.0, 35.0);

INSERT INTO "bicycle" VALUES (282, 'Specialized', 'Stumpjumper', '山地车', '碳纤维', 29.0, 12.00, 22, '碟刹', '全避震', 130.00, 15000.00, 44.0, 40.0, 180.0, 36.0);

INSERT INTO "bicycle" VALUES (283, 'Giant', 'Defy', '混合车', '钢', 28.0, 10.50, 18, '圈刹', '无避震', 125.00, 8000.00, 52.0, 41.0, 175.0, 35.0);

INSERT INTO "bicycle" VALUES (284, 'Cannondale', 'e-BMX', 'BMX', '钛合金', 20.0, 14.00, 1, '脚刹', '无避震', 130.00, 12000.00, 53.0, 40.0, 180.0, 34.0);

INSERT INTO "bicycle" VALUES (285, 'Xiaomi', 'Electric Bike Pro', '电动车', '铝合金', 27.0, 16.00, 11, '碟刹', '前避震', 140.00, 8000.00, 53.0, 40.0, 180.0, 34.0);

INSERT INTO "bicycle" VALUES (286, 'NewBrand', 'Super Hybrid', '混合车', '钛合金', 27.0, 14.50, 10, '碟刹', '全避震', 135.00, 15000.00, 54.0, 42.0, 185.0, 36.0);

INSERT INTO "bicycle" VALUES (287, 'NewBrand', 'Super Hybrid', '混合车', '钛合金', 27.0, 14.50, 10, '碟刹', '全避震', 135.00, 15000.00, 54.0, 42.0, 185.0, 36.0);

INSERT INTO "bicycle" VALUES (288, 'BrandX', 'Titan Hybrid', '混合车', '钛合金', 28.0, 15.00, 10, '碟刹', '全避震', 140.00, 18000.00, 50.0, 40.0, 170.0, 35.0);

INSERT INTO "bicycle" VALUES (289, '小米', '电动山地 Pro', '电动车', '铝合金', 27.0, 16.00, 11, '碟刹', '全避震', 140.00, 8000.00, 53.0, 40.0, 180.0, 34.0);

INSERT INTO "bicyclecomponents" VALUES (1, 1, 'Carbon Fiber', 'Carbon Fiber', 'Carbon Fiber', 'Synthetic', 'Nickel-Plated', 'Tubeless', 25.0, 'Carbon Fiber', 24, 'Clipless');

INSERT INTO "bicyclecomponents" VALUES (2, 2, 'Aluminum', 'Aluminum', 'Aluminum', 'Gel', 'Steel', 'Tubeless', 27.5, 'Aluminum', 32, 'Flat');

INSERT INTO "bicyclecomponents" VALUES (3, 3, 'Aluminum', 'Steel', 'Aluminum', 'Synthetic', 'Steel', 'Clincher', 28.0, 'Aluminum', 28, 'Flat');

INSERT INTO "bicyclecomponents" VALUES (4, 4, 'Carbon Fiber', 'Carbon Fiber', 'Carbon Fiber', 'Synthetic', 'Nickel-Plated', 'Tubeless', 25.0, 'Carbon Fiber', 24, 'Clipless');

INSERT INTO "bicyclecomponents" VALUES (5, 5, 'Carbon Fiber', 'Carbon Fiber', 'Carbon Fiber', 'Gel', 'Nickel-Plated', 'Tubeless', 29.0, 'Carbon Fiber', 32, 'Clipless');

INSERT INTO "bicyclecomponents" VALUES (6, 6, 'Aluminum', 'Aluminum', 'Aluminum', 'Synthetic', 'Steel', 'Clincher', 26.0, 'Aluminum', 36, 'Flat');

INSERT INTO "bicyclecomponents" VALUES (7, 7, 'Carbon Fiber', 'Carbon Fiber', 'Carbon Fiber', 'Synthetic', 'Nickel-Plated', 'Tubeless', 25.0, 'Carbon Fiber', 24, 'Clipless');

INSERT INTO "bicyclecomponents" VALUES (8, 8, 'Carbon Fiber', 'Carbon Fiber', 'Carbon Fiber', 'Gel', 'Nickel-Plated', 'Tubeless', 29.0, 'Carbon Fiber', 32, 'Clipless');

INSERT INTO "bicyclecomponents" VALUES (9, 9, 'Aluminum', 'Aluminum', 'Aluminum', 'Synthetic', 'Steel', 'Clincher', 28.0, 'Aluminum', 28, 'Flat');

INSERT INTO "bicyclecomponents" VALUES (10, 10, 'Carbon Fiber', 'Carbon Fiber', 'Carbon Fiber', 'Synthetic', 'Nickel-Plated', 'Tubeless', 25.0, 'Carbon Fiber', 24, 'Clipless');

INSERT INTO "bicyclecomponents" VALUES (11, 72, '铝合金', '铝合金', '铝合金', '皮革', '钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (12, 71, '铝合金', '铝合金', '铝合金', '皮革', '钢', '真空胎', 45.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (13, 70, '碳纤维', '铝合金', '铝合金', '皮革', '钢', '管胎', 50.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (14, 69, '钢', '铝合金', '铝合金', '皮革', '钢', '宽口胎', 55.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (15, 68, '铝合金', '铝合金', '铝合金', '皮革', '钢', '宽口胎', 58.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (16, 67, '钛合金', '铝合金', '铝合金', '皮革', '钢', '超宽胎', 60.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (18, 61, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (19, 60, '钛合金', '钛合金', '钛合金', '皮革', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (20, 59, '钢', '钢', '钢', '凝胶', '镀镍钢', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (21, 58, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 55.0, '碳纤维', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (22, 57, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 58.0, '碳纤维', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (23, 55, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (24, 54, '钢', '钢', '钢', '凝胶', '钢', '管胎', 45.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (25, 53, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (26, 52, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 23.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (27, 51, '碳纤维', '碳纤维', '碳纤维', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (28, 50, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (29, 49, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (30, 48, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (31, 47, '钢', '钢', '钢', '皮革', '钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (32, 46, '钛合金', '钛合金', '钛合金', '合成材料', '钢', '超宽胎', 60.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (33, 45, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '标准胎', 50.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (34, 44, '钛合金', '钛合金', '钛合金', '皮革', '镀镍钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (35, 43, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 50.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (36, 42, '铝合金', '铝合金', '钛合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (37, 41, '钢', '钢', '钛合金', '凝胶', '钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (38, 40, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (39, 39, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (40, 38, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (41, 37, '钢', '钢', '钢', '皮革', '镀镍钢', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (42, 36, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 55.0, '碳纤维', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (43, 35, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 58.0, '碳纤维', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (44, 34, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '真空胎', 50.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (45, 33, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (46, 32, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 45.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (47, 31, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (48, 30, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 23.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (49, 29, '碳纤维', '碳纤维', '碳纤维', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (50, 28, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (51, 27, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (52, 26, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (53, 25, '钢', '钢', '钢', '皮革', '钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (54, 24, '钛合金', '钛合金', '钛合金', '合成材料', '钢', '超宽胎', 60.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (55, 23, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '标准胎', 50.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (56, 100, '钛合金', '钛合金', '钛合金', '皮革', '镀镍钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (57, 101, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 50.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (58, 102, '铝合金', '铝合金', '钛合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (59, 103, '钢', '钢', '钛合金', '凝胶', '钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (60, 104, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (61, 110, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (62, 111, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 45.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (63, 112, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (64, 113, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 23.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (65, 114, '碳纤维', '碳纤维', '碳纤维', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (66, 115, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (67, 116, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (68, 117, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (69, 118, '钢', '钢', '钢', '皮革', '钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (70, 119, '钛合金', '钛合金', '钛合金', '合成材料', '钢', '超宽胎', 60.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (71, 120, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '标准胎', 50.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (72, 131, '钛合金', '钛合金', '钛合金', '皮革', '镀镍钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (73, 132, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 50.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (74, 133, '铝合金', '铝合金', '钛合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (75, 134, '钢', '钢', '钛合金', '凝胶', '钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (76, 135, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (77, 136, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (78, 137, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (79, 138, '钢', '钢', '钢', '皮革', '钛合金', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (80, 139, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 55.0, '碳纤维', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (81, 140, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 58.0, '碳纤维', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (82, 141, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (83, 142, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 45.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (84, 143, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (85, 144, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 23.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (87, 145, '碳纤维', '碳纤维', '碳纤维', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (88, 146, '铝合金', '铝合金', '铝合金', '合成材料', '镀镍钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (89, 147, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '真空胎', 45.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (90, 148, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 50.0, '碳纤维', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (91, 149, '钢', '钢', '钢', '皮革', '钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (92, 150, '钛合金', '钛合金', '钛合金', '合成材料', '钢', '超宽胎', 60.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (93, 151, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '标准胎', 50.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (94, 271, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 25.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (95, 272, '碳纤维', '铝合金', '碳纤维', '合成材料', '镀镍钢', '真空胎', 30.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (96, 273, '钢', '钢', '钢', '皮革', '钢', '管胎', 28.0, '钢', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (97, 274, '钛合金', '钛合金', '钛合金', '凝胶', '钛合金', '开口胎', 26.0, '碳纤维', 30, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (98, 275, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 25.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (99, 276, '碳纤维', '铝合金', '碳纤维', '合成材料', '镀镍钢', '真空胎', 30.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (100, 278, '钢', '钢', '钢', '皮革', '钢', '管胎', 28.0, '钢', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (101, 279, '钛合金', '钛合金', '钛合金', '凝胶', '钛合金', '开口胎', 26.0, '碳纤维', 30, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (102, 280, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 25.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (103, 281, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 25.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (104, 282, '碳纤维', '铝合金', '碳纤维', '合成材料', '镀镍钢', '真空胎', 30.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (105, 283, '钢', '钢', '钢', '皮革', '钢', '管胎', 28.0, '钢', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (106, 284, '钛合金', '钛合金', '钛合金', '凝胶', '钢', '开口胎', 26.0, '碳纤维', 30, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (107, 285, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 25.0, '铝合金', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (108, 286, '钛合金', '钛合金', '钛合金', '凝胶', '钛合金', '真空胎', 30.0, '钛合金', 30, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (109, 152, '钛合金', '钛合金', '钛合金', '皮革', '镀镍钢', '宽口胎', 55.0, '钢', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (110, 153, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 50.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (111, 154, '铝合金', '铝合金', '钛合金', '皮革', '镀镍钢', '真空胎', 25.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (112, 155, '钢', '钢', '钛合金', '凝胶', '钢', '开口胎', 40.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (113, 156, '碳纤维', '碳纤维', '钛合金', '合成材料', '钛合金', '管胎', 23.0, '铝合金', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (114, 163, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 28.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (115, 164, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 32.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (116, 165, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 35.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (117, 172, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 30.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (118, 173, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 32.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (119, 174, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 35.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (120, 181, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 28.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (121, 182, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 32.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (122, 183, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 35.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (123, 184, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 32.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (124, 185, '钢', '钢', '钛合金', '合成材料', '钢', '管胎', 32.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (125, 186, '碳纤维', '碳纤维', '碳纤维', '凝胶', '钛合金', '真空胎', 32.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (126, 187, '钛合金', '钛合金', '钛合金', '合成材料', '钛合金', '真空胎', 32.0, '钛合金', 30, '平踏');

INSERT INTO "bicyclecomponents" VALUES (127, 188, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 32.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (128, 195, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 30.0, '铝合金', 36, '平踏');

INSERT INTO "bicyclecomponents" VALUES (129, 196, '钢', '钢', '钛合金', '凝胶', '钢', '管胎', 32.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (130, 197, '碳纤维', '碳纤维', '碳纤维', '皮革', '钛合金', '管胎', 35.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (131, 238, '碳纤维', '碳纤维', '铝合金', '合成材料', '镀镍钢', '开口胎', 55.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (132, 239, '铝合金', '铝合金', '铝合金', '皮革', '钢', '管胎', 58.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (133, 240, '钛合金', '钛合金', '铝合金', '凝胶', '钛合金', '真空胎', 60.0, '铝合金', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (134, 241, '铝合金', '铝合金', '铝合金', '合成材料', '钢', '开口胎', 52.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (135, 242, '碳纤维', '碳纤维', '铝合金', '皮革', '镀镍钢', '管胎', 62.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (136, 258, '铝合金', '铝合金', '铝合金', '合成材料', '钢', '开口胎', 45.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (137, 259, '碳纤维', '碳纤维', '铝合金', '凝胶', '钛合金', '真空胎', 48.0, '碳纤维', 28, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (138, 260, '钛合金', '钛合金', '铝合金', '皮革', '镀镍钢', '管胎', 50.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (139, 261, '铝合金', '铝合金', '铝合金', '合成材料', '钢', '开口胎', 40.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (140, 262, '钢', '钢', '铝合金', '皮革', '钢', '开口胎', 42.0, '铝合金', 36, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (141, 263, '铝合金', '铝合金', '铝合金', '合成材料', '钢', '开口胎', 45.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (142, 267, '铝合金', '铝合金', '铝合金', '皮革', '钢', '开口胎', 25.0, '铝合金', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (143, 268, '碳纤维', '铝合金', '碳纤维', '合成材料', '镀镍钢', '真空胎', 30.0, '碳纤维', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (144, 269, '钢', '钢', '钢', '皮革', '钢', '管胎', 28.0, '钢', 32, '平踏');

INSERT INTO "bicyclecomponents" VALUES (145, 270, '钛合金', '钛合金', '钛合金', '凝胶', '钛合金', '开口胎', 26.0, '钛合金', 30, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (146, 287, '钛合金', '钛合金', '钛合金', '凝胶', '钛合金', '真空胎', 30.0, '钛合金', 30, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (147, 288, '钛合金', '钛合金', '钛合金', '合成材料', '钛合金', '开口胎', 28.0, '铝合金', 32, '锁踏');

INSERT INTO "bicyclecomponents" VALUES (148, 289, '铝合金', '铝合金', '铝合金', '皮革', '镀镍钢', '开口胎', 25.0, '铝合金', 32, '锁踏');

INSERT INTO "bicycledynamics" VALUES (1, 1, 60.00, 100.00, 5.00, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (2, 2, 65.00, 110.00, 6.00, 30.00, 68.00, 65.00, 43.00);

INSERT INTO "bicycledynamics" VALUES (3, 3, 62.00, 105.00, 5.50, 28.00, 70.00, 68.00, 42.00);

INSERT INTO "bicycledynamics" VALUES (4, 4, 58.00, 98.00, 4.80, 24.00, 73.00, 72.00, 40.00);

INSERT INTO "bicycledynamics" VALUES (5, 5, 67.00, 115.00, 6.50, 32.00, 67.00, 63.00, 44.00);

INSERT INTO "bicycledynamics" VALUES (6, 6, 63.00, 108.00, 5.80, 29.00, 69.00, 66.00, 42.50);

INSERT INTO "bicycledynamics" VALUES (7, 7, 57.00, 97.00, 4.70, 23.00, 74.00, 73.00, 39.50);

INSERT INTO "bicycledynamics" VALUES (8, 8, 66.00, 112.00, 6.20, 31.00, 66.00, 64.00, 43.50);

INSERT INTO "bicycledynamics" VALUES (9, 9, 70.00, 120.00, 7.00, 35.00, 65.00, 60.00, 45.00);

INSERT INTO "bicycledynamics" VALUES (10, 10, 59.00, 99.00, 4.90, 25.00, 72.50, 71.00, 40.50);

INSERT INTO "bicycledynamics" VALUES (11, 94, 90.00, 120.00, 6.00, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (12, 93, 90.00, 120.00, 6.00, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (13, 87, 90.00, 120.00, 6.00, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (14, 86, 85.00, 130.00, 5.50, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (15, 85, 80.00, 110.00, 6.20, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (16, 84, 95.00, 135.00, 4.80, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (17, 83, 100.00, 140.00, 5.00, 25.00, 72.00, 70.00, 41.00);

INSERT INTO "bicycledynamics" VALUES (18, 66, 100.00, 120.00, 6.00, 70.00, 68.00, 40.00, 82.00);

INSERT INTO "bicycledynamics" VALUES (19, 65, 105.00, 125.00, 5.80, 72.00, 69.00, 38.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (20, 64, 80.00, 100.00, 5.00, 71.00, 73.00, 30.00, 88.00);

INSERT INTO "bicycledynamics" VALUES (21, 63, 85.00, 105.00, 5.20, 70.00, 72.00, 32.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (22, 62, 90.00, 110.00, 5.50, 70.00, 72.00, 35.00, 86.00);

INSERT INTO "bicycledynamics" VALUES (23, 44, 100.00, 120.00, 6.00, 70.00, 68.00, 40.00, 82.00);

INSERT INTO "bicycledynamics" VALUES (24, 43, 105.00, 125.00, 5.80, 72.00, 69.00, 38.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (25, 42, 80.00, 100.00, 5.00, 71.00, 73.00, 30.00, 88.00);

INSERT INTO "bicycledynamics" VALUES (26, 41, 85.00, 105.00, 5.20, 70.00, 72.00, 32.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (27, 40, 90.00, 110.00, 5.50, 70.00, 72.00, 35.00, 86.00);

INSERT INTO "bicycledynamics" VALUES (28, 100, 100.00, 120.00, 6.00, 70.00, 68.00, 40.00, 82.00);

INSERT INTO "bicycledynamics" VALUES (29, 101, 105.00, 125.00, 5.80, 72.00, 69.00, 38.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (30, 102, 80.00, 100.00, 5.00, 71.00, 73.00, 30.00, 88.00);

INSERT INTO "bicycledynamics" VALUES (31, 103, 85.00, 105.00, 5.20, 70.00, 72.00, 32.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (32, 104, 90.00, 110.00, 5.50, 70.00, 72.00, 35.00, 86.00);

INSERT INTO "bicycledynamics" VALUES (33, 121, 100.00, 120.00, 6.00, 70.00, 68.00, 40.00, 82.00);

INSERT INTO "bicycledynamics" VALUES (34, 122, 105.00, 125.00, 5.80, 72.00, 69.00, 38.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (35, 123, 80.00, 100.00, 5.00, 71.00, 73.00, 30.00, 88.00);

INSERT INTO "bicycledynamics" VALUES (36, 124, 85.00, 105.00, 5.20, 70.00, 72.00, 32.00, 85.00);

INSERT INTO "bicycledynamics" VALUES (37, 125, 90.00, 110.00, 5.50, 70.00, 72.00, 35.00, 86.00);

INSERT INTO "bicycledynamics" VALUES (38, 131, 100.00, 120.00, 6.00, 70.00, 68.00, 40.00, 450.00);

INSERT INTO "bicycledynamics" VALUES (39, 132, 105.00, 125.00, 5.80, 72.00, 69.00, 38.00, 460.00);

INSERT INTO "bicycledynamics" VALUES (40, 133, 80.00, 100.00, 5.00, 71.00, 73.00, 30.00, 400.00);

INSERT INTO "bicycledynamics" VALUES (41, 134, 85.00, 105.00, 5.20, 70.00, 72.00, 32.00, 410.00);

INSERT INTO "bicycledynamics" VALUES (42, 135, 90.00, 110.00, 5.50, 70.00, 72.00, 35.00, 420.00);

INSERT INTO "bicycledynamics" VALUES (43, 267, 60.00, 100.00, 4.50, 65.00, 73.00, 24.00, 42.00);

INSERT INTO "bicycledynamics" VALUES (44, 268, 65.00, 110.00, 5.00, 70.00, 72.00, 25.00, 44.00);

INSERT INTO "bicycledynamics" VALUES (45, 269, 62.00, 105.00, 4.80, 68.00, 72.50, 23.00, 43.00);

INSERT INTO "bicycledynamics" VALUES (46, 270, 61.50, 103.00, 4.70, 67.00, 72.00, 22.00, 42.50);

INSERT INTO "bicycledynamics" VALUES (47, 275, 60.00, 100.00, 4.50, 65.00, 73.00, 24.00, 42.00);

INSERT INTO "bicycledynamics" VALUES (48, 276, 65.00, 110.00, 5.00, 70.00, 72.00, 25.00, 44.00);

INSERT INTO "bicycledynamics" VALUES (49, 278, 62.00, 105.00, 4.80, 68.00, 72.50, 23.00, 43.00);

INSERT INTO "bicycledynamics" VALUES (50, 279, 66.00, 112.00, 5.20, 71.00, 71.00, 26.00, 45.00);

INSERT INTO "bicycledynamics" VALUES (51, 280, 61.50, 103.00, 4.70, 67.00, 72.00, 22.00, 42.50);

INSERT INTO "bicycledynamics" VALUES (52, 288, 100.00, 115.00, 5.00, 70.00, 70.00, 25.00, 45.00);

INSERT INTO "bicycleperformance" VALUES (1, 1, 50.00, 3.50, 0.004, 0.250, 95.00, 5.00, 90.00, 9.50);

INSERT INTO "bicycleperformance" VALUES (2, 2, 40.00, 4.20, 0.006, 0.300, 90.00, 6.00, 85.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (3, 3, 35.00, 4.50, 0.005, 0.280, 92.00, 5.50, 88.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (4, 4, 52.00, 3.40, 0.004, 0.240, 96.00, 4.80, 92.00, 9.70);

INSERT INTO "bicycleperformance" VALUES (5, 5, 38.00, 4.00, 0.007, 0.320, 88.00, 6.20, 84.00, 8.20);

INSERT INTO "bicycleperformance" VALUES (6, 6, 45.00, 3.80, 0.005, 0.260, 93.00, 5.20, 89.00, 9.20);

INSERT INTO "bicycleperformance" VALUES (7, 7, 55.00, 3.20, 0.003, 0.220, 97.00, 4.50, 93.00, 9.80);

INSERT INTO "bicycleperformance" VALUES (8, 8, 37.00, 4.10, 0.006, 0.310, 89.00, 6.00, 85.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (9, 9, 30.00, 5.00, 0.008, 0.350, 85.00, 7.00, 80.00, 7.50);

INSERT INTO "bicycleperformance" VALUES (10, 10, 53.00, 3.30, 0.004, 0.230, 96.00, 4.70, 91.00, 9.60);

INSERT INTO "bicycleperformance" VALUES (11, 1, 62.50, 8.20, 0.004, 0.278, 94.50, 14.20, 88.30, 92.00);

INSERT INTO "bicycleperformance" VALUES (12, 2, 60.80, 8.50, 0.004, 0.285, 93.80, 14.80, 86.70, 89.00);

INSERT INTO "bicycleperformance" VALUES (13, 3, 64.20, 7.90, 0.004, 0.265, 95.10, 13.70, 90.20, 95.00);

INSERT INTO "bicycleperformance" VALUES (14, 1, 62.50, 8.20, 0.004, 0.278, 94.50, 14.20, 88.30, 92.00);

INSERT INTO "bicycleperformance" VALUES (15, 2, 60.80, 8.50, 0.004, 0.285, 93.80, 14.80, 86.70, 89.00);

INSERT INTO "bicycleperformance" VALUES (16, 3, 64.20, 7.90, 0.004, 0.265, 95.10, 13.70, 90.20, 95.00);

INSERT INTO "bicycleperformance" VALUES (17, 1, 62.50, 8.20, 0.004, 0.278, 94.50, 14.20, 88.30, 92.00);

INSERT INTO "bicycleperformance" VALUES (18, 2, 60.80, 8.50, 0.004, 0.285, 93.80, 14.80, 86.70, 89.00);

INSERT INTO "bicycleperformance" VALUES (19, 3, 64.20, 7.90, 0.004, 0.265, 95.10, 13.70, 90.20, 95.00);

INSERT INTO "bicycleperformance" VALUES (20, 98, 62.00, 4.20, 0.005, 0.240, 96.00, 3.10, 89.00, 9.30);

INSERT INTO "bicycleperformance" VALUES (21, 97, 35.00, 6.80, 0.006, 0.400, 92.00, 2.80, 82.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (22, 96, 60.00, 4.50, 0.005, 0.450, 95.00, 3.20, 88.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (23, 95, 45.00, 8.00, 0.008, 0.500, 88.00, 2.50, 75.00, 7.80);

INSERT INTO "bicycleperformance" VALUES (24, 92, 45.00, 8.00, 0.008, 0.500, 88.00, 2.50, 75.00, 7.80);

INSERT INTO "bicycleperformance" VALUES (25, 91, 50.00, 7.50, 0.007, 0.520, 87.00, 2.80, 78.00, 8.00);

INSERT INTO "bicycleperformance" VALUES (26, 90, 60.00, 6.80, 0.006, 0.450, 92.00, 2.30, 85.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (27, 89, 55.00, 7.20, 0.007, 0.550, 85.00, 3.00, 80.00, 8.00);

INSERT INTO "bicycleperformance" VALUES (28, 88, 40.00, 9.00, 0.009, 0.600, 80.00, 3.20, 70.00, 7.20);

INSERT INTO "bicycleperformance" VALUES (29, 76, 45.00, 6.50, 0.007, 0.500, 95.00, 2.60, 80.00, 8.00);

INSERT INTO "bicycleperformance" VALUES (30, 75, 50.00, 6.00, 0.006, 0.480, 97.00, 2.40, 82.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (31, 74, 55.00, 5.80, 0.005, 0.450, 98.00, 2.20, 85.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (32, 73, 60.00, 5.50, 0.004, 0.420, 99.00, 2.00, 88.00, 9.20);

INSERT INTO "bicycleperformance" VALUES (33, 61, 45.00, 8.00, 0.008, 0.500, 88.00, 2.50, 75.00, 7.80);

INSERT INTO "bicycleperformance" VALUES (34, 60, 50.00, 7.50, 0.007, 0.520, 87.00, 2.80, 78.00, 8.00);

INSERT INTO "bicycleperformance" VALUES (35, 59, 55.00, 7.00, 0.006, 0.550, 85.00, 3.00, 80.00, 8.20);

INSERT INTO "bicycleperformance" VALUES (36, 58, 35.00, 9.00, 0.010, 0.480, 80.00, 3.20, 82.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (37, 57, 38.00, 8.50, 0.009, 0.450, 82.00, 3.00, 85.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (38, 51, 40.00, 7.50, 0.007, 0.500, 90.00, 2.80, 80.00, 8.20);

INSERT INTO "bicycleperformance" VALUES (39, 55, 42.00, 7.00, 0.006, 0.520, 88.00, 2.60, 82.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (40, 54, 50.00, 6.00, 0.005, 0.550, 95.00, 2.20, 85.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (41, 53, 55.00, 5.80, 0.004, 0.600, 98.00, 2.00, 88.00, 9.20);

INSERT INTO "bicycleperformance" VALUES (42, 52, 56.00, 5.50, 0.004, 0.620, 99.00, 1.90, 90.00, 9.50);

INSERT INTO "bicycleperformance" VALUES (43, 33, 40.00, 7.50, 0.007, 0.500, 90.00, 2.80, 80.00, 8.20);

INSERT INTO "bicycleperformance" VALUES (44, 32, 42.00, 7.00, 0.006, 0.520, 88.00, 2.60, 82.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (45, 31, 50.00, 6.00, 0.005, 0.550, 95.00, 2.20, 85.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (46, 30, 55.00, 5.80, 0.004, 0.600, 98.00, 2.00, 88.00, 9.20);

INSERT INTO "bicycleperformance" VALUES (47, 29, 56.00, 5.50, 0.004, 0.620, 99.00, 1.90, 90.00, 9.50);

INSERT INTO "bicycleperformance" VALUES (48, 110, 40.00, 7.50, 0.007, 0.500, 90.00, 2.80, 80.00, 8.20);

INSERT INTO "bicycleperformance" VALUES (49, 111, 42.00, 7.00, 0.006, 0.520, 88.00, 2.60, 82.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (50, 112, 50.00, 6.00, 0.005, 0.550, 95.00, 2.20, 85.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (51, 113, 55.00, 5.80, 0.004, 0.600, 98.00, 2.00, 88.00, 9.20);

INSERT INTO "bicycleperformance" VALUES (52, 114, 56.00, 5.50, 0.004, 0.620, 99.00, 1.90, 90.00, 9.50);

INSERT INTO "bicycleperformance" VALUES (53, 198, 25.00, 5.20, 0.005, 0.300, 80.00, 3.50, 85.00, 88.00);

INSERT INTO "bicycleperformance" VALUES (54, 199, 23.00, 5.50, 0.005, 0.300, 80.00, 3.70, 82.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (55, 200, 28.00, 4.80, 0.005, 0.300, 80.00, 3.90, 86.00, 90.00);

INSERT INTO "bicycleperformance" VALUES (56, 201, 35.00, 4.00, 0.005, 0.250, 90.00, 3.00, 90.00, 95.00);

INSERT INTO "bicycleperformance" VALUES (57, 202, 30.00, 4.50, 0.005, 0.280, 85.00, 3.20, 88.00, 92.00);

INSERT INTO "bicycleperformance" VALUES (58, 208, 45.00, 4.50, 0.010, 0.900, 80.00, 3.50, 70.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (59, 209, 50.00, 4.20, 0.012, 0.900, 82.00, 3.70, 72.00, 88.00);

INSERT INTO "bicycleperformance" VALUES (60, 210, 55.00, 4.00, 0.015, 0.900, 85.00, 4.00, 75.00, 90.00);

INSERT INTO "bicycleperformance" VALUES (61, 211, 50.00, 4.50, 0.005, 0.800, 90.00, 3.00, 85.00, 90.00);

INSERT INTO "bicycleperformance" VALUES (62, 212, 45.00, 5.00, 0.006, 0.900, 88.00, 3.50, 80.00, 88.00);

INSERT INTO "bicycleperformance" VALUES (63, 213, 40.00, 5.50, 0.008, 1.100, 85.00, 4.00, 75.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (64, 214, 45.00, 4.50, 0.010, 0.900, 80.00, 3.50, 70.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (65, 215, 45.00, 4.50, 0.005, 0.800, 90.00, 3.00, 85.00, 90.00);

INSERT INTO "bicycleperformance" VALUES (66, 216, 40.00, 5.00, 0.006, 0.900, 88.00, 3.50, 80.00, 88.00);

INSERT INTO "bicycleperformance" VALUES (67, 217, 35.00, 5.50, 0.008, 1.100, 85.00, 4.00, 75.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (68, 218, 45.00, 4.50, 0.010, 0.900, 80.00, 3.50, 70.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (69, 286, 360.00, 3.00, 0.018, 0.240, 98.00, 2.90, 90.00, 9.20);

INSERT INTO "bicycleperformance" VALUES (70, 221, 50.00, 4.50, 0.005, 0.800, 90.00, 3.80, 85.00, 90.00);

INSERT INTO "bicycleperformance" VALUES (71, 222, 40.00, 5.20, 0.008, 1.100, 80.00, 4.50, 75.00, 85.00);

INSERT INTO "bicycleperformance" VALUES (72, 223, 45.00, 5.00, 0.006, 0.900, 88.00, 4.00, 80.00, 88.00);

INSERT INTO "bicycleperformance" VALUES (73, 224, 38.00, 5.50, 0.009, 1.200, 82.00, 4.60, 70.00, 80.00);

INSERT INTO "bicycleperformance" VALUES (74, 225, 52.00, 4.20, 0.005, 0.850, 92.00, 3.60, 88.00, 92.00);

INSERT INTO "bicycleperformance" VALUES (75, 226, 54.00, 4.00, 0.005, 0.820, 94.00, 3.50, 90.00, 94.00);

INSERT INTO "bicycleperformance" VALUES (76, 227, 55.00, 3.90, 0.004, 0.800, 95.00, 3.40, 92.00, 95.00);

INSERT INTO "bicycleperformance" VALUES (77, 228, 54.00, 4.00, 0.005, 0.830, 93.00, 3.50, 91.00, 93.00);

INSERT INTO "bicycleperformance" VALUES (78, 271, 45.00, 3.50, 0.020, 0.250, 95.00, 3.00, 85.00, 8.50);

INSERT INTO "bicycleperformance" VALUES (79, 272, 40.00, 4.00, 0.030, 0.300, 90.00, 3.50, 80.00, 8.00);

INSERT INTO "bicycleperformance" VALUES (80, 273, 38.00, 3.80, 0.018, 0.280, 96.00, 3.20, 88.00, 8.70);

INSERT INTO "bicycleperformance" VALUES (81, 274, 42.00, 3.60, 0.020, 0.260, 97.00, 3.10, 89.00, 9.00);

INSERT INTO "bicycleperformance" VALUES (82, 17, 0.00, 0.00, 0.010, 0.500, 95.00, 0.00, 0.00, 0.00);

INSERT INTO "bicycleperformance" VALUES (83, 18, 0.00, 0.00, 0.010, 0.500, 95.00, 0.00, 0.00, 0.00);

INSERT INTO "bicycleperformance" VALUES (84, 19, 0.00, 0.00, 0.010, 0.500, 95.00, 0.00, 0.00, 0.00);

INSERT INTO "bicycleperformance" VALUES (85, 287, 360.00, 3.00, 0.018, 0.240, 98.00, 2.90, 90.00, 9.20);

INSERT INTO "bicyclerider" VALUES (1, 1, 'John Doe', 75.00, 180.00, 'Competitive', 30, 300.00, 90.00);

INSERT INTO "bicyclerider" VALUES (2, 2, 'Jane Smith', 65.00, 170.00, 'Off-Road', 28, 250.00, 85.00);

INSERT INTO "bicyclerider" VALUES (3, 3, 'Mike Johnson', 80.00, 185.00, 'Casual', 35, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (4, 4, 'Emily Davis', 60.00, 165.00, 'Competitive', 27, 280.00, 88.00);

INSERT INTO "bicyclerider" VALUES (5, 5, 'Chris Brown', 85.00, 190.00, 'Off-Road', 32, 260.00, 84.00);

INSERT INTO "bicyclerider" VALUES (6, 6, 'Sarah Wilson', 70.00, 175.00, 'Casual', 29, 220.00, 82.00);

INSERT INTO "bicyclerider" VALUES (7, 7, 'David Lee', 78.00, 182.00, 'Competitive', 31, 310.00, 92.00);

INSERT INTO "bicyclerider" VALUES (8, 8, 'Laura White', 63.00, 168.00, 'Off-Road', 26, 240.00, 83.00);

INSERT INTO "bicyclerider" VALUES (9, 9, 'James Green', 72.00, 178.00, 'Casual', 33, 210.00, 81.00);

INSERT INTO "bicyclerider" VALUES (10, 10, 'Anna Black', 68.00, 173.00, 'Competitive', 28, 290.00, 89.00);

INSERT INTO "bicyclerider" VALUES (11, 94, 'Big Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (12, 93, 'Big Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (13, 87, 'Big Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (14, 86, 'King Kong', 500.00, 175.00, '极限表演', 40, 280.00, 65.00);

INSERT INTO "bicyclerider" VALUES (15, 85, 'Titan Tom', 500.00, 170.00, '竞速', 28, 320.00, 80.00);

INSERT INTO "bicyclerider" VALUES (16, 84, 'Chubby Chad', 500.00, 160.00, '休闲', 50, 200.00, 60.00);

INSERT INTO "bicyclerider" VALUES (17, 83, 'Iron Man', 500.00, 190.00, '电动极速', 38, 350.00, 85.00);

INSERT INTO "bicyclerider" VALUES (18, 76, '李明', 75.00, 175.00, '通勤', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (19, 75, '王强', 80.00, 180.00, '健身', 35, 280.00, 95.00);

INSERT INTO "bicyclerider" VALUES (20, 74, '张伟', 70.00, 180.00, '竞技', 28, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (21, 73, '陈浩', 65.00, 178.00, '竞速', 25, 320.00, 105.00);

INSERT INTO "bicyclerider" VALUES (22, 66, 'Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (23, 65, 'Jack', 500.00, 175.00, '极限越野', 38, 310.00, 75.00);

INSERT INTO "bicyclerider" VALUES (24, 64, 'Alex', 500.00, 170.00, '竞速', 28, 320.00, 90.00);

INSERT INTO "bicyclerider" VALUES (25, 63, 'Tom', 500.00, 165.00, '通勤', 40, 250.00, 80.00);

INSERT INTO "bicyclerider" VALUES (26, 62, 'Jerry', 500.00, 160.00, '休闲', 50, 200.00, 60.00);

INSERT INTO "bicyclerider" VALUES (27, 55, '李明', 75.00, 170.00, '通勤', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (28, 54, '王强', 80.00, 175.00, '健身', 35, 280.00, 95.00);

INSERT INTO "bicyclerider" VALUES (29, 53, 'Alex', 70.00, 180.00, '竞速', 28, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (30, 52, 'Tom', 65.00, 178.00, '竞技', 25, 320.00, 105.00);

INSERT INTO "bicyclerider" VALUES (31, 51, 'Jerry', 65.00, 178.00, '休闲', 25, 310.00, 100.00);

INSERT INTO "bicyclerider" VALUES (32, 44, 'Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (33, 43, 'Jack', 500.00, 175.00, '极限越野', 38, 310.00, 75.00);

INSERT INTO "bicyclerider" VALUES (34, 42, 'Alex', 500.00, 170.00, '竞速', 28, 320.00, 90.00);

INSERT INTO "bicyclerider" VALUES (35, 41, 'Tom', 500.00, 165.00, '通勤', 40, 250.00, 80.00);

INSERT INTO "bicyclerider" VALUES (36, 40, 'Jerry', 500.00, 160.00, '休闲', 50, 200.00, 60.00);

INSERT INTO "bicyclerider" VALUES (37, 33, '李明', 75.00, 170.00, '通勤', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (38, 32, '王强', 80.00, 175.00, '健身', 35, 280.00, 95.00);

INSERT INTO "bicyclerider" VALUES (39, 31, 'Alex', 70.00, 180.00, '竞速', 28, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (40, 30, 'Tom', 65.00, 178.00, '竞技', 25, 320.00, 105.00);

INSERT INTO "bicyclerider" VALUES (41, 29, 'Jerry', 65.00, 178.00, '休闲', 25, 310.00, 100.00);

INSERT INTO "bicyclerider" VALUES (42, 100, 'Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (43, 101, 'Jack', 500.00, 175.00, '极限越野', 38, 310.00, 75.00);

INSERT INTO "bicyclerider" VALUES (44, 102, 'Alex', 500.00, 170.00, '竞速', 28, 320.00, 100.00);

INSERT INTO "bicyclerider" VALUES (45, 103, 'Tom', 500.00, 165.00, '通勤', 40, 250.00, 80.00);

INSERT INTO "bicyclerider" VALUES (46, 104, 'Jerry', 500.00, 160.00, '休闲', 50, 200.00, 60.00);

INSERT INTO "bicyclerider" VALUES (47, 110, '李明', 75.00, 170.00, '通勤', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (48, 111, '王强', 80.00, 175.00, '健身', 35, 280.00, 95.00);

INSERT INTO "bicyclerider" VALUES (49, 112, 'Alex', 70.00, 180.00, '竞速', 28, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (50, 113, 'Tom', 65.00, 178.00, '竞技', 25, 320.00, 105.00);

INSERT INTO "bicyclerider" VALUES (51, 114, 'Jerry', 65.00, 178.00, '休闲', 25, 310.00, 100.00);

INSERT INTO "bicyclerider" VALUES (52, 18, '张伟', 70.00, 175.00, '极限通勤', 35, 500.00, 90.00);

INSERT INTO "bicyclerider" VALUES (53, 271, 'Rider A', 70.00, 170.00, '休闲', 30, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (54, 272, 'Rider B', 75.00, 180.00, '竞技', 25, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (55, 273, 'Rider C', 80.00, 175.00, '越野', 28, 270.00, 85.00);

INSERT INTO "bicyclerider" VALUES (56, 274, 'Rider D', 85.00, 180.00, '竞技', 22, 300.00, 90.00);

INSERT INTO "bicyclerider" VALUES (57, 275, 'Rider A', 500.00, 170.00, '休闲', 30, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (58, 276, 'Rider B', 500.00, 180.00, '竞技', 25, 300.00, 90.00);

INSERT INTO "bicyclerider" VALUES (59, 278, 'Rider C', 500.00, 175.00, '越野', 28, 250.00, 85.00);

INSERT INTO "bicyclerider" VALUES (60, 279, 'Rider D', 500.00, 180.00, '竞技', 22, 280.00, 90.00);

INSERT INTO "bicyclerider" VALUES (61, 280, 'Rider E', 500.00, 170.00, '休闲', 30, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (62, 286, 'Rider G', 85.00, 185.00, '越野', 26, 250.00, 92.00);

INSERT INTO "bicyclerider" VALUES (63, 287, 'Rider G', 85.00, 185.00, '越野', 26, 360.00, 92.00);

INSERT INTO "bicyclerider" VALUES (77, 77, '李明', 75.00, 170.00, '通勤', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (78, 78, '王强', 80.00, 175.00, '健身', 35, 280.00, 95.00);

INSERT INTO "bicyclerider" VALUES (79, 79, 'Alex', 70.00, 180.00, '竞速', 28, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (80, 80, 'Tom', 65.00, 178.00, '竞技', 25, 320.00, 105.00);

INSERT INTO "bicyclerider" VALUES (81, 81, 'Jerry', 65.00, 178.00, '休闲', 25, 310.00, 100.00);

INSERT INTO "bicyclerider" VALUES (82, 121, 'Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (83, 122, 'Jack', 500.00, 175.00, '极限越野', 38, 310.00, 75.00);

INSERT INTO "bicyclerider" VALUES (84, 123, 'Alex', 500.00, 170.00, '竞速', 28, 320.00, 100.00);

INSERT INTO "bicyclerider" VALUES (85, 124, 'Tom', 500.00, 165.00, '通勤', 40, 250.00, 80.00);

INSERT INTO "bicyclerider" VALUES (86, 125, 'Jerry', 500.00, 160.00, '休闲', 50, 200.00, 60.00);

INSERT INTO "bicyclerider" VALUES (88, 131, 'Mike', 500.00, 180.00, '极限骑行', 35, 300.00, 70.00);

INSERT INTO "bicyclerider" VALUES (89, 132, 'Jack', 500.00, 175.00, '极限越野', 38, 310.00, 75.00);

INSERT INTO "bicyclerider" VALUES (90, 133, 'Alex', 500.00, 170.00, '竞速', 28, 320.00, 100.00);

INSERT INTO "bicyclerider" VALUES (91, 134, 'Tom', 500.00, 165.00, '通勤', 40, 250.00, 80.00);

INSERT INTO "bicyclerider" VALUES (92, 135, 'Jerry', 500.00, 160.00, '休闲', 50, 200.00, 60.00);

INSERT INTO "bicyclerider" VALUES (93, 136, '李明', 75.00, 170.00, '通勤', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (94, 137, '王强', 80.00, 175.00, '健身', 35, 280.00, 95.00);

INSERT INTO "bicyclerider" VALUES (95, 138, 'Jack', 85.00, 180.00, '极限骑行', 38, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (96, 139, 'Alex', 70.00, 180.00, '越野', 28, 320.00, 100.00);

INSERT INTO "bicyclerider" VALUES (97, 140, 'Tom', 65.00, 178.00, '竞技', 25, 310.00, 105.00);

INSERT INTO "bicyclerider" VALUES (98, 157, '张三', 70.00, 175.00, '休闲', 30, 120.00, 70.00);

INSERT INTO "bicyclerider" VALUES (99, 158, '李四', 70.00, 175.00, '越野', 30, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (100, 159, '王五', 70.00, 175.00, '竞技', 30, 220.00, 90.00);

INSERT INTO "bicyclerider" VALUES (101, 160, '赵六', 70.00, 175.00, '休闲', 30, 130.00, 75.00);

INSERT INTO "bicyclerider" VALUES (102, 161, '孙七', 70.00, 175.00, '越野', 30, 210.00, 85.00);

INSERT INTO "bicyclerider" VALUES (103, 162, '周八', 70.00, 175.00, '竞技', 30, 230.00, 95.00);

INSERT INTO "bicyclerider" VALUES (104, 11, '张三', 75.00, 180.00, '休闲', 35, 200.00, 90.00);

INSERT INTO "bicyclerider" VALUES (105, 12, '李四', 75.00, 180.00, '竞技', 35, 250.00, 100.00);

INSERT INTO "bicyclerider" VALUES (106, 13, '王五', 75.00, 180.00, '越野', 35, 300.00, 110.00);

INSERT INTO "bicyclerider" VALUES (107, 14, '赵六', 75.00, 180.00, '休闲', 35, 210.00, 95.00);

INSERT INTO "bicyclerider" VALUES (108, 15, '周七', 75.00, 180.00, '竞技', 35, 260.00, 105.00);

INSERT INTO "bicyclerider" VALUES (109, 16, '孙八', 75.00, 180.00, '越野', 35, 310.00, 115.00);

INSERT INTO "bicyclerider" VALUES (110, 105, '张伟', 80.00, 180.00, '极限骑行', 40, 1500.00, 90.00);

INSERT INTO "bicyclerider" VALUES (111, 175, '张三', 70.00, 175.00, '休闲', 30, 200.00, 90.00);

INSERT INTO "bicyclerider" VALUES (112, 176, '李四', 70.00, 175.00, '竞技', 30, 250.00, 100.00);

INSERT INTO "bicyclerider" VALUES (113, 177, '王五', 70.00, 175.00, '越野', 30, 300.00, 110.00);

INSERT INTO "bicyclerider" VALUES (114, 178, '赵六', 70.00, 175.00, '休闲', 30, 210.00, 95.00);

INSERT INTO "bicyclerider" VALUES (115, 179, '周七', 70.00, 175.00, '竞技', 30, 260.00, 105.00);

INSERT INTO "bicyclerider" VALUES (116, 180, '孙八', 70.00, 175.00, '越野', 30, 310.00, 115.00);

INSERT INTO "bicyclerider" VALUES (117, 189, '张三', 75.00, 180.00, '休闲', 35, 200.00, 90.00);

INSERT INTO "bicyclerider" VALUES (118, 190, '李四', 75.00, 180.00, '竞技', 35, 250.00, 100.00);

INSERT INTO "bicyclerider" VALUES (119, 191, '王五', 75.00, 180.00, '越野', 35, 300.00, 110.00);

INSERT INTO "bicyclerider" VALUES (120, 192, '赵六', 75.00, 180.00, '休闲', 35, 210.00, 95.00);

INSERT INTO "bicyclerider" VALUES (121, 193, '周七', 75.00, 180.00, '竞技', 35, 260.00, 105.00);

INSERT INTO "bicyclerider" VALUES (122, 194, '孙八', 75.00, 180.00, '越野', 35, 310.00, 115.00);

INSERT INTO "bicyclerider" VALUES (123, 56, '张伟', 80.00, 180.00, '极限骑行', 40, 1500.00, 90.00);

INSERT INTO "bicyclerider" VALUES (124, 214, '张伟', 70.00, 175.00, '通勤', 35, 250.00, 75.00);

INSERT INTO "bicyclerider" VALUES (125, 235, '张伟', 70.00, 175.00, '通勤', 35, 200.00, 75.00);

INSERT INTO "bicyclerider" VALUES (126, 236, '李强', 75.00, 180.00, '竞技', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (127, 237, '王刚', 80.00, 185.00, '越野', 40, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (128, 243, '张伟', 70.00, 175.00, '通勤', 35, 200.00, 75.00);

INSERT INTO "bicyclerider" VALUES (129, 244, '李强', 75.00, 180.00, '竞技', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (130, 245, '王刚', 80.00, 185.00, '越野', 40, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (131, 255, '张伟', 70.00, 175.00, '通勤', 35, 200.00, 75.00);

INSERT INTO "bicyclerider" VALUES (132, 256, '李强', 75.00, 180.00, '竞技', 30, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (133, 257, '王刚', 80.00, 185.00, '越野', 40, 300.00, 100.00);

INSERT INTO "bicyclerider" VALUES (134, 264, '李强', 90.00, 180.00, '竞技', 30, 300.00, 90.00);

INSERT INTO "bicyclerider" VALUES (135, 265, '王刚', 100.00, 185.00, '越野', 40, 350.00, 100.00);

INSERT INTO "bicyclerider" VALUES (136, 266, '张伟', 80.00, 175.00, '通勤', 35, 250.00, 75.00);

INSERT INTO "bicyclerider" VALUES (137, 267, 'Rider A', 500.00, 170.00, '休闲', 30, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (138, 268, 'Rider B', 500.00, 180.00, '竞技', 25, 300.00, 90.00);

INSERT INTO "bicyclerider" VALUES (139, 269, 'Rider C', 500.00, 175.00, '越野', 28, 250.00, 85.00);

INSERT INTO "bicyclerider" VALUES (140, 270, 'Rider D', 500.00, 180.00, '竞技', 22, 280.00, 90.00);

INSERT INTO "bicyclerider" VALUES (141, 17, 'Rider A', 70.00, 170.00, '休闲', 30, 200.00, 80.00);

INSERT INTO "bicyclerider" VALUES (142, 18, 'Rider B', 75.00, 180.00, '竞技', 25, 250.00, 90.00);

INSERT INTO "bicyclerider" VALUES (143, 19, 'Rider C', 80.00, 175.00, '越野', 28, 220.00, 85.00);

INSERT INTO "bicyclerider" VALUES (144, 20, 'Rider A', 70.00, 170.00, '休闲', 30, 1000.00, 80.00);

INSERT INTO "bicyclerider" VALUES (145, 21, 'Rider B', 75.00, 180.00, '竞技', 25, 2000.00, 90.00);

INSERT INTO "bicyclerider" VALUES (146, 23, 'Rider C', 80.00, 175.00, '越野', 28, 3000.00, 85.00);

INSERT INTO "bicyclerider" VALUES (147, 24, 'Rider D', 85.00, 180.00, '竞技', 22, 4000.00, 90.00);

INSERT INTO "bicyclerider" VALUES (148, 288, 'Extreme Rider', 500.00, 190.00, '极限骑行', 30, 300.00, 90.00);

INSERT INTO "bicyclethermodynamics" VALUES (1, 6, 90.00, 500.00, 100.00, 25.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (2, 9, 85.00, 450.00, 95.00, 30.00, 65.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (3, 1, 0.00, 0.00, 0.00, 20.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (4, 2, 0.00, 0.00, 0.00, 22.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (5, 3, 0.00, 0.00, 0.00, 21.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (6, 4, 0.00, 0.00, 0.00, 23.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (7, 5, 0.00, 0.00, 0.00, 24.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (8, 7, 0.00, 0.00, 0.00, 26.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (9, 8, 0.00, 0.00, 0.00, 25.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (10, 10, 0.00, 0.00, 0.00, 27.00, 0.00, 0.00);

INSERT INTO "bicyclethermodynamics" VALUES (11, 136, 90.00, 600.00, 50.00, 25.00, 55.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (12, 137, 85.00, 700.00, 55.00, 26.00, 60.00, 50.00);

INSERT INTO "bicyclethermodynamics" VALUES (13, 138, 80.00, 800.00, 60.00, 25.00, 65.00, 55.00);

INSERT INTO "bicyclethermodynamics" VALUES (14, 139, 95.00, 500.00, 40.00, 25.00, 50.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (15, 140, 96.00, 550.00, 42.00, 26.00, 52.00, 47.00);

INSERT INTO "bicyclethermodynamics" VALUES (16, 141, 90.00, 400.00, 30.00, 25.00, 45.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (17, 142, 95.00, 450.00, 32.00, 26.00, 50.00, 42.00);

INSERT INTO "bicyclethermodynamics" VALUES (18, 143, 95.00, 300.00, 35.00, 25.00, 50.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (19, 144, 96.00, 320.00, 36.00, 26.00, 52.00, 47.00);

INSERT INTO "bicyclethermodynamics" VALUES (20, 145, 97.00, 310.00, 34.00, 25.00, 51.00, 46.00);

INSERT INTO "bicyclethermodynamics" VALUES (21, 146, 90.00, 600.00, 50.00, 25.00, 55.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (22, 147, 85.00, 700.00, 55.00, 26.00, 60.00, 50.00);

INSERT INTO "bicyclethermodynamics" VALUES (23, 148, 80.00, 800.00, 60.00, 25.00, 65.00, 55.00);

INSERT INTO "bicyclethermodynamics" VALUES (24, 149, 95.00, 500.00, 40.00, 25.00, 50.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (25, 150, 96.00, 550.00, 42.00, 26.00, 52.00, 47.00);

INSERT INTO "bicyclethermodynamics" VALUES (26, 151, 97.00, 500.00, 34.00, 25.00, 51.00, 46.00);

INSERT INTO "bicyclethermodynamics" VALUES (27, 152, 90.00, 600.00, 15.00, 50.00, 65.00, 55.00);

INSERT INTO "bicyclethermodynamics" VALUES (28, 153, 85.00, 800.00, 10.00, 50.00, 70.00, 60.00);

INSERT INTO "bicyclethermodynamics" VALUES (29, 154, 95.00, 500.00, 20.00, 50.00, 55.00, 52.00);

INSERT INTO "bicyclethermodynamics" VALUES (30, 155, 96.00, 550.00, 18.00, 50.00, 56.00, 53.00);

INSERT INTO "bicyclethermodynamics" VALUES (31, 156, 97.00, 500.00, 16.00, 50.00, 58.00, 54.00);

INSERT INTO "bicyclethermodynamics" VALUES (32, 11, 85.00, 500.00, 200.00, 10.00, 35.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (33, 12, 85.00, 500.00, 200.00, 15.00, 40.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (34, 13, 85.00, 500.00, 200.00, 20.00, 45.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (35, 14, 85.00, 500.00, 200.00, 25.00, 50.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (36, 15, 85.00, 500.00, 200.00, 30.00, 55.00, 50.00);

INSERT INTO "bicyclethermodynamics" VALUES (37, 16, 85.00, 500.00, 200.00, 35.00, 60.00, 55.00);

INSERT INTO "bicyclethermodynamics" VALUES (38, 17, 85.00, 500.00, 200.00, 40.00, 65.00, 60.00);

INSERT INTO "bicyclethermodynamics" VALUES (39, 18, 90.00, 1000.00, 500.00, 50.00, 100.00, 85.00);

INSERT INTO "bicyclethermodynamics" VALUES (40, 100, 88.00, 600.00, 250.00, 15.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (41, 101, 88.00, 600.00, 250.00, 20.00, 45.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (42, 102, 88.00, 600.00, 250.00, 25.00, 50.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (43, 103, 88.00, 600.00, 250.00, 30.00, 55.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (44, 104, 88.00, 600.00, 250.00, 35.00, 60.00, 50.00);

INSERT INTO "bicyclethermodynamics" VALUES (45, 105, 98.00, 3000.00, 1500.00, 70.00, 200.00, 160.00);

INSERT INTO "bicyclethermodynamics" VALUES (46, 46, 88.00, 600.00, 250.00, 15.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (47, 47, 88.00, 600.00, 250.00, 20.00, 45.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (48, 48, 88.00, 600.00, 250.00, 25.00, 50.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (49, 49, 88.00, 600.00, 250.00, 30.00, 55.00, 45.00);

INSERT INTO "bicyclethermodynamics" VALUES (50, 50, 88.00, 600.00, 250.00, 35.00, 60.00, 50.00);

INSERT INTO "bicyclethermodynamics" VALUES (51, 56, 98.00, 3000.00, 1500.00, 70.00, 200.00, 160.00);

INSERT INTO "bicyclethermodynamics" VALUES (52, 235, 90.00, 3000.00, 500.00, 25.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (53, 236, 95.00, 3500.00, 600.00, 35.00, 50.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (54, 237, 88.00, 4000.00, 700.00, 45.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (55, 243, 90.00, 3000.00, 500.00, 25.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (56, 244, 95.00, 3500.00, 600.00, 35.00, 50.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (57, 245, 88.00, 4000.00, 700.00, 45.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (58, 252, 90.00, 3000.00, 500.00, 25.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (59, 253, 95.00, 3500.00, 600.00, 35.00, 50.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (60, 254, 88.00, 4000.00, 700.00, -50.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (61, 255, 90.00, 3000.00, 500.00, -20.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (62, 256, 95.00, 3500.00, 600.00, -10.00, 50.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (63, 257, 88.00, 4000.00, 700.00, 0.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (64, 255, 90.00, 3000.00, 500.00, 10.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (65, 256, 95.00, 3500.00, 600.00, 20.00, 50.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (66, 257, 88.00, 4000.00, 700.00, 30.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (67, 255, 90.00, 3000.00, 500.00, 40.00, 40.00, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (68, 256, 95.00, 3500.00, 600.00, 50.00, 50.00, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (69, 257, 88.00, 4000.00, 700.00, 60.00, 60.00, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (70, 264, 90.00, 5000.00, 0.00, 60.00, 75.00, 65.00);

INSERT INTO "bicyclethermodynamics" VALUES (71, 265, 95.00, 5500.00, 0.00, 60.00, 80.00, 68.00);

INSERT INTO "bicyclethermodynamics" VALUES (72, 266, 85.00, 4800.00, 0.00, 60.00, 70.00, 62.00);

INSERT INTO "bicyclethermodynamics" VALUES (73, 281, 95.00, 500.00, 100.00, 25.00, 26.05, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (74, 282, 90.00, 500.00, 120.00, 30.00, 31.33, 35.00);

INSERT INTO "bicyclethermodynamics" VALUES (75, 283, 85.00, 400.00, 90.00, 25.00, 26.06, 30.00);

INSERT INTO "bicyclethermodynamics" VALUES (76, 284, 80.00, 300.00, 110.00, 35.00, 36.38, 40.00);

INSERT INTO "bicyclethermodynamics" VALUES (77, 285, 98.00, 600.00, 80.00, 20.00, 20.82, 25.00);

INSERT INTO "bicyclethermodynamics" VALUES (78, 20, 99.00, 5000.00, 2000.00, 80.00, 250.00, 60.00);

INSERT INTO "bicyclethermodynamics" VALUES (79, 21, 99.00, 5000.00, 2000.00, 80.00, 250.00, 60.00);

INSERT INTO "bicyclethermodynamics" VALUES (80, 23, 99.00, 5000.00, 2000.00, 80.00, 250.00, 60.00);

INSERT INTO "bicyclethermodynamics" VALUES (81, 24, 99.00, 5000.00, 2000.00, 80.00, 250.00, 60.00);

INSERT INTO "bicyclethermodynamics" VALUES (82, 289, 98.00, 600.00, 80.00, 20.00, 25.00, 30.00);
