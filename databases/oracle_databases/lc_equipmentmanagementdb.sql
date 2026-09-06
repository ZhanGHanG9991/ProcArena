CREATE TABLE "devices" (
    "deviceid" NUMBER NOT NULL,
    "devicename" VARCHAR2(255 CHAR) NOT NULL,
    "manufacturerid" NUMBER,
    "model" VARCHAR2(100 CHAR),
    "serialnumber" VARCHAR2(100 CHAR),
    "purchasedate" TIMESTAMP,
    "warrantyexpirydate" TIMESTAMP,
    "locationid" NUMBER,
    "status" VARCHAR2(50 CHAR),
    "lastmaintenancedate" TIMESTAMP,
    PRIMARY KEY ("deviceid")
);

CREATE TABLE "locations" (
    "locationid" NUMBER NOT NULL,
    "locationname" VARCHAR2(255 CHAR) NOT NULL,
    "address" VARCHAR2(255 CHAR),
    "city" VARCHAR2(100 CHAR),
    "state" VARCHAR2(100 CHAR),
    "country" VARCHAR2(100 CHAR),
    "postalcode" VARCHAR2(20 CHAR),
    "latitude" NUMBER(9,6),
    "longitude" NUMBER(9,6),
    "contactperson" VARCHAR2(255 CHAR),
    PRIMARY KEY ("locationid")
);

CREATE TABLE "maintenancerecords" (
    "maintenanceid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "maintenancedate" TIMESTAMP,
    "maintenancetype" VARCHAR2(100 CHAR),
    "maintenancedescription" CLOB,
    "technicianname" VARCHAR2(255 CHAR),
    "techniciancontact" VARCHAR2(20 CHAR),
    "cost" NUMBER(10,2),
    "partsreplaced" CLOB,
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
    "supportemail" VARCHAR2(255 CHAR),
    PRIMARY KEY ("manufacturerid")
);

INSERT INTO "devices" VALUES (1, 'Air Conditioner 1', 1, 'AC-1000', 'SN123456', TO_TIMESTAMP('2022-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-12-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1, 'Operational', TO_TIMESTAMP('2023-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "devices" VALUES (2, 'Generator 1', 2, 'GEN-2000', 'SN654321', TO_TIMESTAMP('2021-05-20 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-10-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2, 'Maintenance', TO_TIMESTAMP('2023-05-20 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "devices" VALUES (3, 'Electric Scooter 1', 3, 'ES-3000', 'SN987654', TO_TIMESTAMP('2023-03-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2026-03-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3, 'Operational', TO_TIMESTAMP('2023-09-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "devices" VALUES (4, '空调', 1, 'AC-2000', 'SN123456', TO_TIMESTAMP('2022-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2027-06-30 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1, '运行中', TO_TIMESTAMP('2023-09-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "devices" VALUES (5, '发电机', 2, 'GEN-5000', 'SN654321', TO_TIMESTAMP('2021-05-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2028-06-25 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2, '运行中', TO_TIMESTAMP('2023-08-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "locations" VALUES (1, 'Main Office', '123 Business Rd', 'Metropolis', 'New York', 'USA', '10001', 40.712776, -74.005974, 'Michael Brown');

INSERT INTO "locations" VALUES (2, 'Warehouse 1', '456 Storage St', 'Gotham', 'New Jersey', 'USA', '07001', 40.735657, -74.172363, 'Sarah Lee');

INSERT INTO "locations" VALUES (3, 'Branch Office', '789 Branch Ave', 'Star City', 'California', 'USA', '90001', 34.052235, -118.243683, 'Chris Green');

INSERT INTO "locations" VALUES (4, '办公室', '北京市朝阳区XX路1号', '北京', '北京', '中国', '100000', 39.904200, 116.407400, '王五');

INSERT INTO "locations" VALUES (5, '仓库', '上海市浦东新区XX路2号', '上海', '上海', '中国', '200000', 31.230400, 121.473700, '赵六');

INSERT INTO "maintenancerecords" VALUES (1, 1, TO_TIMESTAMP('2023-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Routine', TO_CLOB('Regular checkup and cleaning'), 'Bob Builder', '+1234567890', 150.00, TO_CLOB('Air filter'), TO_TIMESTAMP('2024-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (2, 2, TO_TIMESTAMP('2023-05-20 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Emergency', TO_CLOB('Replaced faulty wiring'), 'Alice Engineer', '+0987654321', 300.00, TO_CLOB('Wiring set'), TO_TIMESTAMP('2024-05-20 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (3, 3, TO_TIMESTAMP('2023-09-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Routine', TO_CLOB('Battery check and tire pressure adjustment'), 'Charlie Mechanic', '+1122334455', 100.00, TO_CLOB('None'), TO_TIMESTAMP('2024-09-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (4, 1, TO_TIMESTAMP('2023-09-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', TO_CLOB('清洁滤网和检查电路'), '张三', '123-456-7890', 500.00, TO_CLOB('滤网'), TO_TIMESTAMP('2023-12-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (5, 2, TO_TIMESTAMP('2023-08-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '紧急维修', TO_CLOB('更换损坏的发电机零件'), '李四', '987-654-3210', 2000.00, TO_CLOB('发电机零件'), TO_TIMESTAMP('2023-11-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (6, 1, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '极端维护', TO_CLOB('每天10次维护，更换零件'), '王五', '123-456-7890', 1000.00, TO_CLOB('零件A'), TO_TIMESTAMP('2023-10-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (7, 1, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '极端维护', TO_CLOB('每天10次维护，更换零件'), '王五', '123-456-7890', 1000.00, TO_CLOB('零件B'), TO_TIMESTAMP('2023-10-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (8, 1, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '极端维护', TO_CLOB('每天10次维护，更换零件'), '王五', '123-456-7890', 1000.00, TO_CLOB('零件C'), TO_TIMESTAMP('2023-10-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "manufacturers" VALUES (1, 'TechCorp', 'John Doe', 'john.doe@techcorp.com', '+1234567890', '123 Tech Street', 'Tech City', 'USA', 'www.techcorp.com', 'support@techcorp.com');

INSERT INTO "manufacturers" VALUES (2, 'GadgetWorld', 'Jane Smith', 'jane.smith@gadgetworld.com', '+0987654321', '456 Gadget Avenue', 'Gadget Town', 'Canada', 'www.gadgetworld.com', 'support@gadgetworld.com');

INSERT INTO "manufacturers" VALUES (3, 'ElectroWorks', 'Alice Johnson', 'alice.johnson@electroworks.com', '+1122334455', '789 Electro Lane', 'Electro City', 'UK', 'www.electroworks.com', 'support@electroworks.com');

INSERT INTO "manufacturers" VALUES (4, '空调制造商A', '张三', 'zhangsan@acmaker.com', '123-456-7890', '北京市朝阳区', '北京', '中国', 'www.acmaker.com', 'support@acmaker.com');

INSERT INTO "manufacturers" VALUES (5, '发电机制造商B', '李四', 'lisi@genmaker.com', '987-654-3210', '上海市浦东新区', '上海', '中国', 'www.genmaker.com', 'support@genmaker.com');
