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
-- Name: Asset_Parts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Asset_Parts" (
    asset_id integer,
    part_id integer
);


ALTER TABLE public."Asset_Parts" OWNER TO postgres;

--
-- Name: Assets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Assets" (
    asset_id integer NOT NULL,
    maintenance_contract_id integer,
    supplier_company_id integer,
    asset_details text,
    asset_make text,
    asset_model text,
    asset_acquired_integer text,
    asset_disposed_integer text,
    other_asset_details text
);


ALTER TABLE public."Assets" OWNER TO postgres;

--
-- Name: Engineer_Skills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Engineer_Skills" (
    engineer_id integer,
    skill_id integer
);


ALTER TABLE public."Engineer_Skills" OWNER TO postgres;

--
-- Name: Engineer_Visits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Engineer_Visits" (
    engineer_visit_id integer NOT NULL,
    contact_staff_id integer,
    engineer_id integer,
    fault_log_entry_id integer,
    fault_status text,
    visit_start_text text,
    visit_end_text text,
    other_visit_details text
);


ALTER TABLE public."Engineer_Visits" OWNER TO postgres;

--
-- Name: Fault_Log; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Fault_Log" (
    fault_log_entry_id integer NOT NULL,
    asset_id integer,
    recorded_by_staff_id integer,
    fault_log_entry_text text,
    fault_description text,
    other_fault_details text
);


ALTER TABLE public."Fault_Log" OWNER TO postgres;

--
-- Name: Fault_Log_Parts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Fault_Log_Parts" (
    fault_log_entry_id integer,
    part_fault_id integer,
    fault_status text
);


ALTER TABLE public."Fault_Log_Parts" OWNER TO postgres;

--
-- Name: Maintenance_Contracts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Maintenance_Contracts" (
    maintenance_contract_id integer NOT NULL,
    maintenance_contract_company_id integer,
    contract_start_integer text,
    contract_end_integer text,
    other_contract_details text
);


ALTER TABLE public."Maintenance_Contracts" OWNER TO postgres;

--
-- Name: Maintenance_Engineers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Maintenance_Engineers" (
    engineer_id integer NOT NULL,
    company_id integer,
    first_name text,
    last_name text,
    other_details text
);


ALTER TABLE public."Maintenance_Engineers" OWNER TO postgres;

--
-- Name: Part_Faults; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Part_Faults" (
    part_fault_id integer NOT NULL,
    part_id integer,
    fault_short_name text,
    fault_description text,
    other_fault_details text
);


ALTER TABLE public."Part_Faults" OWNER TO postgres;

--
-- Name: Parts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Parts" (
    part_id integer NOT NULL,
    part_name text,
    chargeable_yn text,
    chargeable_amount text,
    other_part_details text
);


ALTER TABLE public."Parts" OWNER TO postgres;

--
-- Name: Skills; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Skills" (
    skill_id integer NOT NULL,
    skill_code text,
    skill_description text
);


ALTER TABLE public."Skills" OWNER TO postgres;

--
-- Name: Skills_Required_To_Fix; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Skills_Required_To_Fix" (
    part_fault_id integer,
    skill_id integer
);


ALTER TABLE public."Skills_Required_To_Fix" OWNER TO postgres;

--
-- Name: Staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Staff" (
    staff_id integer NOT NULL,
    staff_name text,
    gender text,
    other_staff_details text
);


ALTER TABLE public."Staff" OWNER TO postgres;

--
-- Name: Third_Party_Companies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Third_Party_Companies" (
    company_id integer NOT NULL,
    company_type text,
    company_name text,
    company_address text,
    other_company_details text
);


ALTER TABLE public."Third_Party_Companies" OWNER TO postgres;

--
-- Data for Name: Asset_Parts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Asset_Parts" (asset_id, part_id) FROM stdin;
5	3
3	3
10	1
1	2
3	1
1	3
6	2
2	3
3	2
2	2
3	3
15	3
4	1
14	1
15	2
\.


