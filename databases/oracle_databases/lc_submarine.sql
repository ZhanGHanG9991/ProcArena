CREATE TABLE "crew" (
    "crew_id" NUMBER NOT NULL,
    "first_name" VARCHAR2(50 CHAR) NOT NULL,
    "last_name" VARCHAR2(50 CHAR) NOT NULL,
    "gender" VARCHAR2(255 CHAR) NOT NULL,
    "date_of_birth" DATE NOT NULL,
    "nationality" VARCHAR2(100 CHAR) NOT NULL,
    "ranks" VARCHAR2(50 CHAR) NOT NULL,
    "specialty" VARCHAR2(100 CHAR) NOT NULL,
    "license_number" VARCHAR2(50 CHAR) NOT NULL,
    "experience_years" NUMBER NOT NULL,
    "contact_number" VARCHAR2(20 CHAR) NOT NULL,
    "email" VARCHAR2(100 CHAR),
    "address" VARCHAR2(255 CHAR) NOT NULL,
    "submarine_id" NUMBER,
    "status" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("crew_id")
);

CREATE TABLE "maintenance_record" (
    "maintenance_id" NUMBER NOT NULL,
    "submarine_id" NUMBER NOT NULL,
    "maintenance_type" VARCHAR2(255 CHAR) NOT NULL,
    "maintenance_date" DATE NOT NULL,
    "maintenance_description" CLOB NOT NULL,
    "pressure_test_result" VARCHAR2(255 CHAR),
    "hull_integrity_check" VARCHAR2(255 CHAR),
    "propulsion_system_check" VARCHAR2(255 CHAR),
    "sonar_system_check" VARCHAR2(255 CHAR),
    "maintenance_cost" NUMBER(10,2) NOT NULL,
    "notes" CLOB,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("maintenance_id")
);

CREATE TABLE "mission" (
    "mission_id" NUMBER NOT NULL,
    "submarine_id" NUMBER NOT NULL,
    "mission_type" VARCHAR2(255 CHAR) NOT NULL,
    "start_time" TIMESTAMP NOT NULL,
    "end_time" TIMESTAMP NOT NULL,
    "mission_location" VARCHAR2(255 CHAR) NOT NULL,
    "mission_objective" CLOB NOT NULL,
    "max_depth_reached" NUMBER(10,2),
    "pressure_endured" NUMBER(10,2),
    "sonar_usage" VARCHAR2(255 CHAR) NOT NULL,
    "mission_status" VARCHAR2(255 CHAR) NOT NULL,
    "notes" CLOB,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("mission_id")
);

CREATE TABLE "submarine" (
    "submarine_id" NUMBER NOT NULL,
    "submarine_name" VARCHAR2(100 CHAR) NOT NULL,
    "submarine_type" VARCHAR2(255 CHAR) NOT NULL,
    "commission_date" DATE NOT NULL,
    "displacement" NUMBER(10,2) NOT NULL,
    "length" NUMBER(10,2) NOT NULL,
    "beam" NUMBER(10,2) NOT NULL,
    "draft" NUMBER(10,2) NOT NULL,
    "max_depth" NUMBER(10,2) NOT NULL,
    "max_speed" NUMBER(10,2) NOT NULL,
    "propulsion_type" VARCHAR2(100 CHAR) NOT NULL,
    "crew_capacity" NUMBER NOT NULL,
    "torpedo_count" NUMBER,
    "missile_count" NUMBER,
    "sonar_system" VARCHAR2(100 CHAR) NOT NULL,
    "status" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("submarine_id")
);

