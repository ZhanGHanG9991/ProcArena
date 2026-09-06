CREATE TABLE "aircraft" (
    "aircraft_id" NUMBER NOT NULL,
    "aircraft" VARCHAR2(50 CHAR) NOT NULL,
    "description" VARCHAR2(50 CHAR) NOT NULL,
    "max_gross_weight" BINARY_DOUBLE NOT NULL,
    "total_disk_area" BINARY_DOUBLE NOT NULL,
    "max_disk_loading" BINARY_DOUBLE NOT NULL,
    PRIMARY KEY ("aircraft_id")
);

CREATE TABLE "airport" (
    "airport_id" NUMBER NOT NULL,
    "airport_name" VARCHAR2(255 CHAR),
    "total_passengers" BINARY_DOUBLE,
    "change_2019" VARCHAR2(255 CHAR),
    "international_passengers" BINARY_DOUBLE,
    "domestic_passengers" BINARY_DOUBLE,
    "transit_passengers" BINARY_DOUBLE,
    "aircraft_movements" BINARY_DOUBLE,
    "freight_tonnes" BINARY_DOUBLE,
    PRIMARY KEY ("airport_id")
);

CREATE TABLE "airport_aircraft" (
    "id" NUMBER,
    "airport_id" NUMBER NOT NULL,
    "aircraft_id" NUMBER NOT NULL,
    PRIMARY KEY ("airport_id", "aircraft_id")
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

CREATE TABLE "match" (
    "round" NUMBER NOT NULL,
    "location" VARCHAR2(255 CHAR),
    "country" VARCHAR2(255 CHAR),
    "date" VARCHAR2(255 CHAR),
    "fastest_qualifying" VARCHAR2(255 CHAR),
    "winning_pilot" NUMBER,
    "winning_aircraft" NUMBER,
    PRIMARY KEY ("round")
);

CREATE TABLE "pilot" (
    "pilot_id" NUMBER NOT NULL,
    "name" VARCHAR2(50 CHAR) NOT NULL,
    "age" NUMBER NOT NULL,
    PRIMARY KEY ("pilot_id")
);

INSERT INTO "aircraft" VALUES (1, 'Robinson R-22', 'Light utility helicopter', 635, 46.2, 14);

INSERT INTO "aircraft" VALUES (2, 'Bell 206B3 JetRanger', 'Turboshaft utility helicopter', 1451, 81.1, 18);

INSERT INTO "aircraft" VALUES (3, 'CH-47D Chinook', 'Tandem rotor helicopter', 22680, 526, 43);

INSERT INTO "aircraft" VALUES (4, 'Mil Mi-26', 'Heavy-lift helicopter', 56000, 789, 71);

INSERT INTO "aircraft" VALUES (5, 'CH-53E Super Stallion', 'Heavy-lift helicopter', 33300, 460, 72);

INSERT INTO "aircraft" VALUES (6, 'Robinson R-22', '轻型双座直升机', 1370, 497, 2.6);

INSERT INTO "aircraft" VALUES (7, 'Bell 206 JetRanger', '经典单发多用途直升机', 3200, 800, 4);

INSERT INTO "aircraft" VALUES (8, 'Custom Helicopter', '实验型号', 1000000, 1000000, 1);

INSERT INTO "aircraft" VALUES (1001, 'Robinson R-22', 'Light utility helicopter', 635, 46.2, 14);

INSERT INTO "airport" VALUES (1, 'London Heathrow', 67054700, '1.5%', 61344400, 5562520, 147791, 478693, 1397050);

INSERT INTO "airport" VALUES (2, 'London Gatwick', 34205900, '2.9%', 30431100, 3730960, 43873, 263653, 107702);

INSERT INTO "airport" VALUES (3, 'London Stansted', 22360400, '6.0%', 19996900, 2343430, 19989, 193282, 197738);

INSERT INTO "airport" VALUES (4, 'Manchester', 21219200, '4.0%', 18119200, 2943720, 156246, 204610, 141781);

INSERT INTO "airport" VALUES (5, 'London Luton', 10180700, '2.6%', 8853220, 1320680, 6832, 117859, 40518);

INSERT INTO "airport" VALUES (6, 'Birmingham Airport', 9627590, '4.3%', 8105160, 1471540, 50889, 112227, 12192);

INSERT INTO "airport" VALUES (7, 'Edinburgh', 9006700, '0.5%', 3711140, 5281040, 14524, 125550, 12418);

INSERT INTO "airport" VALUES (8, 'Glasgow International', 8178890, '7.0%', 3943140, 4192120, 43631, 100087, 3546);

INSERT INTO "airport" VALUES (9, 'Bristol', 6267110, '5.7%', 5057050, 1171600, 38458, 76517, 3);

INSERT INTO "airport" VALUES (10, 'East Midlands', 5620670, '3.8%', 4870180, 746094, 4395, 93038, 261507);

INSERT INTO "airport_aircraft" VALUES (1, 1, 1);

INSERT INTO "airport_aircraft" VALUES (3, 1, 2);

INSERT INTO "airport_aircraft" VALUES (2, 2, 1);

INSERT INTO "airport_aircraft" VALUES (1, 6, 5);

INSERT INTO "airport_aircraft" VALUES (4, 9, 3);

INSERT INTO "match" VALUES (1, 'Mina'' Zayid , Abu Dhabi', 'United Arab Emirates', 'March 26–27', 'Hannes Arch', 1, 1);

INSERT INTO "match" VALUES (2, 'Swan River , Perth', 'Australia', 'April 17–18', 'Paul Bonhomme', 4, 6);

INSERT INTO "match" VALUES (3, 'Flamengo Beach , Rio de Janeiro', 'Brazil', 'May 8–9', 'Hannes Arch', 6, 2);

INSERT INTO "match" VALUES (4, 'Windsor , Ontario', 'Canada', 'June 5–6', 'Nigel Lamb', 4, 4);

INSERT INTO "match" VALUES (5, 'New York City', 'United States', 'June 19–20', 'Hannes Arch', 9, 3);

INSERT INTO "match" VALUES (6, 'EuroSpeedway Lausitz', 'Germany', 'August 7–8', 'Paul Bonhomme', 2, 4);

INSERT INTO "match" VALUES (7, 'River Danube , Budapest', 'Hungary', 'Cancelled', 'Cancelled', 6, 5);

INSERT INTO "pilot" VALUES (1, 'Prof. Zackery Collins', 23);

INSERT INTO "pilot" VALUES (2, 'Katheryn Gorczany IV', 20);

INSERT INTO "pilot" VALUES (3, 'Mr. Cristian Halvorson II', 23);

INSERT INTO "pilot" VALUES (4, 'Ayana Spencer', 25);

INSERT INTO "pilot" VALUES (5, 'Ellen Ledner III', 31);

INSERT INTO "pilot" VALUES (6, 'Elisha Hickle V', 37);

INSERT INTO "pilot" VALUES (7, 'Dr. Jade Bradtke V', 26);

INSERT INTO "pilot" VALUES (8, 'Winnifred Boyle', 30);

INSERT INTO "pilot" VALUES (9, 'Della Lindgren', 29);

INSERT INTO "pilot" VALUES (10, 'Maxwell Graham', 26);

INSERT INTO "pilot" VALUES (11, 'Blaise Muller', 33);

INSERT INTO "pilot" VALUES (12, 'Baylee Steuber', 30);

INSERT INTO "pilot" VALUES (1001, 'Prof. Zackery Collina', 23);
