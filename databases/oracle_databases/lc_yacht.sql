CREATE TABLE "carbon_emissions" (
    "id" NUMBER NOT NULL,
    "emission_factor" NUMBER(10,2),
    "annual_emissions_tonnes" NUMBER(10,2),
    PRIMARY KEY ("id")
);

CREATE TABLE "charters" (
    "charter_id" NUMBER NOT NULL,
    "yacht_id" NUMBER NOT NULL,
    "customer_id" NUMBER NOT NULL,
    "start_date" DATE NOT NULL,
    "end_date" DATE NOT NULL,
    "total_cost" NUMBER(15,2) NOT NULL,
    "deposit" NUMBER(15,2) NOT NULL,
    "payment_status" VARCHAR2(255 CHAR) NOT NULL,
    "charter_type" VARCHAR2(255 CHAR) NOT NULL,
    "passenger_count" NUMBER NOT NULL,
    "additional_services" CLOB,
    "insurance_coverage" VARCHAR2(255 CHAR) NOT NULL,
    "cancellation_policy" VARCHAR2(255 CHAR) NOT NULL,
    "special_requests" CLOB,
    "charter_agreement" CLOB,
    "check_in_status" VARCHAR2(255 CHAR) NOT NULL,
    "check_out_status" VARCHAR2(255 CHAR) NOT NULL,
    "payment_method" VARCHAR2(255 CHAR),
    "discount_applied" NUMBER(15,2),
    "cancellation_reason" CLOB,
    PRIMARY KEY ("charter_id")
);

CREATE TABLE "crew" (
    "crew_id" NUMBER NOT NULL,
    "yacht_id" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "role" VARCHAR2(255 CHAR) NOT NULL,
    "nationality" VARCHAR2(50 CHAR) NOT NULL,
    "date_of_birth" DATE NOT NULL,
    "experience_years" NUMBER NOT NULL,
    "certification" VARCHAR2(100 CHAR),
    "salary" NUMBER(10,2) NOT NULL,
    "contract_start_date" DATE NOT NULL,
    "contract_end_date" DATE,
    "emergency_contact_name" VARCHAR2(100 CHAR),
    "emergency_contact_phone" VARCHAR2(20 CHAR),
    "medical_conditions" CLOB,
    "training_completed" CLOB,
    "passport_number" VARCHAR2(255 CHAR),
    "languages_spoken" CLOB,
    "last_training_date" DATE,
    PRIMARY KEY ("crew_id")
);

