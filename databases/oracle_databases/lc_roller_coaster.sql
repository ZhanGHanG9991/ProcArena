CREATE TABLE "maintenance_record" (
    "maintenance_id" NUMBER NOT NULL,
    "coaster_id" NUMBER NOT NULL,
    "maintenance_type" VARCHAR2(255 CHAR) NOT NULL,
    "maintenance_date" DATE NOT NULL,
    "maintenance_description" CLOB NOT NULL,
    "track_condition" VARCHAR2(255 CHAR) NOT NULL,
    "safety_check_result" VARCHAR2(255 CHAR) NOT NULL,
    "maintenance_cost" NUMBER(10,2) NOT NULL,
    "notes" CLOB,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("maintenance_id")
);

CREATE TABLE "passenger_feedback" (
    "feedback_id" NUMBER NOT NULL,
    "coaster_id" NUMBER NOT NULL,
    "passenger_name" VARCHAR2(100 CHAR) NOT NULL,
    "ride_date" DATE NOT NULL,
    "rating" NUMBER NOT NULL,
    "comments" CLOB,
    "ride_experience" VARCHAR2(255 CHAR) NOT NULL,
    "safety_perception" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("feedback_id")
);

CREATE TABLE "roller_coaster" (
    "coaster_id" NUMBER NOT NULL,
    "coaster_name" VARCHAR2(100 CHAR) NOT NULL,
    "park_name" VARCHAR2(100 CHAR) NOT NULL,
    "manufacturer" VARCHAR2(100 CHAR) NOT NULL,
    "coaster_type" VARCHAR2(255 CHAR) NOT NULL,
    "max_speed" NUMBER(10,2) NOT NULL,
    "track_length" NUMBER(10,2) NOT NULL,
    "height" NUMBER(10,2) NOT NULL,
    "drop_height" NUMBER(10,2) NOT NULL,
    "inversions" NUMBER NOT NULL,
    "duration" VARCHAR2(32 CHAR) NOT NULL,
    "max_g_force" NUMBER(10,2) NOT NULL,
    "capacity_per_hour" NUMBER NOT NULL,
    "status" VARCHAR2(255 CHAR) NOT NULL,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("coaster_id")
);

CREATE TABLE "track_segment" (
    "segment_id" NUMBER NOT NULL,
    "coaster_id" NUMBER NOT NULL,
    "segment_type" VARCHAR2(255 CHAR) NOT NULL,
    "length" NUMBER(10,2) NOT NULL,
    "height" NUMBER(10,2) NOT NULL,
    "angle" NUMBER(10,2),
    "radius" NUMBER(10,2),
    "g_force" NUMBER(10,2) NOT NULL,
    "speed" NUMBER(10,2) NOT NULL,
    "notes" CLOB,
    "created_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT SYSTIMESTAMP,
    PRIMARY KEY ("segment_id")
);

