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
-- Name: All_Documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."All_Documents" (
    "Document_ID" integer NOT NULL,
    "integer_Stored" text,
    "Document_Type_Code" text,
    "Document_Name" text,
    "Document_Description" text,
    "Other_Details" text
);


ALTER TABLE public."All_Documents" OWNER TO postgres;

--
-- Name: Document_Locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Locations" (
    "Document_ID" integer NOT NULL,
    "Location_Code" text NOT NULL,
    "integer_in_Location_From" text NOT NULL,
    "integer_in_Locaton_To" text
);


ALTER TABLE public."Document_Locations" OWNER TO postgres;

--
-- Name: Documents_to_be_Destroyed; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents_to_be_Destroyed" (
    "Document_ID" integer NOT NULL,
    "Destruction_Authorised_by_Employee_ID" integer,
    "Destroyed_by_Employee_ID" integer,
    "Planned_Destruction_integer" text,
    "Actual_Destruction_integer" text,
    "Other_Details" text
);


ALTER TABLE public."Documents_to_be_Destroyed" OWNER TO postgres;

--
-- Name: Employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Employees" (
    "Employee_ID" integer NOT NULL,
    "Role_Code" text,
    "Employee_Name" text,
    "Gender_MFU" text,
    "integer_of_Birth" text,
    "Other_Details" text
);


ALTER TABLE public."Employees" OWNER TO postgres;

--
-- Name: Ref_Calendar; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Calendar" (
    "Calendar_integer" text NOT NULL,
    "Day_Number" integer
);


ALTER TABLE public."Ref_Calendar" OWNER TO postgres;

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
-- Name: Ref_Locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Locations" (
    "Location_Code" text NOT NULL,
    "Location_Name" text,
    "Location_Description" text
);


ALTER TABLE public."Ref_Locations" OWNER TO postgres;

--
-- Name: Roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Roles" (
    "Role_Code" text NOT NULL,
    "Role_Name" text,
    "Role_Description" text
);


ALTER TABLE public."Roles" OWNER TO postgres;

--
-- Data for Name: All_Documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."All_Documents" ("Document_ID", "integer_Stored", "Document_Type_Code", "Document_Name", "Document_Description", "Other_Details") FROM stdin;
7	1976-06-15 03:40:06	CV	Robin CV	\N	\N
11	1986-10-14 17:53:39	CV	Marry CV	\N	\N
25	2008-06-08 12:45:38	BK	One hundred years of solitude	\N	\N
39	2012-07-03 09:48:46	BK	How to read a book	\N	\N
72	2012-07-03 09:48:46	CV	Alan CV	\N	\N
81	1995-01-01 03:52:11	BK	Hua Mulan	\N	\N
99	2008-06-08 12:45:38	CV	Leon CV	\N	\N
111	1987-11-05 06:11:22	PR	Learning features of CNN	\N	\N
119	2008-06-08 12:45:38	RV	Marriage and population	\N	\N
120	1997-03-10 15:24:00	RV	Society and tax	\N	\N
166	1997-03-10 15:24:00	PR	Are you talking to a machine	\N	\N
170	2009-08-18 03:29:08	RV	Population	\N	\N
230	1976-06-15 03:40:06	CV	Martin CV	\N	\N
252	1976-06-15 03:40:06	BK	Summer	\N	\N
260	1997-03-10 15:24:00	BK	Cats and me	\N	\N
\.


--
-- Data for Name: Document_Locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Locations" ("Document_ID", "Location_Code", "integer_in_Location_From", "integer_in_Locaton_To") FROM stdin;
7	e	2017-01-06 23:17:22	2008-06-08 12:45:38
11	x	2017-01-06 23:17:22	2012-07-03 09:48:46
81	c	1972-03-31 09:47:22	1987-11-05 06:11:22
81	c	2017-01-06 23:17:22	2010-11-26 19:22:50
81	x	2008-06-08 12:45:38	1976-06-15 03:40:06
111	x	1986-10-14 17:53:39	2010-11-26 19:22:50
119	b	2017-01-06 23:17:22	1995-01-01 03:52:11
166	b	1985-05-13 12:19:43	1986-10-14 17:53:39
166	b	1986-10-14 17:53:39	2010-11-26 19:22:50
170	x	1997-03-10 15:24:00	1976-06-15 03:40:06
230	e	1972-03-31 09:47:22	1987-11-05 06:11:22
230	e	2010-11-26 19:22:50	2017-01-06 23:17:22
252	n	2017-01-06 23:17:22	1997-03-10 15:24:00
252	x	1972-03-31 09:47:22	2009-08-18 03:29:08
260	e	2009-08-18 03:29:08	1986-10-14 17:53:39
\.


--
-- Data for Name: Documents_to_be_Destroyed; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents_to_be_Destroyed" ("Document_ID", "Destruction_Authorised_by_Employee_ID", "Destroyed_by_Employee_ID", "Planned_Destruction_integer", "Actual_Destruction_integer", "Other_Details") FROM stdin;
7	156	138	1988-02-01 14:41:52	2017-01-06 23:17:22	\N
11	55	173	2010-11-26 19:22:50	1986-10-14 17:53:39	\N
25	183	156	2009-08-18 03:29:08	1995-01-01 03:52:11	\N
39	183	136	1976-06-15 03:40:06	2009-08-18 03:29:08	\N
99	55	99	2017-01-06 23:17:22	1986-10-14 17:53:39	\N
111	38	173	1972-03-31 09:47:22	2009-08-18 03:29:08	\N
120	183	173	1972-03-31 09:47:22	1995-01-01 03:52:11	\N
166	156	38	1987-11-05 06:11:22	2012-07-03 09:48:46	\N
170	123	136	2017-01-06 23:17:22	1988-02-01 14:41:52	\N
252	30	55	1972-03-31 09:47:22	1985-05-13 12:19:43	\N
260	55	99	2017-01-06 23:17:22	2017-01-06 23:17:22	\N
\.


