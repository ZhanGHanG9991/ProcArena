CREATE TABLE "batteries" (
    "battery_id" NUMBER NOT NULL,
    "bike_id" NUMBER,
    "type" VARCHAR2(50 CHAR),
    "voltage" NUMBER,
    "capacity" NUMBER,
    "distance" NUMBER,
    PRIMARY KEY ("battery_id")
);

CREATE TABLE "bodydimensions" (
    "dimension_id" NUMBER NOT NULL,
    "bike_id" NUMBER,
    "length" NUMBER,
    "width" NUMBER,
    "height" NUMBER,
    "wheel_size" NUMBER,
    PRIMARY KEY ("dimension_id")
);

CREATE TABLE "brakesystems" (
    "brake_id" NUMBER NOT NULL,
    "bike_id" NUMBER,
    "type" VARCHAR2(50 CHAR),
    "front_brake" VARCHAR2(50 CHAR),
    "rear_brake" VARCHAR2(50 CHAR),
    PRIMARY KEY ("brake_id")
);

CREATE TABLE "chargingrecords" (
    "record_id" NUMBER NOT NULL,
    "user_id" NUMBER,
    "bike_id" NUMBER,
    "station_id" NUMBER,
    "starttime" TIMESTAMP,
    "endtime" TIMESTAMP,
    "energy_used" BINARY_DOUBLE,
    "cost" BINARY_DOUBLE,
    PRIMARY KEY ("record_id")
);

CREATE TABLE "chargingstations" (
    "station_id" NUMBER NOT NULL,
    "location" VARCHAR2(255 CHAR),
    "available_slots" NUMBER,
    PRIMARY KEY ("station_id")
);

CREATE TABLE "electricbikes" (
    "bike_id" NUMBER NOT NULL,
    "model" VARCHAR2(100 CHAR),
    "manufacturer" VARCHAR2(100 CHAR),
    "price" BINARY_DOUBLE,
    "weight" BINARY_DOUBLE,
    PRIMARY KEY ("bike_id")
);

CREATE TABLE "maintenancerecords" (
    "maintenance_id" NUMBER NOT NULL,
    "bike_id" NUMBER,
    "maintenance_date" TIMESTAMP,
    "cost" BINARY_DOUBLE,
    "description" CLOB,
    "technician" VARCHAR2(100 CHAR),
    PRIMARY KEY ("maintenance_id")
);

