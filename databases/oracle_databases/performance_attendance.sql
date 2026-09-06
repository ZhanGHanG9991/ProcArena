CREATE TABLE "member" (
	"Member_ID"	VARCHAR2(255),
	"Name"	VARCHAR2(255),
	"Nationality"	VARCHAR2(255),
	"Role"	VARCHAR2(255),
	PRIMARY KEY("Member_ID")
);
CREATE TABLE "performance" (
	"Performance_ID"	NUMBER,
	"NUMBER"	VARCHAR2(255),
	"Host"	VARCHAR2(255),
	"Location"	VARCHAR2(255),
	"Attendance"	NUMBER,
	PRIMARY KEY("Performance_ID")
);
CREATE TABLE "member_attendance" (
	"Member_ID"	NUMBER,
	"Performance_ID"	NUMBER,
	"Num_of_Pieces"	NUMBER,
	PRIMARY KEY("Member_ID","Performance_ID")
);

INSERT INTO "member" VALUES ('1','Wilfredo Ruiz','Uruguay','Prime Violin');
INSERT INTO "member" VALUES ('2','Luis González','Argentina','Violin');
INSERT INTO "member" VALUES ('3','Héctor Campana','Argentina','Violin');
INSERT INTO "member" VALUES ('4','Héctor Campana','Argentina','Violin');
INSERT INTO "member" VALUES ('5','Juan Espil','Argentina','Viola');
INSERT INTO "member" VALUES ('6','Andrew Moten','United States','Viola');
INSERT INTO "member" VALUES ('7','Charlie Burke','United States','Viola');
INSERT INTO "member" VALUES ('8','Corey Allen','United States','Cello');
INSERT INTO "member" VALUES ('9','John Eubanks','United States','Cello');
INSERT INTO "member" VALUES ('10','Joshua Pittman','United States','Bass');
INSERT INTO "member" VALUES ('11','Joseph Bunn','United States','Bass');

INSERT INTO "performance" VALUES (1.0,'February 2','Boston Bruins','TD Garden',165);
INSERT INTO "performance" VALUES (2.0,'February 4','New York Rangers','Madison Square Garden',1820);
INSERT INTO "performance" VALUES (3.0,'February 5','Atlanta Thrashers','Verizon Center',1878);
INSERT INTO "performance" VALUES (4.0,'February 7','Pittsburgh Penguins','Verizon Center',1877);
INSERT INTO "performance" VALUES (5.0,'February 10','Montreal Canadiens','Bell Centre',2173);
INSERT INTO "performance" VALUES (6.0,'February 11','Ottawa Senators','Scotiabank Place',1982);

INSERT INTO "member_attendance" VALUES (11,3,2);
INSERT INTO "member_attendance" VALUES (7,2,3);
INSERT INTO "member_attendance" VALUES (4,6,4);
INSERT INTO "member_attendance" VALUES (2,1,1);
INSERT INTO "member_attendance" VALUES (3,1,1);
INSERT INTO "member_attendance" VALUES (4,3,2);
INSERT INTO "member_attendance" VALUES (5,1,2);
INSERT INTO "member_attendance" VALUES (1,4,4);