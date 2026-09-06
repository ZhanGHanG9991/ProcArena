CREATE TABLE "manufacturers" (
    "manufacturer_id" NUMBER NOT NULL,
    "manufacturer_name" VARCHAR2(255 CHAR) NOT NULL,
    "country" VARCHAR2(100 CHAR),
    "revenue_usd" NUMBER(15,2),
    "profit_usd" BINARY_DOUBLE,
    "market_share_percent" NUMBER(5,2),
    "employees" NUMBER,
    "founded_year" NUMBER,
    "headquarters" VARCHAR2(255 CHAR),
    "website" VARCHAR2(255 CHAR),
    "contact_email" VARCHAR2(255 CHAR),
    PRIMARY KEY ("manufacturer_id")
);

CREATE TABLE "sensor_data" (
    "sensor_id" NUMBER NOT NULL,
    "watch_id" NUMBER,
    "heart_rate_sensor" NUMBER,
    "gps" NUMBER,
    "accelerometer" NUMBER,
    "gyroscope" NUMBER,
    "blood_oxygen_sensor" NUMBER,
    "ecg_sensor" NUMBER,
    "temperature_sensor" NUMBER,
    "altimeter" NUMBER,
    "ambient_light_sensor" NUMBER,
    PRIMARY KEY ("sensor_id")
);

CREATE TABLE "usage_records" (
    "record_id" NUMBER NOT NULL,
    "watch_id" NUMBER,
    "user_id" NUMBER,
    "start_time" TIMESTAMP,
    "end_time" TIMESTAMP,
    "steps" NUMBER,
    "calories_burned" NUMBER(10,2),
    "heart_rate_avg_bpm" NUMBER,
    "sleep_duration_minutes" NUMBER,
    "distance_km" NUMBER(10,2),
    "activity_type" VARCHAR2(50 CHAR),
    "battery_consumed_percent" NUMBER,
    PRIMARY KEY ("record_id")
);

CREATE TABLE "watches" (
    "watch_id" NUMBER NOT NULL,
    "model" VARCHAR2(255 CHAR) NOT NULL,
    "manufacturer_id" NUMBER,
    "release_date" DATE,
    "price_usd" NUMBER(10,2),
    "weight_grams" NUMBER(10,2),
    "water_resistance_meters" NUMBER,
    "battery_life_days" NUMBER,
    "screen_size_inches" NUMBER(5,2),
    "is_smartwatch" NUMBER,
    "operating_system" VARCHAR2(50 CHAR),
    "storage_gb" NUMBER,
    "ram_gb" NUMBER,
    "connectivity" VARCHAR2(50 CHAR),
    PRIMARY KEY ("watch_id")
);

INSERT INTO "manufacturers" VALUES (1, 'Apple', 'USA', 365000000000.00, 95000000000, 30.00, 147000, 1976, 'Cupertino, California, USA', 'https://www.apple.com', 'support@apple.com');

INSERT INTO "manufacturers" VALUES (2, 'Samsung', 'South Korea', 200000000000.00, 30000000000, 20.00, 287000, 1938, 'Suwon, South Korea', 'https://www.samsung.com', 'support@samsung.com');

INSERT INTO "manufacturers" VALUES (3, 'Garmin', 'USA', 5000000000.00, 1000000000, 10.00, 18000, 1989, 'Olathe, Kansas, USA', 'https://www.garmin.com', 'support@garmin.com');