--
-- Data for Name: Assets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Assets" (asset_id, maintenance_contract_id, supplier_company_id, asset_details, asset_make, asset_model, asset_acquired_integer, asset_disposed_integer, other_asset_details) FROM stdin;
1	2	2	dell laptop1	PT	58 ub	2017-12-25 00:31:27	2018-03-14 10:50:00	\N
2	14	1	dell laptop2	IN	35 xt	2018-01-27 00:59:46	2018-03-20 04:24:09	\N
3	7	2	dell laptop3	IT	63 ok	2017-09-07 08:13:15	2018-03-08 20:50:40	Bad condition
4	11	5	dell laptop4	RU	69 uv	2017-06-12 17:37:19	2018-03-16 05:46:55	\N
5	8	5	dell laptop5	DE	90 oq	2017-07-21 16:03:19	2018-02-27 18:59:07	\N
6	8	6	monitor1	CN	91 ub	2017-04-22 12:33:39	2018-03-10 11:11:43	\N
7	6	6	monitor2	CN	27 du	2017-07-18 01:22:58	2018-03-20 22:45:00	\N
8	15	7	monitor3	GB	94 kg	2017-10-24 04:29:17	2018-02-28 18:14:13	Bad condition
9	12	13	machine1	RU	07 yt	2017-04-16 12:19:25	2018-03-08 18:42:41	\N
10	2	2	machine2	FR	20 tl	2017-09-19 16:15:45	2018-03-06 20:36:14	\N
11	7	12	machine3	FR	11 wi	2017-11-25 05:04:20	2018-03-17 00:51:14	\N
12	13	14	machine4	RU	95 vn	2017-09-26 14:05:46	2018-02-27 23:12:03	Bad condition
13	11	8	system1	DE	08 yy	2017-12-20 14:05:17	2018-03-07 20:35:19	Bad condition
14	10	6	system2	IN	66 xm	2017-10-19 02:54:52	2018-03-22 23:48:15	\N
15	6	11	system3	IE	24 ak	2017-12-18 19:21:11	2018-02-27 02:37:16	\N
\.


--
-- Data for Name: Engineer_Skills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Engineer_Skills" (engineer_id, skill_id) FROM stdin;
10	2
10	1
15	1
6	1
13	1
6	3
13	2
7	3
5	2
8	3
15	3
5	1
9	3
3	1
11	2
12	2
2	2
10	1
8	1
4	1
\.


--
-- Data for Name: Engineer_Visits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Engineer_Visits" (engineer_visit_id, contact_staff_id, engineer_id, fault_log_entry_id, fault_status, visit_start_text, visit_end_text, other_visit_details) FROM stdin;
1	8	8	13	Waiting	1978-10-12 23:14:40	1988-01-07 06:41:51	\N
2	7	15	13	Return	1980-05-02 23:31:18	1990-08-30 22:44:16	\N
3	7	15	4	Waiting	2010-02-23 18:16:23	1982-05-13 02:08:41	\N
4	12	12	13	Fixed	1996-11-07 05:31:35	1973-09-12 07:06:54	\N
5	2	4	12	Fixed	1994-07-27 22:35:48	2008-03-24 22:18:47	\N
6	4	15	11	Fixed	1984-07-14 22:47:51	2010-07-05 18:36:22	\N
7	7	15	14	Reported	1996-07-06 23:59:49	2012-11-27 06:26:01	\N
8	6	15	2	Waiting	1985-08-26 01:02:49	1971-03-29 23:46:30	\N
9	7	15	12	Waiting	1991-05-02 01:39:59	1970-08-01 15:35:51	\N
10	14	10	2	Fixed	1996-07-12 22:38:46	1970-03-25 14:44:29	\N
11	9	6	3	Fixed	1975-04-06 11:09:23	2000-01-27 09:33:10	\N
12	2	1	13	Return	2006-03-31 20:03:10	2013-09-29 20:50:24	\N
13	4	10	8	Fixed	2015-07-05 21:37:55	1988-10-20 12:02:00	\N
14	9	4	13	Return	1997-06-23 17:45:21	1980-12-19 08:30:46	\N
15	4	11	10	Reported	1970-07-19 19:21:32	2007-11-12 04:24:01	\N
\.


--
-- Data for Name: Fault_Log; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Fault_Log" (fault_log_entry_id, asset_id, recorded_by_staff_id, fault_log_entry_text, fault_description, other_fault_details) FROM stdin;
1	3	14	2018-03-21 04:25:00	system error	\N
2	7	4	2018-03-13 09:43:05	system error	\N
3	6	9	2018-02-24 09:28:20	system error	\N
4	5	13	2018-02-28 02:07:36	failed parts	\N
5	9	11	2018-03-02 03:14:46	system error	\N
6	8	8	2018-02-28 20:15:25	failed parts	\N
7	5	14	2018-03-05 09:44:08	system error	\N
8	12	10	2018-03-19 04:24:18	failed parts	\N
9	3	5	2018-03-06 15:52:54	system error	\N
10	2	9	2018-03-03 10:41:52	failed parts	\N
11	15	12	2018-03-21 15:02:17	failed parts	\N
12	8	8	2018-03-10 07:08:34	system error	\N
13	3	13	2018-03-11 14:00:39	system error	\N
14	3	11	2018-02-27 11:34:20	failed parts	\N
15	12	13	2018-03-01 08:52:58	system error	\N
\.