CREATE TABLE "motors" (
    "motor_id" NUMBER NOT NULL,
    "bike_id" NUMBER,
    "power" NUMBER,
    "type" VARCHAR2(50 CHAR),
    PRIMARY KEY ("motor_id")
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

CREATE TABLE "users" (
    "user_id" NUMBER NOT NULL,
    "username" VARCHAR2(50 CHAR),
    "createdat" TIMESTAMP,
    "phone" VARCHAR2(15 CHAR),
    "address" VARCHAR2(255 CHAR),
    PRIMARY KEY ("user_id")
);

INSERT INTO "batteries" VALUES (1, 1, '锂电池', 48, 20, 60);

INSERT INTO "batteries" VALUES (2, 2, '铅酸电池', 48, 12, 36);

INSERT INTO "batteries" VALUES (3, 3, '锂电池', 60, 20, 70);

INSERT INTO "batteries" VALUES (4, 4, '铅酸电池', 48, 12, 36);

INSERT INTO "batteries" VALUES (5, 5, '锂电池', 72, 32, 100);

INSERT INTO "batteries" VALUES (6, 6, '铅酸电池', 48, 12, 36);

INSERT INTO "batteries" VALUES (7, 7, '锂电池', 48, 20, 60);

INSERT INTO "batteries" VALUES (8, 8, '铅酸电池', 48, 12, 36);

INSERT INTO "batteries" VALUES (9, 9, '锂电池', 60, 20, 70);

INSERT INTO "batteries" VALUES (10, 10, '锂电池', 72, 32, 100);

INSERT INTO "batteries" VALUES (11, 11, '铅酸电池', 48, 12, 36);

INSERT INTO "batteries" VALUES (12, 12, '锂电池', 48, 20, 60);

INSERT INTO "batteries" VALUES (14, 14, '锂电池', 60, 20, 70);

INSERT INTO "batteries" VALUES (15, 15, '铅酸电池', 48, 12, 36);

INSERT INTO "batteries" VALUES (16, 20, 'Lithium-ion', 48, 20, 60);

INSERT INTO "batteries" VALUES (17, 17, 'Lithium-ion', 36, 15, 40);

INSERT INTO "batteries" VALUES (1001, 1, '锂电池', 48, 60, 120);

INSERT INTO "batteries" VALUES (2001, 18, '锂电池', 72, 100, 150);

INSERT INTO "batteries" VALUES (2002, 18, '锂电池', 72, 95, 140);

INSERT INTO "batteries" VALUES (2003, 19, '锂电池', 48, 120, 180);

INSERT INTO "batteries" VALUES (2004, 19, '铅酸电池', 72, 110, 130);

INSERT INTO "batteries" VALUES (3001, 1001, '实验型锂电池', 1000, 1000, NULL);

INSERT INTO "batteries" VALUES (6001, 5001, '实验型超级电池', 1000, 1000, NULL);

INSERT INTO "batteries" VALUES (6002, 5002, '锂电池', 48, 60, 120);

INSERT INTO "bodydimensions" VALUES (1, 1, 1700, 650, 1100, 20);

INSERT INTO "bodydimensions" VALUES (2, 2, 1650, 630, 1080, 20);

INSERT INTO "bodydimensions" VALUES (3, 3, 1750, 670, 1120, 22);

INSERT INTO "bodydimensions" VALUES (4, 4, 1600, 620, 1050, 20);

INSERT INTO "bodydimensions" VALUES (5, 5, 1800, 700, 1150, 26);

INSERT INTO "bodydimensions" VALUES (6, 6, 1620, 630, 1060, 20);

INSERT INTO "bodydimensions" VALUES (7, 7, 1680, 640, 1090, 20);

INSERT INTO "bodydimensions" VALUES (8, 8, 1660, 635, 1085, 20);

INSERT INTO "bodydimensions" VALUES (9, 9, 1720, 660, 1110, 22);

INSERT INTO "bodydimensions" VALUES (10, 10, 1820, 710, 1160, 26);

INSERT INTO "bodydimensions" VALUES (11, 11, 1630, 625, 1055, 20);

INSERT INTO "bodydimensions" VALUES (12, 12, 1690, 645, 1100, 20);

INSERT INTO "bodydimensions" VALUES (13, 13, 5000, 2000, 2500, 30);

INSERT INTO "bodydimensions" VALUES (14, 14, 1730, 665, 1125, 22);

INSERT INTO "bodydimensions" VALUES (15, 15, 2000, 750, 1100, 16);

INSERT INTO "bodydimensions" VALUES (17, 17, 1200, 400, 1100, 12);

INSERT INTO "bodydimensions" VALUES (501, 101, 1800, 700, 1200, 14);

INSERT INTO "bodydimensions" VALUES (502, 101, 1750, 650, 1100, 12);

INSERT INTO "bodydimensions" VALUES (503, 102, 1800, 700, 1200, 16);

INSERT INTO "bodydimensions" VALUES (504, 102, 1800, 700, 1200, 14);

INSERT INTO "brakesystems" VALUES (1, 1, '碟刹', '碟刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (2, 2, '鼓刹', '鼓刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (3, 3, '碟刹', '碟刹', '碟刹');

INSERT INTO "brakesystems" VALUES (4, 4, '鼓刹', '鼓刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (5, 5, '碟刹', '碟刹', '碟刹');

INSERT INTO "brakesystems" VALUES (6, 6, '鼓刹', '鼓刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (7, 7, '碟刹', '碟刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (8, 8, '鼓刹', '鼓刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (9, 9, '碟刹', '碟刹', '碟刹');

INSERT INTO "brakesystems" VALUES (10, 10, '碟刹', '碟刹', '碟刹');

INSERT INTO "brakesystems" VALUES (11, 11, '鼓刹', '鼓刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (12, 12, '碟刹', '碟刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (13, 13, '碟刹', '碟刹', '鼓刹');

INSERT INTO "brakesystems" VALUES (14, 14, '碟刹', '碟刹', '碟刹');

INSERT INTO "brakesystems" VALUES (15, 15, '鼓刹', '鼓刹', '鼓刹');

INSERT INTO "chargingrecords" VALUES (1, 1, 1, 1, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2, 5);

INSERT INTO "chargingrecords" VALUES (2, 2, 2, 2, TO_TIMESTAMP('2023-10-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-02 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3, 6);

INSERT INTO "chargingrecords" VALUES (3, 3, 3, 3, TO_TIMESTAMP('2023-10-03 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-03 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.8, 5.6);

INSERT INTO "chargingrecords" VALUES (4, 4, 4, 4, TO_TIMESTAMP('2023-10-04 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-04 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3.2, 6.4);

INSERT INTO "chargingrecords" VALUES (5, 5, 5, 5, TO_TIMESTAMP('2023-10-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-05 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.7, 5.4);

INSERT INTO "chargingrecords" VALUES (6, 6, 6, 6, TO_TIMESTAMP('2023-10-06 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-06 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3.1, 6.2);

INSERT INTO "chargingrecords" VALUES (7, 7, 7, 7, TO_TIMESTAMP('2023-10-07 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-07 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.9, 5.8);

INSERT INTO "chargingrecords" VALUES (8, 8, 8, 8, TO_TIMESTAMP('2023-10-08 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-08 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3.3, 6.6);

INSERT INTO "chargingrecords" VALUES (9, 9, 9, 9, TO_TIMESTAMP('2023-10-09 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-09 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.6, 5.2);

INSERT INTO "chargingrecords" VALUES (10, 10, 10, 10, TO_TIMESTAMP('2023-10-10 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-10 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3.4, 6.8);

INSERT INTO "chargingrecords" VALUES (11, 11, 11, 11, TO_TIMESTAMP('2023-10-11 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-11 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.8, 5.6);

INSERT INTO "chargingrecords" VALUES (12, 12, 12, 12, TO_TIMESTAMP('2023-10-12 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-12 23:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3, 6);

INSERT INTO "chargingrecords" VALUES (14, 14, 14, 14, TO_TIMESTAMP('2023-10-14 23:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-15 01:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3.1, 6.2);

INSERT INTO "chargingrecords" VALUES (15, 15, 15, 15, TO_TIMESTAMP('2023-10-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-15 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.7, 5.4);

INSERT INTO "chargingrecords" VALUES (16, 10, 10, 10, TO_TIMESTAMP('2024-08-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-08-01 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 5, 10);

INSERT INTO "chargingstations" VALUES (1, '北京市朝阳区国贸大厦', 10);

INSERT INTO "chargingstations" VALUES (2, '上海市浦东新区陆家嘴', 8);

INSERT INTO "chargingstations" VALUES (3, '广州市天河区珠江新城', 12);

INSERT INTO "chargingstations" VALUES (4, '深圳市南山区科技园', 15);

INSERT INTO "chargingstations" VALUES (5, '杭州市西湖区文三路', 6);

INSERT INTO "chargingstations" VALUES (6, '南京市鼓楼区新街口', 9);

INSERT INTO "chargingstations" VALUES (7, '武汉市江汉区江汉路', 7);

INSERT INTO "chargingstations" VALUES (8, '成都市武侯区天府广场', 10);

INSERT INTO "chargingstations" VALUES (9, '重庆市渝中区解放碑', 8);

INSERT INTO "chargingstations" VALUES (10, '西安市雁塔区大雁塔', 11);

INSERT INTO "chargingstations" VALUES (11, '长沙市岳麓区岳麓山', 5);

INSERT INTO "chargingstations" VALUES (12, '苏州市工业园区金鸡湖', 14);

INSERT INTO "chargingstations" VALUES (13, '天津市和平区五大道', 7);

INSERT INTO "chargingstations" VALUES (14, '青岛市市南区五四广场', 9);

INSERT INTO "chargingstations" VALUES (15, '厦门市思明区鼓浪屿', 6);

INSERT INTO "electricbikes" VALUES (1, '小牛NQi', '小牛电动', 3999, 50);

INSERT INTO "electricbikes" VALUES (2, '雅迪DE2', '雅迪科技', 3499, 58);

INSERT INTO "electricbikes" VALUES (3, '九号C80', '九号公司', 4599, 52);

INSERT INTO "electricbikes" VALUES (4, '爱玛极客X100', '爱玛科技', 2999, 60);

INSERT INTO "electricbikes" VALUES (5, '新日MIKU Super', '新日股份', 4999, 50);

INSERT INTO "electricbikes" VALUES (6, '台铃小金刚', '台铃集团', 2799, 62);

INSERT INTO "electricbikes" VALUES (7, '绿源小龟王', '绿源集团', 3299, 57);

INSERT INTO "electricbikes" VALUES (8, '立马闪电', '立马车业', 3699, 59);

INSERT INTO "electricbikes" VALUES (9, '小鸟D51', '小鸟电动车', 2899, 61);

INSERT INTO "electricbikes" VALUES (10, '速珂TS', '速珂智能', 5999, 48);

INSERT INTO "electricbikes" VALUES (11, '小刀N5', '小刀电动车', 2599, 63);

INSERT INTO "electricbikes" VALUES (12, '新蕾TDT', '新蕾车业', 3199, 56);

INSERT INTO "electricbikes" VALUES (13, '雅迪T60', '雅迪科技', 4699, 50);

INSERT INTO "electricbikes" VALUES (14, '欧派极光', '欧派电动车', 2799, 60.5);

INSERT INTO "electricbikes" VALUES (15, '宝岛战神', '宝岛车业', 2999, 59.5);

INSERT INTO "electricbikes" VALUES (17, 'EcoRider X1', 'GreenTech', 2500, 25);

INSERT INTO "electricbikes" VALUES (18, 'Urban Z300', 'GreenMotion', 4200, 28);

INSERT INTO "electricbikes" VALUES (19, 'Mountain Ultra', 'TrailMaster', 7200, 35.2);

INSERT INTO "electricbikes" VALUES (20, 'EcoRider X1', 'GreenTech', 2500, 30);

INSERT INTO "electricbikes" VALUES (101, 'Urban Commuter Pro', 'EcoRide', 3800, 28.5);

INSERT INTO "electricbikes" VALUES (102, 'Cargo Master', 'LoadRider', 4200, 35);

INSERT INTO "electricbikes" VALUES (1001, 'Hyper Performance X', 'FutureRide', 15000, 45.5);

INSERT INTO "electricbikes" VALUES (5001, 'Experimental Heavy-Duty', 'FutureTech', 25000, 1000);

INSERT INTO "electricbikes" VALUES (5002, 'Standard Commuter', 'EcoRide', 3500, 28);

INSERT INTO "maintenancerecords" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300, TO_CLOB('更换电池'), '张师傅');

INSERT INTO "maintenancerecords" VALUES (2, 2, TO_TIMESTAMP('2023-10-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150, TO_CLOB('更换轮胎'), '李师傅');

INSERT INTO "maintenancerecords" VALUES (3, 3, TO_TIMESTAMP('2023-10-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200, TO_CLOB('检查电机'), '王师傅');

INSERT INTO "maintenancerecords" VALUES (4, 4, TO_TIMESTAMP('2023-10-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100, TO_CLOB('更换刹车片'), '赵师傅');

INSERT INTO "maintenancerecords" VALUES (5, 5, TO_TIMESTAMP('2023-10-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 250, TO_CLOB('更换控制器'), '孙师傅');

INSERT INTO "maintenancerecords" VALUES (6, 6, TO_TIMESTAMP('2023-10-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50, TO_CLOB('更换车灯'), '周师傅');

INSERT INTO "maintenancerecords" VALUES (7, 7, TO_TIMESTAMP('2023-10-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 300, TO_CLOB('更换电池'), '吴师傅');

INSERT INTO "maintenancerecords" VALUES (8, 8, TO_TIMESTAMP('2023-10-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150, TO_CLOB('更换轮胎'), '郑师傅');

INSERT INTO "maintenancerecords" VALUES (9, 9, TO_TIMESTAMP('2023-10-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200, TO_CLOB('检查电机'), '王师傅');

INSERT INTO "maintenancerecords" VALUES (10, 10, TO_TIMESTAMP('2023-10-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100, TO_CLOB('更换刹车片'), '李师傅');

INSERT INTO "maintenancerecords" VALUES (11, 11, TO_TIMESTAMP('2023-10-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 250, TO_CLOB('更换控制器'), '张师傅');

INSERT INTO "maintenancerecords" VALUES (12, 12, TO_TIMESTAMP('2023-10-12 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50, TO_CLOB('更换车灯'), '赵师傅');

INSERT INTO "maintenancerecords" VALUES (13, 13, TO_TIMESTAMP('2023-10-14 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150, TO_CLOB('更换轮胎'), '周师傅');

INSERT INTO "maintenancerecords" VALUES (14, 14, TO_TIMESTAMP('2023-10-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200, TO_CLOB('检查电机'), '吴师傅');

INSERT INTO "motors" VALUES (1, 1, 400, '无刷电机');

INSERT INTO "motors" VALUES (2, 2, 350, '有刷电机');

INSERT INTO "motors" VALUES (3, 3, 500, '无刷电机');

INSERT INTO "motors" VALUES (4, 4, 350, '有刷电机');

INSERT INTO "motors" VALUES (5, 5, 800, '无刷电机');

INSERT INTO "motors" VALUES (6, 6, 350, '有刷电机');

INSERT INTO "motors" VALUES (7, 7, 400, '无刷电机');

INSERT INTO "motors" VALUES (8, 8, 350, '有刷电机');

INSERT INTO "motors" VALUES (9, 9, 500, '无刷电机');

INSERT INTO "motors" VALUES (10, 10, 800, '无刷电机');

INSERT INTO "motors" VALUES (11, 11, 350, '有刷电机');

INSERT INTO "motors" VALUES (12, 12, 400, '无刷电机');

INSERT INTO "motors" VALUES (14, 14, 500, '无刷电机');

INSERT INTO "motors" VALUES (15, 15, 350, '有刷电机');

INSERT INTO "motors" VALUES (16, 20, 500, 'Brushless');

INSERT INTO "motors" VALUES (17, 17, 250, 'Brushless');

INSERT INTO "motors" VALUES (4001, 1001, 10000, '实验型无刷电机');

INSERT INTO "motors" VALUES (7001, 5001, 10000, '实验型高功率电机');

INSERT INTO "motors" VALUES (7002, 5002, 500, '标准无刷电机');

INSERT INTO "users" VALUES (1, '张三', TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138001', '北京市朝阳区');

INSERT INTO "users" VALUES (2, '李四', TO_TIMESTAMP('2023-10-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138002', '上海市浦东新区');

INSERT INTO "users" VALUES (3, '王五', TO_TIMESTAMP('2023-10-03 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138003', '广州市天河区');

INSERT INTO "users" VALUES (4, '赵六', TO_TIMESTAMP('2023-10-04 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138004', '深圳市南山区');

INSERT INTO "users" VALUES (5, '孙七', TO_TIMESTAMP('2023-10-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138005', '杭州市西湖区');

INSERT INTO "users" VALUES (6, '周八', TO_TIMESTAMP('2023-10-06 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138006', '南京市鼓楼区');

INSERT INTO "users" VALUES (7, '吴九', TO_TIMESTAMP('2023-10-07 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138007', '武汉市江汉区');

INSERT INTO "users" VALUES (8, '郑十', TO_TIMESTAMP('2023-10-08 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138008', '成都市武侯区');

INSERT INTO "users" VALUES (9, '王十一', TO_TIMESTAMP('2023-10-09 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138009', '重庆市渝中区');

INSERT INTO "users" VALUES (10, '李十二', TO_TIMESTAMP('2023-10-10 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138010', '西安市雁塔区');

INSERT INTO "users" VALUES (11, '张十三', TO_TIMESTAMP('2023-10-11 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138011', '长沙市岳麓区');

INSERT INTO "users" VALUES (12, '刘十四', TO_TIMESTAMP('2023-10-12 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138012', '苏州市工业园区');

INSERT INTO "users" VALUES (13, '陈十五', TO_TIMESTAMP('2023-10-13 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138013', '天津市和平区');

INSERT INTO "users" VALUES (14, '杨十六', TO_TIMESTAMP('2023-10-14 23:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138014', '青岛市市南区');

INSERT INTO "users" VALUES (15, '黄十七', TO_TIMESTAMP('2023-10-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '13800138015', '厦门市思明区');
