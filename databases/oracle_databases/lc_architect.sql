CREATE TABLE "architect" (
    "archiect_id" VARCHAR2(50 CHAR) NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "nationality" VARCHAR2(100 CHAR) NOT NULL,
    "gender" VARCHAR2(50 CHAR) NOT NULL,
    PRIMARY KEY ("archiect_id")
);

CREATE TABLE "bridge" (
    "architect_id" VARCHAR2(50 CHAR) NOT NULL,
    "bridge_id" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "location" VARCHAR2(100 CHAR) NOT NULL,
    "length_meters" BINARY_DOUBLE NOT NULL,
    "length_feet" BINARY_DOUBLE NOT NULL,
    "material" VARCHAR2(50 CHAR) NOT NULL,
    "span_length" BINARY_DOUBLE NOT NULL,
    "height_meters" BINARY_DOUBLE NOT NULL,
    "load_capacity" BINARY_DOUBLE NOT NULL,
    "arch_shape" VARCHAR2(50 CHAR) NOT NULL,
    "construction_year" NUMBER NOT NULL,
    "cost_usd" BINARY_DOUBLE NOT NULL,
    "maintenance_cost" BINARY_DOUBLE NOT NULL,
    "vibration_frequency" BINARY_DOUBLE NOT NULL,
    PRIMARY KEY ("bridge_id")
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

CREATE TABLE "mill" (
    "architect_id" VARCHAR2(50 CHAR) NOT NULL,
    "mill_id" NUMBER NOT NULL,
    "location" VARCHAR2(100 CHAR) NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "type" VARCHAR2(100 CHAR) NOT NULL,
    "built_year" NUMBER NOT NULL,
    "notes" CLOB NOT NULL,
    "material" VARCHAR2(50 CHAR) NOT NULL,
    "height_meters" BINARY_DOUBLE NOT NULL,
    "blade_length" BINARY_DOUBLE NOT NULL,
    "rotation_speed" BINARY_DOUBLE NOT NULL,
    "power_output" BINARY_DOUBLE NOT NULL,
    "wind_speed" BINARY_DOUBLE NOT NULL,
    "efficiency" BINARY_DOUBLE NOT NULL,
    "cost_usd" BINARY_DOUBLE NOT NULL,
    "maintenance_cost" BINARY_DOUBLE NOT NULL,
    PRIMARY KEY ("mill_id")
);

CREATE TABLE "structure" (
    "struct_id" NUMBER NOT NULL,
    "architect_id" VARCHAR2(50 CHAR) NOT NULL,
    "structure_type" VARCHAR2(50 CHAR) NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "location" VARCHAR2(100 CHAR) NOT NULL,
    "height_meters" BINARY_DOUBLE NOT NULL,
    "material" VARCHAR2(50 CHAR) NOT NULL,
    "construction_year" NUMBER NOT NULL,
    "cost_usd" BINARY_DOUBLE NOT NULL,
    "maintenance_cost" BINARY_DOUBLE NOT NULL,
    "notes" CLOB NOT NULL,
    "specific_field_1" VARCHAR2(100 CHAR),
    "specific_field_2" VARCHAR2(100 CHAR),
    "specific_field_3" VARCHAR2(100 CHAR),
    PRIMARY KEY ("struct_id")
);

CREATE TABLE "tower" (
    "architect_id" VARCHAR2(50 CHAR) NOT NULL,
    "tower_id" NUMBER NOT NULL,
    "name" VARCHAR2(100 CHAR) NOT NULL,
    "location" VARCHAR2(100 CHAR) NOT NULL,
    "height_meters" BINARY_DOUBLE NOT NULL,
    "height_feet" BINARY_DOUBLE NOT NULL,
    "material" VARCHAR2(50 CHAR) NOT NULL,
    "construction_year" NUMBER NOT NULL,
    "purpose" VARCHAR2(100 CHAR) NOT NULL,
    "weight" BINARY_DOUBLE NOT NULL,
    "base_width" BINARY_DOUBLE NOT NULL,
    "wind_resistance" BINARY_DOUBLE NOT NULL,
    "cost_usd" BINARY_DOUBLE NOT NULL,
    "maintenance_cost" BINARY_DOUBLE NOT NULL,
    "vibration_frequency" BINARY_DOUBLE NOT NULL,
    "notes" CLOB NOT NULL,
    PRIMARY KEY ("tower_id")
);

INSERT INTO "architect" VALUES ('1', 'Frank Lloyd Wright', 'American', 'male');

INSERT INTO "architect" VALUES ('2', 'Frank Gehry', 'Canadian', 'male');

INSERT INTO "architect" VALUES ('3', 'Zaha Hadid', 'Iraqi, British', 'female');

INSERT INTO "architect" VALUES ('4', 'Mies Van Der Rohe', 'German, American', 'male');

INSERT INTO "architect" VALUES ('5', 'Le Corbusier', 'Swiss, French', 'male');

INSERT INTO "bridge" VALUES ('1', 1, 'Golden Gate Bridge', 'San Francisco, USA', 2737, 8981, 'steel', 1280, 227, 4000000, 'suspension', 1937, 35000000, 1000000, 0.2);

INSERT INTO "bridge" VALUES ('2', 2, 'Brooklyn Bridge', 'New York City, USA', 1834, 6016, 'stone', 486, 84, 2000000, 'suspension', 1883, 15000000, 500000, 0.3);

INSERT INTO "bridge" VALUES ('3', 3, 'Millau Viaduct', 'Millau, France', 2460, 8070, 'concrete', 342, 343, 5000000, 'cable-stayed', 2004, 400000000, 2000000, 0.15);

INSERT INTO "bridge" VALUES ('4', 4, 'Tower Bridge', 'London, UK', 244, 800, 'steel', 61, 65, 1000000, 'bascule', 1894, 1200000, 300000, 0.25);

INSERT INTO "bridge" VALUES ('5', 5, 'Akashi Kaikyō Bridge', 'Kobe, Japan', 3911, 12828, 'steel', 1991, 282, 10000000, 'suspension', 1998, 5000000000, 5000000, 0.1);

INSERT INTO "bridge" VALUES ('1', 6, 'Sydney Harbour Bridge', 'Sydney, Australia', 1149, 3770, 'steel', 503, 134, 3000000, 'arch', 1932, 10000000, 800000, 0.18);

INSERT INTO "bridge" VALUES ('3', 7, 'Charles Bridge', 'Prague, Czech Republic', 516, 1693, 'stone', 13, 13, 500000, 'arch', 1402, 500000, 100000, 0.4);

INSERT INTO "bridge" VALUES ('4', 8, 'Rialto Bridge', 'Venice, Italy', 48, 157, 'stone', 28, 7, 100000, 'arch', 1591, 250000, 50000, 0.5);

INSERT INTO "bridge" VALUES ('5', 9, 'Ponte Vecchio', 'Florence, Italy', 84, 276, 'stone', 30, 4, 50000, 'arch', 1345, 100000, 20000, 0.6);

INSERT INTO "bridge" VALUES ('2', 10, 'Forth Bridge', 'Edinburgh, Scotland', 2467, 8094, 'steel', 521, 110, 4000000, 'cantilever', 1890, 3500000, 700000, 0.22);

INSERT INTO "mill" VALUES ('1', 1, 'Coswarem', 'Le Vieux Molen', 'Grondzeiler', 1840, TO_CLOB('Molenechos (Dutch)'), 'wood', 15, 10, 30, 5, 8, 0.6, 50000, 2000);

INSERT INTO "mill" VALUES ('1', 2, 'Donceel', 'Moulin Bertrand', 'Grondzeiler', 1890, TO_CLOB('Molenechos (Dutch)'), 'stone', 20, 12, 25, 7, 7, 0.65, 70000, 2500);

INSERT INTO "mill" VALUES ('2', 3, 'Fexhe-le-haut-Clocher', 'Moulin de Fexhe', 'Grondzeiler', 1843, TO_CLOB('Molenechos (Dutch)'), 'wood', 18, 11, 28, 6, 7.5, 0.62, 60000, 2200);

INSERT INTO "mill" VALUES ('3', 4, 'Momalle', 'Moulin de Momalle', 'Bergmolen', 1850, TO_CLOB('Molenechos (Dutch)'), 'stone', 22, 13, 22, 8, 8.5, 0.7, 80000, 3000);

INSERT INTO "mill" VALUES ('4', 5, 'Othée', 'Moulin du Château', 'Grondzeiler', 1856, TO_CLOB('Molenechos (Dutch)'), 'wood', 17, 10.5, 26, 5.5, 7.2, 0.63, 55000, 2100);

INSERT INTO "mill" VALUES ('4', 6, 'Pousset', 'Moulin de Pousset', 'Grondzeiler', 1819, TO_CLOB('Molenechos (Dutch)'), 'stone', 19, 11.5, 24, 6.5, 7.8, 0.68, 65000, 2400);

INSERT INTO "mill" VALUES ('5', 7, 'Bruges', 'Moulin de Bruges', 'Tower Mill', 1780, TO_CLOB('Historical landmark'), 'stone', 25, 14, 20, 9, 9, 0.75, 90000, 3500);

INSERT INTO "mill" VALUES ('5', 8, 'Amsterdam', 'Moulin d''Amsterdam', 'Post Mill', 1805, TO_CLOB('Tourist attraction'), 'wood', 16, 9.5, 27, 5.8, 7.1, 0.61, 52000, 2050);

INSERT INTO "mill" VALUES ('2', 9, 'Rotterdam', 'Moulin de Rotterdam', 'Smock Mill', 1820, TO_CLOB('Restored in 1990'), 'wood', 21, 12.5, 23, 7.2, 7.9, 0.67, 68000, 2600);

INSERT INTO "mill" VALUES ('3', 10, 'Antwerp', 'Moulin d''Antwerp', 'Tower Mill', 1795, TO_CLOB('Part of a museum'), 'stone', 24, 13.5, 21, 8.5, 8.8, 0.72, 85000, 3200);

INSERT INTO "structure" VALUES (1, '1', 'mill', 'Le Vieux Molen', 'Coswarem', 15, 'wood', 1840, 50000, 2000, TO_CLOB('Molenechos (Dutch)'), 'Grondzeiler', '10', '30');

INSERT INTO "structure" VALUES (2, '1', 'mill', 'Le Vieux Molen', 'Coswarem', 15, 'wood', 1840, 50000, 2000, TO_CLOB('Molenechos (Dutch)'), 'Grondzeiler', '10', '30');

INSERT INTO "structure" VALUES (3, '1', 'mill', 'Le Vieux Molen', 'Coswarem', 15, 'wood', 1840, 50000, 2000, TO_CLOB('Molenechos (Dutch)'), 'Grondzeiler', '10', '30');

INSERT INTO "tower" VALUES ('1', 1, 'Eiffel Tower', 'Paris, France', 300, 984, 'steel', 1889, 'Tourism', 7300000, 125, 42, 1500000, 100000, 0.1, TO_CLOB('Iconic landmark and cultural symbol of France.'));

INSERT INTO "tower" VALUES ('2', 2, 'Tokyo Tower', 'Tokyo, Japan', 333, 1092, 'steel', 1958, 'Communication, Tourism', 4000000, 80, 45, 800000, 50000, 0.15, TO_CLOB('Inspired by the Eiffel Tower, used for broadcasting and observation.'));

INSERT INTO "tower" VALUES ('3', 3, 'CN Tower', 'Toronto, Canada', 553, 1815, 'concrete', 1976, 'Communication, Tourism', 117910000, 33, 50, 63000000, 2000000, 0.08, TO_CLOB('Tallest free-standing structure in the Western Hemisphere.'));

INSERT INTO "tower" VALUES ('4', 4, 'Burj Khalifa', 'Dubai, UAE', 828, 2717, 'steel, concrete', 2010, 'Mixed-use', 500000000, 50, 60, 1500000000, 10000000, 0.05, TO_CLOB('Tallest structure in the world, used for residential, commercial, and observation purposes.'));

INSERT INTO "tower" VALUES ('5', 5, 'Shanghai Tower', 'Shanghai, China', 632, 2073, 'steel, concrete', 2015, 'Mixed-use', 850000000, 60, 55, 2400000000, 15000000, 0.07, TO_CLOB('Second tallest building in the world, designed for energy efficiency.'));

INSERT INTO "tower" VALUES ('1', 6, 'Sample Steel Tower', 'Sample City, USA', 200, 656, 'steel', 2025, 'Observation', 500000, 40, 50, 1000000, 500000, 0.1, TO_CLOB('Test tower for maintenance cost analysis.'));

INSERT INTO "tower" VALUES ('1', 7, 'Sample Concrete Tower', 'Sample City, USA', 200, 656, 'concrete', 2025, 'Observation', 500000, 40, 50, 1000000, 200000, 0.1, TO_CLOB('Test tower for maintenance cost comparison.'));
