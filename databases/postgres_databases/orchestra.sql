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
-- Name: conductor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conductor (
    "Conductor_ID" integer NOT NULL,
    "Name" text,
    "Age" integer,
    "Nationality" text,
    "Year_of_Work" integer
);


ALTER TABLE public.conductor OWNER TO postgres;

--
-- Name: orchestra; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orchestra (
    "Orchestra_ID" integer NOT NULL,
    "Orchestra" text,
    "Conductor_ID" integer,
    "Record_Company" text,
    "Year_of_Founded" real,
    "Major_Record_Format" text
);


ALTER TABLE public.orchestra OWNER TO postgres;

--
-- Name: performance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance (
    "Performance_ID" integer NOT NULL,
    "Orchestra_ID" integer,
    "Type" text,
    "integer" text,
    "Official_ratings_(millions)" real,
    "Weekly_rank" text,
    "Share" text
);


ALTER TABLE public.performance OWNER TO postgres;

--
-- Name: show; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.show (
    "Show_ID" integer,
    "Performance_ID" integer,
    "If_first_show" text,
    "Result" text,
    "Attendance" real
);


ALTER TABLE public.show OWNER TO postgres;

--
-- Data for Name: conductor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conductor ("Conductor_ID", "Name", "Age", "Nationality", "Year_of_Work") FROM stdin;
1	Antal Doráti	40	USA	10
2	Igor Stravinsky	41	UK	11
3	Colin Davis	42	USA	6
4	Paul Jorgensen	43	UK	11
5	Antal Brown	43	USA	20
6	Charles Dutoit	43	France	12
7	Gerard Schwarz	50	USA	20
8	Pierre Boulez	49	UK	11
9	Valeri Gergiev	47	USA	16
10	Robert Craft	63	UK	21
11	Seiji Ozawa	43	USA	10
12	Michael Tilson Thomas	42	France	12
\.


--
-- Data for Name: orchestra; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orchestra ("Orchestra_ID", "Orchestra", "Conductor_ID", "Record_Company", "Year_of_Founded", "Major_Record_Format") FROM stdin;
1	London Symphony Orchestra	1	Mercury Records	2003	CD
2	Columbia Symphony Orchestra	2	Columbia Masterworks	2009	CD / LP
3	Royal Concertgebouw Orchestra	3	Philips	2008	CD
4	Royal Danish Orchestra	4	Kultur	2002	DVD
5	Detroit Symphony Orchestra	5	Decca Records	2002	CD
6	Montreal Symphony Orchestra	6	Decca Records	2004	CD
7	Seattle Symphony Orchestra	7	Delos Records	2002	CD
8	Chicago Symphony Orchestra	8	Deutsche Grammophon	2003	CD
9	Kirov Orchestra	9	Philips Classics Records	2008	CD
10	Philharmonia Orchestra	10	Koch Records / Naxos Records	2006	CD
11	Orchestre de Paris	11	EMI	2007	CD
12	San Francisco Symphony Orchestra	12	RCA	2008	CD
\.


--
-- Data for Name: performance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance ("Performance_ID", "Orchestra_ID", "Type", "integer", "Official_ratings_(millions)", "Weekly_rank", "Share") FROM stdin;
1	1	Auditions 1	9 June	5.2	12	22.7%
2	2	Auditions 2	10 June	6.73	8	28.0%
3	3	Auditions 3	11 June	7.28	15	29.4%
4	4	Auditions 4	12 June	7.39	13	29.3%
5	5	Auditions 5	13 June	7.51	11	29.2%
11	11	Semi-final 1	14 June	8.36	9	34.0%
6	6	Semi-final 2	15 June	9.28	8	38.1%
7	7	Semi-final 3	16 June	9.29	7	40.9%
8	8	Live final	17 June	11.58	1	43.7%
9	9	Live final results	17 June	11.45	2	44.7%
10	10	Series average	2007	8.38	TBC	34%
\.


--
-- Data for Name: show; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.show ("Show_ID", "Performance_ID", "If_first_show", "Result", "Attendance") FROM stdin;
1	1	Glebe Park	T	1026
2	2	Fir Park	T	695
3	3	St. Mirren Park	F	555
4	4	St. Mirren Park	F	1925
5	5	Hampden Park	T	2431
\.


--
-- Name: conductor conductor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conductor
    ADD CONSTRAINT conductor_pkey PRIMARY KEY ("Conductor_ID");


--
-- Name: orchestra orchestra_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orchestra
    ADD CONSTRAINT orchestra_pkey PRIMARY KEY ("Orchestra_ID");


--
-- Name: performance performance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance
    ADD CONSTRAINT performance_pkey PRIMARY KEY ("Performance_ID");


--
-- PostgreSQL database dump complete
--

