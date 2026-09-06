CREATE TABLE "Person" (
	"name"	VARCHAR2(255),
	"age"	NUMBER,
	"city"	VARCHAR2(255),
	"gender"	VARCHAR2(255),
	"job"	VARCHAR2(255),
	PRIMARY KEY("name")
);
CREATE TABLE "PersonFriend" (
	"name"	VARCHAR2(255),
	"friend"	VARCHAR2(255),
	"year"	NUMBER
);

INSERT INTO "Person" VALUES ('Alice',25,'new york city','female','student');
INSERT INTO "Person" VALUES ('Bob',35,'salt lake city','male','engineer');
INSERT INTO "Person" VALUES ('Zach',45,'austin','male','doctor');
INSERT INTO "Person" VALUES ('Dan',26,'chicago','female','student');

INSERT INTO "PersonFriend" VALUES ('Alice','Bob',10);
INSERT INTO "PersonFriend" VALUES ('Zach','Dan',12);
INSERT INTO "PersonFriend" VALUES ('Bob','Zach',5);
INSERT INTO "PersonFriend" VALUES ('Zach','Alice',6);