CREATE TABLE "carbon_emissions" (
    "id" NUMBER NOT NULL,
    "emission_factor" NUMBER(10,2),
    "annual_emissions_tonnes" NUMBER(10,2),
    PRIMARY KEY ("id")
);

CREATE TABLE "city" (
    "id" NUMBER NOT NULL,
    "name" VARCHAR2(255 CHAR),
    "countrycode" VARCHAR2(255 CHAR),
    "district" VARCHAR2(255 CHAR),
    "population" VARCHAR2(255 CHAR),
    PRIMARY KEY ("id")
);

CREATE TABLE "country" (
    "code" VARCHAR2(255 CHAR) NOT NULL,
    "name" VARCHAR2(255 CHAR),
    "continent" VARCHAR2(255 CHAR),
    "region" VARCHAR2(255 CHAR),
    "surfacearea" BINARY_DOUBLE,
    "idepyear" NUMBER,
    "population" NUMBER,
    "lifeexpectancy" BINARY_DOUBLE,
    "gnp" BINARY_DOUBLE,
    "gnpold" BINARY_DOUBLE,
    "localname" VARCHAR2(255 CHAR),
    "govermentform" VARCHAR2(255 CHAR),
    "headofstate" VARCHAR2(255 CHAR),
    "capital" NUMBER,
    "code2" VARCHAR2(255 CHAR),
    PRIMARY KEY ("code")
);

CREATE TABLE "countrylanguage" (
    "countrycode" VARCHAR2(255 CHAR) NOT NULL,
    "language" VARCHAR2(255 CHAR) NOT NULL,
    "isofficial" VARCHAR2(255 CHAR),
    "percentage" BINARY_DOUBLE,
    PRIMARY KEY ("countrycode", "language")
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

INSERT INTO "country" VALUES ('ARB', '阿拉伯联合共和国', 'Africa', 'North Africa', 2000000, NULL, 40000000, 70, 8000, 7500, 'United Arab Republic', 'Federal Republic', 'President Y', 2, 'AR');

INSERT INTO "country" VALUES ('AUS', '澳大利亚', 'Oceania', 'Australia and New Zealand', 7692024, NULL, 25788215, NULL, 1500000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('BRA', '巴西', 'South America', 'South America', 8515767, NULL, 213993437, NULL, 1800000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('CHE', 'Switzerland', 'Europe', 'Western Europe', 41284, NULL, 8654622, 83, 700000, 690000, '瑞士联邦', 'Federal Republic', 'President Ueli Maurer', 1003, NULL);

INSERT INTO "country" VALUES ('COD', '刚果(金)', 'Africa', 'Central Africa', 2344858, NULL, 108407742, NULL, 50000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('DEU', '德国', 'Europe', 'Europe', 357022, NULL, 83240525, NULL, 4200000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('GBR', 'United Kingdom', 'Europe', 'British Islands', 242900, NULL, 67000000, 80.7, 3100000, 3000000, 'United Kingdom of Great Britain and Northern Ireland', 'Constitutional Monarchy', 'Queen Elizabeth II', 1, 'UK');

INSERT INTO "country" VALUES ('JPN', '日本', 'Asia', 'Eastern Asia', 377975, NULL, 125681543, NULL, 4900000, 10000, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('MEX', '墨西哥', 'North America', 'Central America', 1964375, NULL, 127500000, NULL, 1300000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('NOR', '挪威', 'Europe', 'Nordic Countries', 385207, NULL, 5421241, NULL, 500000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('SGP', '新加坡', 'Asia', 'Southeast Asia', 725, NULL, 5704000, NULL, 360000, 30030, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('USA', '美国', 'North America', 'North America', 9833520, NULL, 331002651, NULL, 25000000, NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "country" VALUES ('XYZ', '幻想国', 'Asia', 'Far East', 1000000, NULL, 5000000, 75.5, 11000, 10000, 'Fantasy Land', 'Republic', 'President X', 1, 'XY');

INSERT INTO "country" VALUES ('ZMB', 'Zambia', 'Africa', 'Southern Africa', 752618, NULL, 18383955, 40, 25000, 24000, 'Republic of Zambia', 'Presidential Republic', 'President Edgar Lungu', 1001, NULL);

INSERT INTO "countrylanguage" VALUES ('ARB', 'Arabic', 'T', 90);
