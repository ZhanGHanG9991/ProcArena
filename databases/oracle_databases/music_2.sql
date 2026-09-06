CREATE TABLE "Songs" (
	"SongId"	NUMBER,
	"Title"	VARCHAR2(255),
	PRIMARY KEY("SongId")
);
CREATE TABLE "Albums" (
	"AId"	NUMBER,
	"Title"	VARCHAR2(255),
	"Year"	NUMBER,
	"Label"	VARCHAR2(255),
	"Type"	VARCHAR2(255),
	PRIMARY KEY("AId")
);
CREATE TABLE "Band" (
	"Id"	NUMBER,
	"Firstname"	VARCHAR2(255),
	"Lastname"	VARCHAR2(255),
	PRIMARY KEY("Id")
);
CREATE TABLE "Instruments" (
	"SongId"	NUMBER,
	"BandmateId"	NUMBER,
	"Instrument"	VARCHAR2(255),
	PRIMARY KEY("SongId","BandmateId","Instrument")
);
CREATE TABLE "Performance" (
	"SongId"	NUMBER,
	"Bandmate"	NUMBER,
	"StagePosition"	VARCHAR2(255),
	PRIMARY KEY("SongId","Bandmate")
);
CREATE TABLE "Tracklists" (
	"AlbumId"	NUMBER,
	"Position"	NUMBER,
	"SongId"	NUMBER,
	PRIMARY KEY("AlbumId","Position")
);
CREATE TABLE "Vocals" (
	"SongId"	NUMBER,
	"Bandmate"	NUMBER,
	"Type"	VARCHAR2(255),
	PRIMARY KEY("SongId","Bandmate")
);