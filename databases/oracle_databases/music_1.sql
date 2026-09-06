CREATE TABLE "genre" (
	"g_name"	VARCHAR2(255) ,
	"rating"	VARCHAR2(255),
	"most_popular_in"	VARCHAR2(255),
	PRIMARY KEY("g_name")
);
CREATE TABLE "artist" (
	"artist_name"	VARCHAR2(255) ,
	"country"	VARCHAR2(255),
	"gender"	VARCHAR2(255),
	"preferred_genre"	VARCHAR2(255),
	PRIMARY KEY("artist_name")
);
CREATE TABLE "files" (
	"f_id"	NUMBER ,
	"artist_name"	VARCHAR2(255),
	"file_size"	VARCHAR2(255),
	"duration"	VARCHAR2(255),
	"formats"	VARCHAR2(255),
	PRIMARY KEY("f_id")
);
CREATE TABLE "song" (
	"song_name"	VARCHAR2(255),
	"artist_name"	VARCHAR2(255),
	"country"	VARCHAR2(255),
	"f_id"	NUMBER,
	"genre_is"	VARCHAR2(255),
	"rating"	NUMBER ,
	"languages"	VARCHAR2(255),
	"releaseinteger"	VARCHAR2(255),
	"resolution"	NUMBER ,
	PRIMARY KEY("song_name")
);

INSERT INTO "genre" VALUES ('tagore','8','Bangladesh');
INSERT INTO "genre" VALUES ('nazrul','7','Bangladesh');
INSERT INTO "genre" VALUES ('folk','9','Sylhet,Chittagong,Kustia');
INSERT INTO "genre" VALUES ('modern','8','Bangladesh');
INSERT INTO "genre" VALUES ('blues','7','Canada');
INSERT INTO "genre" VALUES ('pop','9','America');

INSERT INTO "artist" VALUES ('Shrikanta','India','Male','tagore');
INSERT INTO "artist" VALUES ('Prity','Bangladesh','Female','nazrul');
INSERT INTO "artist" VALUES ('Farida','Bangladesh','Female','folk');
INSERT INTO "artist" VALUES ('Topu','India','Female','modern');
INSERT INTO "artist" VALUES ('Enrique','USA','Male','blues');
INSERT INTO "artist" VALUES ('Michel','UK','Male','pop');

INSERT INTO "files" VALUES (1,'Shrikanta','3.78 MB','3:45','mp4');
INSERT INTO "files" VALUES (2,'Prity','4.12 MB','2:56','mp3');
INSERT INTO "files" VALUES (3,'Farida','3.69 MB','4:12','mp4');
INSERT INTO "files" VALUES (4,'Enrique','4.58 MB','5:23','mp4');
INSERT INTO "files" VALUES (5,'Michel','5.10 MB','4:34','mp3');
INSERT INTO "files" VALUES (6,'Topu','4.10 MB','4:30','mp4');

INSERT INTO "song" VALUES ('Tumi robe nirobe','Shrikanta','India',1,'tagore',8,'bangla','28-AUG-2011',1080);
INSERT INTO "song" VALUES ('Shukno patar nupur pae','Prity','Bangladesh',2,'nazrul',5,'bangla','21-SEP-1997',512);
INSERT INTO "song" VALUES ('Ami opar hoye','Farida','Bangladesh',3,'folk',7,'bangla','7-APR-2001',320);
INSERT INTO "song" VALUES ('My love','Enrique','USA',4,'blues',6,'english','24-JAN-2007',1080);
INSERT INTO "song" VALUES ('Just beat it','Michel','UK',5,'pop',8,'english','17-MAR-2002',720);
INSERT INTO "song" VALUES ('Aj ei akash','Topu','India',6,'modern',10,'bangla','27-MAR-2004',320);