CREATE TABLE "audio_data" (
    "audio_id" NUMBER NOT NULL,
    "headphone_id" NUMBER,
    "driver_type" VARCHAR2(50 CHAR),
    "frequency_response_hz" VARCHAR2(50 CHAR),
    "total_harmonic_distortion_percent" NUMBER(5,2),
    "sound_pressure_level_db" NUMBER(5,1),
    "impedance_ohms" NUMBER,
    "sensitivity_db" NUMBER(5,1),
    "max_input_power_mw" NUMBER,
    "audio_jack_type" VARCHAR2(50 CHAR),
    "bluetooth_version" VARCHAR2(50 CHAR),
    "audio_codec" VARCHAR2(50 CHAR),
    PRIMARY KEY ("audio_id")
);

CREATE TABLE "carbon_emissions" (
    "id" NUMBER NOT NULL,
    "emission_factor" NUMBER(10,2),
    "annual_emissions_tonnes" NUMBER(10,2),
    PRIMARY KEY ("id")
);

CREATE TABLE "computer_system" (
    "cpu_score" NUMBER,
    "gpu_score" NUMBER,
    "memory_score" NUMBER,
    "storage_score" NUMBER,
    "overall_score" NUMBER,
    "test_temperature_celsius" NUMBER,
    "power_consumption_watts" NUMBER,
    "rated_operating_temperature_celsius" NUMBER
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

CREATE TABLE "headphones" (
    "headphone_id" NUMBER NOT NULL,
    "model" VARCHAR2(255 CHAR) NOT NULL,
    "manufacturer_id" NUMBER,
    "driver_type" VARCHAR2(50 CHAR),
    "ompedance_ohms" NUMBER,
    "sensitivity_db" NUMBER(5,1),
    "frequency_response_hz" VARCHAR2(50 CHAR),
    "weight_grams" NUMBER(10,2),
    "is_wireless" NUMBER,
    "battery_life_hours" NUMBER,
    "release_date" DATE,
    "price_usd" NUMBER(10,2),
    "noise_cancellation" NUMBER,
    "microphone" NUMBER,
    "water_resistance" VARCHAR2(50 CHAR),
    "impedance_ohms" NUMBER,
    PRIMARY KEY ("headphone_id")
);

CREATE TABLE "manufacturers" (
    "manufacturer_id" NUMBER NOT NULL,
    "manufacturer_name" VARCHAR2(255 CHAR) NOT NULL,
    "country" VARCHAR2(100 CHAR),
    "revenue_usd" NUMBER(15,2),
    "profit_usd" NUMBER(15,2),
    "market_share_percent" NUMBER(5,2),
    "employees" NUMBER,
    "founded_year" NUMBER,
    "headquarters" VARCHAR2(255 CHAR),
    "website" VARCHAR2(255 CHAR),
    "contact_email" VARCHAR2(255 CHAR),
    PRIMARY KEY ("manufacturer_id")
);

CREATE TABLE "usage_records" (
    "record_id" NUMBER NOT NULL,
    "headphone_id" NUMBER,
    "user_id" NUMBER,
    "start_time" TIMESTAMP,
    "end_time" TIMESTAMP,
    "usage_duration_minutes" NUMBER,
    "volume_level_percent" NUMBER,
    "battery_consumed_percent" NUMBER,
    "noise_cancellation_used" NUMBER,
    "microphone_used" NUMBER,
    "audio_quality_rating" NUMBER,
    "comfort_rating" NUMBER,
    PRIMARY KEY ("record_id")
);

INSERT INTO "audio_data" VALUES (1, 1, 'Dynamic', '4-40000', 0.02, 104.5, 32, 104.5, 1500, '3.5mm', '5.0', 'LDAC');

INSERT INTO "audio_data" VALUES (2, 2, 'Dynamic', '10-24000', 0.01, 110.0, 20, 110.0, 1000, '3.5mm', '5.1', 'AAC');

INSERT INTO "audio_data" VALUES (3, 3, 'Dynamic', '10-41000', 0.05, 104.0, 150, 104.0, 200, '6.35mm', NULL, NULL);

INSERT INTO "audio_data" VALUES (9, 1, 'Dynamic', '20-20000', 0.00, 100.0, 32, 100.0, 1000, '3.5mm', '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (10, 2, 'Dynamic', '15-22000', 0.00, 102.0, 30, 102.0, 1200, 'USB-C', '5.1', 'AAC');

INSERT INTO "audio_data" VALUES (11, 3, 'Balanced Armature', '10-25000', 0.00, 98.5, 24, 98.5, 800, NULL, '5.2', 'LDAC');

INSERT INTO "audio_data" VALUES (12, 4, 'Dynamic', '18-20000', 0.01, 105.0, 32, 105.0, 1500, '3.5mm', '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (13, 5, 'Hybrid', '10-40000', 0.01, 108.0, 20, 108.0, 2000, 'USB-C', '5.3', 'LDAC');

INSERT INTO "audio_data" VALUES (14, 101, NULL, '15-22000', 0.00, NULL, 32, 102.0, NULL, NULL, '5.2', 'SBC');

INSERT INTO "audio_data" VALUES (15, 102, NULL, '18-21000', 0.00, NULL, 24, 98.0, NULL, NULL, '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (16, 103, NULL, '10-25000', 0.00, NULL, 40, 105.0, NULL, NULL, '5.3', 'SBC');

INSERT INTO "audio_data" VALUES (17, 1, 'Dynamic', '20-20000', 0.00, 100.0, 32, 100.0, 1000, '3.5mm', '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (18, 2, 'Dynamic', '15-22000', 0.00, 102.0, 30, 102.0, 1200, 'USB-C', '5.1', 'AAC');

INSERT INTO "audio_data" VALUES (19, 3, 'Balanced Armature', '10-25000', 0.00, 98.5, 24, 98.5, 800, NULL, '5.2', 'LDAC');

INSERT INTO "audio_data" VALUES (20, 4, 'Dynamic', '18-20000', 0.01, 105.0, 32, 105.0, 1500, '3.5mm', '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (21, 5, 'Hybrid', '10-40000', 0.01, 108.0, 20, 108.0, 2000, 'USB-C', '5.3', 'LDAC');

INSERT INTO "audio_data" VALUES (22, 101, NULL, '15-22000', 0.00, NULL, 32, 102.0, NULL, NULL, '5.2', 'SBC');

INSERT INTO "audio_data" VALUES (23, 102, NULL, '18-21000', 0.00, NULL, 24, 98.0, NULL, NULL, '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (24, 103, NULL, '10-25000', 0.00, NULL, 40, 105.0, NULL, NULL, '5.3', 'SBC');

INSERT INTO "audio_data" VALUES (25, 1, 'Dynamic', '20-20000', 0.00, 100.0, 32, 100.0, 1000, '3.5mm', '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (26, 2, 'Dynamic', '15-22000', 0.00, 102.0, 30, 102.0, 1200, 'USB-C', '5.1', 'AAC');

INSERT INTO "audio_data" VALUES (27, 3, 'Balanced Armature', '10-25000', 0.00, 98.5, 24, 98.5, 800, NULL, '5.2', 'LDAC');

INSERT INTO "audio_data" VALUES (28, 4, 'Dynamic', '18-20000', 0.01, 105.0, 32, 105.0, 1500, '3.5mm', '5.0', 'SBC');

INSERT INTO "audio_data" VALUES (29, 5, 'Hybrid', '10-40000', 0.01, 108.0, 20, 108.0, 2000, 'USB-C', '5.3', 'LDAC');

INSERT INTO "headphones" VALUES (1, 'WH-1000XM4', 1, 'Dynamic', 32, 104.5, '4-40000', 254.00, 1, 30, TO_DATE('2020-08-06', 'YYYY-MM-DD'), 349.99, 1, 1, NULL, NULL);

INSERT INTO "headphones" VALUES (2, 'QuietComfort 45', 2, 'Dynamic', 20, 110.0, '10-24000', 240.00, 1, 24, TO_DATE('2021-09-23', 'YYYY-MM-DD'), 329.00, 1, 1, NULL, NULL);

INSERT INTO "headphones" VALUES (3, 'HD 660 S', 3, 'Dynamic', 150, 104.0, '10-41000', 260.00, 0, NULL, TO_DATE('2017-02-01', 'YYYY-MM-DD'), 499.95, 0, 0, NULL, NULL);

INSERT INTO "headphones" VALUES (4, 'ModelA', 1, 'Dynamic', NULL, 100.0, '20-20000', 200.00, 1, 15, TO_DATE('2022-01-15', 'YYYY-MM-DD'), 80.00, 1, 1, 'IPX7', 32);

INSERT INTO "headphones" VALUES (5, 'ModelB', 2, 'Dynamic', NULL, 102.0, '15-22000', 250.00, 1, 20, TO_DATE('2022-03-10', 'YYYY-MM-DD'), 90.00, 1, 1, 'IPX7', 30);

INSERT INTO "headphones" VALUES (6, 'ModelC', 3, 'Balanced Armature', NULL, 98.5, '10-25000', 300.00, 1, 18, TO_DATE('2022-05-20', 'YYYY-MM-DD'), 95.00, 1, 0, 'IPX7', 24);

INSERT INTO "headphones" VALUES (7, 'ModelD', 1, 'Dynamic', NULL, 105.0, '18-20000', 180.00, 0, NULL, TO_DATE('2021-11-05', 'YYYY-MM-DD'), 90.00, 0, 1, NULL, 32);

INSERT INTO "headphones" VALUES (8, 'ModelE', 2, 'Hybrid', NULL, 108.0, '10-40000', 220.00, 1, 25, TO_DATE('2023-02-14', 'YYYY-MM-DD'), 85.00, 1, 1, 'IPX5', 20);

INSERT INTO "headphones" VALUES (9, 'ModelF', 3, 'Dynamic', NULL, 100.0, '20-20000', 150.00, 1, 10, TO_DATE('2023-04-01', 'YYYY-MM-DD'), 120.00, 1, 1, 'IPX4', 32);

INSERT INTO "headphones" VALUES (10, 'ModelG', 1, 'Dynamic', NULL, 101.0, '18-22000', 180.00, 1, 12, TO_DATE('2023-06-10', 'YYYY-MM-DD'), 110.00, 1, 0, 'IPX6', 28);

INSERT INTO "headphones" VALUES (11, 'ModelH', 2, 'Dynamic', NULL, 102.0, '20-20000', 210.00, 1, 30, TO_DATE('2023-08-22', 'YYYY-MM-DD'), 999999.00, 1, 1, 'IPX7', 32);

INSERT INTO "headphones" VALUES (12, 'ModelI', 3, 'Dynamic', NULL, 100.0, '19-21000', 190.00, 1, 28, TO_DATE('2023-09-30', 'YYYY-MM-DD'), 500000.00, 1, 1, 'IPX7', 30);

INSERT INTO "headphones" VALUES (101, 'AquaBuds Pro', 100, NULL, NULL, NULL, NULL, 45.00, 1, 25, NULL, 89.99, 1, NULL, 'IPX7', NULL);

INSERT INTO "headphones" VALUES (102, 'ClearTone Mini', 101, NULL, NULL, NULL, NULL, 40.00, 1, 20, NULL, 79.99, 0, NULL, 'IPX7', NULL);

INSERT INTO "headphones" VALUES (103, 'SoundShield X1', 102, NULL, NULL, NULL, NULL, 50.00, 1, 30, NULL, 95.00, 1, NULL, 'IPX7', NULL);

INSERT INTO "headphones" VALUES (104, 'ModelA', 1, 'Dynamic', NULL, 100.0, '20-20000', 200.00, 1, 15, TO_DATE('2022-01-15', 'YYYY-MM-DD'), 80.00, 1, 1, 'IPX7', 32);

INSERT INTO "headphones" VALUES (105, 'ModelB', 2, 'Dynamic', NULL, 102.0, '15-22000', 250.00, 1, 20, TO_DATE('2022-03-10', 'YYYY-MM-DD'), 90.00, 1, 1, 'IPX7', 30);

INSERT INTO "headphones" VALUES (106, 'ModelC', 3, 'Balanced Armature', NULL, 98.5, '10-25000', 300.00, 1, 18, TO_DATE('2022-05-20', 'YYYY-MM-DD'), 95.00, 1, 0, 'IPX7', 24);

INSERT INTO "headphones" VALUES (107, 'ModelD', 1, 'Dynamic', NULL, 105.0, '18-20000', 180.00, 0, NULL, TO_DATE('2021-11-05', 'YYYY-MM-DD'), 90.00, 0, 1, NULL, 32);

INSERT INTO "headphones" VALUES (108, 'ModelE', 2, 'Hybrid', NULL, 108.0, '10-40000', 220.00, 1, 25, TO_DATE('2023-02-14', 'YYYY-MM-DD'), 85.00, 1, 1, 'IPX5', 20);

INSERT INTO "headphones" VALUES (109, 'ModelF', 3, 'Dynamic', NULL, 100.0, '20-20000', 150.00, 1, 10, TO_DATE('2023-04-01', 'YYYY-MM-DD'), 120.00, 1, 1, 'IPX4', 32);

INSERT INTO "headphones" VALUES (110, 'ModelG', 1, 'Dynamic', NULL, 101.0, '18-22000', 180.00, 1, 12, TO_DATE('2023-06-10', 'YYYY-MM-DD'), 110.00, 1, 0, 'IPX6', 28);

INSERT INTO "headphones" VALUES (111, 'ModelH', 2, 'Dynamic', NULL, 102.0, '20-20000', 210.00, 1, 30, TO_DATE('2023-08-22', 'YYYY-MM-DD'), 999999.00, 1, 1, 'IPX7', 32);

INSERT INTO "headphones" VALUES (112, 'ModelI', 3, 'Dynamic', NULL, 100.0, '19-21000', 190.00, 1, 28, TO_DATE('2023-09-30', 'YYYY-MM-DD'), 500000.00, 1, 1, 'IPX7', 30);

INSERT INTO "headphones" VALUES (113, 'ModelA', 1, 'Dynamic', NULL, 100.0, '20-20000', 200.00, 1, 15, TO_DATE('2022-01-15', 'YYYY-MM-DD'), 80.00, 1, 1, 'IPX7', 32);

INSERT INTO "headphones" VALUES (114, 'ModelB', 2, 'Dynamic', NULL, 102.0, '15-22000', 250.00, 1, 20, TO_DATE('2022-03-10', 'YYYY-MM-DD'), 90.00, 1, 1, 'IPX7', 30);

INSERT INTO "headphones" VALUES (115, 'ModelC', 3, 'Balanced Armature', NULL, 98.5, '10-25000', 300.00, 1, 18, TO_DATE('2022-05-20', 'YYYY-MM-DD'), 95.00, 1, 0, 'IPX7', 24);

INSERT INTO "headphones" VALUES (116, 'ModelD', 1, 'Dynamic', NULL, 105.0, '18-20000', 180.00, 0, NULL, TO_DATE('2021-11-05', 'YYYY-MM-DD'), 90.00, 0, 1, NULL, 32);

INSERT INTO "headphones" VALUES (117, 'ModelE', 2, 'Hybrid', NULL, 108.0, '10-40000', 220.00, 1, 25, TO_DATE('2023-02-14', 'YYYY-MM-DD'), 85.00, 1, 1, 'IPX5', 20);

INSERT INTO "headphones" VALUES (118, 'ModelF', 3, 'Dynamic', NULL, 100.0, '20-20000', 150.00, 1, 10, TO_DATE('2023-04-01', 'YYYY-MM-DD'), 120.00, 1, 1, 'IPX4', 32);

INSERT INTO "headphones" VALUES (119, 'ModelG', 1, 'Dynamic', NULL, 101.0, '18-22000', 180.00, 1, 12, TO_DATE('2023-06-10', 'YYYY-MM-DD'), 110.00, 1, 0, 'IPX6', 28);

INSERT INTO "headphones" VALUES (120, 'ModelH', 2, 'Dynamic', NULL, 102.0, '20-20000', 210.00, 1, 30, TO_DATE('2023-08-22', 'YYYY-MM-DD'), 999999.00, 1, 1, 'IPX7', 32);

INSERT INTO "headphones" VALUES (121, 'ModelI', 3, 'Dynamic', NULL, 100.0, '19-21000', 190.00, 1, 28, TO_DATE('2023-09-30', 'YYYY-MM-DD'), 500000.00, 1, 1, 'IPX7', 30);

INSERT INTO "manufacturers" VALUES (1, 'Sony', 'Japan', 80000000000.00, 6000000000.00, 20.50, 110000, 1946, 'Tokyo, Japan', 'https://www.sony.com', 'support@sony.com');

INSERT INTO "manufacturers" VALUES (2, 'Bose', 'USA', 3000000000.00, 500000000.00, 15.00, 9000, 1964, 'Framingham, Massachusetts, USA', 'https://www.bose.com', 'support@bose.com');

INSERT INTO "manufacturers" VALUES (3, 'Sennheiser', 'Germany', 700000000.00, 100000000.00, 10.00, 2800, 1945, 'Wedemark, Germany', 'https://www.sennheiser.com', 'support@sennheiser.com');

INSERT INTO "manufacturers" VALUES (4, 'ManuA', 'USA', 5000000000.00, 500000000.00, 20.00, 500000, 1980, 'New York, USA', 'https://www.manua.com', 'contact@manua.com');

INSERT INTO "manufacturers" VALUES (5, 'ManuB', 'Germany', 7000000000.00, 800000000.00, 30.00, 800000, 1970, 'Berlin, Germany', 'https://www.manub.de', 'info@manub.de');

INSERT INTO "manufacturers" VALUES (6, 'ManuC', 'Japan', 1000000000.00, 100000000.00, 2.00, 500, 1990, 'Osaka, Japan', 'https://www.manuc.jp', 'support@manuc.jp');

INSERT INTO "manufacturers" VALUES (7, 'ManuD', 'South Korea', 1500000000.00, 150000000.00, 3.00, 800, 1985, 'Seoul, South Korea', 'https://www.manud.kr', 'help@manud.kr');

INSERT INTO "manufacturers" VALUES (8, 'ManuE', 'China', 20000000000.00, 2000000000.00, 25.00, 2000000, 1960, 'Shenzhen, China', 'https://www.manue.cn', 'service@manue.cn');

INSERT INTO "manufacturers" VALUES (9, 'ManuF', 'France', 18000000000.00, 1800000000.00, 22.00, 1500000, 1965, 'Paris, France', 'https://www.manuf.fr', 'contact@manuf.fr');

INSERT INTO "manufacturers" VALUES (100, 'Acme Audio', 'USA', NULL, NULL, 3.20, 150000000, 1950, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (101, 'Vintage Sound Co.', 'UK', NULL, NULL, 4.10, 120000000, 1965, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (102, 'RetroWave Electronics', 'Germany', NULL, NULL, 2.80, 110000000, 1970, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (103, 'ManuA', 'USA', 5000000000.00, 500000000.00, 20.00, 500000, 1980, 'New York, USA', 'https://www.manua.com', 'contact@manua.com');

INSERT INTO "manufacturers" VALUES (104, 'ManuB', 'Germany', 7000000000.00, 800000000.00, 30.00, 800000, 1970, 'Berlin, Germany', 'https://www.manub.de', 'info@manub.de');

INSERT INTO "manufacturers" VALUES (105, 'ManuC', 'Japan', 1000000000.00, 100000000.00, 2.00, 500, 1990, 'Osaka, Japan', 'https://www.manuc.jp', 'support@manuc.jp');

INSERT INTO "manufacturers" VALUES (106, 'ManuD', 'South Korea', 1500000000.00, 150000000.00, 3.00, 800, 1985, 'Seoul, South Korea', 'https://www.manud.kr', 'help@manud.kr');

INSERT INTO "manufacturers" VALUES (107, 'ManuE', 'China', 20000000000.00, 2000000000.00, 25.00, 2000000, 1960, 'Shenzhen, China', 'https://www.manue.cn', 'service@manue.cn');

INSERT INTO "manufacturers" VALUES (108, 'ManuF', 'France', 18000000000.00, 1800000000.00, 22.00, 1500000, 1965, 'Paris, France', 'https://www.manuf.fr', 'contact@manuf.fr');

INSERT INTO "manufacturers" VALUES (110, 'Acme Audio', 'USA', NULL, NULL, 3.20, 150000000, 1950, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (111, 'Vintage Sound Co.', 'UK', NULL, NULL, 4.10, 120000000, 1965, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (112, 'RetroWave Electronics', 'Germany', NULL, NULL, 2.80, 110000000, 1970, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (113, 'ManuA', 'USA', 5000000000.00, 500000000.00, 20.00, 500000, 1980, 'New York, USA', 'https://www.manua.com', 'contact@manua.com');

INSERT INTO "manufacturers" VALUES (114, 'ManuB', 'Germany', 7000000000.00, 800000000.00, 30.00, 800000, 1970, 'Berlin, Germany', 'https://www.manub.de', 'info@manub.de');

INSERT INTO "manufacturers" VALUES (115, 'ManuC', 'Japan', 1000000000.00, 100000000.00, 2.00, 500, 1990, 'Osaka, Japan', 'https://www.manuc.jp', 'support@manuc.jp');

INSERT INTO "manufacturers" VALUES (116, 'ManuD', 'South Korea', 1500000000.00, 150000000.00, 3.00, 800, 1985, 'Seoul, South Korea', 'https://www.manud.kr', 'help@manud.kr');

INSERT INTO "manufacturers" VALUES (117, 'ManuE', 'China', 20000000000.00, 2000000000.00, 25.00, 2000000, 1960, 'Shenzhen, China', 'https://www.manue.cn', 'service@manue.cn');

INSERT INTO "manufacturers" VALUES (118, 'ManuF', 'France', 18000000000.00, 1800000000.00, 22.00, 1500000, 1965, 'Paris, France', 'https://www.manuf.fr', 'contact@manuf.fr');

INSERT INTO "usage_records" VALUES (1, 1, 101, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 120, 70, 20, 1, 1, 5, 4);

INSERT INTO "usage_records" VALUES (2, 2, 102, TO_TIMESTAMP('2023-10-02 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-02 16:30:00', 'YYYY-MM-DD HH24:MI:SS'), 150, 80, 30, 1, 0, 4, 5);

INSERT INTO "usage_records" VALUES (3, 3, 103, TO_TIMESTAMP('2023-10-03 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-03 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 120, 60, NULL, 0, 0, 5, 5);

INSERT INTO "usage_records" VALUES (10, 1, 201, TO_TIMESTAMP('2023-10-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), 45, 75, 60, 1, 1, 4, 4);

INSERT INTO "usage_records" VALUES (11, 2, 202, TO_TIMESTAMP('2023-10-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 13:50:00', 'YYYY-MM-DD HH24:MI:SS'), 50, 80, 55, 1, 0, 3, 5);

INSERT INTO "usage_records" VALUES (12, 3, 203, TO_TIMESTAMP('2023-10-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 15:55:00', 'YYYY-MM-DD HH24:MI:SS'), 55, 85, 70, 1, 1, 5, 5);

INSERT INTO "usage_records" VALUES (100, 101, NULL, NULL, NULL, 120, 85, 90, NULL, NULL, 3, NULL);

INSERT INTO "usage_records" VALUES (101, 102, NULL, NULL, NULL, 90, 90, 70, NULL, NULL, 2, NULL);

INSERT INTO "usage_records" VALUES (102, 103, NULL, NULL, NULL, 150, 82, 120, NULL, NULL, 3, NULL);

INSERT INTO "usage_records" VALUES (103, 1, 201, TO_TIMESTAMP('2023-10-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), 45, 75, 60, 1, 1, 4, 4);

INSERT INTO "usage_records" VALUES (104, 2, 202, TO_TIMESTAMP('2023-10-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 13:50:00', 'YYYY-MM-DD HH24:MI:SS'), 50, 80, 55, 1, 0, 3, 5);

INSERT INTO "usage_records" VALUES (105, 3, 203, TO_TIMESTAMP('2023-10-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 15:55:00', 'YYYY-MM-DD HH24:MI:SS'), 55, 85, 70, 1, 1, 5, 5);

INSERT INTO "usage_records" VALUES (106, 1, 201, TO_TIMESTAMP('2023-10-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 11:45:00', 'YYYY-MM-DD HH24:MI:SS'), 45, 75, 60, 1, 1, 4, 4);

INSERT INTO "usage_records" VALUES (107, 2, 202, TO_TIMESTAMP('2023-10-01 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 13:50:00', 'YYYY-MM-DD HH24:MI:SS'), 50, 80, 55, 1, 0, 3, 5);

INSERT INTO "usage_records" VALUES (108, 3, 203, TO_TIMESTAMP('2023-10-01 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 15:55:00', 'YYYY-MM-DD HH24:MI:SS'), 55, 85, 70, 1, 1, 5, 5);
