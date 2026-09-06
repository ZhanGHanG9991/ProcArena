CREATE TABLE "business" (
	"bid"	NUMBER,
	"business_id"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"full_address"	VARCHAR2(255),
	"city"	VARCHAR2(255),
	"latitude"	VARCHAR2(255),
	"longitude"	VARCHAR2(255),
	"review_count"	NUMBER,
	"is_open"	NUMBER,
	"rating"	NUMBER,
	"state"	VARCHAR2(255),
	PRIMARY KEY("bid")
);
CREATE TABLE "category" (
	"id"	NUMBER,
	"business_id"	VARCHAR2(255),
	"category_name"	VARCHAR2(255),
	PRIMARY KEY("id")
);
CREATE TABLE "user" (
	"uid"	NUMBER,
	"user_id"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	PRIMARY KEY("uid")
);
CREATE TABLE "checkin" (
	"cid"	NUMBER,
	"business_id"	VARCHAR2(255),
	"count"	NUMBER,
	"day"	VARCHAR2(255),
	PRIMARY KEY("cid")
);
CREATE TABLE "neighbourhood" (
	"id"	NUMBER,
	"business_id"	VARCHAR2(255),
	"neighbourhood_name"	VARCHAR2(255),
	PRIMARY KEY("id")
);
CREATE TABLE "review" (
	"rid"	NUMBER,
	"business_id"	VARCHAR2(255),
	"user_id"	VARCHAR2(255),
	"rating"	NUMBER,
	"VARCHAR2(255)"	VARCHAR2(255),
	"year"	NUMBER,
	"month"	VARCHAR2(255),
	PRIMARY KEY("rid")
);
CREATE TABLE "tip" (
	"tip_id"	NUMBER,
	"business_id"	VARCHAR2(255),
	"VARCHAR2(255)"	VARCHAR2(255),
	"user_id"	VARCHAR2(255),
	"likes"	NUMBER,
	"year"	NUMBER,
	"month"	VARCHAR2(255),
	PRIMARY KEY("tip_id")
);