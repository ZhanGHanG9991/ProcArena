CREATE TABLE "club" (
    "club_id" NUMBER NOT NULL,
    "club_name" CLOB,
    "region" CLOB,
    "start_year" NUMBER,
    PRIMARY KEY ("club_id")
);

CREATE TABLE "coach" (
    "coach_id" NUMBER NOT NULL,
    "coach_name" VARCHAR2(255 CHAR),
    "gender" VARCHAR2(255 CHAR),
    "club_id" NUMBER,
    "rank" NUMBER,
    PRIMARY KEY ("coach_id")
);

CREATE TABLE "match_result" (
    "rank" NUMBER NOT NULL,
    "club_id" NUMBER,
    "gold" NUMBER,
    "big_silver" NUMBER,
    "small_silver" NUMBER,
    "bronze" NUMBER,
    "points" NUMBER,
    PRIMARY KEY ("rank")
);

CREATE TABLE "player" (
    "player_id" NUMBER NOT NULL,
    "sponsor_name" VARCHAR2(255 CHAR),
    "player_name" VARCHAR2(255 CHAR),
    "gender" VARCHAR2(255 CHAR),
    "residence" VARCHAR2(255 CHAR),
    "occupation" VARCHAR2(255 CHAR),
    "votes" NUMBER,
    "rank" VARCHAR2(255 CHAR),
    PRIMARY KEY ("player_id")
);

CREATE TABLE "player_coach" (
    "player_id" NUMBER NOT NULL,
    "coach_id" NUMBER NOT NULL,
    "starting_year" NUMBER,
    PRIMARY KEY ("player_id", "coach_id")
);

INSERT INTO "club" VALUES (1, TO_CLOB('AIK'), TO_CLOB('USA'), 2009);

INSERT INTO "club" VALUES (2, TO_CLOB('BK H?cken'), TO_CLOB('UK'), 1998);

INSERT INTO "club" VALUES (3, TO_CLOB('Djurg?rdens IF'), TO_CLOB('USA'), 2005);

INSERT INTO "club" VALUES (4, TO_CLOB('Gefle IF'), TO_CLOB('Korea'), 2001);

INSERT INTO "club" VALUES (5, TO_CLOB('Halmstads BK'), TO_CLOB('Russia'), 2000);

INSERT INTO "club" VALUES (6, TO_CLOB('Helsingborgs IF'), TO_CLOB('France'), 2011);

INSERT INTO "coach" VALUES (1, 'Jameson Tomas', 'M', 1, 1);

INSERT INTO "coach" VALUES (2, 'Joe Fabbri', 'F', 1, 2);

INSERT INTO "coach" VALUES (3, 'Robert Chen', 'M', 3, 3);

INSERT INTO "coach" VALUES (4, 'James Wong', 'M', 3, 4);

INSERT INTO "coach" VALUES (5, 'Smith Brown', 'M', 1, 5);

INSERT INTO "match_result" VALUES (1, 1, 20, 14, 9, 8, 168);

INSERT INTO "match_result" VALUES (2, 2, 13, 11, 16, 9, 139);

INSERT INTO "match_result" VALUES (3, 3, 12, 9, 4, 7, 102);

INSERT INTO "match_result" VALUES (4, 4, 5, 12, 10, 8, 89);

INSERT INTO "match_result" VALUES (5, 5, 7, 7, 9, 10, 84);

INSERT INTO "match_result" VALUES (6, 6, 6, 6, 6, 6, 66);

INSERT INTO "player" VALUES (1, 'Brandon¡ªSouris', 'Jean Luc Bouch¨¦', 'M', 'Brandon', 'Locomotive Engineer', 6055, '2nd');

INSERT INTO "player" VALUES (2, 'Charleswood¡ªSt. James¡ªAssiniboia', 'Fiona Shiells', 'F', 'Winnipeg', 'Ministerial Assistant', 7190, '3rd');

INSERT INTO "player" VALUES (3, 'Churchill', 'Niki Ashton', 'F', 'Thompson', 'Researcher', 8734, '1st');

INSERT INTO "player" VALUES (4, 'Dauphin¡ªSwan River¡ªMarquette', 'Ron Strynadka', 'M', 'Birtle', 'Retired', 4914, '2nd');

INSERT INTO "player" VALUES (5, 'Elmwood¡ªTranscona', 'Jim Maloway', 'M', 'Winnipeg', 'Small Businessman', 14355, '1st');

INSERT INTO "player" VALUES (6, 'Kildonan¡ªSt. Paul', 'Ross Eadie', 'M', 'Winnipeg', 'Self Employed / Consultant', 12093, '2nd');

INSERT INTO "player" VALUES (7, 'Portage¡ªLisgar', 'Mohamed Alli', 'M', 'Winnipeg', 'Distribution Centre Associate', 2353, '4th');

INSERT INTO "player" VALUES (8, 'Provencher', 'Ross C. Martin', 'M', 'Oakbank', 'Design Coordinator', 4947, '2nd');

INSERT INTO "player" VALUES (9, 'Saint Boniface', 'Matt Schaubroeck', 'M', 'Winnipeg', 'Student', 5502, '3rd');

INSERT INTO "player" VALUES (10, 'Selkirk¡ªInterlake', 'Patricia Cordner', 'F', 'Selkirk', 'Retired', 9506, '2nd');

INSERT INTO "player" VALUES (11, 'Winnipeg Centre', 'Pat Martin', 'M', 'Winnipeg', 'Parliamentarian', 12285, '1st');

INSERT INTO "player" VALUES (12, 'Winnipeg North', 'Judy Wasylycia-Leis', 'F', 'Winnipeg', 'Parliamentarian', 14097, '1st');

INSERT INTO "player" VALUES (13, 'Winnipeg South', 'Sean Robert', 'M', 'Winnipeg', 'Product Consultant - MLCC', 4673, '3rd');

INSERT INTO "player" VALUES (14, 'Winnipeg South Centre', 'Rachel Heinrichs', 'F', 'Winnipeg', 'Student', 5490, '3rd');

INSERT INTO "player_coach" VALUES (1, 1, 2010);

INSERT INTO "player_coach" VALUES (2, 1, 2011);

INSERT INTO "player_coach" VALUES (3, 1, 2012);

INSERT INTO "player_coach" VALUES (4, 2, 2013);

INSERT INTO "player_coach" VALUES (6, 3, 2012);

INSERT INTO "player_coach" VALUES (10, 3, 2011);

INSERT INTO "player_coach" VALUES (14, 5, 2010);