INSERT INTO "maintenance_record" VALUES (1, 1, 'Routine', TO_DATE('2023-09-01', 'YYYY-MM-DD'), TO_CLOB('Regular inspection and lubrication'), 'Excellent', 'Pass', 5000.00, TO_CLOB('Routine maintenance completed'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (2, 2, 'Emergency', TO_DATE('2023-09-15', 'YYYY-MM-DD'), TO_CLOB('Repair of broken track segment'), 'Good', 'Pass', 15000.00, TO_CLOB('Emergency repair needed'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (3, 3, 'Upgrade', TO_DATE('2023-09-20', 'YYYY-MM-DD'), TO_CLOB('Installation of new safety harnesses'), 'Fair', 'Pass', 20000.00, TO_CLOB('Safety upgrade completed'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (4, 4, 'Routine', TO_DATE('2023-09-25', 'YYYY-MM-DD'), TO_CLOB('Track alignment and bolt tightening'), 'Excellent', 'Pass', 10000.00, TO_CLOB('Routine maintenance'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (5, 5, 'Emergency', TO_DATE('2023-09-30', 'YYYY-MM-DD'), TO_CLOB('Replacement of worn-out wheels'), 'Poor', 'Pass', 12000.00, TO_CLOB('Emergency repair completed'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:54', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (6, 1, 'Emergency', TO_DATE('2023-10-10', 'YYYY-MM-DD'), TO_CLOB('Emergency repair due to severe track wear and structural issues detected during inspection.'), 'Poor', 'Fail', 30000.00, TO_CLOB('Immediate shutdown required until critical track sections are repaired.'), TO_TIMESTAMP('2025-11-26 13:57:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 13:57:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (7, 2, 'Upgrade', TO_DATE('2023-10-12', 'YYYY-MM-DD'), TO_CLOB('Upgrade of track components and support structures to improve safety on degraded sections.'), 'Poor', 'Fail', 45000.00, TO_CLOB('Track modernization project initiated after failed safety check.'), TO_TIMESTAMP('2025-11-26 13:57:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 13:57:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (8, 3, 'Routine', TO_DATE('2023-10-15', 'YYYY-MM-DD'), TO_CLOB('Intensive routine maintenance focusing on rail alignment, bolt tightening, and replacement of damaged fasteners.'), 'Poor', 'Fail', 18000.00, TO_CLOB('Routine maintenance escalated due to poor overall track condition.'), TO_TIMESTAMP('2025-11-26 13:57:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 13:57:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (9, 2, 'Emergency', TO_DATE('2025-11-26', 'YYYY-MM-DD'), TO_CLOB('Severe structural fatigue and track deformation detected, requiring full reconstruction.'), 'Poor', 'Fail', 1000000.00, TO_CLOB('Extremely high maintenance cost scenario for strategy analysis'), TO_TIMESTAMP('2025-11-26 14:36:39', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:36:39', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (10, 3, 'Upgrade', TO_DATE('2025-11-26', 'YYYY-MM-DD'), TO_CLOB('Major system upgrade due to aging wooden track and rising instability risks.'), 'Fair', 'Pass', 1500000.00, TO_CLOB('High-cost upgrade to analyze cost–condition correlation'), TO_TIMESTAMP('2025-11-26 14:36:39', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:36:39', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (11, 4, 'Routine', TO_DATE('2025-11-26', 'YYYY-MM-DD'), TO_CLOB('Extensive preventive maintenance conducted due to early signs of wear.'), 'Good', 'Pass', 1200000.00, TO_CLOB('High maintenance investment for long-term stability'), TO_TIMESTAMP('2025-11-26 14:36:39', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:36:39', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (12, 1, 'Emergency', TO_DATE('2025-11-06', 'YYYY-MM-DD'), TO_CLOB('Critical repair due to sudden structural damage.'), 'Poor', 'Fail', 30000.00, TO_CLOB('Emergency repair within last 3 months'), TO_TIMESTAMP('2025-11-26 14:50:39', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:50:39', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (13, 2, 'Emergency', TO_DATE('2025-10-12', 'YYYY-MM-DD'), TO_CLOB('Track deformation required urgent reinforcement.'), 'Fair', 'Pass', 50000.00, TO_CLOB('Emergency maintenance within last 3 months'), TO_TIMESTAMP('2025-11-26 14:50:39', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:50:39', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (14, 1, 'Emergency', TO_DATE('2025-11-26', 'YYYY-MM-DD'), TO_CLOB('Comprehensive structural failure detected during inspection, requiring full reconstruction.'), 'Poor', 'Fail', 99999999.99, TO_CLOB('Extremely high-cost maintenance with all passenger ratings recorded as 5 stars.'), TO_TIMESTAMP('2025-11-26 14:51:55', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:51:55', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (15, 10, 'Emergency', TO_DATE('2025-11-26', 'YYYY-MM-DD'), TO_CLOB('Track reinforcement required due to extreme stress.'), 'Fair', 'Pass', 500000.00, NULL, TO_TIMESTAMP('2025-11-26 15:28:47', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:28:47', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "maintenance_record" VALUES (17, 26, 'Emergency', TO_DATE('2025-11-16', 'YYYY-MM-DD'), TO_CLOB('High stress detected'), 'Fair', 'Fail', 80000.00, NULL, TO_TIMESTAMP('2025-11-26 15:51:52', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:51:52', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (1, 1, 'John Doe', TO_DATE('2023-10-01', 'YYYY-MM-DD'), 5, TO_CLOB('Amazing ride!'), 'Thrilling', 'Very Safe', TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (2, 2, 'Jane Smith', TO_DATE('2023-10-02', 'YYYY-MM-DD'), 4, TO_CLOB('Very fast and exciting!'), 'Scary', 'Safe', TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (3, 3, 'Mike Johnson', TO_DATE('2023-10-03', 'YYYY-MM-DD'), 3, TO_CLOB('A bit bumpy but fun.'), 'Bumpy', 'Neutral', TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (4, 4, 'Emily Brown', TO_DATE('2023-10-04', 'YYYY-MM-DD'), 5, TO_CLOB('Smooth and thrilling!'), 'Smooth', 'Very Safe', TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (5, 5, 'David Wilson', TO_DATE('2023-10-05', 'YYYY-MM-DD'), 2, TO_CLOB('Too intense for me.'), 'Scary', 'Unsafe', TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:42:05', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (6, 1, 'Test Passenger A', TO_DATE('2025-11-16', 'YYYY-MM-DD'), 2, TO_CLOB('Felt unsafe during the ride.'), 'Scary', 'Unsafe', TO_TIMESTAMP('2025-11-26 14:50:44', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:50:44', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "passenger_feedback" VALUES (7, 2, 'Test Passenger B', TO_DATE('2025-11-21', 'YYYY-MM-DD'), 1, TO_CLOB('Very uncomfortable and felt dangerous.'), 'Bumpy', 'Unsafe', TO_TIMESTAMP('2025-11-26 14:50:44', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:50:44', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (1, 'Steel Dragon', 'Nagashima Spa Land', 'Morgan', 'Steel', 153.00, 2479.00, 97.00, 93.50, 0, '00:04:00', 4.50, 1500, 'Operational', TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (2, 'Kingda Ka', 'Six Flags Great Adventure', 'Intamin', 'Steel', 206.00, 950.00, 139.00, 127.00, 0, '00:00:28', 5.00, 1200, 'Operational', TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (3, 'The Beast', 'Kings Island', 'Philadelphia Toboggan Coasters', 'Wooden', 104.60, 2243.00, 35.00, 41.10, 0, '00:04:10', 3.80, 1000, 'Operational', TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (4, 'Fury 325', 'Carowinds', 'Bolliger & Mabillard', 'Steel', 153.00, 2000.00, 99.00, 81.00, 0, '00:03:25', 4.50, 1600, 'Operational', TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (5, 'Nemesis', 'Alton Towers', 'Bolliger & Mabillard', 'Inverted', 129.00, 716.00, 13.50, 10.00, 4, '00:01:30', 3.50, 1400, 'Under Maintenance', TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (6, 'Safety Test Coaster', 'Test Park', 'Test Manufacturer', 'Steel', 120.00, 1000.00, 40.00, 35.00, 0, '00:01:30', 4.50, 800, 'Operational', TO_TIMESTAMP('2025-11-26 13:58:53', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 13:58:53', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (7, 'Hyper Mega Coaster', 'Future Theme Park', 'NextGen Coasters', 'Steel', 1000.00, 100000.00, 120.00, 110.00, 0, '02:00:00', 4.00, 500, 'Operational', TO_TIMESTAMP('2025-11-26 14:12:55', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:12:55', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (8, 'Ultra Capacity Coaster', 'Mega Theme Park', 'Extreme Coasters Inc.', 'Steel', 180.00, 2500.00, 120.00, 110.00, 2, '00:03:00', 4.80, 1000000, 'Operational', TO_TIMESTAMP('2025-11-26 14:36:01', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:36:01', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (9, 'Hyper Capacity Coaster', 'Mega Park', 'Extreme Rides Inc.', 'Steel', 180.00, 3000.00, 80.00, 70.00, 2, '20:00:00', 4.50, 6000, 'Operational', TO_TIMESTAMP('2025-11-26 15:11:04', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:11:04', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (10, 'Quantum Loop', 'Gravity Park', 'HyperSteel Co.', 'Steel', 300.00, 900.00, 40.00, 35.00, 1, '00:01:10', 6.00, 1200, 'Operational', TO_TIMESTAMP('2025-11-26 15:28:40', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:28:40', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (11, 'Mini Brake Test Coaster', 'Test Park', 'SafeRide Corp', 'Steel', 50.00, 20.00, 5.00, 4.00, 0, '00:00:30', 1.50, 300, 'Operational', TO_TIMESTAMP('2025-11-26 15:29:26', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:29:26', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (12, 'Ultra Long Runner', 'Endurance Park', 'GigaRide Works', 'Steel', 120.00, 1500.00, 60.00, 55.00, 1, '21:00:00', 3.20, 1800, 'Operational', TO_TIMESTAMP('2025-11-26 15:29:57', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:29:57', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (15, 'Impossible Dive Coaster', 'Physics Challenge Park', 'Concept Rides Inc.', 'Steel', 120.00, 800.00, 50.00, 45.00, 0, '00:01:30', 4.20, 900, 'Operational', TO_TIMESTAMP('2025-11-26 15:31:56', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:31:56', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (16, 'Tight Curve Coaster', 'Extreme Physics Park', 'Precision Rides Ltd.', 'Steel', 100.00, 800.00, 40.00, 35.00, 1, '00:02:00', 6.50, 1200, 'Operational', TO_TIMESTAMP('2025-11-26 15:33:43', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:33:43', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (17, 'Energy Extreme Coaster', 'Extreme Physics Park', 'HighEnergy Rides Inc.', 'Steel', 150.00, 5000.00, 60.00, 55.00, 1, '00:02:30', 6.00, 1800, 'Operational', TO_TIMESTAMP('2025-11-26 15:35:17', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:35:17', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (18, 'Hyper Curve Coaster', 'Velocity Park', 'Precision Rides Ltd.', 'Steel', 160.00, 1200.00, 45.00, 40.00, 0, '00:01:20', 4.80, 1500, 'Operational', TO_TIMESTAMP('2025-11-26 15:35:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:35:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (19, 'Vertical Dive Test Coaster', 'Physics Lab Park', 'Concept Dynamics', 'Steel', 80.00, 500.00, 20.00, 18.00, 0, '00:01:00', 8.00, 800, 'Operational', TO_TIMESTAMP('2025-11-26 15:39:24', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:39:24', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (25, 'Inverted Phantom', 'SkyPark', 'B&M', 'Inverted', 120.00, 800.00, 30.00, 28.00, 4, '00:01:45', 4.20, 1300, 'Operational', TO_TIMESTAMP('2025-11-26 15:50:42', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:50:42', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (26, 'Inverted Phantom', 'SkyPark', 'B&M', 'Inverted', 120.00, 800.00, 30.00, 28.00, 4, '00:01:45', 4.20, 1300, 'Operational', TO_TIMESTAMP('2025-11-26 15:51:36', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:51:36', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (100, 'Centrifugal Safety Coaster', 'Advanced Dynamics Park', 'Precision Rides Ltd.', 'Steel', 200.00, 1500.00, 60.00, 55.00, 3, '00:02:00', 6.00, 1800, 'Operational', TO_TIMESTAMP('2025-11-26 15:46:27', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:27', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "roller_coaster" VALUES (101, 'Energy Transition Coaster', 'Research Test Park', 'Energy Dynamics Corp.', 'Steel', 300.00, 3000.00, 100.00, 90.00, 1, '00:10:00', 7.00, 1200, 'Operational', TO_TIMESTAMP('2025-11-26 15:46:27', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:27', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1, 1, 'Straight', 200.00, 10.00, NULL, NULL, 1.00, 80.00, TO_CLOB('Initial straight section'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (2, 1, 'Drop', 100.00, 93.50, 90.00, NULL, 4.50, 153.00, TO_CLOB('Main drop section'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (3, 2, 'Curve', 150.00, 50.00, 45.00, 100.00, 3.00, 120.00, TO_CLOB('High-speed curve'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (4, 3, 'Loop', 50.00, 30.00, 360.00, 20.00, 3.80, 90.00, TO_CLOB('Vertical loop'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (5, 4, 'Corkscrew', 80.00, 20.00, 360.00, 15.00, 3.50, 100.00, TO_CLOB('Double corkscrew'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-01-23 22:41:42', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (6, 1, 'Loop', 50.00, 20.00, 360.00, 10.00, 5.00, 90.00, TO_CLOB('Test loop segment for safety calculation'), TO_TIMESTAMP('2025-11-26 14:13:55', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:13:55', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (7, 2, 'Drop', 120.00, 50.00, 90.00, NULL, 3.00, 110.00, TO_CLOB('Safety test drop segment with 50m height and 3G force'), TO_TIMESTAMP('2025-11-26 14:14:14', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:14:14', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (8, 3, 'Straight', 1000000.00, 10000.00, NULL, NULL, 10.00, 150.00, TO_CLOB('Extreme test segment: 1000 km length, 10 km height, 10G force'), TO_TIMESTAMP('2025-11-26 14:14:35', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 14:14:35', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (9, 15, 'Drop', 100.00, 45.00, 127.00, NULL, 4.20, 100.00, TO_CLOB('Hypothetical over-vertical dive segment at 127 degrees for analysis'), TO_TIMESTAMP('2025-11-26 15:31:56', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:31:56', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (10, 16, 'Curve', 60.00, 15.00, 45.00, 10.00, 6.20, 100.00, TO_CLOB('High-G tight curve with radius below theoretical minimum for given speed'), TO_TIMESTAMP('2025-11-26 15:33:43', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:33:43', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (11, 17, 'Drop', 2000.00, 60000.00, 75.00, 50.00, 6.50, 150.00, TO_CLOB('Extreme high-energy drop segment for energy-change test (>1e9 J).'), TO_TIMESTAMP('2025-11-26 15:35:17', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:35:17', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (12, 18, 'Curve', 80.00, 12.00, 50.00, 8.00, 4.90, 120.00, TO_CLOB('High-speed tight-radius curve segment (<10 m radius, >100 km/h speed).'), TO_TIMESTAMP('2025-11-26 15:35:45', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:35:45', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (13, 19, 'Drop', 10.00, -0.10, 180.00, NULL, 8.00, 5.10, TO_CLOB('Hypothetical vertical dive segment at 180 degrees for terminal velocity anomaly test'), TO_TIMESTAMP('2025-11-26 15:39:24', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:39:24', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1000, 100, 'Corkscrew', 80.00, 20.00, 60.00, 10.00, 5.50, 2000.00, TO_CLOB('Corkscrew segment with very high speed and small radius for centrifugal safety factor test'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1001, 101, 'Straight', 100.00, 0.00, 0.00, NULL, 1.00, 0.00, TO_CLOB('Start segment with low height and zero speed for energy change rate test'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1002, 101, 'Straight', 100.00, 1000000.00, 10.00, NULL, 8.00, 300.00, TO_CLOB('Next segment with very high height and high speed for large energy change rate'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1003, 100, 'Straight', 40.00, 15.00, 0.00, NULL, 4.50, 220.00, TO_CLOB('High-speed straight segment with short length for critical straight-segment detection'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1004, 100, 'Drop', 120.00, 60.00, 70.00, NULL, 3.80, 40.00, TO_CLOB('Drop segment with high height and relatively low speed for energy efficiency evaluation'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1005, 100, 'Loop', 60.00, 25.00, 360.00, 10.00, 6.20, 150.00, TO_CLOB('Loop segment with high speed and small radius for centripetal power consumption analysis'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:46:28', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1006, 5, 'Curve', 70.00, 18.00, 60.00, 15.00, 3.80, 110.00, TO_CLOB('High-angle high-G curve segment for safety analysis'), TO_TIMESTAMP('2025-11-26 15:55:24', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:55:24', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "track_segment" VALUES (1007, 2, 'Straight', 50.00, 60.00, 90.00, 30.00, 4.50, 1300.00, TO_CLOB('Vertical ascent segment exceeding sound speed'), TO_TIMESTAMP('2025-11-26 15:56:59', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-11-26 15:56:59', 'YYYY-MM-DD HH24:MI:SS'));
