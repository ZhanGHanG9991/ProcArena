CREATE TABLE "energy_output" (
    "output_id" NUMBER NOT NULL,
    "turbine_id" NUMBER NOT NULL,
    "date" VARCHAR2(255 CHAR) NOT NULL,
    "hourly_output" NUMBER(10,2) NOT NULL,
    "daily_output" NUMBER(10,2) NOT NULL,
    "monthly_output" NUMBER(10,2) NOT NULL,
    "annual_output" NUMBER(12,2) NOT NULL,
    PRIMARY KEY ("output_id")
);

CREATE TABLE "maintenance_logs" (
    "log_id" NUMBER NOT NULL,
    "turbine_id" NUMBER NOT NULL,
    "maintenance_date" VARCHAR2(255 CHAR) NOT NULL,
    "maintenance_type" VARCHAR2(255 CHAR) NOT NULL,
    "description" CLOB,
    "cost" NUMBER(10,2) NOT NULL,
    "service_center" VARCHAR2(100 CHAR),
    "technician" VARCHAR2(100 CHAR),
    "next_maintenance_date" VARCHAR2(255 CHAR),
    PRIMARY KEY ("log_id")
);

CREATE TABLE "manufacturers" (
    "manufacturer_id" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "country" VARCHAR2(50 CHAR) NOT NULL,
    "founded_year" NUMBER NOT NULL,
    "revenue" NUMBER(15,2),
    "employee_count" NUMBER,
    "market_cap" NUMBER(15,2),
    "production_volume_total" NUMBER,
    "r&d_spending" NUMBER(15,2),
    "profit_margin" NUMBER(5,2),
    "website" VARCHAR2(255 CHAR),
    "headquarters" VARCHAR2(255 CHAR),
    PRIMARY KEY ("manufacturer_id")
);

CREATE TABLE "performance_metrics" (
    "performance_id" NUMBER NOT NULL,
    "turbine_id" NUMBER NOT NULL,
    "annual_energy_output" NUMBER(10,2) NOT NULL,
    "capacity_factor" NUMBER(5,2) NOT NULL,
    "availability" NUMBER(5,2) NOT NULL,
    "rotor_speed" NUMBER(6,2) NOT NULL,
    "blade_tip_speed" NUMBER(6,2) NOT NULL,
    "power_curve" VARCHAR2(255 CHAR),
    "noise_level" NUMBER(5,2) NOT NULL,
    "vibration_level" NUMBER(5,2) NOT NULL,
    "temperature_rating" VARCHAR2(50 CHAR) NOT NULL,
    PRIMARY KEY ("performance_id")
);

CREATE TABLE "weather_data" (
    "weather_id" NUMBER NOT NULL,
    "turbine_id" NUMBER NOT NULL,
    "date" VARCHAR2(255 CHAR) NOT NULL,
    "wind_speed" NUMBER(5,2) NOT NULL,
    "wind_direction" NUMBER(5,2) NOT NULL,
    "temperature" NUMBER(5,2) NOT NULL,
    "humidity" NUMBER(5,2) NOT NULL,
    "air_pressure" NUMBER(6,2) NOT NULL,
    "rainfall" NUMBER(5,2) NOT NULL,
    "solar_radiation" NUMBER(6,2),
    PRIMARY KEY ("weather_id")
);

CREATE TABLE "wind_turbines" (
    "turbine_id" NUMBER NOT NULL,
    "manufacturer_id" NUMBER NOT NULL,
    "model" VARCHAR2(100 CHAR) NOT NULL,
    "year" NUMBER NOT NULL,
    "rotor_diameter" NUMBER(8,2) NOT NULL,
    "hub_height" NUMBER(8,2) NOT NULL,
    "rated_power" NUMBER(10,2) NOT NULL,
    "cut_in_wind_speed" NUMBER(5,2) NOT NULL,
    "cut_out_wind_speed" NUMBER(5,2) NOT NULL,
    "rated_wind_speed" NUMBER(5,2) NOT NULL,
    "blade_material" VARCHAR2(50 CHAR) NOT NULL,
    "weight" NUMBER(10,2) NOT NULL,
    "installation_date" VARCHAR2(255 CHAR) NOT NULL,
    "location" VARCHAR2(255 CHAR) NOT NULL,
    "latitude" NUMBER(9,6) NOT NULL,
    "longitude" NUMBER(9,6) NOT NULL,
    PRIMARY KEY ("turbine_id")
);

