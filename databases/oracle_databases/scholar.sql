CREATE TABLE "venue" (
	"venueId"	NUMBER ,
	"venueName"	VARCHAR2(255) DEFAULT NULL,
	PRIMARY KEY("venueId")
);
CREATE TABLE "author" (
	"authorId"	NUMBER ,
	"authorName"	VARCHAR2(255) DEFAULT NULL,
	PRIMARY KEY("authorId")
);
CREATE TABLE "dataset" (
	"datasetId"	NUMBER ,
	"datasetName"	VARCHAR2(255) DEFAULT NULL,
	PRIMARY KEY("datasetId")
);
CREATE TABLE "journal" (
	"journalId"	NUMBER ,
	"journalName"	VARCHAR2(255) DEFAULT NULL,
	PRIMARY KEY("journalId")
);
CREATE TABLE "keyphrase" (
	"keyphraseId"	NUMBER ,
	"keyphraseName"	VARCHAR2(255) DEFAULT NULL,
	PRIMARY KEY("keyphraseId")
);
CREATE TABLE "paper" (
	"paperId"	NUMBER ,
	"title"	VARCHAR2(255) DEFAULT NULL,
	"venueId"	NUMBER DEFAULT NULL,
	"year"	NUMBER DEFAULT NULL,
	"numCiting"	NUMBER DEFAULT NULL,
	"numCitedBy"	NUMBER DEFAULT NULL,
	"journalId"	NUMBER DEFAULT NULL,
	PRIMARY KEY("paperId")
);
CREATE TABLE "cite" (
	"citingPaperId"	NUMBER ,
	"citedPaperId"	NUMBER ,
	PRIMARY KEY("citingPaperId","citedPaperId")
);
CREATE TABLE "paperDataset" (
	"paperId"	NUMBER DEFAULT NULL,
	"datasetId"	NUMBER DEFAULT NULL,
	PRIMARY KEY("datasetId","paperId")
);
CREATE TABLE "paperKeyphrase" (
	"paperId"	NUMBER DEFAULT NULL,
	"keyphraseId"	NUMBER DEFAULT NULL,
	PRIMARY KEY("keyphraseId","paperId")
);
CREATE TABLE "writes" (
	"paperId"	NUMBER DEFAULT NULL,
	"authorId"	NUMBER DEFAULT NULL,
	PRIMARY KEY("paperId","authorId")
);