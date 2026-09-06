CREATE TABLE "addresses" (
    "address_id" NUMBER NOT NULL,
    "line_1_number_building" VARCHAR2(80 CHAR),
    "city" VARCHAR2(50 CHAR),
    "zip_postcode" VARCHAR2(20 CHAR),
    "state_province_county" VARCHAR2(50 CHAR),
    "country" VARCHAR2(50 CHAR),
    PRIMARY KEY ("address_id")
);

CREATE TABLE "customers" (
    "customer_id" NUMBER NOT NULL,
    "given_name" VARCHAR2(50 CHAR),
    "surname" VARCHAR2(50 CHAR),
    "address_id" NUMBER,
    PRIMARY KEY ("customer_id")
);

CREATE TABLE "lessons" (
    "lesson_id" NUMBER NOT NULL,
    "customer_id" NUMBER,
    "lesson_status_code" VARCHAR2(20 CHAR),
    "staff_id" NUMBER,
    "vehicle_id" NUMBER,
    "lesson_date" TIMESTAMP,
    "lesson_time" TIMESTAMP,
    "price" BINARY_DOUBLE,
    PRIMARY KEY ("lesson_id")
);

CREATE TABLE "staffs" (
    "staff_id" NUMBER NOT NULL,
    "staff_name" VARCHAR2(50 CHAR),
    "role" VARCHAR2(30 CHAR),
    PRIMARY KEY ("staff_id")
);

CREATE TABLE "vehicles" (
    "vehicle_id" NUMBER NOT NULL,
    "vehicle_details" VARCHAR2(100 CHAR),
    PRIMARY KEY ("vehicle_id")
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

INSERT INTO "addresses" VALUES (1, '123 Main St Apt 4', 'Springfield', '12345', 'Some County', 'USA');

INSERT INTO "addresses" VALUES (2, '456 Elm St', 'Shelbyville', '67890', 'Other County', 'USA');

INSERT INTO "addresses" VALUES (3, '789 Oak Blvd', 'Capital City', '54321', 'Capital County', 'USA');

INSERT INTO "customers" VALUES (1, 'John', 'Doe', 1);

INSERT INTO "customers" VALUES (2, 'Jane', 'Smith', 2);

INSERT INTO "customers" VALUES (3, 'Alice', 'Johnson', 3);

INSERT INTO "customers" VALUES (8, 'Bob', 'Brown', 1);

INSERT INTO "lessons" VALUES (1, 1, 'scheduled', 1, 1, TO_TIMESTAMP('2025-05-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-05-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 50);

INSERT INTO "lessons" VALUES (2, 2, 'completed', 2, 2, TO_TIMESTAMP('2025-05-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-05-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60);

INSERT INTO "lessons" VALUES (3, 3, 'cancelled', 1, 3, TO_TIMESTAMP('2025-05-03 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-05-03 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 0);

INSERT INTO "lessons" VALUES (4, 8, 'pending', 3, 2, TO_TIMESTAMP('2025-05-04 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-05-04 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 75);

INSERT INTO "staffs" VALUES (1, 'Instructor A', 'Instructor');

INSERT INTO "staffs" VALUES (2, 'Instructor B', 'Instructor');

INSERT INTO "staffs" VALUES (3, 'Coordinator', 'Coordinator');

INSERT INTO "vehicles" VALUES (1, 'Car');

INSERT INTO "vehicles" VALUES (2, 'Motorcycle');

INSERT INTO "vehicles" VALUES (3, 'Truck');