INSERT INTO "energy_output" VALUES (1, 1, '2023-10-01', 8000.00, 192000.00, 5760000.00, 25000000.00);

INSERT INTO "energy_output" VALUES (2, 2, '2023-10-02', 12000.00, 288000.00, 8640000.00, 40000000.00);

INSERT INTO "energy_output" VALUES (3, 3, '2023-10-03', 10000.00, 240000.00, 7200000.00, 35000000.00);

INSERT INTO "energy_output" VALUES (4, 4, '2023-10-04', 4000.00, 96000.00, 2880000.00, 15000000.00);

INSERT INTO "energy_output" VALUES (5, 5, '2023-10-05', 4200.00, 100800.00, 3024000.00, 16000000.00);

INSERT INTO "energy_output" VALUES (6, 6, '2023-10-06', 7000.00, 168000.00, 5040000.00, 25000000.00);

INSERT INTO "energy_output" VALUES (7, 7, '2023-10-07', 2000.00, 48000.00, 1440000.00, 8000000.00);

INSERT INTO "energy_output" VALUES (8, 8, '2023-10-08', 2100.00, 50400.00, 1512000.00, 9000000.00);

INSERT INTO "energy_output" VALUES (9, 9, '2023-10-09', 3000.00, 72000.00, 2160000.00, 12000000.00);

INSERT INTO "energy_output" VALUES (10, 10, '2023-10-10', 3500.00, 84000.00, 2520000.00, 14000000.00);

INSERT INTO "energy_output" VALUES (11, 11, '2023-11-01', 6500.00, 156000.00, 4680000.00, 22000000.00);

INSERT INTO "energy_output" VALUES (12, 12, '2023-11-02', 9000.00, 216000.00, 6480000.00, 32000000.00);

INSERT INTO "energy_output" VALUES (13, 13, '2023-11-03', 4500.00, 108000.00, 3240000.00, 18000000.00);

INSERT INTO "energy_output" VALUES (14, 14, '2023-11-20', 3800.00, 91200.00, 2736000.00, 18500000.00);

INSERT INTO "energy_output" VALUES (15, 15, '2023-12-05', 6500.00, 156000.00, 4680000.00, 28500000.00);

INSERT INTO "energy_output" VALUES (16, 16, '2023-12-10', 4800.00, 115200.00, 3456000.00, 21000000.00);

INSERT INTO "energy_output" VALUES (20, 20, '2023-11-01', 0.00, 0.00, 0.00, 0.00);

INSERT INTO "energy_output" VALUES (21, 21, '2023-12-01', 2000.00, 48000.00, 1440000.00, 17520000.00);

INSERT INTO "energy_output" VALUES (22, 7, '2025-11-27', 1800.00, 43200.00, 1296000.00, 7000000.00);

INSERT INTO "energy_output" VALUES (23, 8, '2025-11-26', 0.00, 0.00, 0.00, 9000000.00);

INSERT INTO "energy_output" VALUES (24, 7, '2025-11-28', 100000.00, 2400000.00, 72000000.00, 300000000.00);

INSERT INTO "maintenance_logs" VALUES (1, 1, '2023-02-01', 'Routine', TO_CLOB('Routine inspection and oil change'), 5000.00, 'Vestas Service Center', 'John Smith', '2024-02-01');

INSERT INTO "maintenance_logs" VALUES (2, 2, '2023-03-05', 'Repair', TO_CLOB('Blade repair due to minor damage'), 10000.00, 'Siemens Gamesa Service Center', 'Jane Doe', '2024-03-05');

INSERT INTO "maintenance_logs" VALUES (3, 3, '2023-04-10', 'Routine', TO_CLOB('Routine inspection and cleaning'), 6000.00, 'GE Service Center', 'Mike Johnson', '2024-04-10');

