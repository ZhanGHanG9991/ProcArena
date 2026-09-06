--
-- PostgreSQL database dump
--

-- Dumped from database version 12.20 (Ubuntu 12.20-0ubuntu0.20.04.1)
-- Dumped by pg_dump version 12.20 (Ubuntu 12.20-0ubuntu0.20.04.1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: Accounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Accounts" (
    "Account_ID" integer NOT NULL,
    "Statement_ID" integer,
    "Account_Details" text
);


ALTER TABLE public."Accounts" OWNER TO postgres;

--
-- Name: Documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents" (
    "Document_ID" integer NOT NULL,
    "Document_Type_Code" text,
    "Project_ID" integer,
    "Document_integer" text,
    "Document_Name" text,
    "Document_Description" text,
    "Other_Details" text
);


ALTER TABLE public."Documents" OWNER TO postgres;

--
-- Name: Documents_with_Expenses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents_with_Expenses" (
    "Document_ID" integer NOT NULL,
    "Budget_Type_Code" text,
    "Document_Details" text
);


ALTER TABLE public."Documents_with_Expenses" OWNER TO postgres;

--
-- Name: Projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Projects" (
    "Project_ID" integer NOT NULL,
    "Project_Details" text
);


ALTER TABLE public."Projects" OWNER TO postgres;

--
-- Name: Ref_Budget_Codes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Budget_Codes" (
    "Budget_Type_Code" text NOT NULL,
    "Budget_Type_Description" text
);


ALTER TABLE public."Ref_Budget_Codes" OWNER TO postgres;

--
-- Name: Ref_Document_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Document_Types" (
    "Document_Type_Code" text NOT NULL,
    "Document_Type_Name" text,
    "Document_Type_Description" text
);


ALTER TABLE public."Ref_Document_Types" OWNER TO postgres;

--
-- Name: Statements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Statements" (
    "Statement_ID" integer NOT NULL,
    "Statement_Details" text
);


ALTER TABLE public."Statements" OWNER TO postgres;

--
-- Data for Name: Accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Accounts" ("Account_ID", "Statement_ID", "Account_Details") FROM stdin;
7	57	495.063
61	57	930.14
98	57	6035.84
136	57	199.52
164	192	12223.93
209	57	11130.23
211	192	1230.454
240	192	6352.31
262	57	147.96
280	57	187.14
321	192	745.817
346	192	127.9
414	57	25.41
427	57	1168.32
451	192	658.26
\.


--
-- Data for Name: Documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents" ("Document_ID", "Document_Type_Code", "Project_ID", "Document_integer", "Document_Name", "Document_Description", "Other_Details") FROM stdin;
29	CV	30	2004-08-28 06:59:19	Review on UK files	\N	\N
42	BK	105	2012-12-27 19:09:18	Review on Canadian files	\N	\N
57	CV	195	1980-10-22 14:17:11	Review on French files	\N	\N
121	BK	105	1981-11-29 10:23:01	Review on USA files	\N	\N
181	PP	105	1970-06-17 14:03:21	Chapter on private files	\N	\N
192	PP	134	2013-01-26 15:15:25	Book on USA files	\N	\N
226	BK	30	1991-07-08 08:49:59	Review on UK files	\N	\N
227	BK	30	1970-03-06 07:34:49	Deontae files	\N	\N
240	BK	105	1971-06-09 19:03:41	Winona Book	\N	\N
300	FM	35	2007-09-26 02:39:11	Trenton Presentation	\N	\N
309	BK	35	1978-10-15 10:33:17	Noel CV	\N	\N
318	PP	134	1970-01-30 10:53:35	King Book	\N	\N
367	CV	134	1983-08-24 17:10:26	Jevon Paper	\N	\N
371	PP	105	1976-05-06 12:56:12	Katheryn statement	\N	\N
383	PP	35	2005-10-28 03:17:16	Review on UK files	\N	\N
\.


--
-- Data for Name: Documents_with_Expenses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents_with_Expenses" ("Document_ID", "Budget_Type_Code", "Document_Details") FROM stdin;
57	GV	government
192	GV	government
226	GV	government
227	GV	government
240	GV	government
300	GV	government
309	SF	safety
367	SF	safety
371	ORG	organization
383	ORG	organization
\.


--
-- Data for Name: Projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Projects" ("Project_ID", "Project_Details") FROM stdin;
30	Society Research project
35	Internet of Things project
105	Graph Database project
134	Human Resource project
195	Population Research project
\.


--
-- Data for Name: Ref_Budget_Codes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Budget_Codes" ("Budget_Type_Code", "Budget_Type_Description") FROM stdin;
GV	Government
ORG	Organisation
SF	Self founded
\.


--
-- Data for Name: Ref_Document_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Document_Types" ("Document_Type_Code", "Document_Type_Name", "Document_Type_Description") FROM stdin;
BK	Book	excellent
CV	CV	excellent
PT	Presentation	very good
PP	Paper	good
FM	Film	fun
\.


--
-- Data for Name: Statements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Statements" ("Statement_ID", "Statement_Details") FROM stdin;
57	Open Project
192	Private Project
\.


--
-- Name: Accounts Accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Accounts"
    ADD CONSTRAINT "Accounts_pkey" PRIMARY KEY ("Account_ID");


--
-- Name: Documents Documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents"
    ADD CONSTRAINT "Documents_pkey" PRIMARY KEY ("Document_ID");


--
-- Name: Documents_with_Expenses Documents_with_Expenses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents_with_Expenses"
    ADD CONSTRAINT "Documents_with_Expenses_pkey" PRIMARY KEY ("Document_ID");


--
-- Name: Projects Projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Projects"
    ADD CONSTRAINT "Projects_pkey" PRIMARY KEY ("Project_ID");


--
-- Name: Ref_Budget_Codes Ref_Budget_Codes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Budget_Codes"
    ADD CONSTRAINT "Ref_Budget_Codes_pkey" PRIMARY KEY ("Budget_Type_Code");


--
-- Name: Ref_Document_Types Ref_Document_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Document_Types"
    ADD CONSTRAINT "Ref_Document_Types_pkey" PRIMARY KEY ("Document_Type_Code");


--
-- Name: Statements Statements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Statements"
    ADD CONSTRAINT "Statements_pkey" PRIMARY KEY ("Statement_ID");


--
-- PostgreSQL database dump complete
--

