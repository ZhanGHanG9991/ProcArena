CREATE TABLE "crew" (
    "crew_id" NUMBER NOT NULL,
    "first_name" VARCHAR2(50 CHAR) NOT NULL,
    "last_name" VARCHAR2(50 CHAR) NOT NULL,
    "gender" VARCHAR2(255 CHAR) NOT NULL,
    "date_of_birth" DATE NOT NULL,
    "nationality" VARCHAR2(100 CHAR) NOT NULL,
    "passport_number" VARCHAR2(50 CHAR) NOT NULL,
    "ranks" VARCHAR2(50 CHAR) NOT NULL,
    "license_number" VARCHAR2(50 CHAR) NOT NULL,
    "experience_years" NUMBER NOT NULL,
    "contact_number" VARCHAR2(20 CHAR) NOT NULL,
    "email" VARCHAR2(100 CHAR),
    "address" VARCHAR2(255 CHAR) NOT NULL,
    "ship_id" NUMBER,
    "status" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("crew_id")
);

CREATE TABLE "port" (
    "port_id" NUMBER NOT NULL,
    "port_name" VARCHAR2(100 CHAR) NOT NULL,
    "country" VARCHAR2(100 CHAR) NOT NULL,
    "city" VARCHAR2(100 CHAR) NOT NULL,
    "latitude" NUMBER(9,6) NOT NULL,
    "longitude" NUMBER(9,6) NOT NULL,
    "port_type" VARCHAR2(255 CHAR) NOT NULL,
    "berth_capacity" NUMBER NOT NULL,
    "max_draft" NUMBER(10,2) NOT NULL,
    "contact_number" VARCHAR2(20 CHAR) NOT NULL,
    "email" VARCHAR2(100 CHAR),
    "website" VARCHAR2(255 CHAR),
    "status" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("port_id")
);

CREATE TABLE "ship" (
    "ship_id" NUMBER NOT NULL,
    "ship_name" VARCHAR2(100 CHAR) NOT NULL,
    "ship_type" VARCHAR2(50 CHAR) NOT NULL,
    "imo_number" VARCHAR2(20 CHAR) NOT NULL,
    "flag_country" VARCHAR2(100 CHAR) NOT NULL,
    "build_date" DATE NOT NULL,
    "gross_tonnage" NUMBER(10,2) NOT NULL,
    "net_tonnage" NUMBER(10,2) NOT NULL,
    "length" NUMBER(10,2) NOT NULL,
    "width" NUMBER(10,2) NOT NULL,
    "draft" NUMBER(10,2) NOT NULL,
    "engine_power" NUMBER(10,2) NOT NULL,
    "max_speed" NUMBER(10,2) NOT NULL,
    "crew_capacity" NUMBER NOT NULL,
    "passenger_capacity" NUMBER,
    "status" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("ship_id")
);

CREATE TABLE "voyage_plan" (
    "voyage_id" NUMBER NOT NULL,
    "ship_id" NUMBER NOT NULL,
    "departure_port_id" NUMBER NOT NULL,
    "arrival_port_id" NUMBER NOT NULL,
    "departure_time" TIMESTAMP NOT NULL,
    "arrival_time" TIMESTAMP NOT NULL,
    "cargo_type" VARCHAR2(100 CHAR),
    "cargo_weight" NUMBER(10,2),
    "passenger_count" NUMBER,
    "voyage_status" VARCHAR2(255 CHAR) NOT NULL,
    "notes" CLOB,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("voyage_id")
);