INSERT INTO "maintenance_logs" VALUES (4, 4, '2023-05-15', 'Repair', TO_CLOB('Gearbox replacement'), 15000.00, 'Nordex Service Center', 'Sarah Lee', '2024-05-15');

INSERT INTO "maintenance_logs" VALUES (5, 5, '2023-06-20', 'Routine', TO_CLOB('Routine inspection and oil change'), 5000.00, 'Goldwind Service Center', 'Tom Brown', '2024-06-20');

INSERT INTO "maintenance_logs" VALUES (6, 6, '2023-07-25', 'Repair', TO_CLOB('Generator repair'), 12000.00, 'Enercon Service Center', 'Emily Davis', '2024-07-25');

INSERT INTO "maintenance_logs" VALUES (7, 7, '2023-08-30', 'Routine', TO_CLOB('Routine inspection and cleaning'), 4000.00, 'Senvion Service Center', 'Chris Wilson', '2024-08-30');

INSERT INTO "maintenance_logs" VALUES (8, 8, '2023-09-05', 'Repair', TO_CLOB('Blade repair due to minor damage'), 8000.00, 'MingYang Service Center', 'Laura Martinez', '2024-09-05');

INSERT INTO "maintenance_logs" VALUES (9, 9, '2023-10-10', 'Routine', TO_CLOB('Routine inspection and oil change'), 5000.00, 'Suzlon Service Center', 'James Anderson', '2024-10-10');

INSERT INTO "maintenance_logs" VALUES (10, 10, '2023-11-15', 'Repair', TO_CLOB('Gearbox replacement'), 15000.00, 'Acciona Service Center', 'Linda Taylor', '2024-11-15');

INSERT INTO "maintenance_logs" VALUES (11, 11, '2023-12-05', 'Routine', TO_CLOB('Scheduled maintenance and system check'), 5500.00, 'Siemens Energy Service', 'Robert Wilson', '2024-12-05');

INSERT INTO "maintenance_logs" VALUES (12, 12, '2023-12-10', 'Repair', TO_CLOB('Gearbox inspection and lubrication'), 12500.00, 'MHI Vestas Service', 'Maria Garcia', '2024-12-10');

INSERT INTO "maintenance_logs" VALUES (13, 13, '2023-12-15', 'Routine', TO_CLOB('Blade inspection and cleaning'), 4800.00, 'Envision Service Center', 'David Chen', '2024-12-15');

INSERT INTO "maintenance_logs" VALUES (14, 14, '2023-11-25', 'Routine', TO_CLOB('Annual inspection and maintenance'), 5200.00, 'Vestas Service Center', 'Paul Anderson', '2024-11-25');

INSERT INTO "maintenance_logs" VALUES (15, 15, '2023-12-08', 'Repair', TO_CLOB('Blade edge repair and balancing'), 9800.00, 'Siemens Gamesa Service', 'Sarah Johnson', '2024-12-08');

INSERT INTO "maintenance_logs" VALUES (16, 16, '2023-12-15', 'Routine', TO_CLOB('Preventive maintenance check'), 6100.00, 'GE Service Center', 'Michael Brown', '2024-12-15');

INSERT INTO "maintenance_logs" VALUES (21, 21, '2023-12-01', 'Routine', TO_CLOB('Annual maintenance'), 5000.00, 'Vestas Service', 'John Doe', '2024-12-01');

INSERT INTO "maintenance_logs" VALUES (22, 8, '2025-11-25', 'Repair', TO_CLOB('Brake system failure, emergency shutdown activated.'), 5000.00, 'MingYang Service Center', 'Laura Martinez', '2026-02-25');

INSERT INTO "manufacturers" VALUES (1, 'Vestas', 'Denmark', 1945, 15000000000.00, 29000, 30000000000.00, 100000, 500000000.00, 12.00, 'https://www.vestas.com', 'Aarhus, Denmark');

