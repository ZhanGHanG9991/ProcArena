CREATE TABLE "author" (
	"aid"	NUMBER,
	"homepage"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"oid"	NUMBER,
	PRIMARY KEY("aid")
);
CREATE TABLE "conference" (
	"cid"	NUMBER,
	"homepage"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	PRIMARY KEY("cid")
);
CREATE TABLE "domain" (
	"did"	NUMBER,
	"name"	VARCHAR2(255),
	PRIMARY KEY("did")
);
CREATE TABLE "domain_author" (
	"aid"	NUMBER,
	"did"	NUMBER,
	PRIMARY KEY("did","aid")
);
CREATE TABLE "domain_conference" (
	"cid"	NUMBER,
	"did"	NUMBER,
	PRIMARY KEY("did","cid")
);
CREATE TABLE "journal" (
	"homepage"	VARCHAR2(255),
	"jid"	NUMBER,
	"name"	VARCHAR2(255),
	PRIMARY KEY("jid")
);
CREATE TABLE "domain_journal" (
	"did"	NUMBER,
	"jid"	NUMBER,
	PRIMARY KEY("did","jid")
);
CREATE TABLE "keyword" (
	"keyword"	VARCHAR2(255),
	"kid"	NUMBER,
	PRIMARY KEY("kid")
);
CREATE TABLE "domain_keyword" (
	"did"	NUMBER,
	"kid"	NUMBER,
	PRIMARY KEY("did","kid")
);
CREATE TABLE "publication" (
	"abstract"	VARCHAR2(255),
	"cid"	VARCHAR2(255),
	"citation_num"	NUMBER,
	"jid"	NUMBER,
	"pid"	NUMBER,
	"reference_num"	NUMBER,
	"title"	VARCHAR2(255),
	"year"	NUMBER,
	PRIMARY KEY("pid")
);
CREATE TABLE "domain_publication" (
	"did"	NUMBER,
	"pid"	NUMBER,
	PRIMARY KEY("did","pid")
);
CREATE TABLE "organization" (
	"continent"	VARCHAR2(255),
	"homepage"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"oid"	NUMBER,
	PRIMARY KEY("oid")
);
CREATE TABLE "publication_keyword" (
	"pid"	NUMBER,
	"kid"	NUMBER,
	PRIMARY KEY("kid","pid")
);
CREATE TABLE "writes" (
	"aid"	NUMBER,
	"pid"	NUMBER,
	PRIMARY KEY("aid","pid")
);
CREATE TABLE "cite" (
	"cited"	NUMBER,
	"citing"	NUMBER
);