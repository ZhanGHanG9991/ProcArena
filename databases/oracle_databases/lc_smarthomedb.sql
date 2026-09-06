CREATE TABLE "automationrules" (
    "ruleid" NUMBER NOT NULL,
    "rulename" VARCHAR2(255 CHAR),
    "ruledescription" CLOB,
    "triggercondition" CLOB,
    "action" CLOB,
    "deviceid" NUMBER,
    "userid" NUMBER,
    "creationdate" TIMESTAMP,
    "lastmodifieddate" TIMESTAMP,
    "rulestatus" VARCHAR2(255 CHAR) DEFAULT '启用',
    PRIMARY KEY ("ruleid")
);

CREATE TABLE "devices" (
    "deviceid" NUMBER NOT NULL,
    "devicename" VARCHAR2(255 CHAR) NOT NULL,
    "devicetype" VARCHAR2(100 CHAR),
    "manufacturerid" NUMBER,
    "model" VARCHAR2(100 CHAR),
    "powerrating" NUMBER(10,2),
    "voltagerating" NUMBER(10,2),
    "installationdate" TIMESTAMP,
    "status" VARCHAR2(255 CHAR) DEFAULT '在线',
    "lastmaintenancedate" TIMESTAMP,
    "nextmaintenancedate" TIMESTAMP,
    PRIMARY KEY ("deviceid")
);

CREATE TABLE "energyconsumption" (
    "consumptionid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "timestamp" TIMESTAMP,
    "energyconsumed" NUMBER(10,2),
    "powerusage" NUMBER(10,2),
    "voltage" NUMBER(10,2),
    "current" NUMBER(10,2),
    "temperature" NUMBER(5,2),
    "humidity" NUMBER(5,2),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("consumptionid")
);

CREATE TABLE "maintenancerecords" (
    "maintenanceid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "maintenancedate" TIMESTAMP,
    "maintenancetype" VARCHAR2(255 CHAR),
    "technicianname" VARCHAR2(255 CHAR),
    "techniciancontact" VARCHAR2(20 CHAR),
    "cost" NUMBER(10,2),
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
    "supportemail" VARCHAR2(255 CHAR),
    PRIMARY KEY ("manufacturerid")
);

CREATE TABLE "notifications" (
    "notificationid" NUMBER NOT NULL,
    "userid" NUMBER,
    "deviceid" NUMBER,
    "notificationtype" VARCHAR2(255 CHAR),
    "notificationmessage" CLOB,
    "timestamp" TIMESTAMP,
    "notificationstatus" VARCHAR2(255 CHAR) DEFAULT '未读',
    "notificationpriority" VARCHAR2(255 CHAR) DEFAULT '中',
    "notificationsource" VARCHAR2(255 CHAR),
    "notificationdescription" CLOB,
    PRIMARY KEY ("notificationid")
);

CREATE TABLE "sensordata" (
    "dataid" NUMBER NOT NULL,
    "sensorid" NUMBER,
    "timestamp" TIMESTAMP,
    "datavalue" NUMBER(10,2),
    "datastatus" VARCHAR2(255 CHAR) DEFAULT '正常',
    "dataunit" VARCHAR2(50 CHAR),
    "datadescription" CLOB,
    "datasource" VARCHAR2(100 CHAR),
    "dataquality" VARCHAR2(255 CHAR) DEFAULT '高',
    "environmentalconditions" CLOB,
    PRIMARY KEY ("dataid")
);

CREATE TABLE "sensors" (
    "sensorid" NUMBER NOT NULL,
    "deviceid" NUMBER,
    "sensortype" VARCHAR2(100 CHAR),
    "sensorname" VARCHAR2(255 CHAR),
    "unit" VARCHAR2(50 CHAR),
    "installationdate" TIMESTAMP,
    "status" VARCHAR2(255 CHAR) DEFAULT '正常',
    "lastcalibrationdate" TIMESTAMP,
    "calibrationinterval" NUMBER,
    "sensordescription" CLOB,
    PRIMARY KEY ("sensorid")
);

