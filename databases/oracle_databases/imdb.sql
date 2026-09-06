CREATE TABLE "actor" (
	"aid"	NUMBER,
	"gender"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"nationality"	VARCHAR2(255),
	"birth_city"	VARCHAR2(255),
	"birth_year"	NUMBER,
	PRIMARY KEY("aid")
);
CREATE TABLE "copyright" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"cid"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "cast" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"aid"	NUMBER,
	"role"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "genre" (
	"gid"	NUMBER,
	"genre"	VARCHAR2(255),
	PRIMARY KEY("gid")
);
CREATE TABLE "classification" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"gid"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "company" (
	"id"	NUMBER,
	"name"	VARCHAR2(255),
	"country_code"	VARCHAR2(255),
	PRIMARY KEY("id")
);
CREATE TABLE "director" (
	"did"	NUMBER,
	"gender"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"nationality"	VARCHAR2(255),
	"birth_city"	VARCHAR2(255),
	"birth_year"	NUMBER,
	PRIMARY KEY("did")
);
CREATE TABLE "producer" (
	"pid"	NUMBER,
	"gender"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"nationality"	VARCHAR2(255),
	"birth_city"	VARCHAR2(255),
	"birth_year"	NUMBER,
	PRIMARY KEY("pid")
);
CREATE TABLE "directed_by" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"did"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "keyword" (
	"id"	NUMBER,
	"keyword"	VARCHAR2(255),
	PRIMARY KEY("id")
);
CREATE TABLE "made_by" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"pid"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "movie" (
	"mid"	NUMBER,
	"title"	VARCHAR2(255),
	"release_year"	NUMBER,
	"title_aka"	VARCHAR2(255),
	"budget"	VARCHAR2(255),
	PRIMARY KEY("mid")
);
CREATE TABLE "tags" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"kid"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "tv_series" (
	"sid"	NUMBER,
	"title"	VARCHAR2(255),
	"release_year"	NUMBER,
	"num_of_seasons"	NUMBER,
	"num_of_episodes"	NUMBER,
	"title_aka"	VARCHAR2(255),
	"budget"	VARCHAR2(255),
	PRIMARY KEY("sid")
);
CREATE TABLE "writer" (
	"wid"	NUMBER,
	"gender"	VARCHAR2(255),
	"name"	NUMBER,
	"nationality"	NUMBER,
	"num_of_episodes"	NUMBER,
	"birth_city"	VARCHAR2(255),
	"birth_year"	NUMBER,
	PRIMARY KEY("wid")
);
CREATE TABLE "written_by" (
	"id"	NUMBER,
	"msid"	NUMBER,
	"wid"	NUMBER
);