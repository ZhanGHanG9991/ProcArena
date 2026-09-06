CREATE TABLE "bank" (
	"branch_ID"	NUMBER,
	"bname"	VARCHAR2(255),
	"no_of_customers"	NUMBER,
	"city"	VARCHAR2(255),
	"state"	VARCHAR2(255),
	PRIMARY KEY("branch_ID")
);
CREATE TABLE "customer" (
	"cust_ID"	VARCHAR2(255),
	"cust_name"	VARCHAR2(255),
	"acc_type"	VARCHAR2(255),
	"acc_bal"	NUMBER,
	"no_of_loans"	NUMBER,
	"credit_score"	NUMBER,
	"branch_ID"	NUMBER,
	"state"	VARCHAR2(255),
	PRIMARY KEY("cust_ID")
);
CREATE TABLE "loan" (
	"loan_ID"	VARCHAR2(255),
	"loan_type"	VARCHAR2(255),
	"cust_ID"	VARCHAR2(255),
	"branch_ID"	VARCHAR2(255),
	"amount"	NUMBER,
	PRIMARY KEY("loan_ID")
);

INSERT INTO "bank" VALUES (1,'morningside',203,'New York City','New York');
INSERT INTO "bank" VALUES (2,'downtown',123,'Salt Lake City','Utah');
INSERT INTO "bank" VALUES (3,'broadway',453,'New York City','New York');
INSERT INTO "bank" VALUES (4,'high',367,'Austin','Texas');

INSERT INTO "customer" VALUES ('1','Mary','saving',2000,2,30,2,'Utah');
INSERT INTO "customer" VALUES ('2','Jack','checking',1000,1,20,1,'Texas');
INSERT INTO "customer" VALUES ('3','Owen','saving',800000,0,210,3,'New York');

INSERT INTO "loan" VALUES ('1','Mortgages','1','1',2050);
INSERT INTO "loan" VALUES ('2','Auto','1','2',3000);
INSERT INTO "loan" VALUES ('3','Business','3','3',5000);