--
-- Data for Name: Fault_Log_Parts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Fault_Log_Parts" (fault_log_entry_id, part_fault_id, fault_status) FROM stdin;
12	3	Reported
7	4	Reported
1	9	Return
1	14	Fixed
6	4	Waiting
14	8	Waiting
1	10	Fixed
3	8	Return
11	2	Reported
3	11	Fixed
11	8	Reported
4	14	Waiting
13	15	Fixed
13	1	Fixed
4	6	Reported
\.


--
-- Data for Name: Maintenance_Contracts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Maintenance_Contracts" (maintenance_contract_id, maintenance_contract_company_id, contract_start_integer, contract_end_integer, other_contract_details) FROM stdin;
1	15	2017-09-13 11:51:29	2018-03-16 21:21:50	\N
2	9	2017-12-18 11:43:16	2018-03-22 06:00:37	\N
3	11	2017-05-06 02:32:19	2018-03-20 14:02:54	\N
4	13	2018-01-24 00:06:30	2018-03-02 16:12:23	\N
5	4	2017-10-28 05:13:21	2018-02-27 17:36:59	\N
6	7	2018-03-07 10:59:11	2018-03-14 10:17:43	\N
7	13	2017-09-01 05:34:02	2018-02-27 05:03:22	\N
8	8	2017-11-23 11:26:12	2018-03-02 22:26:54	\N
9	6	2017-04-21 00:03:07	2018-03-07 19:30:50	\N
10	6	2017-06-14 01:46:59	2018-03-09 10:40:10	\N
11	15	2017-05-04 13:39:18	2018-03-14 20:21:10	\N
12	6	2017-12-06 20:09:39	2018-03-06 13:47:14	\N
13	14	2017-07-23 05:07:37	2018-03-05 21:24:36	\N
14	10	2017-09-19 17:57:17	2018-03-15 06:45:00	\N
15	6	2017-05-14 11:57:50	2018-03-23 17:29:21	\N
\.


--
-- Data for Name: Maintenance_Engineers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Maintenance_Engineers" (engineer_id, company_id, first_name, last_name, other_details) FROM stdin;
1	14	Etha	Reinger	Skilled
2	2	Clemens	Orn	\N
3	6	Samanta	Hauck	\N
4	3	Lorine	Morar	\N
5	15	Manley	Grady	\N
6	1	Courtney	Adams	\N
7	11	Josie	Harvey	Skilled
8	9	Nellie	Hirthe	\N
9	4	Brian	Stamm	\N
10	4	Naomi	Price	\N
11	7	Cullen	Kunde	\N
12	10	Alexys	Simonis	\N
13	2	Weston	Hahn	\N
14	11	Jules	Goldner	\N
15	3	Archibald	Streich	\N
\.


--
-- Data for Name: Part_Faults; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Part_Faults" (part_fault_id, part_id, fault_short_name, fault_description, other_fault_details) FROM stdin;
1	1	PW	Package Wrong	\N
2	1	PW	Package Wrong	\N
3	3	TW	Top Parts Wrong	\N
4	1	PW	Package Wrong	\N
5	1	MW	Medium Scale Wrong	\N
6	2	PW	Package Wrong	\N
7	1	PW	Package Wrong	\N
8	3	TW	Top Parts Wrong	\N
9	3	PW	Package Wrong	\N
10	1	PW	Package Wrong	\N
11	3	MW	Medium Scale Wrong	\N
12	2	MW	Medium Scale Wrong	\N
13	3	TW	Top Parts Wrong	\N
14	1	TW	Top Parts Wrong	\N
15	3	MW	Medium Scale Wrong	\N
\.


--
-- Data for Name: Parts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Parts" (part_id, part_name, chargeable_yn, chargeable_amount, other_part_details) FROM stdin;
1	top	0	4	\N
2	middle	1	9	\N
3	package	1	9	\N
\.


--
-- Data for Name: Skills; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Skills" (skill_id, skill_code, skill_description) FROM stdin;
1	ELEC	Electrical
2	MECH	Mechanical
3	TV	TV, Video
\.


