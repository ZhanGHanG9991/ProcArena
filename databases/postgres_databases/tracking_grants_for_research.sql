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
-- Name: Document_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Types" (
    document_type_code text NOT NULL,
    document_description text
);


ALTER TABLE public."Document_Types" OWNER TO postgres;

--
-- Name: Documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents" (
    document_id integer NOT NULL,
    document_type_code text,
    grant_id integer,
    sent_integer text,
    response_received_integer text,
    other_details text
);


ALTER TABLE public."Documents" OWNER TO postgres;

--
-- Name: Grants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Grants" (
    grant_id integer NOT NULL,
    organisation_id integer,
    grant_amount numeric(19,4) DEFAULT 0,
    grant_start_integer text,
    grant_end_integer text,
    other_details text
);


ALTER TABLE public."Grants" OWNER TO postgres;

--
-- Name: Organisation_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Organisation_Types" (
    organisation_type text NOT NULL,
    organisation_type_description text
);


ALTER TABLE public."Organisation_Types" OWNER TO postgres;

--
-- Name: Organisations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Organisations" (
    organisation_id integer NOT NULL,
    organisation_type text,
    organisation_details text
);


ALTER TABLE public."Organisations" OWNER TO postgres;

--
-- Name: Project_Outcomes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Project_Outcomes" (
    project_id integer,
    outcome_code text,
    outcome_details text
);


ALTER TABLE public."Project_Outcomes" OWNER TO postgres;

--
-- Name: Project_Staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Project_Staff" (
    staff_id real NOT NULL,
    project_id integer,
    role_code text,
    integer_from text,
    integer_to text,
    other_details text
);


ALTER TABLE public."Project_Staff" OWNER TO postgres;

--
-- Name: Projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Projects" (
    project_id integer NOT NULL,
    organisation_id integer,
    project_details text
);


ALTER TABLE public."Projects" OWNER TO postgres;

--
-- Name: Research_Outcomes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Research_Outcomes" (
    outcome_code text NOT NULL,
    outcome_description text
);


ALTER TABLE public."Research_Outcomes" OWNER TO postgres;

--
-- Name: Research_Staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Research_Staff" (
    staff_id integer NOT NULL,
    employer_organisation_id integer,
    staff_details text
);


ALTER TABLE public."Research_Staff" OWNER TO postgres;

--
-- Name: Staff_Roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Staff_Roles" (
    role_code text NOT NULL,
    role_description text
);


ALTER TABLE public."Staff_Roles" OWNER TO postgres;

--
-- Name: Tasks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Tasks" (
    task_id integer NOT NULL,
    project_id integer,
    task_details text,
    "eg Agree Objectives" text
);


ALTER TABLE public."Tasks" OWNER TO postgres;

--
-- Data for Name: Document_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Types" (document_type_code, document_description) FROM stdin;
APP	Initial Application
REG	Regular
\.


--
-- Data for Name: Documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents" (document_id, document_type_code, grant_id, sent_integer, response_received_integer, other_details) FROM stdin;
1	APP	5	1986-11-30 07:56:35	1977-12-01 02:18:53	
2	APP	13	2004-01-23 11:57:08	1979-12-08 10:38:07	
3	REG	10	1999-03-03 12:25:58	1995-09-12 13:13:48	
4	APP	13	1999-05-29 00:02:46	1991-09-25 10:38:24	
5	APP	11	2003-08-29 03:32:52	1986-05-23 07:17:59	
6	REG	5	1979-07-04 08:54:23	1976-10-04 22:13:27	
7	APP	13	1978-09-13 16:23:29	1979-01-06 05:05:30	
8	APP	15	2001-06-18 06:35:49	1986-05-18 01:54:56	
9	APP	6	2014-01-28 05:11:34	1980-02-24 15:23:44	
10	REG	7	2002-07-26 15:50:28	1987-10-29 15:35:50	
11	REG	15	1993-02-19 16:31:12	1994-03-13 01:52:45	
12	REG	13	1997-03-09 03:42:19	1977-01-27 07:14:11	
13	APP	13	1979-08-23 08:22:34	1990-01-19 19:57:14	
14	APP	15	2000-06-06 01:03:46	1971-08-28 11:20:56	
15	APP	8	1981-08-06 14:56:55	1999-06-01 18:41:00	
\.


