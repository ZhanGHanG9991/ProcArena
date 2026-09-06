CREATE TABLE "body_builder" (
	"Body_Builder_ID"	NUMBER,
	"People_ID"	NUMBER,
	"Snatch"	NUMBER,
	"Clean_Jerk"	NUMBER,
	"Total"	NUMBER,
	PRIMARY KEY("Body_Builder_ID")
);
CREATE TABLE "people" (
	"People_ID"	NUMBER,
	"Name"	VARCHAR2(255),
	"Height"	NUMBER,
	"Weight"	NUMBER,
	"Birth_integer"	VARCHAR2(255),
	"Birth_Place"	VARCHAR2(255),
	PRIMARY KEY("People_ID")
);

INSERT INTO "body_builder" VALUES (1,1,142.5,175.0,317.5);
INSERT INTO "body_builder" VALUES (2,2,137.5,177.5,315.0);
INSERT INTO "body_builder" VALUES (3,3,140.0,175.0,315.0);
INSERT INTO "body_builder" VALUES (4,5,137.5,175.0,312.5);
INSERT INTO "body_builder" VALUES (5,6,130.0,162.5,292.5);

INSERT INTO "people" VALUES (1,'Jack Campbell',182.0,80.0,'January 1, 1992','Port Huron, Michigan');
INSERT INTO "people" VALUES (2,'Ty Conklin',192.0,90.0,'March 30, 1976','Anchorage, Alaska');
INSERT INTO "people" VALUES (3,'Al Montoya',195.0,100.0,'February 13, 1985','Glenview, Illinois');
INSERT INTO "people" VALUES (4,'Mark Fayne',215.0,102.0,'May 5, 1987','Nashua, New Hampshire');
INSERT INTO "people" VALUES (5,'Cam Fowler',196.0,89.0,'December 5, 1991','Farmington Hills, Michigan');
INSERT INTO "people" VALUES (6,'Jake Gardiner',205.0,92.0,'July 4, 1990','Minnetonka, Minnesota');