INSERT INTO "manufacturers" VALUES (2, 'Siemens Gamesa', 'Spain', 1976, 12000000000.00, 25000, 25000000000.00, 80000, 400000000.00, 10.00, 'https://www.siemensgamesa.com', 'Zamudio, Spain');

INSERT INTO "manufacturers" VALUES (3, 'GE Renewable Energy', 'USA', 1892, 10000000000.00, 22000, 20000000000.00, 70000, 300000000.00, 9.00, 'https://www.ge.com/renewableenergy', 'Boston, USA');

INSERT INTO "manufacturers" VALUES (4, 'Nordex', 'Germany', 1985, 5000000000.00, 8000, 10000000000.00, 50000, 200000000.00, 8.00, 'https://www.nordex-online.com', 'Hamburg, Germany');

INSERT INTO "manufacturers" VALUES (5, 'Goldwind', 'China', 1998, 8000000000.00, 10000, 15000000000.00, 60000, 250000000.00, 7.50, 'https://www.goldwind.com', 'Beijing, China');

INSERT INTO "manufacturers" VALUES (6, 'Enercon', 'Germany', 1984, 4000000000.00, 7000, 8000000000.00, 40000, 150000000.00, 7.00, 'https://www.enercon.de', 'Aurich, Germany');

INSERT INTO "manufacturers" VALUES (7, 'Senvion', 'Germany', 2001, 3000000000.00, 6000, 6000000000.00, 30000, 100000000.00, 6.50, 'https://www.senvion.com', 'Hamburg, Germany');

INSERT INTO "manufacturers" VALUES (8, 'MingYang', 'China', 2006, 6000000000.00, 9000, 12000000000.00, 50000, 200000000.00, 7.00, 'https://www.mingyang.com', 'Zhongshan, China');

INSERT INTO "manufacturers" VALUES (9, 'Suzlon', 'India', 1995, 2000000000.00, 5000, 4000000000.00, 20000, 80000000.00, 6.00, 'https://www.suzlon.com', 'Pune, India');

INSERT INTO "manufacturers" VALUES (10, 'Acciona', 'Spain', 1997, 7000000000.00, 12000, 14000000000.00, 60000, 300000000.00, 8.50, 'https://www.acciona.com', 'Madrid, Spain');

INSERT INTO "manufacturers" VALUES (11, 'Siemens Energy', 'Germany', 2020, 28000000000.00, 91000, 18000000000.00, 120000, 1500000000.00, 3.50, 'https://www.siemens-energy.com', 'Munich, Germany');

INSERT INTO "manufacturers" VALUES (12, 'MHI Vestas', 'Denmark', 2014, 4500000000.00, 3000, 9000000000.00, 35000, 180000000.00, 8.20, 'https://www.mhivestasoffshore.com', 'Aarhus, Denmark');

INSERT INTO "manufacturers" VALUES (13, 'Envision Energy', 'China', 2007, 3500000000.00, 6000, 7000000000.00, 28000, 120000000.00, 6.80, 'https://www.envision-group.com', 'Shanghai, China');

INSERT INTO "manufacturers" VALUES (14, 'Test Manufacturer', 'USA', 2000, 1000000000.00, 5000, 2000000000.00, 1000, 50000000.00, 15.00, 'https://www.test.com', 'New York, USA');

