CREATE TABLE "state" (
	"state_name"	VARCHAR2(255),
	"population"	NUMBER DEFAULT NULL,
	"area"	NUMBER DEFAULT NULL,
	"country_name"	VARCHAR2(255)  DEFAULT '',
	"capital"	VARCHAR2(255),
	"density"	NUMBER DEFAULT NULL,
	PRIMARY KEY("state_name")
);
CREATE TABLE "city" (
	"city_name"	VARCHAR2(255),
	"population"	NUMBER DEFAULT NULL,
	"country_name"	VARCHAR2(255)  DEFAULT '',
	"state_name"	VARCHAR2(255),
	PRIMARY KEY("city_name","state_name")
);
CREATE TABLE "border_info" (
	"state_name"	VARCHAR2(255),
	"border"	VARCHAR2(255),
	PRIMARY KEY("border","state_name")
);
CREATE TABLE "highlow" (
	"state_name"	VARCHAR2(255),
	"highest_elevation"	VARCHAR2(255),
	"lowest_point"	VARCHAR2(255),
	"highest_point"	VARCHAR2(255),
	"lowest_elevation"	VARCHAR2(255),
	PRIMARY KEY("state_name")
);
CREATE TABLE "lake" (
	"lake_name"	VARCHAR2(255),
	"area"	NUMBER DEFAULT NULL,
	"country_name"	VARCHAR2(255)  DEFAULT '',
	"state_name"	VARCHAR2(255)
);
CREATE TABLE "mountain" (
	"mountain_name"	VARCHAR2(255),
	"mountain_altitude"	NUMBER DEFAULT NULL,
	"country_name"	VARCHAR2(255)  DEFAULT '',
	"state_name"	VARCHAR2(255),
	PRIMARY KEY("mountain_name","state_name")
);
CREATE TABLE "river" (
	"river_name"	VARCHAR2(255),
	"length"	NUMBER DEFAULT NULL,
	"country_name"	VARCHAR2(255)  DEFAULT '',
	"traverse"	VARCHAR2(255),
	PRIMARY KEY("river_name")
);