CREATE TABLE "userpreferences" (
    "preferenceid" NUMBER NOT NULL,
    "userid" NUMBER,
    "deviceid" NUMBER,
    "preferencename" VARCHAR2(255 CHAR),
    "preferencevalue" VARCHAR2(255 CHAR),
    "timestamp" TIMESTAMP,
    "preferencetype" VARCHAR2(255 CHAR),
    "preferencedescription" CLOB,
    "preferencesource" VARCHAR2(100 CHAR),
    "preferencequality" VARCHAR2(255 CHAR) DEFAULT '高',
    PRIMARY KEY ("preferenceid")
);

CREATE TABLE "users" (
    "userid" NUMBER NOT NULL,
    "username" VARCHAR2(255 CHAR) NOT NULL,
    "email" VARCHAR2(255 CHAR),
    "phone" VARCHAR2(20 CHAR),
    "address" VARCHAR2(255 CHAR),
    "city" VARCHAR2(100 CHAR),
    "country" VARCHAR2(100 CHAR),
    "registrationdate" TIMESTAMP,
    "lastlogindate" TIMESTAMP,
    "userrole" VARCHAR2(255 CHAR) DEFAULT '普通用户',
    PRIMARY KEY ("userid")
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

INSERT INTO "automationrules" VALUES (1, '温度控制规则', TO_CLOB('当温度高于25°C时打开空调'), TO_CLOB('温度 > 25°C'), TO_CLOB('打开空调'), 3, 1, TO_TIMESTAMP('2023-01-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '启用');

INSERT INTO "automationrules" VALUES (2, '湿度控制规则', TO_CLOB('当湿度低于50%时打开加湿器'), TO_CLOB('湿度 < 50%'), TO_CLOB('打开加湿器'), 2, 2, TO_TIMESTAMP('2023-02-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '启用');

INSERT INTO "automationrules" VALUES (3, '灯光控制规则', TO_CLOB('当光线低于50lux时打开灯光'), TO_CLOB('光线 < 50lux'), TO_CLOB('打开灯光'), 1, 3, TO_TIMESTAMP('2023-03-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '禁用');

INSERT INTO "devices" VALUES (1, 'Smart Bulb 1', '照明', 1, 'SB-1000', 10.50, 120.00, TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '在线', TO_TIMESTAMP('2023-06-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "devices" VALUES (2, 'Smart Plug 1', '插座', 2, 'SP-2000', 15.00, 220.00, TO_TIMESTAMP('2023-02-20 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '在线', TO_TIMESTAMP('2023-07-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "devices" VALUES (3, 'Smart Thermostat 1', '温控', 3, 'ST-3000', 5.00, 110.00, TO_TIMESTAMP('2023-03-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '故障', TO_TIMESTAMP('2023-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "energyconsumption" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 2.50, 10.00, 120.00, 0.10, 25.00, 50.00, '高');

INSERT INTO "energyconsumption" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3.00, 15.00, 220.00, 0.20, 26.00, 55.00, '中');

INSERT INTO "energyconsumption" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1.00, 5.00, 110.00, 0.05, 24.00, 60.00, '低');

INSERT INTO "maintenancerecords" VALUES (1, 1, TO_TIMESTAMP('2023-06-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', 'Bob Builder', '+1234567890', 50.00, TO_CLOB('灯泡'), TO_CLOB('更换灯泡'), TO_TIMESTAMP('2023-12-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (2, 2, TO_TIMESTAMP('2023-07-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), '定期维护', 'Alice Engineer', '+0987654321', 100.00, TO_CLOB('插座'), TO_CLOB('清洁插座'), TO_TIMESTAMP('2024-01-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenancerecords" VALUES (3, 3, TO_TIMESTAMP('2023-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), '紧急维修', 'Charlie Mechanic', '+1122334455', 200.00, TO_CLOB('温控器'), TO_CLOB('修复温控器'), TO_TIMESTAMP('2024-02-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "manufacturers" VALUES (1, 'SmartHome Inc.', 'John Doe', 'john.doe@smarthome.com', '+1234567890', '123 Smart Street', 'Tech City', 'USA', 'www.smarthome.com', 'support@smarthome.com');

INSERT INTO "manufacturers" VALUES (2, 'GadgetWorks', 'Jane Smith', 'jane.smith@gadgetworks.com', '+0987654321', '456 Gadget Avenue', 'Gadget Town', 'Canada', 'www.gadgetworks.com', 'support@gadgetworks.com');

INSERT INTO "manufacturers" VALUES (3, 'ElectroTech', 'Alice Johnson', 'alice.johnson@electrotech.com', '+1122334455', '789 Electro Lane', 'Electro City', 'UK', 'www.electrotech.com', 'support@electrotech.com');

INSERT INTO "notifications" VALUES (1, 1, 1, '维护提醒', TO_CLOB('设备 Smart Bulb 1 需要维护'), TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), '未读', '高', '系统', TO_CLOB('定期维护提醒'));

INSERT INTO "notifications" VALUES (2, 2, 2, '异常警报', TO_CLOB('设备 Smart Plug 1 出现异常'), TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '未读', '中', '设备', TO_CLOB('设备异常警报'));

INSERT INTO "notifications" VALUES (3, 3, 3, '维护提醒', TO_CLOB('设备 Smart Thermostat 1 需要维护'), TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '未读', '低', '系统', TO_CLOB('定期维护提醒'));

INSERT INTO "sensordata" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 25.00, '正常', '摄氏度', TO_CLOB('环境温度'), '传感器1', '高', TO_CLOB('温度: 25°C, 湿度: 50%'));

INSERT INTO "sensordata" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 55.00, '正常', '百分比', TO_CLOB('环境湿度'), '传感器2', '中', TO_CLOB('温度: 26°C, 湿度: 55%'));

INSERT INTO "sensordata" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60.00, '异常', 'Hz', TO_CLOB('设备震动'), '传感器3', '低', TO_CLOB('温度: 24°C, 湿度: 60%'));

INSERT INTO "sensors" VALUES (1, 1, '温度传感器', 'Temp Sensor 1', '摄氏度', TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', TO_TIMESTAMP('2023-06-15 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 180, TO_CLOB('监测环境温度'));

INSERT INTO "sensors" VALUES (2, 2, '湿度传感器', 'Humidity Sensor 1', '百分比', TO_TIMESTAMP('2023-02-20 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '正常', TO_TIMESTAMP('2023-07-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 180, TO_CLOB('监测环境湿度'));

INSERT INTO "sensors" VALUES (3, 3, '震动传感器', 'Vibration Sensor 1', 'Hz', TO_TIMESTAMP('2023-03-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '故障', TO_TIMESTAMP('2023-08-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 180, TO_CLOB('监测设备震动'));

INSERT INTO "userpreferences" VALUES (1, 1, 1, '灯光亮度', '80%', TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), '手动设置', TO_CLOB('用户设置的灯光亮度'), '用户输入', '高');

INSERT INTO "userpreferences" VALUES (2, 2, 2, '插座开关', '开启', TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), '自动学习', TO_CLOB('系统自动学习的偏好'), '系统推荐', '中');

INSERT INTO "userpreferences" VALUES (3, 3, 3, '温度设置', '22°C', TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '手动设置', TO_CLOB('用户设置的温度'), '用户输入', '低');

INSERT INTO "users" VALUES (1, 'Alice', 'alice@example.com', '+1111111111', '123 Home Street', 'Home City', 'USA', TO_TIMESTAMP('2023-01-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '管理员');

INSERT INTO "users" VALUES (2, 'Bob', 'bob@example.com', '+2222222222', '456 Work Avenue', 'Work Town', 'Canada', TO_TIMESTAMP('2023-02-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '普通用户');

INSERT INTO "users" VALUES (3, 'Charlie', 'charlie@example.com', '+3333333333', '789 Office Lane', 'Office City', 'UK', TO_TIMESTAMP('2023-03-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '普通用户');