--
-- Data for Name: Grants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Grants" (grant_id, organisation_id, grant_amount, grant_start_integer, grant_end_integer, other_details) FROM stdin;
1	10	4094.5420	2016-11-20 00:18:51	2004-10-24 09:09:39	et
2	3	281.2446	1985-10-09 20:08:49	1985-06-08 00:22:07	occaecati
3	14	4515947.7015	1970-09-19 22:53:49	1989-03-16 18:27:16	et
4	11	330.6339	1990-08-13 20:27:28	2014-08-13 22:58:50	et
5	2	608413.3291	1979-10-29 07:44:22	1996-08-16 20:45:05	corrupti
6	8	42.8061	2011-05-10 22:44:08	1977-12-27 01:51:18	dolor
7	7	76977808.3060	2015-12-14 13:02:11	1981-03-09 17:12:27	explicabo
8	10	38675408.6017	2016-02-25 04:28:44	1983-06-22 15:12:32	aliquam
9	8	0.0000	2009-07-14 18:26:05	1982-03-11 15:27:55	sapiente
10	14	66.4203	1986-08-26 20:49:27	2007-09-26 19:19:26	veniam
11	5	610.7004	1986-10-31 17:11:29	2001-05-22 21:02:43	voluptatum
12	12	2001349.4590	2001-06-22 16:01:05	2007-04-24 03:04:13	aut
13	7	1.9848	2004-11-10 02:26:01	2011-05-29 11:21:59	qui
14	2	24.7000	2004-12-05 19:43:13	1983-12-17 12:29:58	aliquam
15	9	25313.5100	1982-04-07 00:07:43	1991-06-06 07:26:25	ea
\.


--
-- Data for Name: Organisation_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Organisation_Types" (organisation_type, organisation_type_description) FROM stdin;
RES	Research
SPON	Sponsor
\.


--
-- Data for Name: Organisations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Organisations" (organisation_id, organisation_type, organisation_details) FROM stdin;
1	RES	et
2	RES	eius
3	RES	impedit
4	SPON	eos
5	SPON	tenetur
6	RES	dolorem
7	RES	itaque
8	SPON	aperiam
9	RES	a
10	SPON	officiis
11	SPON	eveniet
12	RES	itaque
13	SPON	voluptas
14	RES	quo
15	SPON	consequuntur
\.


--
-- Data for Name: Project_Outcomes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Project_Outcomes" (project_id, outcome_code, outcome_details) FROM stdin;
4	Paper	\N
3	Patent	\N
9	Paper	\N
6	Paper	\N
9	Patent	\N
11	Paper	\N
14	Patent	\N
14	Paper	\N
13	Paper	\N
12	Patent	\N
7	Paper	\N
5	Patent	\N
7	Paper	\N
13	Paper	\N
7	Paper	\N
\.


--
-- Data for Name: Project_Staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Project_Staff" (staff_id, project_id, role_code, integer_from, integer_to, other_details) FROM stdin;
0	2	leader	1981-10-04 22:44:50	1985-05-30 22:26:30	\N
674810	5	leader	2003-04-19 15:06:20	2010-12-08 11:55:36	\N
779	2	researcher	1981-10-09 21:32:53	2004-12-16 13:03:36	\N
6572	4	researcher	1983-02-07 17:55:59	2004-07-28 03:11:47	\N
5.353407e+06	15	leader	2004-11-01 23:52:38	1988-03-04 19:30:05	\N
5.137097e+06	7	researcher	1991-01-11 16:57:50	1993-06-09 12:44:28	\N
29	9	researcher	2005-01-13 11:49:48	1973-07-19 04:51:26	\N
3	8	researcher	1970-03-25 06:18:11	1985-12-05 12:00:58	\N
3.100031e+06	11	researcher	1972-01-17 19:42:16	2016-03-15 00:33:18	\N
4.9698448e+07	1	leader	1970-04-06 15:50:21	1983-03-19 16:06:31	\N
45	11	researcher	2000-08-28 11:49:17	2007-02-02 17:26:02	\N
37	5	researcher	1989-04-24 23:51:54	2002-03-19 18:00:36	\N
6.065505e+06	3	leader	1999-10-21 22:07:15	2008-09-25 20:06:28	\N
56	1	leader	1970-01-02 15:35:05	1985-09-22 09:06:08	\N
1.3739108e+07	2	researcher	1973-12-12 11:46:28	1971-07-19 22:49:05	\N
\.