INSERT INTO "crew" VALUES (1, 'John', 'Smith', 'Male', TO_DATE('1980-05-15', 'YYYY-MM-DD'), 'United States', 'US12345678', 'Captain', 'CAP123456', 20, '+1-555-1234567', 'john.smith@example.com', '123 Main St, New York, USA', 1, 'Active', TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (2, 'Maria', 'Garcia', 'Female', TO_DATE('1985-08-20', 'YYYY-MM-DD'), 'Spain', 'ES87654321', 'First Officer', 'FO123456', 15, '+34-555-987654', 'maria.garcia@example.com', '456 Calle Mayor, Madrid, Spain', 2, 'Active', TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (3, 'Li', 'Wei', 'Male', TO_DATE('1990-03-10', 'YYYY-MM-DD'), 'China', 'CN12345678', 'Chief Engineer', 'CE123456', 10, '+86-13800138000', 'li.wei@example.com', '789 Beijing Road, Shanghai, China', 3, 'Active', TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (4, 'Anna', 'Müller', 'Female', TO_DATE('1988-11-25', 'YYYY-MM-DD'), 'Germany', 'DE98765432', 'Second Officer', 'SO123456', 8, '+49-555-123456', 'anna.muller@example.com', '101 Berliner Str, Berlin, Germany', 4, 'Active', TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (5, 'James', 'Brown', 'Male', TO_DATE('1995-07-05', 'YYYY-MM-DD'), 'United Kingdom', 'GB12345678', 'Deck Cadet', 'DC123456', 3, '+44-555-123456', 'james.brown@example.com', '202 Oxford St, London, UK', 5, 'On Leave', TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:13', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (10, 'David', 'Walker', 'Male', TO_DATE('1985-04-15', 'YYYY-MM-DD'), 'Canada', 'CA12345678', 'Able Seaman', 'AS123456', 10, '+1-555-7778888', 'david.walker@example.com', '500 Ocean Ave, Vancouver, Canada', 9999, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (200, 'Alice', 'Morgan', 'Female', TO_DATE('1987-03-15', 'YYYY-MM-DD'), 'United Kingdom', 'UK20000001', 'Captain', 'CAP200001', 15, '+44-20-7000001', 'alice.morgan@example.com
', '1 Harbor St, London, UK', 99901, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (201, 'Brian', 'Lopez', 'Male', TO_DATE('1990-07-21', 'YYYY-MM-DD'), 'Spain', 'ES20000002', 'First Mate', 'FM200002', 10, '+34-91-7000002', 'brian.lopez@example.com
', '2 Dock Rd, Madrid, Spain', 99902, 'Active', TO_TIMESTAMP('2025-02-01 12:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "crew" VALUES (202, 'Chen', 'Hao', 'Male', TO_DATE('1985-11-30', 'YYYY-MM-DD'), 'China', 'CN20000003', 'Engineer', 'ENG200003', 12, '+86-21-7000003', 'chen.hao@example.com
', '3 Port Ave, Shanghai, China', 99903, 'Active', TO_TIMESTAMP('2025-02-01 12:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (1, 'Port of Shanghai', 'China', 'Shanghai', 31.230416, 121.473701, 'Commercial', 200, 15.00, '+86-21-12345678', 'info@shanghaiport.com', 'https://www.shanghaiport.com', 'Operational', TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (2, 'Port of Rotterdam', 'Netherlands', 'Rotterdam', 51.922500, 4.479167, 'Commercial', 150, 24.00, '+31-10-1234567', 'info@rotterdamport.com', 'https://www.rotterdamport.com', 'Operational', TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (3, 'Port of Singapore', 'Singapore', 'Singapore', 1.290270, 103.851959, 'Commercial', 250, 18.00, '+65-12345678', 'info@singaporeport.com', 'https://www.singaporeport.com', 'Operational', TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (4, 'Port of Los Angeles', 'United States', 'Los Angeles', 33.716677, -118.272369, 'Commercial', 100, 16.00, '+1-555-1234567', 'info@laport.com', 'https://www.laport.com', 'Operational', TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (5, 'Port of Sydney', 'Australia', 'Sydney', -33.858667, 151.214000, 'Recreational', 50, 12.00, '+61-2-12345678', 'info@sydneyport.com', 'https://www.sydneyport.com', 'Operational', TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (11, 'Port of Global Hub', 'United Arab Emirates', 'Dubai', 25.255000, 55.308000, 'Commercial', 120, 18.00, '+971-4-0000001', 'info@globalhubport.ae
', 'https://www.globalhubport.ae
', 'Operational', TO_TIMESTAMP('2025-02-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (12, 'Port of Global Hub', 'United Arab Emirates', 'Dubai', 25.255000, 55.308000, 'Commercial', 120, 18.00, '+971-4-0000001', 'info@globalhubport.ae
', 'https://www.globalhubport.ae
', 'Operational', TO_TIMESTAMP('2025-02-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (200, 'Port of Valencia', 'Spain', 'Valencia', 39.469750, -0.377390, 'Commercial', 80, 16.00, '+34-96-7000001', 'info@valenciaport.com
', 'https://www.valenciaport.com
', 'Operational', TO_TIMESTAMP('2025-02-01 12:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (201, 'Port of Honolulu', 'United States', 'Honolulu', 21.306944, -157.858333, 'Recreational', 40, 10.50, '+1-808-7000002', 'info@honoluluport.com
', 'https://www.honoluluport.com
', 'Operational', TO_TIMESTAMP('2025-02-01 12:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:20:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (300, 'Port of Reykjavik', 'Iceland', 'Reykjavik', 64.146600, -21.942600, 'Commercial', 20, 11.00, '+354-555-3000', 'info@reykjavikport.is
', 'https://www.reykjavikport.is
', 'Operational', TO_TIMESTAMP('2025-02-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (301, 'Port of Bergen', 'Norway', 'Bergen', 60.391300, 5.322100, 'Recreational', 30, 12.50, '+47-55-300001', 'info@bergenport.no
', 'https://www.bergenport.no
', 'Operational', TO_TIMESTAMP('2025-02-01 13:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 13:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (400, 'Port of Test Harbor', 'Testland', 'Test City', 10.000000, 20.000000, 'Commercial', 50, 15.00, '+1-000-0000000', 'info@testharbor.com', 'https://www.testharbor.com', 'Operational', TO_TIMESTAMP('2025-02-01 14:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 14:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (500, 'Port of Deep Harbor', 'International Waters', 'Deep Harbor City', 0.000000, 0.000000, 'Commercial', 100, 1000.00, '+1-000-0000001', 'info@deepharborport.com
', 'https://www.deepharborport.com
', 'Operational', TO_TIMESTAMP('2025-02-01 15:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 15:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (501, 'Port of Deep Harbor', 'International Waters', 'Deep Harbor City', 0.000000, 0.000000, 'Commercial', 100, 1000.00, '+1-000-0000001', 'info@deepharborport.com
', 'https://www.deepharborport.com
', 'Operational', TO_TIMESTAMP('2025-02-01 15:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 15:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "port" VALUES (600, 'Port of Ultra Deep', 'International Waters', 'Deep Ocean City', 0.000000, 0.000000, 'Commercial', 200, 1000.00, '+1-000-6000000', 'info@ultradeepport.com', 'https://www.ultradeepport.com', 'Operational', TO_TIMESTAMP('2025-02-02 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (1, 'Ever Given', 'Container Ship', '9811000', 'Panama', TO_DATE('2018-05-25', 'YYYY-MM-DD'), 220940.00, 99999.00, 399.94, 58.80, 16.02, 59500.00, 22.80, 25, NULL, 'Active', TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (2, 'Queen Mary 2', 'Passenger Ship', '9241061', 'Bermuda', TO_DATE('2003-12-26', 'YYYY-MM-DD'), 148528.00, 76000.00, 345.03, 41.00, 10.00, 86400.00, 30.00, 1253, 2620, 'Active', TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (3, 'Polar Star', 'Icebreaker', '7382902', 'United States', TO_DATE('1976-01-01', 'YYYY-MM-DD'), 13000.00, 3900.00, 122.00, 25.00, 9.10, 60000.00, 18.00, 150, NULL, 'Active', TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (4, 'Blue Marlin', 'Semi-Submersible', '9229825', 'Norway', TO_DATE('2000-01-01', 'YYYY-MM-DD'), 76403.00, 22832.00, 217.00, 42.00, 13.30, 12640.00, 14.50, 60, NULL, 'Active', TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (5, 'Costa Concordia', 'Cruise Ship', '9320544', 'Italy', TO_DATE('2005-07-02', 'YYYY-MM-DD'), 114147.00, 85666.00, 290.20, 35.50, 8.20, 75600.00, 23.00, 1100, 3780, 'Inactive', TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:31:58', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (6, 'Atlantic Voyager', 'Bulk Carrier', '9900001', 'Liberia', TO_DATE('2012-01-01', 'YYYY-MM-DD'), 50000.00, 30000.00, 250.00, 40.00, 10.50, 20000.00, 14.00, 30, NULL, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (7, 'Global Titan', 'Mega Carrier', '9900002', 'Malta', TO_DATE('2018-08-08', 'YYYY-MM-DD'), 1000000.00, 600000.00, 1000.00, 200.00, 25.00, 50000.00, 16.00, 80, NULL, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (10, 'Atlantic Voyager', 'Bulk Carrier', '9901001', 'Liberia', TO_DATE('2012-01-01', 'YYYY-MM-DD'), 50000.00, 30000.00, 250.00, 40.00, 10.50, 20000.00, 14.00, 30, NULL, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (11, 'Global Titan', 'Mega Carrier', '9901002', 'Malta', TO_DATE('2018-08-08', 'YYYY-MM-DD'), 1000000.00, 600000.00, 1000.00, 200.00, 25.00, 50000.00, 16.00, 80, NULL, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (12, 'Global Titan', 'Mega Carrier', '9901002', 'Malta', TO_DATE('2018-08-08', 'YYYY-MM-DD'), 1000000.00, 600000.00, 1000.00, 200.00, 25.00, 50000.00, 16.00, 80, NULL, 'Active', TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (300, 'Ocean Cargo One', 'Cargo', '9903001', 'Panama', TO_DATE('2015-06-01', 'YYYY-MM-DD'), 50000.00, 30000.00, 260.00, 40.00, 11.00, 22000.00, 15.00, 25, NULL, 'Active', TO_TIMESTAMP('2025-02-01 13:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 13:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (301, 'Sea Passenger One', 'Passenger', '9903002', 'Bahamas', TO_DATE('2012-04-10', 'YYYY-MM-DD'), 40000.00, 20000.00, 220.00, 32.00, 8.50, 25000.00, 21.00, 900, 2500, 'Active', TO_TIMESTAMP('2025-02-01 13:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 13:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (302, 'North Fishing One', 'Fishing', '9903003', 'Iceland', TO_DATE('2018-09-09', 'YYYY-MM-DD'), 15000.00, 7000.00, 110.00, 20.00, 7.00, 8000.00, 13.00, 40, NULL, 'Active', TO_TIMESTAMP('2025-02-01 13:20:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 13:20:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (303, 'Guardian Military One', 'Military', '9903004', 'United States', TO_DATE('2020-01-01', 'YYYY-MM-DD'), 60000.00, 35000.00, 180.00, 28.00, 9.50, 30000.00, 24.00, 150, NULL, 'Active', TO_TIMESTAMP('2025-02-01 13:25:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 13:25:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (400, 'Test Buoyancy', 'Cargo', '9990400', 'Testland', TO_DATE('2015-01-01', 'YYYY-MM-DD'), 50000.00, 30000.00, 250.00, 40.00, 10.00, 20000.00, 15.00, 30, NULL, 'Active', TO_TIMESTAMP('2025-02-01 14:15:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 14:15:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (501, 'High Load Express', 'Cargo', '9990500', 'Panama', TO_DATE('2016-05-01', 'YYYY-MM-DD'), 50000.00, 30000.00, 260.00, 40.00, 11.00, 20000.00, 10.00, 30, NULL, 'Active', TO_TIMESTAMP('2025-02-01 15:10:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 15:10:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (900, 'Speed Test Vessel', 'Cargo', '9990900', 'Panama', TO_DATE('2020-01-01', 'YYYY-MM-DD'), 30000.00, 15000.00, 200.00, 32.00, 9.00, 30000.00, 20.00, 25, NULL, 'Active', TO_TIMESTAMP('2025-02-01 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 16:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (7000, 'Million Cargo Vessel', 'Cargo', '9997000', 'Panama', TO_DATE('2018-06-01', 'YYYY-MM-DD'), 250000.00, 120000.00, 300.00, 45.00, 12.00, 40000.00, 16.00, 35, NULL, 'Active', TO_TIMESTAMP('2025-02-02 12:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 12:30:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (9100, 'Heavy Load Carrier', 'Cargo', '9999100', 'Liberia', TO_DATE('2019-01-01', 'YYYY-MM-DD'), 100000.00, 60000.00, 250.00, 40.00, 12.00, 20000.00, 14.00, 30, NULL, 'Active', TO_TIMESTAMP('2025-02-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "ship" VALUES (9200, 'Speed Limit Test', 'Cargo', '9999200', 'Panama', TO_DATE('2020-01-01', 'YYYY-MM-DD'), 30000.00, 15000.00, 200.00, 32.00, 9.00, 25000.00, 1.00, 25, NULL, 'Active', TO_TIMESTAMP('2025-02-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 11:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (1, 1, 1, 2, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-15 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Containers', 50000.00, NULL, 'Scheduled', TO_CLOB('Regular cargo voyage'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (2, 2, 3, 4, TO_TIMESTAMP('2023-10-02 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, 2000, 'Scheduled', TO_CLOB('Passenger cruise'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (3, 3, 2, 5, TO_TIMESTAMP('2023-10-03 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-20 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Oil', 100000.00, NULL, 'Scheduled', TO_CLOB('Oil transport'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (4, 4, 4, 1, TO_TIMESTAMP('2023-10-04 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-12 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Heavy Machinery', 30000.00, NULL, 'Scheduled', TO_CLOB('Special cargo'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (5, 5, 5, 3, TO_TIMESTAMP('2023-10-05 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-18 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, 1500, 'Scheduled', TO_CLOB('Passenger cruise'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:33:41', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (6, 6, 1, 2, TO_TIMESTAMP('2025-03-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-03-20 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Metal Ore', 1000000.00, NULL, 'Scheduled', TO_CLOB('Heavy cargo transport'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (10, 11, 1, 2, TO_TIMESTAMP('2025-03-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-03-20 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Bulk Cargo', 1000000.00, NULL, 'Scheduled', TO_CLOB('Long haul heavy cargo voyage'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (1000, 9000, 1, 2, TO_TIMESTAMP('2025-04-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-04-10 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Heavy', 500000.00, NULL, 'Scheduled', TO_CLOB('Orphan ship for query tests'), TO_TIMESTAMP('2025-02-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (2000, 900, 1, 2, TO_TIMESTAMP('2025-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 00:00:01', 'YYYY-MM-DD HH24:MI:SS'), 'Containers', 500000.00, NULL, 'Scheduled', TO_CLOB('High average speed test voyage'), TO_TIMESTAMP('2025-02-01 16:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-01 16:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (7000, 7000, 1, 2, TO_TIMESTAMP('2025-04-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-04-20 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Bulk Cargo', 1000000.00, NULL, 'Scheduled', TO_CLOB('Large-scale heavy cargo test'), TO_TIMESTAMP('2025-02-02 12:35:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 12:35:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (9100, 9100, 1, 2, TO_TIMESTAMP('2025-03-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-03-10 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Bulk Cargo', 90000.00, 0, 'Scheduled', TO_CLOB('Over 80 percent tonnage test'), TO_TIMESTAMP('2025-02-02 10:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 10:05:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "voyage_plan" VALUES (9200, 9200, 1, 2, TO_TIMESTAMP('2025-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 00:00:01', 'YYYY-MM-DD HH24:MI:SS'), 'Containers', 50000.00, 100, 'Scheduled', TO_CLOB('High average speed test for > 90 percent of max speed'), TO_TIMESTAMP('2025-02-02 11:05:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-02-02 11:05:00', 'YYYY-MM-DD HH24:MI:SS'));