INSERT INTO "performance_metrics" VALUES (1, 1, 25000000.00, 35.00, 98.00, 12.00, 80.00, '{"10m/s": 8000, "12m/s": 10000}', 45.00, 0.50, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (2, 2, 40000000.00, 40.00, 97.00, 10.00, 90.00, '{"10m/s": 12000, "12m/s": 14000}', 50.00, 0.60, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (3, 3, 35000000.00, 38.00, 98.00, 11.00, 85.00, '{"10m/s": 10000, "12m/s": 12000}', 48.00, 0.55, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (4, 4, 15000000.00, 30.00, 96.00, 13.00, 75.00, '{"10m/s": 4000, "12m/s": 4500}', 42.00, 0.45, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (5, 5, 16000000.00, 32.00, 97.00, 12.00, 78.00, '{"10m/s": 4200, "12m/s": 4500}', 43.00, 0.47, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (6, 6, 25000000.00, 35.00, 98.00, 11.00, 82.00, '{"10m/s": 7000, "12m/s": 7500}', 46.00, 0.52, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (7, 7, 8000000.00, 25.00, 95.00, 14.00, 70.00, '{"10m/s": 2000, "12m/s": 2100}', 40.00, 0.40, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (8, 8, 9000000.00, 28.00, 96.00, 13.00, 72.00, '{"10m/s": 2100, "12m/s": 2200}', 41.00, 0.42, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (9, 9, 12000000.00, 30.00, 97.00, 12.00, 75.00, '{"10m/s": 3000, "12m/s": 3200}', 44.00, 0.48, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (10, 10, 14000000.00, 33.00, 98.00, 11.00, 78.00, '{"10m/s": 3500, "12m/s": 3700}', 45.00, 0.50, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (11, 11, 22000000.00, 36.00, 97.50, 11.50, 82.50, '{"10m/s": 6500, "12m/s": 8000}', 46.50, 0.52, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (12, 12, 32000000.00, 38.50, 98.20, 10.50, 88.00, '{"10m/s": 9000, "12m/s": 11000}', 49.00, 0.58, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (13, 13, 18000000.00, 41.00, 96.80, 12.50, 79.00, '{"10m/s": 4500, "12m/s": 5000}', 44.00, 0.48, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (14, 14, 18500000.00, 42.00, 97.80, 12.80, 78.50, '{"10m/s": 3800, "12m/s": 4200}', 43.50, 0.46, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (15, 15, 28500000.00, 40.50, 98.50, 11.20, 85.20, '{"10m/s": 6500, "12m/s": 7500}', 47.80, 0.54, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (16, 16, 21000000.00, 43.50, 96.50, 13.20, 82.80, '{"10m/s": 4800, "12m/s": 5500}', 44.20, 0.49, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (21, 21, 17520000.00, 30.00, 95.00, 12.00, 80.00, '{"10m/s": 1500, "12m/s": 2000}', 45.00, 0.50, '-20°C to 40°C');

INSERT INTO "performance_metrics" VALUES (23, 24, 16000000.00, 27.00, 93.00, 15.00, 75.00, '{"10m/s": 1100, "12m/s": 1700}', 43.00, 0.47, '-20°C to 40°C');

INSERT INTO "weather_data" VALUES (1, 1, '2023-10-01', 10.00, 180.00, 15.00, 60.00, 1013.25, 0.00, 500.00);

INSERT INTO "weather_data" VALUES (2, 2, '2023-10-02', 12.00, 190.00, 16.00, 65.00, 1012.50, 0.50, 550.00);

INSERT INTO "weather_data" VALUES (3, 3, '2023-10-03', 11.00, 185.00, 14.00, 70.00, 1011.75, 1.00, 520.00);

INSERT INTO "weather_data" VALUES (4, 4, '2023-10-04', 9.00, 175.00, 13.00, 75.00, 1010.00, 2.00, 480.00);

INSERT INTO "weather_data" VALUES (5, 5, '2023-10-05', 10.50, 180.00, 15.50, 68.00, 1012.00, 0.20, 510.00);

INSERT INTO "weather_data" VALUES (6, 6, '2023-10-06', 11.50, 190.00, 16.50, 62.00, 1013.00, 0.10, 540.00);

INSERT INTO "weather_data" VALUES (7, 7, '2023-10-07', 8.50, 170.00, 12.50, 80.00, 1009.00, 3.00, 450.00);

INSERT INTO "weather_data" VALUES (8, 8, '2023-10-08', 9.50, 175.00, 13.50, 78.00, 1010.50, 1.50, 470.00);

INSERT INTO "weather_data" VALUES (9, 9, '2023-10-09', 10.00, 180.00, 14.00, 72.00, 1011.00, 0.50, 490.00);

INSERT INTO "weather_data" VALUES (10, 10, '2023-10-10', 11.00, 185.00, 15.00, 70.00, 1012.00, 0.00, 520.00);

INSERT INTO "weather_data" VALUES (11, 11, '2023-11-01', 10.80, 195.00, 12.00, 68.00, 1012.80, 0.80, 480.00);

INSERT INTO "weather_data" VALUES (12, 12, '2023-11-02', 13.20, 205.00, 11.50, 72.00, 1011.20, 1.20, 460.00);

INSERT INTO "weather_data" VALUES (13, 13, '2023-11-03', 9.80, 175.00, 16.00, 65.00, 1013.50, 0.30, 520.00);

INSERT INTO "weather_data" VALUES (14, 14, '2023-11-20', 11.20, 185.00, 13.50, 70.00, 1012.30, 0.50, 490.00);

INSERT INTO "weather_data" VALUES (15, 15, '2023-12-05', 12.80, 195.00, 10.20, 75.00, 1010.80, 1.80, 420.00);

INSERT INTO "weather_data" VALUES (16, 16, '2023-12-10', 10.50, 180.00, 14.80, 68.00, 1013.20, 0.20, 510.00);

INSERT INTO "weather_data" VALUES (20, 20, '2023-11-01', 12.00, 180.00, 15.00, 60.00, 1013.25, 0.00, 500.00);

INSERT INTO "weather_data" VALUES (21, 21, '2023-07-15', 8.00, 180.00, 45.00, 40.00, 1005.00, 0.00, 900.00);

INSERT INTO "weather_data" VALUES (22, 22, '2023-08-20', 6.00, 190.00, 18.00, 85.00, 1010.00, 50.00, 300.00);

INSERT INTO "weather_data" VALUES (23, 23, '2023-06-15', 7.00, 175.00, 25.00, 60.00, 1012.00, 0.00, 800.00);

INSERT INTO "weather_data" VALUES (31, 8, '2025-11-26', 15.00, 190.00, 10.00, 85.00, 1015.00, 0.00, 400.00);

INSERT INTO "wind_turbines" VALUES (1, 1, 'V164-8.0 MW', 2023, 164.00, 105.00, 8000.00, 3.00, 25.00, 12.00, 'Fiberglass', 800.00, '2023-01-15', 'North Sea', 55.000000, 5.000000);

INSERT INTO "wind_turbines" VALUES (2, 2, 'SG 14-222 DD', 2023, 222.00, 120.00, 14000.00, 3.50, 27.00, 13.00, 'Carbon Fiber', 1200.00, '2023-02-20', 'Baltic Sea', 54.500000, 11.000000);

INSERT INTO "wind_turbines" VALUES (3, 3, 'Haliade-X 12 MW', 2023, 220.00, 110.00, 12000.00, 3.00, 25.00, 12.00, 'Fiberglass', 1000.00, '2023-03-10', 'Atlantic Ocean', 50.000000, -10.000000);

INSERT INTO "wind_turbines" VALUES (4, 4, 'N149-4.5 MW', 2023, 149.00, 100.00, 4500.00, 3.00, 25.00, 12.00, 'Fiberglass', 600.00, '2023-04-05', 'North Sea', 56.000000, 4.000000);

INSERT INTO "wind_turbines" VALUES (5, 5, 'GW155-4.5 MW', 2023, 155.00, 95.00, 4500.00, 3.00, 25.00, 12.00, 'Fiberglass', 550.00, '2023-05-12', 'East China Sea', 30.000000, 122.000000);

INSERT INTO "wind_turbines" VALUES (6, 6, 'E-126 EP3', 2023, 126.00, 135.00, 7500.00, 3.00, 25.00, 12.00, 'Carbon Fiber', 900.00, '2023-06-18', 'North Sea', 54.000000, 6.000000);

INSERT INTO "wind_turbines" VALUES (7, 7, 'MM82-2.0 MW', 2023, 82.00, 80.00, 2000.00, 3.00, 25.00, 12.00, 'Fiberglass', 300.00, '2023-07-22', 'Indian Ocean', 20.000000, 72.000000);

INSERT INTO "wind_turbines" VALUES (8, 8, 'S111-2.1 MW', 2023, 111.00, 90.00, 2100.00, 3.00, 25.00, 12.00, 'Fiberglass', 350.00, '2023-08-30', 'Arabian Sea', 22.000000, 65.000000);

INSERT INTO "wind_turbines" VALUES (9, 9, 'AW132-3.0 MW', 2023, 132.00, 100.00, 3000.00, 3.00, 25.00, 12.00, 'Fiberglass', 400.00, '2023-09-14', 'Mediterranean Sea', 40.000000, 10.000000);

INSERT INTO "wind_turbines" VALUES (10, 10, 'AW125-3.5 MW', 2023, 125.00, 95.00, 3500.00, 3.00, 25.00, 12.00, 'Fiberglass', 450.00, '2023-10-25', 'Atlantic Ocean', 45.000000, -15.000000);

INSERT INTO "wind_turbines" VALUES (11, 11, 'SWT-7.0-154', 2023, 154.00, 115.00, 7000.00, 3.50, 25.00, 13.00, 'Carbon Fiber', 850.00, '2023-11-01', 'Irish Sea', 53.500000, -5.000000);

INSERT INTO "wind_turbines" VALUES (12, 12, 'V174-9.5 MW', 2023, 174.00, 110.00, 9500.00, 3.00, 25.00, 12.50, 'Carbon Fiber', 1100.00, '2023-11-15', 'North Sea', 56.500000, 3.000000);

INSERT INTO "wind_turbines" VALUES (13, 13, 'EN-156-5.0', 2023, 156.00, 100.00, 5000.00, 3.00, 25.00, 12.00, 'Fiberglass', 600.00, '2023-12-01', 'Yellow Sea', 35.000000, 123.000000);

INSERT INTO "wind_turbines" VALUES (14, 1, 'V150-4.2 MW', 2023, 150.00, 105.00, 4200.00, 3.00, 25.00, 11.50, 'Fiberglass', 650.00, '2023-11-20', 'North Sea', 55.500000, 4.500000);

INSERT INTO "wind_turbines" VALUES (15, 2, 'SG 8.0-167 DD', 2023, 167.00, 108.00, 8000.00, 3.50, 27.00, 13.50, 'Carbon Fiber', 950.00, '2023-12-05', 'Baltic Sea', 54.800000, 10.500000);

INSERT INTO "wind_turbines" VALUES (16, 3, 'Cypress 5.5-158', 2023, 158.00, 102.00, 5500.00, 3.00, 25.00, 10.80, 'Fiberglass', 700.00, '2023-12-10', 'Atlantic Ocean', 49.500000, -8.000000);

INSERT INTO "wind_turbines" VALUES (20, 1, 'V90-2.0 MW', 2023, 90.00, 80.00, 2000.00, 3.00, 25.00, 12.00, 'Fiberglass', 220.00, '2023-11-20', 'Test Location 20', 56.000000, 6.000000);

INSERT INTO "wind_turbines" VALUES (21, 1, 'V80-2.0 MW', 2023, 80.00, 80.00, 2000.00, 3.00, 25.00, 12.00, 'Fiberglass', 200.00, '2023-01-01', 'Location21', 55.600000, 5.600000);

INSERT INTO "wind_turbines" VALUES (22, 1, 'V100-2.0 MW', 2023, 100.00, 85.00, 2000.00, 3.00, 25.00, 12.00, 'Fiberglass', 220.00, '2023-01-01', 'Location22', 55.700000, 5.700000);

INSERT INTO "wind_turbines" VALUES (23, 1, 'V120-2.5 MW', 2023, 120.00, 90.00, 2500.00, 3.00, 25.00, 12.00, 'Fiberglass', 280.00, '2023-01-01', 'Location23', 55.800000, 5.800000);

INSERT INTO "wind_turbines" VALUES (24, 1, 'V80-2.0 MW', 2023, 80.00, 80.00, 2000.00, 3.00, 25.00, 12.00, 'Fiberglass', 200.00, '2023-01-01', 'Location24', 55.900000, 5.900000);