INSERT INTO "crew" VALUES (1, 'John', 'Smith', 'Male', TO_DATE('1980-05-15', 'YYYY-MM-DD'), 'United States', 'Captain', 'Command', 'CAP123456', 20, '+1-555-1234567', 'john.smith@example.com', '123 Main St, New York, USA', 1, 'Active', TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (2, 'Maria', 'Garcia', 'Female', TO_DATE('1985-08-20', 'YYYY-MM-DD'), 'Spain', 'First Officer', 'Navigation', 'FO123456', 15, '+34-555-987654', 'maria.garcia@example.com', '456 Calle Mayor, Madrid, Spain', 2, 'Active', TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (3, 'Li', 'Wei', 'Male', TO_DATE('1990-03-10', 'YYYY-MM-DD'), 'China', 'Chief Engineer', 'Propulsion', 'CE123456', 10, '+86-13800138000', 'li.wei@example.com', '789 Beijing Road, Shanghai, China', 3, 'Active', TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (4, 'Anna', 'Müller', 'Female', TO_DATE('1988-11-25', 'YYYY-MM-DD'), 'Germany', 'Sonar Operator', 'Sonar Systems', 'SO123456', 8, '+49-555-123456', 'anna.muller@example.com', '101 Berliner Str, Berlin, Germany', 4, 'Active', TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (5, 'James', 'Brown', 'Male', TO_DATE('1995-07-05', 'YYYY-MM-DD'), 'United Kingdom', 'Weapons Officer', 'Torpedo Systems', 'WO123456', 5, '+44-555-123456', 'james.brown@example.com', '202 Oxford St, London, UK', 5, 'On Leave', TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:22', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (6, 'Robert', 'Johnson', 'Male', TO_DATE('1960-04-12', 'YYYY-MM-DD'), 'USA', 'Engineer', 'Mechanical', 'LIC600001', 30, '+1-555-600001', 'robert.johnson@example.com', '12 Ocean Ave, Seattle, USA', NULL, 'Active', TO_TIMESTAMP('2025-01-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (7, 'Alice', 'King', 'Female', TO_DATE('2010-05-20', 'YYYY-MM-DD'), 'Canada', 'Technician', 'Electrical', 'LIC700001', 20, '+1-555-700001', 'alice.king@example.com', '45 Maple St, Toronto, Canada', NULL, 'Active', TO_TIMESTAMP('2025-01-01 10:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 10:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (8, 'Michael', 'Davis', 'Male', TO_DATE('1980-02-18', 'YYYY-MM-DD'), 'USA', 'Navigator', 'Navigation', 'LIC800001', 10, '+1-555-800001', 'michael.davis@example.com', '789 Lake Rd, Chicago, USA', NULL, 'Inactive', TO_TIMESTAMP('2025-01-01 10:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 10:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (9, 'Tom', 'Young', 'Male', TO_DATE('2018-01-15', 'YYYY-MM-DD'), 'USA', 'Engineer', 'Mechanical Systems', 'LIC900001', 5, '+1-555-900001', 'tom.young@example.com', '100 Marine Dr, San Diego, USA', 1, 'Active', TO_TIMESTAMP('2025-01-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (1, 1, 'Routine', TO_DATE('2023-09-01', 'YYYY-MM-DD'), TO_CLOB('Regular maintenance and inspection'), 'Pass', 'Pass', 'Pass', 'Pass', 50000.00, TO_CLOB('Routine check completed'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (2, 2, 'Emergency', TO_DATE('2023-09-15', 'YYYY-MM-DD'), TO_CLOB('Repair of propulsion system'), 'Pass', 'Pass', 'Pass', 'Fail', 150000.00, TO_CLOB('Emergency repair needed'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (3, 3, 'Upgrade', TO_DATE('2023-09-20', 'YYYY-MM-DD'), TO_CLOB('Installation of new sonar system'), 'Pass', 'Pass', 'Pass', 'Pass', 200000.00, TO_CLOB('Upgrade completed'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (4, 4, 'Routine', TO_DATE('2023-09-25', 'YYYY-MM-DD'), TO_CLOB('Hull cleaning and inspection'), 'Pass', 'Pass', 'Pass', 'Pass', 30000.00, TO_CLOB('Routine maintenance'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (5, 5, 'Emergency', TO_DATE('2023-09-30', 'YYYY-MM-DD'), TO_CLOB('Replacement of damaged torpedo tubes'), 'Pass', 'Pass', 'Pass', 'Pass', 100000.00, TO_CLOB('Emergency repair completed'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (6, 1, 'Upgrade', TO_DATE('2024-01-01', 'YYYY-MM-DD'), TO_CLOB('Major reactor overhaul and system upgrades'), 'Pass', 'Pass', 'Pass', 'Pass', 3000000.00, TO_CLOB('High-cost upgrade for reactor and control systems'), TO_TIMESTAMP('2025-01-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (1, 1, 'Combat', TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-05 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Pacific Ocean', TO_CLOB('Patrol and deterrence'), 300.00, 30.00, 'Passive', 'Completed', TO_CLOB('Successful patrol'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (2, 2, 'Surveillance', TO_TIMESTAMP('2023-10-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'North Atlantic', TO_CLOB('Monitor enemy activity'), 200.00, 20.00, 'Active', 'In Progress', TO_CLOB('Ongoing surveillance'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (3, 3, 'Research', TO_TIMESTAMP('2023-10-03 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-20 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Arctic Ocean', TO_CLOB('Study marine life'), 1000.00, 100.00, 'None', 'Planned', TO_CLOB('Research mission'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (4, 4, 'Training', TO_TIMESTAMP('2023-10-04 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-12 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Mediterranean Sea', TO_CLOB('Crew training exercises'), 150.00, 15.00, 'Passive', 'Completed', TO_CLOB('Training completed'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (5, 5, 'Combat', TO_TIMESTAMP('2023-10-05 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-18 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Indian Ocean', TO_CLOB('Search and destroy'), 400.00, 40.00, 'Active', 'Planned', TO_CLOB('High-risk mission'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:38:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (6, 1, 'Combat', TO_TIMESTAMP('2024-02-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-10 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'South China Sea', TO_CLOB('Deep pressure endurance test'), 10.00, 200.00, 'Active', 'Planned', TO_CLOB('High-pressure scenario'), TO_TIMESTAMP('2025-01-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (7, 2, 'Training', TO_TIMESTAMP('2024-03-05 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-12 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Baltic Sea', TO_CLOB('Extreme depth training'), 5.00, 120.00, 'Passive', 'In Progress', TO_CLOB('Pressure endurance training'), TO_TIMESTAMP('2025-01-02 10:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-02 10:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "mission" VALUES (8, 3, 'Surveillance', TO_TIMESTAMP('2024-04-01 06:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-10 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Norwegian Sea', TO_CLOB('Active sonar trials with inactive submarine'), 300.00, 20.00, 'Active', 'Completed', TO_CLOB('Active sonar tests on inactive-status submarine'), TO_TIMESTAMP('2025-01-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "submarine" VALUES (1, 'USS Virginia', 'Attack', TO_DATE('2004-10-23', 'YYYY-MM-DD'), 7800.00, 115.00, 10.00, 9.80, 500.00, 25.00, 'Nuclear', 135, 12, NULL, 'AN/BQQ-10', 'Active', TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "submarine" VALUES (2, 'HMS Vanguard', 'Ballistic', TO_DATE('1993-08-14', 'YYYY-MM-DD'), 15900.00, 149.90, 12.80, 12.00, 400.00, 25.00, 'Nuclear', 135, NULL, 16, 'Sonar 2076', 'Active', TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "submarine" VALUES (3, 'Kursk', 'Cruise', TO_DATE('1994-12-30', 'YYYY-MM-DD'), 14700.00, 154.00, 18.20, 9.00, 500.00, 28.00, 'Nuclear', 107, 24, NULL, 'MGK-500', 'Inactive', TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "submarine" VALUES (4, 'Alvin', 'Research', TO_DATE('1964-06-05', 'YYYY-MM-DD'), 17.00, 7.10, 2.60, 2.30, 4500.00, 2.00, 'Electric', 3, NULL, NULL, 'Sonar Imaging', 'Active', TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "submarine" VALUES (5, 'Type 212A', 'Attack', TO_DATE('2005-10-19', 'YYYY-MM-DD'), 1830.00, 56.00, 7.00, 6.00, 700.00, 20.00, 'Fuel Cell', 27, 6, NULL, 'DBQS-40', 'Active', TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:37:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "submarine" VALUES (6, 'Leviathan X', 'Attack', TO_DATE('2020-05-20', 'YYYY-MM-DD'), 950000.00, 200.00, 25.00, 20.00, 900.00, 35.00, 'Nuclear', 160, 20, 12, 'Advanced Sonar X', 'Active', TO_TIMESTAMP('2025-01-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'));