INSERT INTO "manufacturers" VALUES (4, 'Fitbit', 'USA', 2000000000.00, 300000000, 4.50, 1800, 2007, 'San Francisco, California, USA', 'https://www.fitbit.com
', 'support@fitbit.com
');

INSERT INTO "manufacturers" VALUES (5, 'Casio', 'Japan', 3000000000.00, 500000000, 3.00, 12000, 1974, 'Tokyo, Japan', 'https://www.casio.com
', 'support@casio.com
');

INSERT INTO "manufacturers" VALUES (6, 'Seiko', 'Japan', 2500000000.00, 400000000, 2.50, 13000, 1937, 'Tokyo, Japan', 'https://www.seikowatches.com
', 'support@seiko.com
');

INSERT INTO "manufacturers" VALUES (7, 'Fossil', 'USA', 1500000000.00, 200000000, 1.50, 10000, 1984, 'Richardson, Texas, USA', 'https://www.fossil.com
', 'support@fossil.com
');

INSERT INTO "manufacturers" VALUES (8, 'Global Precision Time', 'Germany', 800000000.00, 100000000, 1.80, 20000, 1990, 'Berlin, Germany (CET)', 'https://www.gptime.com
', 'info@gptime.com
');

INSERT INTO "manufacturers" VALUES (9, 'Harbor Port Time', 'USA', 500000000.00, 60000000, 1.20, 12000, 2005, 'Harbor Port City, USA (PST)', 'https://www.harborporttime.com
', 'support@harborporttime.com
');

INSERT INTO "manufacturers" VALUES (10, 'Ocean Coast Watch', 'USA', 300000000.00, 25000000, 0.80, 8000, 2010, 'Ocean Coast City, USA', 'https://www.oceancoastwatch.com
', 'info@oceancoastwatch.com
');

INSERT INTO "manufacturers" VALUES (11, 'Mega Workforce Industries', 'USA', 500000000.00, 80000000, 2.00, 400000000, 2000, 'Dallas, Texas, USA', 'https://www.megaworkforce.com
', 'contact@megaworkforce.com
');

INSERT INTO "manufacturers" VALUES (12, 'Era20Alpha Watches', 'UK', 1000000000.00, 200000000, 60.00, 10000, 2003, 'London, UK', 'https://www.era20alpha.com
', 'info@era20alpha.com
');

INSERT INTO "manufacturers" VALUES (13, 'Era20Beta Wearables', 'France', 700000000.00, 150000000, 30.00, 8000, 2006, 'Paris, France', 'https://www.era20beta.com
', 'info@era20beta.com
');

INSERT INTO "manufacturers" VALUES (14, 'Era20Gamma Tech', 'Germany', 300000000.00, 50000000, 10.00, 6000, 2010, 'Munich, Germany', 'https://www.era20gamma.com
', 'info@era20gamma.com
');

INSERT INTO "manufacturers" VALUES (15, 'Lean Hyper Growth Labs', 'USA', 120000000.00, 9000000, 6.50, 50, 2018, 'Austin, Texas, USA', 'https://www.leanhglabs.com
', 'contact@leanhglabs.com
');

INSERT INTO "manufacturers" VALUES (16, 'Global Corp A', 'USA', NULL, 100000000000000, NULL, 1000, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (17, 'World Corp B', 'USA', NULL, 100000000000000, NULL, 10000, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (18, 'Asian Heavy Industry', 'China', NULL, 100000000000000, NULL, 500, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (19, 'Pacific Rail Systems', 'China', NULL, 100000000000000, NULL, 5000, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (20, 'European Transport Solutions', 'Germany', NULL, 100000000000000, NULL, 1500, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (21, 'Nippon Rail Innovators', 'Japan', NULL, 1000000000000, NULL, 10000, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (31, 'TechCorp America', 'USA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (32, 'Euro Watchworks', 'Germany', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (33, 'Asia Smart Devices', 'China', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (41, 'Watch Maker 1', 'USA', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (42, 'Watch Maker 2', 'DEU', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (51, 'Activity Trackers Inc', 'Global', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (56, 'Titan Dynamics', 'JPN', NULL, 100000000000000, NULL, 1, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (57, 'Rising Sun Corp', 'JPN', NULL, 100000000000000, NULL, 2, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (58, 'Zenith Tech', 'KOR', NULL, 100000000000000, NULL, 1, NULL, NULL, NULL, NULL);

INSERT INTO "manufacturers" VALUES (59, 'Galaxy Systems', 'KOR', NULL, 100000000000000, NULL, 5, NULL, NULL, NULL, NULL);

INSERT INTO "sensor_data" VALUES (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);

INSERT INTO "sensor_data" VALUES (2, 2, 1, 1, 1, 1, 1, 0, 1, 1, 1);

INSERT INTO "sensor_data" VALUES (3, 3, 1, 1, 1, 1, 1, 0, 0, 1, 0);

INSERT INTO "sensor_data" VALUES (4, 4, 0, 1, 1, 1, 1, 1, 1, 1, 1);

INSERT INTO "sensor_data" VALUES (5, 5, 0, 1, 1, 1, 1, 1, 0, 1, 1);

INSERT INTO "sensor_data" VALUES (6, 6, 1, 1, 1, 1, 1, 1, 1, 1, 1);

INSERT INTO "sensor_data" VALUES (7, 9, 1, 1, 1, 1, 1, 1, 0, 0, 1);

INSERT INTO "sensor_data" VALUES (8, 10, 1, 1, 1, 1, 1, 0, 0, 0, 1);

INSERT INTO "sensor_data" VALUES (9, 7, 1, 0, 1, 1, 0, 0, 0, 1, 0);

INSERT INTO "sensor_data" VALUES (10, 11, 1, 1, 1, 1, 1, 1, 0, 0, 1);

INSERT INTO "sensor_data" VALUES (11, 31, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "sensor_data" VALUES (12, 32, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "sensor_data" VALUES (13, 33, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "sensor_data" VALUES (14, 34, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "sensor_data" VALUES (15, 35, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "usage_records" VALUES (1, 1, 101, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 10000, 500.00, 75, 420, 8.50, 'Running', 30);

INSERT INTO "usage_records" VALUES (2, 2, 102, TO_TIMESTAMP('2023-10-02 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-02 21:00:00', 'YYYY-MM-DD HH24:MI:SS'), 8000, 400.00, 80, 480, 6.20, 'Cycling', 25);

INSERT INTO "usage_records" VALUES (3, 3, 103, TO_TIMESTAMP('2023-10-03 07:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-03 19:00:00', 'YYYY-MM-DD HH24:MI:SS'), 12000, 600.00, 70, 360, 10.00, 'Swimming', 40);

INSERT INTO "usage_records" VALUES (9, 4, 201, TO_TIMESTAMP('2023-11-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 150000, 99999999.99, 160, 0, 21.10, 'Running', 80);

INSERT INTO "usage_records" VALUES (10, 5, 202, TO_TIMESTAMP('2023-11-02 06:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-02 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), 100000000, 5000.00, 120, 0, 80.00, 'Walking', 90);

INSERT INTO "usage_records" VALUES (11, 6, 203, TO_TIMESTAMP('2023-11-03 22:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-04 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5000, 600.00, 65, 600, 3.00, 'Sleep', 10);

INSERT INTO "usage_records" VALUES (12, 10, 401, TO_TIMESTAMP('2023-12-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5000, 600.00, 120, 0, 3.00, 'Swimming', 20);

INSERT INTO "usage_records" VALUES (13, 3, 402, TO_TIMESTAMP('2023-12-02 23:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-03 07:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1000, 800.00, 105, 480, 1.00, 'Sleep', 10);

INSERT INTO "usage_records" VALUES (14, 10, 403, TO_TIMESTAMP('2023-12-02 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-12-02 13:00:00', 'YYYY-MM-DD HH24:MI:SS'), 8000, 1500.00, 150, 0, 4.00, 'Swimming', 25);

INSERT INTO "usage_records" VALUES (15, 1, 501, TO_TIMESTAMP('2024-01-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-01-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), 8000, 1500.00, 155, 0, 6.00, '游泳', 25);

INSERT INTO "usage_records" VALUES (16, 41, NULL, TO_TIMESTAMP('2025-01-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 10:00:50', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, NULL, NULL, 400000.00, NULL, NULL);

INSERT INTO "usage_records" VALUES (17, 42, NULL, TO_TIMESTAMP('2025-01-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 11:00:40', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, NULL, NULL, 400000.00, NULL, NULL);

INSERT INTO "usage_records" VALUES (18, 43, NULL, TO_TIMESTAMP('2025-01-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-01 12:00:30', 'YYYY-MM-DD HH24:MI:SS'), NULL, NULL, NULL, NULL, 400000.00, NULL, NULL);

INSERT INTO "usage_records" VALUES (19, 51, NULL, NULL, NULL, NULL, 500.00, 150, NULL, NULL, 'Running', NULL);

INSERT INTO "usage_records" VALUES (20, 52, NULL, NULL, NULL, NULL, 500.00, 150, NULL, NULL, 'Cycling', NULL);

INSERT INTO "usage_records" VALUES (21, 53, NULL, NULL, NULL, NULL, 400.00, 150, NULL, NULL, 'Running', NULL);

INSERT INTO "usage_records" VALUES (22, 54, NULL, NULL, NULL, NULL, 500.00, 140, NULL, NULL, 'Running', NULL);

INSERT INTO "watches" VALUES (1, 'Apple Watch Series 8', 1, TO_DATE('2022-09-07', 'YYYY-MM-DD'), 399.00, 42.30, 50, 1, 1.78, 1, 'watchOS', 32, 1, 'Bluetooth, Wi-Fi, LTE');

INSERT INTO "watches" VALUES (2, 'Galaxy Watch 5', 2, TO_DATE('2022-08-26', 'YYYY-MM-DD'), 279.99, 33.50, 50, 2, 1.36, 1, 'Wear OS', 16, 2, 'Bluetooth, Wi-Fi, LTE');

INSERT INTO "watches" VALUES (3, 'Forerunner 955', 3, TO_DATE('2022-06-01', 'YYYY-MM-DD'), 499.99, 52.00, 100, 14, 1.30, 1, 'Garmin OS', 32, 2, 'Bluetooth, Wi-Fi');

INSERT INTO "watches" VALUES (4, 'Cardio Pro X', 4, TO_DATE('2023-01-15', 'YYYY-MM-DD'), 299.99, 38.50, 50, 3, 1.40, 1, 'FitOS', 16, 1, 'Bluetooth, Wi-Fi');

INSERT INTO "watches" VALUES (5, 'OxyTrack Elite', 5, TO_DATE('2023-03-10', 'YYYY-MM-DD'), 349.99, 40.00, 100, 5, 1.50, 1, 'Wear OS', 32, 2, 'Bluetooth, LTE');

INSERT INTO "watches" VALUES (6, 'MedWatch 3', 6, TO_DATE('2023-05-20', 'YYYY-MM-DD'), 399.99, 45.00, 30, 2, 1.60, 1, 'MedOS', 32, 2, 'Bluetooth, Wi-Fi, LTE');

INSERT INTO "watches" VALUES (7, 'Ocean Diver 100', 7, TO_DATE('2023-02-15', 'YYYY-MM-DD'), 79.99, 65.00, 150, 3, 0.00, 0, NULL, NULL, NULL, 'None');

INSERT INTO "watches" VALUES (8, 'River Guard 200', 5, TO_DATE('2023-04-20', 'YYYY-MM-DD'), 59.99, 70.00, 200, 5, 0.00, 0, NULL, NULL, NULL, 'None');

INSERT INTO "watches" VALUES (9, 'HealthBand Lite', 4, TO_DATE('2023-07-01', 'YYYY-MM-DD'), 89.99, 25.00, 50, 45, 0.95, 1, 'FitOS', 4, 1, 'Bluetooth Low Energy');

INSERT INTO "watches" VALUES (10, 'Aqua Lite', 4, TO_DATE('2024-01-01', 'YYYY-MM-DD'), 129.99, 30.00, 0, 3, 1.20, 1, 'FitOS', 8, 1, 'Bluetooth');

INSERT INTO "watches" VALUES (11, 'Ultra Sensor Test', 8, TO_DATE('2024-03-01', 'YYYY-MM-DD'), 199.99, 40.00, 30, 7, 1.40, 1, 'TestOS', 1, 1, 'Bluetooth');

INSERT INTO "watches" VALUES (12, 'Heritage Platinum', 1, TO_DATE('2024-05-01', 'YYYY-MM-DD'), 1500.00, 80.00, 30, 5, 0.00, 0, NULL, NULL, NULL, 'None');

INSERT INTO "watches" VALUES (13, 'Entropy Giant Display', 1, TO_DATE('2025-01-01', 'YYYY-MM-DD'), 9999.99, 500.00, 10, 1, 99.99, 1, 'GiantOS', 64, 4, 'Bluetooth, Wi-Fi');

INSERT INTO "watches" VALUES (31, 'Aqua Dive 500', 31, NULL, NULL, NULL, 200, NULL, NULL, NULL, NULL, NULL, NULL, 'LTE');

INSERT INTO "watches" VALUES (32, 'Sport Lite', 31, NULL, NULL, NULL, 50, NULL, NULL, NULL, NULL, NULL, NULL, 'Wi-Fi');

INSERT INTO "watches" VALUES (33, 'Deep Sea Master', 32, NULL, NULL, NULL, 300, NULL, NULL, NULL, NULL, NULL, NULL, 'Bluetooth');

INSERT INTO "watches" VALUES (34, 'Urban Tracker', 33, NULL, NULL, NULL, 150, NULL, NULL, NULL, NULL, NULL, NULL, 'LTE');

INSERT INTO "watches" VALUES (35, 'Elite Pro', 33, NULL, NULL, NULL, 150, NULL, NULL, NULL, NULL, NULL, NULL, 'Wi-Fi');

INSERT INTO "watches" VALUES (41, 'Model A', 41, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'LTE');

INSERT INTO "watches" VALUES (42, 'Model B', 41, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'Wi-Fi');

INSERT INTO "watches" VALUES (43, 'Model C', 42, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'LTE');

INSERT INTO "watches" VALUES (51, 'Athlete A', 51, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'GPS');

INSERT INTO "watches" VALUES (52, 'Cyclist B', 51, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'GPS');

INSERT INTO "watches" VALUES (53, 'Hiker C', 51, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'GPS');

INSERT INTO "watches" VALUES (54, 'Swimmer D', 51, NULL, NULL, NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, 'GPS');
