CREATE TABLE "concert" (
    "concert_id" NUMBER NOT NULL,
    "concert_name" VARCHAR2(255 CHAR),
    "theme" VARCHAR2(255 CHAR),
    "stadium_id" VARCHAR2(255 CHAR),
    "year" VARCHAR2(255 CHAR),
    PRIMARY KEY ("concert_id")
);

CREATE TABLE "singer" (
    "singer_id" VARCHAR2(255 CHAR) NOT NULL,
    "name" VARCHAR2(255 CHAR),
    "country" VARCHAR2(255 CHAR),
    "song_name" VARCHAR2(255 CHAR),
    "song_release_year" VARCHAR2(255 CHAR),
    "age" NUMBER,
    "is_male" NUMBER,
    PRIMARY KEY ("singer_id")
);

CREATE TABLE "singer_in_concert" (
    "concert_id" NUMBER NOT NULL,
    "singer_id" VARCHAR2(255 CHAR),
    PRIMARY KEY ("concert_id")
);

CREATE TABLE "stadium" (
    "stadium_id" VARCHAR2(255 CHAR) NOT NULL,
    "location" VARCHAR2(255 CHAR),
    "name" VARCHAR2(255 CHAR),
    "capacity" NUMBER,
    "highest" NUMBER,
    "lowest" NUMBER,
    "average" NUMBER,
    PRIMARY KEY ("stadium_id")
);

INSERT INTO "concert" VALUES (1, 'Auditions', 'Free choice', '1', '2014');

INSERT INTO "concert" VALUES (2, 'Super bootcamp', 'Free choice 2', '2', '2014');

INSERT INTO "concert" VALUES (3, 'Home Visits', 'Bleeding Love', '2', '2015');

INSERT INTO "concert" VALUES (4, 'Week 1', 'Wide Awake', '10', '2014');

INSERT INTO "concert" VALUES (5, 'Week 1', 'Happy Tonight', '9', '2015');

INSERT INTO "concert" VALUES (6, 'Week 2', 'Party All Night', '7', '2015');

INSERT INTO "singer" VALUES ('1', 'Joe Sharp', 'Netherlands', 'You', '1992', 52, 0);

INSERT INTO "singer" VALUES ('2', 'Timbaland', 'United States', 'Dangerous', '2008', 32, 1);

INSERT INTO "singer" VALUES ('3', 'Justin Brown', 'France', 'Hey Oh', '2013', 29, 1);

INSERT INTO "singer" VALUES ('4', 'Rose White', 'France', 'Sun', '2003', 41, 0);

INSERT INTO "singer" VALUES ('5', 'John Nizinik', 'France', 'Gentleman', '2014', 43, 1);

INSERT INTO "singer" VALUES ('6', 'Tribal King', 'France', 'Love', '2016', 25, 1);

INSERT INTO "singer_in_concert" VALUES (1, '2');

INSERT INTO "stadium" VALUES ('1', 'Raith Rovers', 'Stark''s Park', 10104, 4812, 1294, 2106);

INSERT INTO "stadium" VALUES ('10', 'Brechin City', 'Glebe Park', 3960, 780, 315, 552);

INSERT INTO "stadium" VALUES ('2', 'Ayr United', 'Somerset Park', 11998, 2363, 1057, 1477);

INSERT INTO "stadium" VALUES ('3', 'East Fife', 'Bayview Stadium', 2000, 1980, 533, 864);

INSERT INTO "stadium" VALUES ('4', 'Queen''s Park', 'Hampden Park', 52500, 1763, 466, 730);

INSERT INTO "stadium" VALUES ('5', 'Stirling Albion', 'Forthbank Stadium', 3808, 1125, 404, 642);

INSERT INTO "stadium" VALUES ('6', 'Arbroath', 'Gayfield Park', 4125, 921, 411, 638);

INSERT INTO "stadium" VALUES ('7', 'Alloa Athletic', 'Recreation Park', 3100, 1057, 331, 637);

INSERT INTO "stadium" VALUES ('9', 'Peterhead', 'Balmoor', 4000, 837, 400, 615);
