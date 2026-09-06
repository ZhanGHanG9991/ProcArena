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
-- Name: event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event (
    "ID" integer NOT NULL,
    "Name" text,
    "Stadium_ID" integer,
    "Year" text
);


ALTER TABLE public.event OWNER TO postgres;

--
-- Name: record; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.record (
    "ID" integer,
    "Result" text,
    "Swimmer_ID" integer NOT NULL,
    "Event_ID" integer NOT NULL
);


ALTER TABLE public.record OWNER TO postgres;

--
-- Name: stadium; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stadium (
    "ID" integer NOT NULL,
    name text,
    "Capacity" integer,
    "City" text,
    "Country" text,
    "Opening_year" integer
);


ALTER TABLE public.stadium OWNER TO postgres;

--
-- Name: swimmer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.swimmer (
    "ID" integer NOT NULL,
    name text,
    "Nationality" text,
    meter_100 real,
    meter_200 text,
    meter_300 text,
    meter_400 text,
    meter_500 text,
    meter_600 text,
    meter_700 text,
    "Time" text
);


ALTER TABLE public.swimmer OWNER TO postgres;

--
-- Data for Name: event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event ("ID", "Name", "Stadium_ID", "Year") FROM stdin;
1	FINA	1	2016
2	Pacific	10	2011
3	World Master	2	2012
4	World Junior	3	2013
5	IPC	4	2014
6	European FINA	8	2017
\.


--
-- Data for Name: record; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.record ("ID", "Result", "Swimmer_ID", "Event_ID") FROM stdin;
1	NC	1	1
2	Win	1	2
3	Loss	3	3
4	Win	4	3
5	Loss	1	3
6	Win	6	3
7	Win	5	3
8	Win	2	1
9	Win	3	1
10	Win	4	1
11	Win	4	2
12	Win	3	5
13	Loss	4	4
\.


--
-- Data for Name: stadium; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stadium ("ID", name, "Capacity", "City", "Country", "Opening_year") FROM stdin;
1	Nou Mestalla	75000	Valencia	Spain	2004
2	Gazprom Arena	69501	Saint Petersburg	Russia	2005
3	Baku Olympic Stadium	68000	Baku	Azerbaijan	2005
4	Estadio La Peineta	67500	Madrid	Spain	2005
5	Ferenc Puskás Stadion	65000	Budapest	Hungary	2006
6	Stade des Lumières	61556	Lyon	France	2004
7	Northumberland Development Project	56250	London	England	2006
8	Fisht Olympic Stadium	47659	Sochi	Russia	2004
9	Arena Baltika	45015	Kaliningrad	Russia	2007
10	Yubileyniy Stadium	45015	Saransk	Russia	2005
\.


--
-- Data for Name: swimmer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.swimmer ("ID", name, "Nationality", meter_100, meter_200, meter_300, meter_400, meter_500, meter_600, meter_700, "Time") FROM stdin;
7	Przemysław Stańczyk	Poland	57.31	1:57.10	2:56.02	3:55.36	4:54.21	5:52.59	6:50.91	7:47.91
4	Craig Stevens	Australia	57.35	1:56.34	2:55.90	3:55.72	4:55.08	5:54.45	6:52.69	7:48.67
5	Federico Colbertaldo	Italy	57.66	1:56.77	2:56.04	3:55.37	4:54.48	5:53.53	6:52.58	7:49.98
8	Sébastien Rouault	France	55.67	1:54.40	2:53.46	3:52.93	4:52.85	5:53.03	6:53.34	7:52.04
1	Sergiy Fesenko	Ukraine	57.34	1:57.26	2:57.10	3:57.12	4:57.03	5:56.31	6:55.07	7:53.43
2	Grant Hackett	Australia	57.34	1:57.21	2:56.95	3:57.00	4:56.96	5:57.10	6:57.44	7:55.39
6	Ryan Cochrane	Canada	57.84	1:57.26	2:56.64	3:56.34	4:56.15	5:56.99	6:57.69	7:56.56
3	Oussama Mellouli	Tunisia	57.31	1:56.44	2:55.94	3:55.49	4:54.19	5:52.92	6:50.80	7:46.95
\.


--
-- Name: event event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event
    ADD CONSTRAINT event_pkey PRIMARY KEY ("ID");


--
-- Name: record record_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.record
    ADD CONSTRAINT record_pkey PRIMARY KEY ("Swimmer_ID", "Event_ID");


--
-- Name: stadium stadium_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stadium
    ADD CONSTRAINT stadium_pkey PRIMARY KEY ("ID");


--
-- Name: swimmer swimmer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.swimmer
    ADD CONSTRAINT swimmer_pkey PRIMARY KEY ("ID");


--
-- PostgreSQL database dump complete
--

