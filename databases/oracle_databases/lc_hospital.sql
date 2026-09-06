CREATE TABLE "affiliated_with" (
    "physician" NUMBER NOT NULL,
    "department" NUMBER NOT NULL,
    "primaryaffiliation" NUMBER NOT NULL,
    PRIMARY KEY ("physician", "department")
);

CREATE TABLE "appointment" (
    "apptid" NUMBER NOT NULL,
    "patientid" NUMBER,
    "doctorid" NUMBER,
    "apptdate" TIMESTAMP,
    "appttype" VARCHAR2(20 CHAR),
    PRIMARY KEY ("apptid")
);

CREATE TABLE "block" (
    "blockid" NUMBER NOT NULL,
    "blockname" VARCHAR2(50 CHAR),
    "floor" NUMBER,
    PRIMARY KEY ("blockid")
);

CREATE TABLE "department" (
    "deptid" NUMBER NOT NULL,
    "deptname" VARCHAR2(100 CHAR),
    "blockid" NUMBER,
    PRIMARY KEY ("deptid")
);

CREATE TABLE "doctor" (
    "doctorid" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR),
    "deptid" NUMBER,
    "title" VARCHAR2(50 CHAR),
    PRIMARY KEY ("doctorid")
);

CREATE TABLE "medication" (
    "medid" NUMBER NOT NULL,
    "patientid" NUMBER,
    "medication" VARCHAR2(100 CHAR),
    "date" TIMESTAMP,
    "appointmentid" NUMBER,
    "dose" VARCHAR2(20 CHAR),
    PRIMARY KEY ("medid")
);

CREATE TABLE "on_call" (
    "nurse" NUMBER NOT NULL,
    "blockfloor" NUMBER NOT NULL,
    "blockcode" NUMBER NOT NULL,
    "oncallstart" TIMESTAMP NOT NULL,
    "oncallend" TIMESTAMP NOT NULL,
    PRIMARY KEY ("nurse", "blockfloor", "blockcode", "oncallstart", "oncallend")
);

CREATE TABLE "patient" (
    "patientid" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR),
    "dob" TIMESTAMP,
    "gender" VARCHAR2(10 CHAR),
    "deptid" NUMBER,
    PRIMARY KEY ("patientid")
);

CREATE TABLE "physician" (
    "employeeid" NUMBER NOT NULL,
    "name" VARCHAR2(30 CHAR) NOT NULL,
    "position" VARCHAR2(30 CHAR) NOT NULL,
    "ssn" NUMBER NOT NULL,
    PRIMARY KEY ("employeeid")
);

CREATE TABLE "prescribes" (
    "physician" NUMBER NOT NULL,
    "patient" NUMBER NOT NULL,
    "medication" NUMBER NOT NULL,
    "date" TIMESTAMP NOT NULL,
    "appointment" NUMBER,
    "dose" VARCHAR2(30 CHAR) NOT NULL,
    PRIMARY KEY ("physician", "patient", "medication", "date")
);

CREATE TABLE "procedures" (
    "code" NUMBER NOT NULL,
    "name" VARCHAR2(30 CHAR) NOT NULL,
    "cost" BINARY_DOUBLE NOT NULL,
    PRIMARY KEY ("code")
);

CREATE TABLE "room" (
    "roomnumber" NUMBER NOT NULL,
    "roomtype" VARCHAR2(20 CHAR),
    "blockfloor" NUMBER,
    "blockcode" NUMBER,
    "unavailable" NUMBER,
    PRIMARY KEY ("roomnumber")
);

CREATE TABLE "stay" (
    "stayid" NUMBER NOT NULL,
    "patient" NUMBER NOT NULL,
    "room" NUMBER NOT NULL,
    "staystart" TIMESTAMP NOT NULL,
    "stayend" TIMESTAMP NOT NULL,
    PRIMARY KEY ("stayid")
);

CREATE TABLE "trained_in" (
    "physician" NUMBER NOT NULL,
    "treatment" NUMBER NOT NULL,
    "certificationdate" TIMESTAMP NOT NULL,
    "certificationexpires" TIMESTAMP NOT NULL,
    PRIMARY KEY ("physician", "treatment")
);