CREATE TABLE "customers" (
    "customer_id" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "email" VARCHAR2(100 CHAR),
    "phone" VARCHAR2(20 CHAR),
    "address" VARCHAR2(255 CHAR),
    "city" VARCHAR2(100 CHAR),
    "state" VARCHAR2(100 CHAR),
    "country" VARCHAR2(100 CHAR),
    "postal_code" VARCHAR2(20 CHAR),
    "registration_date" DATE,
    "customer_type" VARCHAR2(255 CHAR) NOT NULL,
    "company_name" VARCHAR2(255 CHAR),
    "preferred_contact_method" VARCHAR2(255 CHAR) DEFAULT 'Email',
    "loyalty_points" NUMBER DEFAULT '0',
    PRIMARY KEY ("customer_id")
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

CREATE TABLE "performance_metrics" (
    "performance_id" NUMBER NOT NULL,
    "yacht_id" NUMBER NOT NULL,
    "fuel_efficiency" NUMBER(6,2) NOT NULL,
    "range" NUMBER(8,2) NOT NULL,
    "acceleration" NUMBER(5,2) NOT NULL,
    "deceleration" NUMBER(5,2) NOT NULL,
    "turning_radius" NUMBER(6,2) NOT NULL,
    "stability_index" NUMBER(5,2) NOT NULL,
    "noise_level" NUMBER(5,2) NOT NULL,
    "wave_handling" NUMBER(5,2) NOT NULL,
    "draft" NUMBER(5,2) NOT NULL,
    "kinetic_energy" NUMBER(10,2),
    "potential_energy" NUMBER(10,2),
    "moment_of_inertia" NUMBER(10,2),
    "test_date" DATE,
    "tested_by" VARCHAR2(255 CHAR),
    "comments" CLOB,
    PRIMARY KEY ("performance_id")
);

CREATE TABLE "voyages" (
    "voyage_id" NUMBER NOT NULL,
    "yacht_id" NUMBER NOT NULL,
    "departure_port" VARCHAR2(100 CHAR) NOT NULL,
    "destination_port" VARCHAR2(100 CHAR) NOT NULL,
    "departure_date" TIMESTAMP NOT NULL,
    "arrival_date" TIMESTAMP,
    "distance" NUMBER(8,2) NOT NULL,
    "fuel_consumed" NUMBER(8,2) NOT NULL,
    "weather_conditions" VARCHAR2(255 CHAR),
    "notes" CLOB,
    "average_speed" NUMBER(6,2),
    "total_energy_consumed" NUMBER(10,2),
    "wave_height" NUMBER(5,2),
    "wind_speed" NUMBER(5,2),
    "captain_id" NUMBER,
    "total_passengers" NUMBER,
    "fuel_efficiency" NUMBER(10,2),
    "trip_type" VARCHAR2(255 CHAR) DEFAULT 'Leisure',
    PRIMARY KEY ("voyage_id")
);

CREATE TABLE "yachts" (
    "yacht_id" NUMBER NOT NULL,
    "manufacturer_id" NUMBER NOT NULL,
    "model" VARCHAR2(100 CHAR) NOT NULL,
    "year" NUMBER NOT NULL,
    "length" NUMBER(8,2) NOT NULL,
    "width" NUMBER(8,2) NOT NULL,
    "weight" NUMBER(10,2) NOT NULL,
    "hull_material" VARCHAR2(50 CHAR) NOT NULL,
    "engine_type" VARCHAR2(255 CHAR) NOT NULL,
    "engine_power" NUMBER(8,2) NOT NULL,
    "fuel_capacity" NUMBER(8,2) NOT NULL,
    "water_capacity" NUMBER(8,2) NOT NULL,
    "max_speed" NUMBER(6,2) NOT NULL,
    "passenger_capacity" NUMBER NOT NULL,
    "price" NUMBER(15,2) NOT NULL,
    "displacement" NUMBER(10,2) NOT NULL,
    "drag_coefficient" NUMBER(5,2) NOT NULL,
    "hull_speed" NUMBER(6,2) NOT NULL,
    "buoyancy_force" NUMBER(10,2) NOT NULL,
    "center_of_gravity" VARCHAR2(50 CHAR) NOT NULL,
    "last_maintenance_date" DATE,
    "status" VARCHAR2(255 CHAR) DEFAULT 'Available',
    "insurance_policy_number" VARCHAR2(255 CHAR),
    "warranty_expiry_date" DATE,
    PRIMARY KEY ("yacht_id")
);

INSERT INTO "charters" VALUES (1, 1, 1, TO_DATE('2023-10-01', 'YYYY-MM-DD'), TO_DATE('2023-10-07', 'YYYY-MM-DD'), 15000.00, 3000.00, 'Paid', 'Weekly', 8, TO_CLOB('{"Catering": "Yes", "Water Sports": "Yes"}'), 'Premium', 'Moderate', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Completed', 'Pending', 'Credit Card', 500.00, NULL);

INSERT INTO "charters" VALUES (2, 2, 2, TO_DATE('2023-11-15', 'YYYY-MM-DD'), TO_DATE('2023-11-20', 'YYYY-MM-DD'), 12000.00, 2500.00, 'Pending', 'Daily', 6, TO_CLOB('{"Catering": "No", "Water Sports": "Yes"}'), 'Basic', 'Flexible', TO_CLOB('Vegetarian meals'), TO_CLOB('Standard agreement'), 'Pending', 'Pending', 'Bank Transfer', 0.00, TO_CLOB('Change of plans'));

INSERT INTO "charters" VALUES (3, 3, 3, TO_DATE('2023-12-01', 'YYYY-MM-DD'), TO_DATE('2023-12-10', 'YYYY-MM-DD'), 20000.00, 5000.00, 'Paid', 'Monthly', 10, TO_CLOB('{"Catering": "Yes", "Water Sports": "No"}'), 'Full', 'Strict', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Completed', 'Completed', 'Credit Card', 200.00, NULL);

INSERT INTO "charters" VALUES (4, 4, 4, TO_DATE('2024-01-05', 'YYYY-MM-DD'), TO_DATE('2024-01-12', 'YYYY-MM-DD'), 18000.00, 4000.00, 'Paid', 'Weekly', 12, TO_CLOB('{"Catering": "Yes", "Water Sports": "Yes"}'), 'Premium', 'Moderate', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Pending', 'Pending', 'Cash', 0.00, TO_CLOB('Weather conditions'));

INSERT INTO "charters" VALUES (5, 5, 5, TO_DATE('2024-02-14', 'YYYY-MM-DD'), TO_DATE('2024-02-18', 'YYYY-MM-DD'), 9000.00, 2000.00, 'Pending', 'Daily', 4, TO_CLOB('{"Catering": "No", "Water Sports": "No"}'), 'Basic', 'Flexible', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Pending', 'Pending', 'Bank Transfer', 300.00, NULL);

INSERT INTO "charters" VALUES (6, 6, 6, TO_DATE('2024-03-01', 'YYYY-MM-DD'), TO_DATE('2024-03-08', 'YYYY-MM-DD'), 16000.00, 3500.00, 'Paid', 'Weekly', 8, TO_CLOB('{"Catering": "Yes", "Water Sports": "Yes"}'), 'Premium', 'Moderate', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Completed', 'Pending', 'Credit Card', 0.00, TO_CLOB('Personal reasons'));

INSERT INTO "charters" VALUES (7, 7, 7, TO_DATE('2024-04-10', 'YYYY-MM-DD'), TO_DATE('2024-04-15', 'YYYY-MM-DD'), 11000.00, 2200.00, 'Pending', 'Daily', 6, TO_CLOB('{"Catering": "No", "Water Sports": "Yes"}'), 'Basic', 'Flexible', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Pending', 'Pending', 'Cash', 100.00, NULL);

INSERT INTO "charters" VALUES (8, 8, 8, TO_DATE('2024-05-20', 'YYYY-MM-DD'), TO_DATE('2024-05-27', 'YYYY-MM-DD'), 17000.00, 3800.00, 'Paid', 'Weekly', 10, TO_CLOB('{"Catering": "Yes", "Water Sports": "Yes"}'), 'Premium', 'Moderate', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Completed', 'Pending', 'Bank Transfer', 0.00, TO_CLOB('Health issues'));

INSERT INTO "charters" VALUES (9, 9, 9, TO_DATE('2024-06-01', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), 25000.00, 6000.00, 'Paid', 'Monthly', 12, TO_CLOB('{"Catering": "Yes", "Water Sports": "Yes"}'), 'Full', 'Strict', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Pending', 'Pending', 'Credit Card', 400.00, NULL);

INSERT INTO "charters" VALUES (10, 10, 10, TO_DATE('2024-07-05', 'YYYY-MM-DD'), TO_DATE('2024-07-12', 'YYYY-MM-DD'), 19000.00, 4200.00, 'Pending', 'Weekly', 8, TO_CLOB('{"Catering": "Yes", "Water Sports": "No"}'), 'Premium', 'Moderate', TO_CLOB('No special requests'), TO_CLOB('Standard agreement'), 'Pending', 'Pending', 'Cash', 0.00, TO_CLOB('Unforeseen circumstances'));

INSERT INTO "charters" VALUES (11, 1, 1, TO_DATE('2023-06-15', 'YYYY-MM-DD'), TO_DATE('2023-06-22', 'YYYY-MM-DD'), 20000.00, 5000.00, 'Paid', 'Weekly', 8, NULL, 'Basic', 'Flexible', NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL);

INSERT INTO "charters" VALUES (12, 1, 1, TO_DATE('2023-08-10', 'YYYY-MM-DD'), TO_DATE('2023-08-17', 'YYYY-MM-DD'), 25000.00, 6000.00, 'Paid', 'Weekly', 10, NULL, 'Basic', 'Flexible', NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL);

INSERT INTO "charters" VALUES (13, 1, 1, TO_DATE('2022-12-20', 'YYYY-MM-DD'), TO_DATE('2022-12-27', 'YYYY-MM-DD'), 18000.00, 4500.00, 'Paid', 'Weekly', 6, NULL, 'Basic', 'Flexible', NULL, NULL, 'Pending', 'Pending', NULL, NULL, NULL);

INSERT INTO "charters" VALUES (5001, 9, 5, TO_DATE('2024-07-10', 'YYYY-MM-DD'), TO_DATE('2024-07-17', 'YYYY-MM-DD'), 12000.00, 3000.00, 'Paid', 'Weekly', 15, TO_CLOB('{"crew": true, "food": true}'), 'Premium', 'Flexible', TO_CLOB('请准备儿童座椅'), TO_CLOB('standard agreement text'), 'Pending', 'Pending', NULL, NULL, NULL);

INSERT INTO "crew" VALUES (1, 1, 'John Doe', 'Captain', 'American', TO_DATE('1980-05-15', 'YYYY-MM-DD'), 20, 'Master Mariner', 8000.00, TO_DATE('2023-01-01', 'YYYY-MM-DD'), TO_DATE('2025-01-01', 'YYYY-MM-DD'), 'Jane Doe', '+1234567890', TO_CLOB('None'), TO_CLOB('Safety, Navigation'), 'A12345678', TO_CLOB('English, Spanish'), TO_DATE('2023-08-01', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (2, 2, 'Alice Smith', 'Chef', 'British', TO_DATE('1990-08-22', 'YYYY-MM-DD'), 10, 'Culinary Arts', 5000.00, TO_DATE('2023-02-01', 'YYYY-MM-DD'), TO_DATE('2024-02-01', 'YYYY-MM-DD'), 'Bob Smith', '+447700900123', TO_CLOB('None'), TO_CLOB('Food Safety'), 'B87654321', TO_CLOB('French, German'), TO_DATE('2023-07-15', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (3, 3, 'Carlos Gomez', 'First Mate', 'Spanish', TO_DATE('1985-03-10', 'YYYY-MM-DD'), 15, 'Advanced Navigation', 7000.00, TO_DATE('2023-03-01', 'YYYY-MM-DD'), TO_DATE('2025-03-01', 'YYYY-MM-DD'), 'Maria Gomez', '+34911234567', TO_CLOB('None'), TO_CLOB('Safety, Navigation'), 'C112233445', TO_CLOB('Italian, Portuguese'), TO_DATE('2023-06-10', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (4, 4, 'Emma Johnson', 'Engineer', 'Canadian', TO_DATE('1988-11-05', 'YYYY-MM-DD'), 12, 'Marine Engineering', 7500.00, TO_DATE('2023-04-01', 'YYYY-MM-DD'), TO_DATE('2024-04-01', 'YYYY-MM-DD'), 'Michael Johnson', '+16135551234', TO_CLOB('None'), TO_CLOB('Mechanical Systems'), 'D556677889', TO_CLOB('Russian, Chinese'), TO_DATE('2023-05-05', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (5, 5, 'Liam Brown', 'Deckhand', 'Australian', TO_DATE('1995-07-20', 'YYYY-MM-DD'), 5, 'Deck Operations', 4000.00, TO_DATE('2023-05-01', 'YYYY-MM-DD'), TO_DATE('2024-05-01', 'YYYY-MM-DD'), 'Olivia Brown', '+61400123456', TO_CLOB('None'), TO_CLOB('Safety, Deck Maintenance'), 'E998877665', TO_CLOB('Japanese, Korean'), TO_DATE('2023-04-01', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (6, 6, 'Sophia Lee', 'Steward', 'Korean', TO_DATE('1992-09-12', 'YYYY-MM-DD'), 8, 'Hospitality Management', 4500.00, TO_DATE('2023-06-01', 'YYYY-MM-DD'), TO_DATE('2024-06-01', 'YYYY-MM-DD'), 'James Lee', '+821012345678', TO_CLOB('None'), TO_CLOB('Customer Service'), 'F334455667', TO_CLOB('Arabic, Hindi'), TO_DATE('2023-03-15', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (7, 7, 'Mohammed Ali', 'Medical Officer', 'Egyptian', TO_DATE('1983-12-30', 'YYYY-MM-DD'), 18, 'Medical Doctor', 9000.00, TO_DATE('2023-07-01', 'YYYY-MM-DD'), TO_DATE('2025-07-01', 'YYYY-MM-DD'), 'Fatima Ali', '+201002345678', TO_CLOB('None'), TO_CLOB('Emergency Medicine'), 'G778899001', TO_CLOB('Dutch, Swedish'), TO_DATE('2023-02-10', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (8, 8, 'Anna Müller', 'Chef', 'German', TO_DATE('1991-04-25', 'YYYY-MM-DD'), 9, 'Culinary Arts', 5200.00, TO_DATE('2023-08-01', 'YYYY-MM-DD'), TO_DATE('2024-08-01', 'YYYY-MM-DD'), 'Hans Müller', '+4915123456789', TO_CLOB('None'), TO_CLOB('Food Safety'), 'H223344556', TO_CLOB('Greek, Turkish'), TO_DATE('2023-01-05', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (9, 9, 'Yuki Tanaka', 'First Mate', 'Japanese', TO_DATE('1987-06-18', 'YYYY-MM-DD'), 14, 'Advanced Navigation', 7200.00, TO_DATE('2023-09-01', 'YYYY-MM-DD'), TO_DATE('2025-09-01', 'YYYY-MM-DD'), 'Akira Tanaka', '+81312345678', TO_CLOB('None'), TO_CLOB('Safety, Navigation'), 'I667788990', TO_CLOB('Polish, Czech'), TO_DATE('2022-12-01', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (10, 10, 'Maria Silva', 'Engineer', 'Brazilian', TO_DATE('1986-02-14', 'YYYY-MM-DD'), 13, 'Marine Engineering', 7600.00, TO_DATE('2023-10-01', 'YYYY-MM-DD'), TO_DATE('2024-10-01', 'YYYY-MM-DD'), 'Pedro Silva', '+5511987654321', TO_CLOB('None'), TO_CLOB('Mechanical Systems'), 'J445566778', TO_CLOB('Finnish, Norwegian'), TO_DATE('2022-11-15', 'YYYY-MM-DD'));

INSERT INTO "crew" VALUES (1200, 12, 'David Wilson', 'Captain', 'British', TO_DATE('1980-06-15', 'YYYY-MM-DD'), 15, 'MCA Master 3000GT', 120000.00, TO_DATE('2020-01-01', 'YYYY-MM-DD'), TO_DATE('2025-12-31', 'YYYY-MM-DD'), NULL, '+447712345678', NULL, NULL, NULL, NULL, NULL);

INSERT INTO "customers" VALUES (1, 'Michael Scott', 'michael.scott@example.com', '+1234567890', '123 Main St', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-01-01', 'YYYY-MM-DD'), 'Individual', 'Ocean Adventures', 'Email', 100);

INSERT INTO "customers" VALUES (2, 'Pam Beesly', 'pam.beesly@example.com', '+1987654321', '456 Elm St', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-02-01', 'YYYY-MM-DD'), 'Individual', 'Blue Horizon', 'Phone', 50);

INSERT INTO "customers" VALUES (3, 'Jim Halpert', 'jim.halpert@example.com', '+1654321890', '789 Oak St', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-03-01', 'YYYY-MM-DD'), 'Individual', 'Sea Explorers', 'Email', 75);

INSERT INTO "customers" VALUES (4, 'Dwight Schrute', 'dwight.schrute@example.com', '+1122334455', '101 Beet Farm Rd', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-04-01', 'YYYY-MM-DD'), 'Individual', 'Marine Ventures', 'Phone', 120);

INSERT INTO "customers" VALUES (5, 'Angela Martin', 'angela.martin@example.com', '+1555666777', '202 Cat Ln', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-05-01', 'YYYY-MM-DD'), 'Individual', 'Wave Riders', 'Email', 90);

INSERT INTO "customers" VALUES (6, 'Kevin Malone', 'kevin.malone@example.com', '+1444333222', '303 Chili St', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-06-01', 'YYYY-MM-DD'), 'Individual', 'Coastal Cruises', 'Phone', 60);

INSERT INTO "customers" VALUES (7, 'Andy Bernard', 'andy.bernard@example.com', '+1777888999', '404 Cornell Ave', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-07-01', 'YYYY-MM-DD'), 'Individual', 'Deep Blue', 'Email', 110);

INSERT INTO "customers" VALUES (8, 'Stanley Hudson', 'stanley.hudson@example.com', '+1666777888', '505 Crossword Blvd', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-08-01', 'YYYY-MM-DD'), 'Individual', 'Aqua Tours', 'Phone', 80);

INSERT INTO "customers" VALUES (9, 'Phyllis Vance', 'phyllis.vance@example.com', '+1888999000', '606 Knit St', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-09-01', 'YYYY-MM-DD'), 'Individual', 'Oceanic Journeys', 'Email', 95);

INSERT INTO "customers" VALUES (10, 'Ryan Howard', 'ryan.howard@example.com', '+1999888777', '707 Temp St', 'Scranton', 'PA', 'USA', '18503', TO_DATE('2023-10-01', 'YYYY-MM-DD'), 'Individual', 'Sail Away', 'Phone', 70);

INSERT INTO "customers" VALUES (11, 'Michael Johnson', 'm.johnson@example.com', '+447712345678', NULL, NULL, NULL, NULL, NULL, NULL, 'Individual', NULL, 'Email', 0);

INSERT INTO "customers" VALUES (12, 'John Smith', 'john.smith@example.com', '1234567890', '123 Main St', 'New York', NULL, 'USA', '10001', TO_DATE('2020-01-15', 'YYYY-MM-DD'), 'Individual', NULL, 'Email', 0);

INSERT INTO "performance_metrics" VALUES (1, 1, 12.50, 500.00, 2.50, 2.00, 30.00, 8.50, 65.00, 4.50, 2.20, 150000.00, 200000.00, 5000.00, TO_DATE('2023-09-01', 'YYYY-MM-DD'), 'John Doe', TO_CLOB('Test completed successfully.'));

INSERT INTO "performance_metrics" VALUES (2, 2, 11.00, 450.00, 2.30, 1.80, 28.00, 8.00, 68.00, 4.00, 2.00, 140000.00, 190000.00, 4800.00, TO_DATE('2023-09-05', 'YYYY-MM-DD'), 'Jane Smith', TO_CLOB('Minor issues detected.'));

INSERT INTO "performance_metrics" VALUES (3, 3, 13.00, 550.00, 2.70, 2.20, 32.00, 9.00, 62.00, 5.00, 2.50, 160000.00, 210000.00, 5200.00, TO_DATE('2023-09-10', 'YYYY-MM-DD'), 'Alice Brown', TO_CLOB('Performance within expected range.'));

INSERT INTO "performance_metrics" VALUES (4, 4, 12.00, 480.00, 2.40, 1.90, 29.00, 8.20, 66.00, 4.20, 2.10, 145000.00, 195000.00, 4900.00, TO_DATE('2023-09-15', 'YYYY-MM-DD'), 'Bob Johnson', TO_CLOB('Improved fuel efficiency.'));

INSERT INTO "performance_metrics" VALUES (5, 5, 11.50, 470.00, 2.20, 1.70, 27.00, 7.80, 70.00, 3.80, 1.90, 135000.00, 180000.00, 4600.00, TO_DATE('2023-09-20', 'YYYY-MM-DD'), 'Charlie Davis', TO_CLOB('Noise levels higher than expected.'));

INSERT INTO "performance_metrics" VALUES (6, 6, 12.80, 520.00, 2.60, 2.10, 31.00, 8.80, 63.00, 4.80, 2.30, 155000.00, 205000.00, 5100.00, TO_DATE('2023-09-25', 'YYYY-MM-DD'), 'Diana Evans', TO_CLOB('Stability index excellent.'));

INSERT INTO "performance_metrics" VALUES (7, 7, 11.20, 460.00, 2.10, 1.60, 26.00, 7.50, 72.00, 3.50, 1.80, 130000.00, 170000.00, 4400.00, TO_DATE('2023-09-30', 'YYYY-MM-DD'), 'Ethan Green', TO_CLOB('Acceleration needs improvement.'));

INSERT INTO "performance_metrics" VALUES (8, 8, 12.20, 490.00, 2.30, 1.85, 28.50, 8.10, 67.00, 4.10, 2.05, 142000.00, 192000.00, 4850.00, TO_DATE('2023-10-05', 'YYYY-MM-DD'), 'Fiona Harris', TO_CLOB('Wave handling exceptional.'));

INSERT INTO "performance_metrics" VALUES (9, 9, 13.50, 580.00, 2.80, 2.30, 33.00, 9.20, 60.00, 5.20, 2.60, 165000.00, 220000.00, 5400.00, TO_DATE('2023-10-10', 'YYYY-MM-DD'), 'George Lee', TO_CLOB('Draft depth optimal.'));

INSERT INTO "performance_metrics" VALUES (10, 10, 11.80, 465.00, 2.15, 1.75, 27.50, 7.90, 71.00, 3.90, 1.95, 138000.00, 185000.00, 4700.00, TO_DATE('2023-10-15', 'YYYY-MM-DD'), 'Hannah White', TO_CLOB('Kinetic energy within limits.'));

INSERT INTO "performance_metrics" VALUES (100, 1001, 200.00, 500.00, 5.00, 4.00, 20.00, 95.00, 80.00, 4.00, 1.20, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "voyages" VALUES (1, 1, 'Miami', 'Nassau', TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 180.00, 150.00, 'Clear', TO_CLOB('Smooth sailing'), 30.00, 120000.00, 1.50, 10.00, 1, 8, 2.50, 'Leisure');

INSERT INTO "voyages" VALUES (2, 2, 'Fort Lauderdale', 'Key West', TO_TIMESTAMP('2023-11-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-15 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 180.00, 'Partly Cloudy', TO_CLOB('Minor waves'), 25.00, 140000.00, 2.00, 12.00, 2, 12, 3.00, 'Business');

INSERT INTO "voyages" VALUES (3, 3, 'San Diego', 'Catalina Island', TO_TIMESTAMP('2023-12-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-01 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 220.00, 200.00, 'Sunny', TO_CLOB('Calm seas'), 27.50, 160000.00, 1.80, 11.00, 3, 10, 2.80, 'Leisure');

INSERT INTO "voyages" VALUES (4, 4, 'New York', 'Martha''s Vineyard', TO_TIMESTAMP('2024-01-05 07:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-05 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 250.00, 220.00, 'Overcast', TO_CLOB('Moderate waves'), 28.00, 170000.00, 2.50, 15.00, 4, 15, 3.20, 'Research');

INSERT INTO "voyages" VALUES (5, 5, 'Seattle', 'Victoria', TO_TIMESTAMP('2024-02-14 08:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-02-14 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 230.00, 210.00, 'Rainy', TO_CLOB('Rough seas'), 26.00, 150000.00, 3.00, 18.00, 5, 6, 2.00, 'Leisure');

INSERT INTO "voyages" VALUES (6, 6, 'Los Angeles', 'Santa Barbara', TO_TIMESTAMP('2024-03-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-03-01 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150.00, 120.00, 'Clear', TO_CLOB('Smooth sailing'), 30.00, 110000.00, 1.20, 8.00, 6, 20, 3.50, 'Business');

INSERT INTO "voyages" VALUES (7, 7, 'Boston', 'Portland', TO_TIMESTAMP('2024-04-10 07:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-04-10 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 240.00, 230.00, 'Foggy', TO_CLOB('Low visibility'), 24.00, 180000.00, 2.80, 14.00, 7, 9, 2.70, 'Leisure');

INSERT INTO "voyages" VALUES (8, 8, 'San Francisco', 'Monterey', TO_TIMESTAMP('2024-05-20 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-05-20 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 210.00, 190.00, 'Sunny', TO_CLOB('Calm seas'), 28.00, 160000.00, 1.50, 10.00, 8, 14, 3.10, 'Research');

INSERT INTO "voyages" VALUES (9, 9, 'Charleston', 'Savannah', TO_TIMESTAMP('2024-06-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-06-01 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 260.00, 240.00, 'Partly Cloudy', TO_CLOB('Moderate waves'), 27.00, 190000.00, 2.20, 13.00, 9, 7, 2.30, 'Leisure');

INSERT INTO "voyages" VALUES (10, 10, 'Houston', 'Galveston', TO_TIMESTAMP('2024-07-05 08:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-07-05 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), 200.00, 180.00, 'Clear', TO_CLOB('Smooth sailing'), 25.00, 140000.00, 1.80, 11.00, 10, 18, 3.40, 'Business');

INSERT INTO "voyages" VALUES (100, 1001, 'Port A', 'Port B', TO_TIMESTAMP('2024-06-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-06-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1000.00, 2000.00, 'Clear', NULL, 20.00, NULL, NULL, NULL, NULL, NULL, NULL, 'Leisure');

INSERT INTO "voyages" VALUES (12000, 12, 'Monaco', 'Saint-Tropez', TO_TIMESTAMP('2023-07-15 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-07-15 12:30:00', 'YYYY-MM-DD HH24:MI:SS'), 85.00, 420.50, 'Moderate Breeze', NULL, NULL, NULL, 2.50, 32.50, 1200, 8, NULL, 'Leisure');

INSERT INTO "voyages" VALUES (12001, 12, 'Saint-Tropez', 'Cannes', TO_TIMESTAMP('2023-07-20 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-07-20 16:45:00', 'YYYY-MM-DD HH24:MI:SS'), 55.00, 380.75, '大风', NULL, NULL, NULL, 3.10, 35.20, 1200, 6, NULL, 'Leisure');

INSERT INTO "yachts" VALUES (1, 1, 'Sunseeker 75', 2020, 22.86, 5.80, 45.00, 'Fiberglass', 'Inboard', 1500.00, 5000.00, 1000.00, 35.00, 12, 2500000.00, 50.00, 0.45, 30.00, 500000.00, '12,5,3', TO_DATE('2024-02-01', 'YYYY-MM-DD'), 'Available', 'INS20250123001', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (2, 2, 'Azimut 70', 2019, 21.50, 5.50, 42.00, 'Fiberglass', 'Inboard', 1400.00, 4800.00, 950.00, 34.00, 10, 2300000.00, 48.00, 0.47, 29.00, 480000.00, '11,4.8,2.8', TO_DATE('2024-02-23', 'YYYY-MM-DD'), 'Available', 'INS20250123002', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (3, 3, 'Princess 68', 2021, 20.80, 5.30, 40.00, 'Fiberglass', 'Inboard', 1450.00, 4900.00, 980.00, 33.00, 12, 2400000.00, 47.00, 0.46, 28.00, 470000.00, '11.5,4.5,2.7', TO_DATE('2024-03-23', 'YYYY-MM-DD'), 'Available', 'INS20250123003', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (4, 4, 'Ferretti 720', 2022, 22.00, 5.60, 44.00, 'Fiberglass', 'Inboard', 1550.00, 5100.00, 1020.00, 36.00, 14, 2600000.00, 52.00, 0.44, 31.00, 520000.00, '12.2,5.2,3.1', TO_DATE('2024-07-23', 'YYYY-MM-DD'), 'Available', 'INS20250123004', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (5, 5, 'Benetti Classic 121', 2018, 37.00, 8.00, 120.00, 'Steel', 'Inboard', 3000.00, 12000.00, 2500.00, 25.00, 20, 8000000.00, 150.00, 0.50, 20.00, 1500000.00, '18,7,5', TO_DATE('2025-01-23', 'YYYY-MM-DD'), 'Available', 'INS20250123005', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (6, 6, 'Sanlorenzo SD112', 2020, 34.20, 7.50, 110.00, 'Aluminum', 'Inboard', 2800.00, 11000.00, 2300.00, 24.00, 18, 7500000.00, 140.00, 0.51, 19.00, 1400000.00, '17,6.8,4.8', TO_DATE('2024-12-01', 'YYYY-MM-DD'), 'Available', 'INS20250123006', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (7, 7, 'Heesen 5000', 2021, 50.00, 9.00, 200.00, 'Aluminum', 'Inboard', 5000.00, 20000.00, 4000.00, 30.00, 30, 15000000.00, 250.00, 0.40, 25.00, 2500000.00, '25,10,7', TO_DATE('2024-11-01', 'YYYY-MM-DD'), 'Available', 'INS20250123007', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (8, 8, 'Lürssen 85', 2019, 26.00, 6.50, 60.00, 'Fiberglass', 'Inboard', 1800.00, 6000.00, 1200.00, 32.00, 16, 3000000.00, 65.00, 0.43, 27.00, 600000.00, '13,5.5,3.5', TO_DATE('2024-12-10', 'YYYY-MM-DD'), 'Available', 'INS20250123008', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (9, 9, 'Feadship 101', 2022, 30.80, 7.20, 80.00, 'Steel', 'Inboard', 2500.00, 9000.00, 1800.00, 28.00, 12, 6000000.00, 100.00, 0.48, 23.00, 1000000.00, '15,6.5,4.5', TO_DATE('2024-09-17', 'YYYY-MM-DD'), 'Available', 'INS20250123009', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (10, 10, 'Amels 242', 2020, 74.00, 12.50, 300.00, 'Steel', 'Inboard', 7000.00, 25000.00, 5000.00, 22.00, 40, 20000000.00, 350.00, 0.55, 18.00, 3500000.00, '37,15,10', TO_DATE('2024-10-22', 'YYYY-MM-DD'), 'Available', 'INS20250123010', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (11, 1, 'Sunseeker 75', 2020, 22.86, 5.80, 45.00, 'Fiberglass', 'Inboard', 1500.00, 5000.00, 1000.00, 35.00, 12, 2500000.00, 50.00, 0.45, 30.00, 500000.00, '12,5,3', TO_DATE('2024-02-01', 'YYYY-MM-DD'), 'Available', 'INS20250123001', TO_DATE('2025-01-23', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (12, 1, 'Sunseeker 75', 2020, 22.86, 5.80, 45.00, 'Fiberglass', 'Outboard', 1500.00, 5000.00, 1000.00, 35.00, 12, 2500000.00, 50.00, 0.45, 30.00, 500000.00, '12,5,3', TO_DATE('2024-02-01', 'YYYY-MM-DD'), 'Available', 'INS20250616012', TO_DATE('2026-06-16', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (13, 12, 'CarbonX-200', 2015, 25.50, 6.80, 50.00, '碳纤维', 'Inboard', 1200.00, 5000.00, 800.00, 35.00, 12, 850000.00, 150.00, 0.85, 20.00, 408000.00, '10,4,2', NULL, 'Available', NULL, NULL);

INSERT INTO "yachts" VALUES (14, 13, 'CarbonX-300', 2018, 28.00, 7.20, 55.00, '碳纤维', 'Outboard', 1500.00, 6000.00, 900.00, 38.00, 15, 900000.00, 160.00, 0.82, 22.00, 420000.00, '12,5,3', NULL, 'Available', NULL, NULL);

INSERT INTO "yachts" VALUES (15, 1, 'Luxury 500', 2020, 50.20, 8.50, 30.50, 'Fiberglass', 'Inboard', 3800.00, 12000.00, 3000.00, 25.00, 12, 2500000.00, 45.20, 0.45, 18.50, 98000.00, '3,4,2', TO_DATE('2023-05-10', 'YYYY-MM-DD'), 'Available', 'POL-2023-5001', TO_DATE('2025-12-31', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (16, 1, 'TitanX 500', 2022, 60.00, 10.00, 800.00, '碳纤维', 'Inboard', 150000.00, 15000.00, 3000.00, 40.00, 80, 15000000.00, 2500.00, 0.70, 35.00, 500000.00, '15,6,4', NULL, 'Available', NULL, NULL);

INSERT INTO "yachts" VALUES (101, 1, 'EcoYacht 100', 2022, 20.10, 5.50, 35.00, 'Carbon', 'Inboard', 1200.00, 450.00, 800.00, 25.00, 8, 3500000.00, 40.00, 0.35, 28.00, 400000.00, '10,4,2', TO_DATE('2024-01-15', 'YYYY-MM-DD'), 'Available', 'INS20241001', TO_DATE('2026-01-15', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (102, 1, 'Classic 68', 2008, 20.80, 5.20, 38.00, '玻璃钢', 'Inboard', 1200.00, 3000.00, 800.00, 28.00, 10, 1200000.00, 42.00, 0.45, 26.00, 380000.00, '10,4,2', TO_DATE('2023-12-15', 'YYYY-MM-DD'), 'Available', 'INS20236801', TO_DATE('2025-12-15', 'YYYY-MM-DD'));

INSERT INTO "yachts" VALUES (1001, 1, 'TitanX 300', 2020, 50.00, 8.50, 200.00, '碳纤维', 'Inboard', 100000.00, 10000.00, 2000.00, 32.00, 50, 10000000.00, 2000.00, 0.75, 30.00, 410000.00, '12,5,3', NULL, 'Available', NULL, NULL);