--
-- Data for Name: Skills_Required_To_Fix; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Skills_Required_To_Fix" (part_fault_id, skill_id) FROM stdin;
3	2
12	3
6	1
15	3
1	3
1	1
5	3
13	2
14	3
10	2
2	1
7	2
1	3
15	3
15	2
\.


--
-- Data for Name: Staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Staff" (staff_id, staff_name, gender, other_staff_details) FROM stdin;
1	Audreanne	1	Manager
2	Berneice	1	Manager
3	Helena	1	\N
4	Edmond	0	\N
5	Leola	1	Manager
6	Rodger	1	\N
7	Kadin	1	\N
8	Christophe	0	Woker
9	Bernice	0	\N
10	Jayda	1	\N
11	Estel	0	\N
12	Oren	1	\N
13	Howell	0	\N
14	Cyrus	0	\N
15	Jeffry	0	\N
\.


--
-- Data for Name: Third_Party_Companies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Third_Party_Companies" (company_id, company_type, company_name, company_address, other_company_details) FROM stdin;
1	Maintenance Contractor	Langworth-Funk	615 Jacobs Mews	Uganda
2	Maintenance Contractor	McDermott Group	873 Conrad Creek Apt. 286	China
3	Maintenance Contractor	Schuppe-Carroll	066 Bechtelar Ridge	United Arab Emirates
4	Maintenance Contractor	Dooley-Langosh	9576 Jacynthe Point Suite 747	Albania
5	Supplier	Dooley and Sons	84631 Rosenbaum Well Suite 727	Palestinian Territory
6	Supplier	Grimes, Mosciski and Renner	9405 Leffler Hollow Apt. 753	Kiribati
7	Maintenance Contractor	Weimann-Swift	016 Kaitlyn Fall Suite 236	Egypt
8	Maintenance Contractor	Glover-Vandervort	51515 Conn Corner Suite 696	Ethiopia
9	Maintenance Contractor	Wisoky, Toy and Bashirian	605 D'Amore Oval	Iran
10	Maintenance Contractor	White Ltd	680 Hammes Ways	Niue
11	Maintenance Contractor	Kuvalis, Boehm and Hettinger	99335 Cummings Square Apt. 723	Somalia
12	Maintenance Contractor	Dicki, Erdman and Kris	60743 Dion Harbors Suite 825	Western Sahara
13	Supplier	Greenholt-D'Amore	1755 Schaefer Road	Slovenia
14	Supplier	Purdy Inc	846 Casper Route	Saint Helena
15	Maintenance Contractor	Rau, Ullrich and King	5147 Raul Burg Apt. 623	Armenia
\.


--
-- Name: Assets Assets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assets"
    ADD CONSTRAINT "Assets_pkey" PRIMARY KEY (asset_id);


--
-- Name: Engineer_Visits Engineer_Visits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Engineer_Visits"
    ADD CONSTRAINT "Engineer_Visits_pkey" PRIMARY KEY (engineer_visit_id);


--
-- Name: Fault_Log Fault_Log_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Fault_Log"
    ADD CONSTRAINT "Fault_Log_pkey" PRIMARY KEY (fault_log_entry_id);


--
-- Name: Maintenance_Contracts Maintenance_Contracts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Maintenance_Contracts"
    ADD CONSTRAINT "Maintenance_Contracts_pkey" PRIMARY KEY (maintenance_contract_id);


--
-- Name: Maintenance_Engineers Maintenance_Engineers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Maintenance_Engineers"
    ADD CONSTRAINT "Maintenance_Engineers_pkey" PRIMARY KEY (engineer_id);


--
-- Name: Part_Faults Part_Faults_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Part_Faults"
    ADD CONSTRAINT "Part_Faults_pkey" PRIMARY KEY (part_fault_id);


--
-- Name: Parts Parts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Parts"
    ADD CONSTRAINT "Parts_pkey" PRIMARY KEY (part_id);


--
-- Name: Skills Skills_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Skills"
    ADD CONSTRAINT "Skills_pkey" PRIMARY KEY (skill_id);


--
-- Name: Staff Staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Staff"
    ADD CONSTRAINT "Staff_pkey" PRIMARY KEY (staff_id);


--
-- Name: Third_Party_Companies Third_Party_Companies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Third_Party_Companies"
    ADD CONSTRAINT "Third_Party_Companies_pkey" PRIMARY KEY (company_id);


--
-- PostgreSQL database dump complete
--

