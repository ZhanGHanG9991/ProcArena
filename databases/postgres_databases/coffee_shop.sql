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
-- Name: happy_hour; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.happy_hour (
    "HH_ID" integer NOT NULL,
    "Shop_ID" integer NOT NULL,
    "Month" text NOT NULL,
    "Num_of_shaff_in_charge" integer
);


ALTER TABLE public.happy_hour OWNER TO postgres;

--
-- Name: happy_hour_member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.happy_hour_member (
    "HH_ID" integer NOT NULL,
    "Member_ID" integer NOT NULL,
    "Total_amount" real
);


ALTER TABLE public.happy_hour_member OWNER TO postgres;

--
-- Name: member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member (
    "Member_ID" integer NOT NULL,
    "Name" text,
    "Membership_card" text,
    "Age" integer,
    "Time_of_purchase" integer,
    "Level_of_membership" integer,
    "Address" text
);


ALTER TABLE public.member OWNER TO postgres;

--
-- Name: shop; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shop (
    "Shop_ID" integer NOT NULL,
    "Address" text,
    "Num_of_staff" text,
    "Score" real,
    "Open_Year" text
);


ALTER TABLE public.shop OWNER TO postgres;

--
-- Data for Name: happy_hour; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.happy_hour ("HH_ID", "Shop_ID", "Month", "Num_of_shaff_in_charge") FROM stdin;
1	1	May	10
2	1	April	12
3	10	June	15
4	5	July	5
5	1	May	10
6	1	April	12
7	2	June	5
8	3	July	15
9	3	May	3
10	3	April	4
\.


--
-- Data for Name: happy_hour_member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.happy_hour_member ("HH_ID", "Member_ID", "Total_amount") FROM stdin;
1	3	20.9
4	3	20.92
7	9	4.9
2	5	16.9
5	5	16.92
8	9	4.2
\.


--
-- Data for Name: member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member ("Member_ID", "Name", "Membership_card", "Age", "Time_of_purchase", "Level_of_membership", "Address") FROM stdin;
1	Ashby, Lazale	Black	29	18	5	Hartford
2	Breton, Robert	White	67	41	4	Waterbury
3	Campbell, Jessie	Black	34	20	6	Hartford
4	Cobb, Sedrick	Black	51	27	2	Waterbury
5	Hayes, Steven	White	50	44	3	Cheshire
6	Komisarjevsky, Joshua	White	33	26	2	Cheshire
7	Peeler, Russell	Black	42	26	6	Bridgeport
8	Reynolds, Richard	Black	45	24	1	Waterbury
9	Rizzo, Todd	White	35	18	4	Waterbury
10	Webb, Daniel	Black	51	27	22	Hartford
\.


--
-- Data for Name: shop; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shop ("Shop_ID", "Address", "Num_of_staff", "Score", "Open_Year") FROM stdin;
1	1200 Main Street	13	42	2010
2	1111 Main Street	19	38	2008
3	1330 Baltimore Street	42	36	2010
4	909 Walnut Street	27	32	2010
5	414 E. 12th Street	24	30	2011
6	1201 Walnut Street	34	30	2010
7	2345 McGee Street	425	40	2008
8	909 Main Street	28	30	2011
9	1100 Main Street	23	30	2006
10	324 E. 11th Street	16	28	2008
\.


--
-- Name: happy_hour_member happy_hour_member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.happy_hour_member
    ADD CONSTRAINT happy_hour_member_pkey PRIMARY KEY ("HH_ID", "Member_ID");


--
-- Name: happy_hour happy_hour_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.happy_hour
    ADD CONSTRAINT happy_hour_pkey PRIMARY KEY ("HH_ID", "Shop_ID", "Month");


--
-- Name: member member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member
    ADD CONSTRAINT member_pkey PRIMARY KEY ("Member_ID");


--
-- Name: shop shop_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shop
    ADD CONSTRAINT shop_pkey PRIMARY KEY ("Shop_ID");


--
-- PostgreSQL database dump complete
--

