CREATE TABLE "employee" (
	"Employee_ID"	NUMBER,
	"Name"	VARCHAR2(255),
	"Age"	NUMBER,
	"City"	VARCHAR2(255),
	PRIMARY KEY("Employee_ID")
);
CREATE TABLE "shop" (
	"Shop_ID"	NUMBER,
	"Name"	VARCHAR2(255),
	"Location"	VARCHAR2(255),
	"District"	VARCHAR2(255),
	"Number_products"	NUMBER,
	"Manager_name"	VARCHAR2(255),
	PRIMARY KEY("Shop_ID")
);
CREATE TABLE "hiring" (
	"Shop_ID"	NUMBER,
	"Employee_ID"	NUMBER,
	"Start_from"	VARCHAR2(255),
	"Is_full_time"	VARCHAR2(255),
	PRIMARY KEY("Employee_ID")
);
CREATE TABLE "evaluation" (
	"Employee_ID"	VARCHAR2(255),
	"Year_awarded"	VARCHAR2(255),
	"Bonus"	NUMBER,
	PRIMARY KEY("Employee_ID","Year_awarded")
);

INSERT INTO "employee" VALUES (1,'George Chuter',23,'Bristol');
INSERT INTO "employee" VALUES (2,'Lee Mears',29,'Bath');
INSERT INTO "employee" VALUES (3,'Mark Regan',43,'Bristol');
INSERT INTO "employee" VALUES (4,'Jason Hobson',30,'Bristol');
INSERT INTO "employee" VALUES (5,'Tim Payne',29,'Wasps');
INSERT INTO "employee" VALUES (6,'Andrew Sheridan',28,'Sale');
INSERT INTO "employee" VALUES (7,'Matt Stevens',29,'Bath');
INSERT INTO "employee" VALUES (8,'Phil Vickery',40,'Wasps');
INSERT INTO "employee" VALUES (9,'Steve Borthwick',32,'Bath');
INSERT INTO "employee" VALUES (10,'Louis Deacon',36,'Leicester');

INSERT INTO "shop" VALUES (1,'FC Haka','Valkeakoski','Tehtaan kenttä',3516,'Olli Huttunen');
INSERT INTO "shop" VALUES (2,'HJK','Helsinki','Finnair Stadium',10770,'Antti Muurinen');
INSERT INTO "shop" VALUES (3,'FC Honka','Espoo','Tapiolan Urheilupuisto',6000,'Mika Lehkosuo');
INSERT INTO "shop" VALUES (4,'FC Inter','Turku','Veritas Stadion',10000,'Job Dragtsma');
INSERT INTO "shop" VALUES (5,'FF Jaro','Jakobstad','Jakobstads Centralplan',5000,'Mika Laurikainen');
INSERT INTO "shop" VALUES (6,'FC KooTeePee','Kotka','Arto Tolsa Areena',4780,'Tommi Kautonen');
INSERT INTO "shop" VALUES (7,'KuPS','Kuopio','Magnum Areena',3500,'Kai Nyyssönen');
INSERT INTO "shop" VALUES (8,'FC Lahti','Lahti','Lahden Stadion',15000,'Ilkka Mäkelä');
INSERT INTO "shop" VALUES (9,'IFK Mariehamn','Mariehamn','Wiklöf Holding Arena',1600,'Pekka Lyyski');

INSERT INTO "hiring" VALUES (1,1,'2009','T');
INSERT INTO "hiring" VALUES (1,2,'2003','T');
INSERT INTO "hiring" VALUES (8,3,'2011','F');
INSERT INTO "hiring" VALUES (4,4,'2012','T');
INSERT INTO "hiring" VALUES (5,5,'2013','T');
INSERT INTO "hiring" VALUES (2,6,'2010','F');
INSERT INTO "hiring" VALUES (6,7,'2008','T');

INSERT INTO "evaluation" VALUES ('1','2011',3000.0);
INSERT INTO "evaluation" VALUES ('2','2015',3200.0);
INSERT INTO "evaluation" VALUES ('1','2016',2900.0);
INSERT INTO "evaluation" VALUES ('4','2017',3200.0);
INSERT INTO "evaluation" VALUES ('7','2018',3200.0);
INSERT INTO "evaluation" VALUES ('10','2016',4000.0);