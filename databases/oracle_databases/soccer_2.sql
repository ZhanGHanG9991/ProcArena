CREATE TABLE "College" (
	"cName"	VARCHAR2(255) ,
	"state"	VARCHAR2(255),
	"enr"	NUMBER,
	PRIMARY KEY("cName")
);
CREATE TABLE "Player" (
	"pID"	NUMBER ,
	"pName"	VARCHAR2(255),
	"yCard"	VARCHAR2(255),
	"HS"	NUMBER,
	PRIMARY KEY("pID")
);
CREATE TABLE "Tryout" (
	"pID"	NUMBER,
	"cName"	VARCHAR2(255),
	"pPos"	VARCHAR2(255),
	"decision"	VARCHAR2(255),
	PRIMARY KEY("pID","cName")
);

INSERT INTO "College" VALUES ('LSU','LA',18000);
INSERT INTO "College" VALUES ('ASU','AZ',12000);
INSERT INTO "College" VALUES ('OU','OK',22000);
INSERT INTO "College" VALUES ('FSU','FL',19000);

INSERT INTO "Player" VALUES (10001,'Andrew','no',1200);
INSERT INTO "Player" VALUES (20002,'Blake','no',1600);
INSERT INTO "Player" VALUES (30003,'Charles','no',300);
INSERT INTO "Player" VALUES (40004,'David','yes',1600);
INSERT INTO "Player" VALUES (40002,'Drago','yes',1600);
INSERT INTO "Player" VALUES (50005,'Eddie','yes',600);

INSERT INTO "Tryout" VALUES (10001,'LSU','goalie','no');
INSERT INTO "Tryout" VALUES (10001,'ASU','goalie','yes');
INSERT INTO "Tryout" VALUES (20002,'FSU','striker','yes');
INSERT INTO "Tryout" VALUES (30003,'OU','mid','no');
INSERT INTO "Tryout" VALUES (40004,'ASU','goalie','no');
INSERT INTO "Tryout" VALUES (50005,'LSU','mid','no');