--
-- Data for Name: Projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Projects" (project_id, organisation_id, project_details) FROM stdin;
1	15	porro
2	11	et
3	7	sint
4	4	doloremque
5	11	vel
6	10	deserunt
7	3	deleniti
8	1	ad
9	4	sed
10	4	consectetur
11	13	impedit
12	12	omnis
13	3	non
14	1	beatae
15	5	dolorem
\.


--
-- Data for Name: Research_Outcomes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Research_Outcomes" (outcome_code, outcome_description) FROM stdin;
Paper	Published Research Paper
Patent	Research Patent
\.


--
-- Data for Name: Research_Staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Research_Staff" (staff_id, employer_organisation_id, staff_details) FROM stdin;
1	1	quo
2	4	est
3	5	aspernatur
4	3	dolor
5	2	doloribus
6	5	consequatur
7	3	animi
8	5	consequatur
9	6	sint
10	8	iure
11	9	voluptatibus
12	10	nulla
13	2	ab
14	3	accusamus
15	2	dicta
\.


--
-- Data for Name: Staff_Roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Staff_Roles" (role_code, role_description) FROM stdin;
leader	Project Leader
researcher	Project Researcher
\.


--
-- Data for Name: Tasks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Tasks" (task_id, project_id, task_details, "eg Agree Objectives") FROM stdin;
1	1	a	\N
2	2	b	\N
3	3	c	\N
4	4	q	\N
5	5	w	\N
6	6	e	\N
7	7	r	\N
8	8	t	\N
9	9	y	\N
10	10	u	\N
11	11	i	\N
12	12	m	\N
13	13	n	\N
14	14	o	\N
15	15	p	\N
\.


--
-- Name: Document_Types Document_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Document_Types"
    ADD CONSTRAINT "Document_Types_pkey" PRIMARY KEY (document_type_code);


--
-- Name: Documents Documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents"
    ADD CONSTRAINT "Documents_pkey" PRIMARY KEY (document_id);


--
-- Name: Grants Grants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Grants"
    ADD CONSTRAINT "Grants_pkey" PRIMARY KEY (grant_id);


--
-- Name: Organisation_Types Organisation_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Organisation_Types"
    ADD CONSTRAINT "Organisation_Types_pkey" PRIMARY KEY (organisation_type);


--
-- Name: Organisations Organisations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Organisations"
    ADD CONSTRAINT "Organisations_pkey" PRIMARY KEY (organisation_id);


--
-- Name: Project_Staff Project_Staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Project_Staff"
    ADD CONSTRAINT "Project_Staff_pkey" PRIMARY KEY (staff_id);


--
-- Name: Projects Projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Projects"
    ADD CONSTRAINT "Projects_pkey" PRIMARY KEY (project_id);


--
-- Name: Research_Outcomes Research_Outcomes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Research_Outcomes"
    ADD CONSTRAINT "Research_Outcomes_pkey" PRIMARY KEY (outcome_code);


--
-- Name: Research_Staff Research_Staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Research_Staff"
    ADD CONSTRAINT "Research_Staff_pkey" PRIMARY KEY (staff_id);


--
-- Name: Staff_Roles Staff_Roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Staff_Roles"
    ADD CONSTRAINT "Staff_Roles_pkey" PRIMARY KEY (role_code);


--
-- Name: Tasks Tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tasks"
    ADD CONSTRAINT "Tasks_pkey" PRIMARY KEY (task_id);


--
-- PostgreSQL database dump complete
--

