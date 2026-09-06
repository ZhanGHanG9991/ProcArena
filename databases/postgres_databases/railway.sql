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
-- Name: manager; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manager (
    "Manager_ID" integer NOT NULL,
    "Name" text,
    "Country" text,
    "Working_year_starts" text,
    "Age" integer,
    "Level" integer
);


ALTER TABLE public.manager OWNER TO postgres;

--
-- Name: railway; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.railway (
    "Railway_ID" integer NOT NULL,
    "Railway" text,
    "Builder" text,
    "Built" text,
    "Wheels" text,
    "Location" text,
    "ObjectNumber" text
);


ALTER TABLE public.railway OWNER TO postgres;

--
-- Name: railway_manage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.railway_manage (
    "Railway_ID" integer NOT NULL,
    "Manager_ID" integer NOT NULL,
    "From_Year" text
);


ALTER TABLE public.railway_manage OWNER TO postgres;

--
-- Name: train; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.train (
    "Train_ID" integer NOT NULL,
    "Train_Num" text,
    "Name" text,
    "From" text,
    "Arrival" text,
    "Railway_ID" integer
);


ALTER TABLE public.train OWNER TO postgres;

--
-- Data for Name: manager; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manager ("Manager_ID", "Name", "Country", "Working_year_starts", "Age", "Level") FROM stdin;
1	Ben Curtis	United States	2003	45	5
2	Todd Hamilton	United States	2004	55	5
3	Tiger Woods	United States	2006	46	5
4	David Duval	United States	2001	47	7
5	Sandy Lyle	Scotland	1985	48	8
6	Nick Faldo	England	1999	51	11
7	Greg Norman	Australia	1993	52	12
\.


--
-- Data for Name: railway; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.railway ("Railway_ID", "Railway", "Builder", "Built", "Wheels", "Location", "ObjectNumber") FROM stdin;
1	SECR	SECR Ashford	1901	4-4-0	York	1975-7006
2	MR	MR Derby	1902 Midland Railway 1000 was rebuilt in 1914.	4-4-0	Bo'ness	1975-7018
3	GNRD	GNR Doncaster	1902	4-4-2	Barrow Hill	1975-7005
4	GWRS	GWR Swindon	1903	4-4-0	Toddington	1978-7025
5	GERSt	GER Stratford	1904	0-6-0T	Bressingham	1975-7003
6	GERHt	GER Hartford	1905	0-6-0	Barrow Hill	1978-7026
7	GWRSn	GWR Swindon	1905	2-8-0	Shildon	1976-7001
8	GWRWk	Swindon Works	1907	4-6-0	Swindon	1978-7027
9	LTSR	Stephenson	1909	4-4-2T	Bressingham	1978-7028
10	Longmoor	Avonside	1910	0-6-0ST	Basingstoke	2008-7159
\.


--
-- Data for Name: railway_manage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.railway_manage ("Railway_ID", "Manager_ID", "From_Year") FROM stdin;
8	1	2010
9	2	2011
7	3	2012
2	4	2013
\.


--
-- Data for Name: train; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.train ("Train_ID", "Train_Num", "Name", "From", "Arrival", "Railway_ID") FROM stdin;
1	51195	Wardha-Ballarshah Pass	Wardha	08:54	1
2	12139	Sewagram Exp	Mumbai CST	09:08	1
3	12140	Ballarshah-Mumbai Pass	Ballarshah	09:48	2
4	57135	Nagpur-Kazipet Pass	Nagpur	23:44	3
5	57136	Kazipet-Nagpur Pass	Kazipet	05:09	5
6	16094	Lucknow-Chennai Exp	Lucknow	13:04	5
7	16032	Andaman Exp	Jammu Tawi	13:04	7
8	16031	Andaman Exp	Chennai	23:39	9
9	11401	Nandigram Exp	Mumbai CST	13:28	10
\.


--
-- Name: manager manager_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manager
    ADD CONSTRAINT manager_pkey PRIMARY KEY ("Manager_ID");


--
-- Name: railway_manage railway_manage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.railway_manage
    ADD CONSTRAINT railway_manage_pkey PRIMARY KEY ("Railway_ID", "Manager_ID");


--
-- Name: railway railway_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.railway
    ADD CONSTRAINT railway_pkey PRIMARY KEY ("Railway_ID");


--
-- Name: train train_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.train
    ADD CONSTRAINT train_pkey PRIMARY KEY ("Train_ID");


--
-- PostgreSQL database dump complete
--

