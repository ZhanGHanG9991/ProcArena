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
-- Name: aircraft; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.aircraft (
    "Aircraft_ID" integer NOT NULL,
    "Order_Year" integer,
    "Manufacturer" text,
    "Model" text,
    "Fleet_Series" text,
    "Powertrain" text,
    "Fuel_Propulsion" text
);


ALTER TABLE public.aircraft OWNER TO postgres;

--
-- Name: pilot; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pilot (
    "Pilot_ID" integer NOT NULL,
    "Pilot_name" text,
    "Rank" integer,
    "Age" integer,
    "Nationality" text,
    "Position" text,
    "Join_Year" integer,
    "Team" text
);


ALTER TABLE public.pilot OWNER TO postgres;

--
-- Name: pilot_record; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pilot_record (
    "Record_ID" integer,
    "Pilot_ID" integer NOT NULL,
    "Aircraft_ID" integer NOT NULL,
    "integer" text NOT NULL
);


ALTER TABLE public.pilot_record OWNER TO postgres;

--
-- Data for Name: aircraft; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aircraft ("Aircraft_ID", "Order_Year", "Manufacturer", "Model", "Fleet_Series", "Powertrain", "Fuel_Propulsion") FROM stdin;
1	1992	Gillig	Phantom (High Floor)	444-464 (21)	DD S50EGR Allison WB-400R	Diesel
2	1996	Gillig	Phantom (High Floor)	465-467 (3)	DD S50 Allison WB-400R	Diesel
3	1998	Gillig	Phantom (High Floor)	468-473 (6)	DD S50 Allison WB-400R	Diesel
4	2000	Gillig	Advantage (Low Floor)	474-481 (8)	Cummins ISC Allison WB-400R	Diesel
5	2002	Gillig	Advantage (Low Floor)	482-492 (11)	Cummins ISL Allison WB-400R	Diesel
6	2010	NFI	GE40LFR	300-309 (10)	Ford Triton V10 ISE-Thundervolt TB40-HG	Hybrid
7	2011	NFI	C40LFR	310-329 (20)	Cummins Westport ISL-G Allison WB-400R	CNG
\.


--
-- Data for Name: pilot; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pilot ("Pilot_ID", "Pilot_name", "Rank", "Age", "Nationality", "Position", "Join_Year", "Team") FROM stdin;
1	Patrick O'Bryant	13	33	United States	Center Team	2009	Bradley
2	Jermaine O'Neal	6	40	United States	Forward-Center Team	2008	Eau Claire High School
3	Dan O'Sullivan	45	37	United States	Center Team	1999	Fordham
4	Charles Oakley	34	22	United Kindom	Forward Team	2001	Virginia Union
5	Hakeem Olajuwon	34	32	Nigeria	Center Team	2010	Houston
\.


--
-- Data for Name: pilot_record; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pilot_record ("Record_ID", "Pilot_ID", "Aircraft_ID", "integer") FROM stdin;
1	1	1	2003/01/04
2	2	1	2004/01/04
3	1	4	2005/01/04
4	3	6	2006/01/04
5	4	2	2007/01/04
6	1	5	2008/01/04
\.


--
-- Name: aircraft aircraft_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aircraft
    ADD CONSTRAINT aircraft_pkey PRIMARY KEY ("Aircraft_ID");


--
-- Name: pilot pilot_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pilot
    ADD CONSTRAINT pilot_pkey PRIMARY KEY ("Pilot_ID");


--
-- Name: pilot_record pilot_record_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pilot_record
    ADD CONSTRAINT pilot_record_pkey PRIMARY KEY ("Pilot_ID", "Aircraft_ID", "integer");


--
-- PostgreSQL database dump complete
--

