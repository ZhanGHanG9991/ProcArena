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
-- Name: host; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.host (
    "Host_ID" integer NOT NULL,
    "Name" text,
    "Nationality" text,
    "Age" text
);


ALTER TABLE public.host OWNER TO postgres;

--
-- Name: party; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.party (
    "Party_ID" integer NOT NULL,
    "Party_Theme" text,
    "Location" text,
    "First_year" text,
    "Last_year" text,
    "Number_of_hosts" integer
);


ALTER TABLE public.party OWNER TO postgres;

--
-- Name: party_host; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.party_host (
    "Party_ID" integer NOT NULL,
    "Host_ID" integer NOT NULL,
    "Is_Main_in_Charge" text
);


ALTER TABLE public.party_host OWNER TO postgres;

--
-- Data for Name: host; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.host ("Host_ID", "Name", "Nationality", "Age") FROM stdin;
1	Austin Daye	United States	43
2	Lloyd Daniels	United States	37
3	Kornel David	Hungary	31
4	Antonio Davis	United States	26
5	Ed Davis	United States	45
6	Hubert Davis	United States	47
7	Carlos Delfino	Argentina	30
8	Justin Dentmon	United States	40
9	DeMar DeRozan	United States	31
10	Derrick Dial	United States	60
\.


--
-- Data for Name: party; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.party ("Party_ID", "Party_Theme", "Location", "First_year", "Last_year", "Number_of_hosts") FROM stdin;
1	Spring	Hemkade 48 Zaandam	2000	2001	5
2	Club Q-BASE	Hemkade 48 Zaandam	2002	2002	23
3	Hardcore Resurrection	Various locations	2000	2003	4
4	Teqnology	Heineken Music Hall Amsterdam	2002	2004	6
5	Qlubtempo	Hemkade 48 Zaandam, Heineken Music Hall Amsterdam	2001	2007	31
6	QrimeTime	Heineken Music Hall Amsterdam	2004	2007	4
7	In Qontrol	RAI Amsterdam	2004	2010	7
8	Houseqlassics	Various locations	1999	2010	18
\.


--
-- Data for Name: party_host; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.party_host ("Party_ID", "Host_ID", "Is_Main_in_Charge") FROM stdin;
1	1	T
8	7	T
6	10	F
4	2	T
2	5	F
6	3	T
\.


--
-- Name: host host_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.host
    ADD CONSTRAINT host_pkey PRIMARY KEY ("Host_ID");


--
-- Name: party_host party_host_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.party_host
    ADD CONSTRAINT party_host_pkey PRIMARY KEY ("Party_ID", "Host_ID");


--
-- Name: party party_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT party_pkey PRIMARY KEY ("Party_ID");


--
-- PostgreSQL database dump complete
--