--
-- Data for Name: Employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Employees" ("Employee_ID", "Role_Code", "Employee_Name", "Gender_MFU", "integer_of_Birth", "Other_Details") FROM stdin;
25	HR	Leo		1973-02-15 17:16:00	\N
30	MG	Ebba		1979-09-20 12:50:15	\N
38	ED	Stephanie	1	2012-03-30 23:02:28	\N
55	ED	Harley		1972-02-18 11:53:30	\N
57	ED	Armani		1988-12-08 06:13:33	\N
71	ED	Gussie		1973-04-04 21:41:22	\N
99	ED	Izabella	1	1977-07-04 16:25:21	\N
123	PT	Hugh		2010-03-15 00:17:13	\N
136	ED	Mallie		1980-12-11 20:28:20	\N
138	ED	Beatrice	1	2013-04-02 23:55:48	\N
156	PR	Diego		1998-05-30 12:54:10	\N
159	PR	Arno		2010-06-10 20:36:34	\N
173	PR	Alene	1	1980-10-14 12:23:10	\N
181	PR	Ettie	1	1988-08-03 00:11:14	\N
183	PR	Jeramie		1993-08-21 05:22:10	\N
\.


--
-- Data for Name: Ref_Calendar; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Calendar" ("Calendar_integer", "Day_Number") FROM stdin;
1972-03-31 09:47:22	5
1976-06-15 03:40:06	7
1985-05-13 12:19:43	7
1986-10-14 17:53:39	1
1987-11-05 06:11:22	3
1988-02-01 14:41:52	8
1994-11-15 03:49:54	9
1995-01-01 03:52:11	1
1997-03-10 15:24:00	7
2007-05-28 16:28:48	2
2008-06-08 12:45:38	3
2009-08-18 03:29:08	8
2010-11-26 19:22:50	7
2012-07-03 09:48:46	7
2017-01-06 23:17:22	8
\.


--
-- Data for Name: Ref_Document_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Document_Types" ("Document_Type_Code", "Document_Type_Name", "Document_Type_Description") FROM stdin;
CV	CV	
BK	Book	
PR	Paper	
RV	Review	
\.


--
-- Data for Name: Ref_Locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Locations" ("Location_Code", "Location_Name", "Location_Description") FROM stdin;
b	Brazil	
c	Canada	
e	Edinburgh	
n	Nanjing	
x	Xiamen	
\.


--
-- Data for Name: Roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Roles" ("Role_Code", "Role_Name", "Role_Description") FROM stdin;
MG	Manager	Vero harum corrupti odit ipsa vero et odio. Iste et recusandae temporibus maxime. Magni aspernatur fugit quis explicabo totam esse corrupti.
ED	Editor	Itaque dolor ut nemo rerum vitae provident. Vel laborum ipsum velit sint. Et est omnis dignissimos.
PT	Photo	Aut modi nihil molestias temporibus sit rerum. Sit neque eaque odio omnis incidunt.
PR	Proof Reader	Ut sed quae eaque mollitia qui hic. Natus ea expedita et odio illum fugiat qui natus. Consequatur velit ut dolorem cum ullam esse deserunt dignissimos. Enim non non rem officiis quis.
HR	Human Resource	Et totam est quibusdam aspernatur ut. Vitae perferendis eligendi voluptatem molestiae rem ut enim. Ipsum expedita quae earum unde est. Repellendus ut ipsam nihil accusantium sit. Magni accusantium numquam quod et.
\.


--
-- Name: All_Documents All_Documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."All_Documents"
    ADD CONSTRAINT "All_Documents_pkey" PRIMARY KEY ("Document_ID");


--
-- Name: Document_Locations Document_Locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Document_Locations"
    ADD CONSTRAINT "Document_Locations_pkey" PRIMARY KEY ("Document_ID", "Location_Code", "integer_in_Location_From");


--
-- Name: Documents_to_be_Destroyed Documents_to_be_Destroyed_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents_to_be_Destroyed"
    ADD CONSTRAINT "Documents_to_be_Destroyed_pkey" PRIMARY KEY ("Document_ID");


--
-- Name: Employees Employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Employees"
    ADD CONSTRAINT "Employees_pkey" PRIMARY KEY ("Employee_ID");


--
-- Name: Ref_Calendar Ref_Calendar_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Calendar"
    ADD CONSTRAINT "Ref_Calendar_pkey" PRIMARY KEY ("Calendar_integer");


--
-- Name: Ref_Document_Types Ref_Document_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Document_Types"
    ADD CONSTRAINT "Ref_Document_Types_pkey" PRIMARY KEY ("Document_Type_Code");


--
-- Name: Ref_Locations Ref_Locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Locations"
    ADD CONSTRAINT "Ref_Locations_pkey" PRIMARY KEY ("Location_Code");


--
-- Name: Roles Roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Roles"
    ADD CONSTRAINT "Roles_pkey" PRIMARY KEY ("Role_Code");


--
-- PostgreSQL database dump complete
--

