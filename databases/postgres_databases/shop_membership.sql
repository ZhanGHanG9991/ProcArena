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
-- Name: branch; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.branch (
    "Branch_ID" integer NOT NULL,
    "Name" text,
    "Open_year" text,
    "Address_road" text,
    "City" text,
    membership_amount text
);


ALTER TABLE public.branch OWNER TO postgres;

--
-- Name: member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member (
    "Member_ID" integer NOT NULL,
    "Card_Number" text,
    "Name" text,
    "Hometown" text,
    "Level" integer
);


ALTER TABLE public.member OWNER TO postgres;

--
-- Name: membership_register_branch; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.membership_register_branch (
    "Member_ID" integer NOT NULL,
    "Branch_ID" text,
    "Register_Year" text
);


ALTER TABLE public.membership_register_branch OWNER TO postgres;

--
-- Name: purchase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.purchase (
    "Member_ID" integer NOT NULL,
    "Branch_ID" text NOT NULL,
    "Year" text NOT NULL,
    "Total_pounds" real
);


ALTER TABLE public.purchase OWNER TO postgres;

--
-- Data for Name: branch; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.branch ("Branch_ID", "Name", "Open_year", "Address_road", "City", membership_amount) FROM stdin;
1	Alexandre	2001	Valleys Place	London	112
2	Popert	2009	Oaks Crescent	London	11
3	Stanley	2013	Abbott Street	London	6
4	Zytogorski	2009	Abbey Rise	Oxford	7
5	Cochrane	2012	Brampton Road	London	1418
6	Taverner	2014	Cecilia Avenue	Oxford	56
7	Saint Amant	2015	Concord Road	London	91
8	Brooke Greville	2009	Glebe Street	Oxford	31
\.


--
-- Data for Name: member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member ("Member_ID", "Card_Number", "Name", "Hometown", "Level") FROM stdin;
1	LE99	Jeremy Jarmon	Collierville, Tennessee	6
2	LT98	Myron Pryor	Louisville, Kentucky	6
3	RT91	Corey Peters	Louisville, Kentucky	6
4	RE95	Ventrell Jenkins	Columbia, South Carolina	6
5	OLB56	Braxton Kelley	LaGrange, Georgia	6
6	MLB4	Micah Johnson	Fort Campbell, Kentucky	4
7	SLB51	Johnny Williams	Jacksonville, Florida	6
8	RCB32	Trevard Lindley	Hiram, Georgia	6
9	LCB7	David Jones	Red Jacket, West Virginia	6
10	FS10	Matt Lentz	Simpsonville, South Carolina	2
\.


--
-- Data for Name: membership_register_branch; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.membership_register_branch ("Member_ID", "Branch_ID", "Register_Year") FROM stdin;
1	1	2016
2	4	2016
3	1	2017
4	1	2016
5	5	2016
6	6	2017
7	2	2016
8	8	2016
\.


--
-- Data for Name: purchase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.purchase ("Member_ID", "Branch_ID", "Year", "Total_pounds") FROM stdin;
1	3	2018	2013.32
2	5	2018	321.13
3	1	2017	988.09
4	1	2018	20.99
3	5	2018	343.76
6	6	2018	232.09
2	2	2018	402.1
2	3	2018	430.29
\.


--
-- Name: branch branch_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.branch
    ADD CONSTRAINT branch_pkey PRIMARY KEY ("Branch_ID");


--
-- Name: member member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member
    ADD CONSTRAINT member_pkey PRIMARY KEY ("Member_ID");


--
-- Name: membership_register_branch membership_register_branch_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.membership_register_branch
    ADD CONSTRAINT membership_register_branch_pkey PRIMARY KEY ("Member_ID");


--
-- Name: purchase purchase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchase
    ADD CONSTRAINT purchase_pkey PRIMARY KEY ("Member_ID", "Branch_ID", "Year");


--
-- PostgreSQL database dump complete
--