CREATE TABLE "undergoes" (
    "patient" NUMBER,
    "blockfloor" NUMBER,
    "roomnumber" NUMBER,
    "dateundergoes" TIMESTAMP,
    "physician" NUMBER,
    "assistingnurse" NUMBER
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

INSERT INTO "affiliated_with" VALUES (1, 1, 1);

INSERT INTO "affiliated_with" VALUES (2, 1, 1);

INSERT INTO "affiliated_with" VALUES (3, 1, 0);

INSERT INTO "affiliated_with" VALUES (3, 2, 1);

INSERT INTO "affiliated_with" VALUES (4, 1, 1);

INSERT INTO "affiliated_with" VALUES (5, 1, 1);

INSERT INTO "affiliated_with" VALUES (6, 2, 1);

INSERT INTO "affiliated_with" VALUES (7, 1, 0);

INSERT INTO "affiliated_with" VALUES (7, 2, 1);

INSERT INTO "affiliated_with" VALUES (8, 1, 1);

INSERT INTO "affiliated_with" VALUES (9, 3, 1);

INSERT INTO "appointment" VALUES (5001, 100000001, 1001, TO_TIMESTAMP('2008-04-27 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '初诊');

INSERT INTO "appointment" VALUES (5002, 100000002, 1002, TO_TIMESTAMP('2008-04-27 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '复诊');

INSERT INTO "block" VALUES (1, 'A座', 1);

INSERT INTO "block" VALUES (2, 'B座', 1);

INSERT INTO "block" VALUES (3, 'C座', 2);

INSERT INTO "department" VALUES (10, '内科', 1);

INSERT INTO "department" VALUES (20, '外科', 2);

INSERT INTO "department" VALUES (30, '儿科', 3);

INSERT INTO "doctor" VALUES (1001, '张三', 10, '主任医师');

INSERT INTO "doctor" VALUES (1002, '李四', 20, '副主任');

INSERT INTO "doctor" VALUES (1003, '王五', 30, '主治医师');

INSERT INTO "medication" VALUES (1, 100000001, 'Aspirin', TO_TIMESTAMP('2008-04-27 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5001, '100mg');

INSERT INTO "medication" VALUES (2, 100000002, 'Ibuprofen', TO_TIMESTAMP('2008-04-27 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5002, '200mg');

INSERT INTO "medication" VALUES (9, 100000004, 'Paracetamol', TO_TIMESTAMP('2008-04-30 16:53:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '5');

INSERT INTO "on_call" VALUES (101, 1, 1, TO_TIMESTAMP('2008-11-04 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-11-04 19:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "on_call" VALUES (101, 1, 2, TO_TIMESTAMP('2008-11-04 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-11-04 19:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "on_call" VALUES (102, 1, 3, TO_TIMESTAMP('2008-11-04 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-11-04 19:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "on_call" VALUES (103, 1, 1, TO_TIMESTAMP('2008-11-04 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-11-05 03:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "on_call" VALUES (103, 1, 2, TO_TIMESTAMP('2008-11-04 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-11-05 03:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "on_call" VALUES (103, 1, 3, TO_TIMESTAMP('2008-11-04 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-11-05 03:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "patient" VALUES (100000001, '赵六', TO_TIMESTAMP('1980-01-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '男', 10);

INSERT INTO "patient" VALUES (100000002, '钱七', TO_TIMESTAMP('1975-06-20 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '女', 20);

INSERT INTO "patient" VALUES (100000003, '孙八', TO_TIMESTAMP('1990-09-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '男', 30);

INSERT INTO "patient" VALUES (100000004, '测试病人', TO_TIMESTAMP('1990-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '未知', 10);

INSERT INTO "physician" VALUES (1, 'John Dorian', 'Staff Internist', 111111111);

INSERT INTO "physician" VALUES (2, 'Elliot Reid', 'Attending Physician', 222222222);

INSERT INTO "physician" VALUES (3, 'Christopher Turk', 'Surgical Attending Physician', 333333333);

INSERT INTO "physician" VALUES (4, 'Percival Cox', 'Senior Attending Physician', 444444444);

INSERT INTO "physician" VALUES (5, 'Bob Kelso', 'Head Chief of Medicine', 555555555);

INSERT INTO "physician" VALUES (6, 'Todd Quinlan', 'Surgical Attending Physician', 666666666);

INSERT INTO "physician" VALUES (7, 'John Wen', 'Surgical Attending Physician', 777777777);

INSERT INTO "physician" VALUES (8, 'Keith Dudemeister', 'MD Resident', 888888888);

INSERT INTO "physician" VALUES (9, 'Molly Clock', 'Attending Psychiatrist', 999999999);

INSERT INTO "prescribes" VALUES (1, 100000001, 1, TO_TIMESTAMP('2008-04-24 10:47:00', 'YYYY-MM-DD HH24:MI:SS'), 13216584, '5');

INSERT INTO "prescribes" VALUES (9, 100000004, 2, TO_TIMESTAMP('2008-04-27 10:53:00', 'YYYY-MM-DD HH24:MI:SS'), 86213939, '10');

INSERT INTO "prescribes" VALUES (9, 100000004, 2, TO_TIMESTAMP('2008-04-30 16:53:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '5');

INSERT INTO "procedures" VALUES (1, 'Reverse Rhinopodoplasty', 1500);

INSERT INTO "procedures" VALUES (2, 'Obtuse Pyloric Recombobulation', 3750);

INSERT INTO "procedures" VALUES (3, 'Folded Demiophtalmectomy', 4500);

INSERT INTO "procedures" VALUES (4, 'Complete Walletectomy', 10000);

INSERT INTO "procedures" VALUES (5, 'Obfuscated Dermogastrotomy', 4899);

INSERT INTO "procedures" VALUES (6, 'Reversible Pancreomyoplasty', 5600);

INSERT INTO "procedures" VALUES (7, 'Follicular Demiectomy', 25);

INSERT INTO "room" VALUES (222, 'Single', 2, 3, 0);

INSERT INTO "stay" VALUES (3215, 100000001, 111, TO_TIMESTAMP('2008-05-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-05-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "stay" VALUES (3216, 100000003, 123, TO_TIMESTAMP('2008-05-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-05-14 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "stay" VALUES (3217, 100000004, 112, TO_TIMESTAMP('2008-05-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-05-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (3, 1, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (3, 2, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (3, 5, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (3, 6, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (3, 7, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (6, 2, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (6, 5, TO_TIMESTAMP('2007-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2007-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (6, 6, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 1, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 2, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 3, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 4, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 5, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 6, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "trained_in" VALUES (7, 7, TO_TIMESTAMP('2008-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2008-12-31 00:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "undergoes" VALUES (100000004, 4, 3217, TO_TIMESTAMP('2008-05-13 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3, 103);
