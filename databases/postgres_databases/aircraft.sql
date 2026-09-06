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
    "Aircraft" text,
    "Description" text,
    "Max_Gross_Weight" text,
    "Total_disk_area" text,
    "Max_disk_Loading" text
);


ALTER TABLE public.aircraft OWNER TO postgres;

--
-- Name: airport; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airport (
    "Airport_ID" integer NOT NULL,
    "Airport_Name" text,
    "Total_Passengers" real,
    "%_Change_2007" text,
    "International_Passengers" real,
    "Domestic_Passengers" real,
    "Transit_Passengers" real,
    "Aircraft_Movements" real,
    "Freight_Metric_Tonnes" real
);


ALTER TABLE public.airport OWNER TO postgres;

--
-- Name: airport_aircraft; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airport_aircraft (
    "ID" integer,
    "Airport_ID" integer NOT NULL,
    "Aircraft_ID" integer NOT NULL
);


ALTER TABLE public.airport_aircraft OWNER TO postgres;

--
-- Name: match; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.match (
    "Round" real NOT NULL,
    "Location" text,
    "Country" text,
    "integer" text,
    "Fastest_Qualifying" text,
    "Winning_Pilot" text,
    "Winning_Aircraft" text
);


ALTER TABLE public.match OWNER TO postgres;

--
-- Name: pilot; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pilot (
    "Pilot_Id" integer NOT NULL,
    "Name" text,
    "Age" integer
);


ALTER TABLE public.pilot OWNER TO postgres;

--
-- Data for Name: aircraft; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aircraft ("Aircraft_ID", "Aircraft", "Description", "Max_Gross_Weight", "Total_disk_area", "Max_disk_Loading") FROM stdin;
1	Robinson R-22	Light utility helicopter	1,370 lb (635 kg)	497 ft² (46.2 m²)	2.6 lb/ft² (14 kg/m²)
2	Bell 206B3 JetRanger	Turboshaft utility helicopter	3,200 lb (1,451 kg)	872 ft² (81.1 m²)	3.7 lb/ft² (18 kg/m²)
3	CH-47D Chinook	Tandem rotor helicopter	50,000 lb (22,680 kg)	5,655 ft² (526 m²)	8.8 lb/ft² (43 kg/m²)
4	Mil Mi-26	Heavy-lift helicopter	123,500 lb (56,000 kg)	8,495 ft² (789 m²)	14.5 lb/ft² (71 kg/m²)
5	CH-53E Super Stallion	Heavy-lift helicopter	73,500 lb (33,300 kg)	4,900 ft² (460 m²)	15 lb/ft² (72 kg/m²)
\.


--
-- Data for Name: airport; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airport ("Airport_ID", "Airport_Name", "Total_Passengers", "%_Change_2007", "International_Passengers", "Domestic_Passengers", "Transit_Passengers", "Aircraft_Movements", "Freight_Metric_Tonnes") FROM stdin;
1	London Heathrow	6.7054744e+07	1.5%	6.134444e+07	5.562516e+06	147791	478693	1.397054e+06
2	London Gatwick	3.4205888e+07	2.9%	3.0431052e+07	3.730963e+06	43873	263653	107702
3	London Stansted	2.2360364e+07	6.0%	1.9996948e+07	2.343428e+06	19989	193282	197738
4	Manchester	2.1219196e+07	4.0%	1.811923e+07	2.943719e+06	156246	204610	141781
5	London Luton	1.0180734e+07	2.6%	8.853224e+06	1.320678e+06	6832	117859	40518
6	Birmingham Airport	9.627589e+06	4.3%	8.105162e+06	1.471538e+06	50889	112227	12192
7	Edinburgh	9.006702e+06	0.5%	3.71114e+06	5.281038e+06	14524	125550	12418
8	Glasgow International	8.178891e+06	7.0%	3.943139e+06	4.192121e+06	43631	100087	3546
9	Bristol	6.267114e+06	5.7%	5.057051e+06	1.171605e+06	38458	76517	3
10	East Midlands	5.620673e+06	3.8%	4.870184e+06	746094	4395	93038	261507
\.


--
-- Data for Name: airport_aircraft; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airport_aircraft ("ID", "Airport_ID", "Aircraft_ID") FROM stdin;
1	6	5
2	2	1
3	1	2
4	9	3
\.


--
-- Data for Name: match; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.match ("Round", "Location", "Country", "integer", "Fastest_Qualifying", "Winning_Pilot", "Winning_Aircraft") FROM stdin;
1	Mina' Zayid , Abu Dhabi	United Arab Emirates	March 26–27	Hannes Arch	1	1
2	Swan River , Perth	Australia	April 17–18	Paul Bonhomme	4	1
3	Flamengo Beach , Rio de Janeiro	Brazil	May 8–9	Hannes Arch	6	2
4	Windsor , Ontario	Canada	June 5–6	Nigel Lamb	4	4
5	New York City	United States	June 19–20	Hannes Arch	9	3
6	EuroSpeedway Lausitz	Germany	August 7–8	Paul Bonhomme	2	4
7	River Danube , Budapest	Hungary	Cancelled	Cancelled	6	5
\.


--
-- Data for Name: pilot; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pilot ("Pilot_Id", "Name", "Age") FROM stdin;
1	Prof. Zackery Collins	23
2	Katheryn Gorczany IV	20
3	Mr. Cristian Halvorson II	23
4	Ayana Spencer	25
5	Ellen Ledner III	31
6	Elisha Hickle V	37
7	Dr. Jade Bradtke V	26
8	Winnifred Boyle	30
9	Della Lindgren	29
10	Maxwell Graham	26
11	Blaise Muller	33
12	Baylee Steuber	30
\.


--
-- Name: aircraft aircraft_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aircraft
    ADD CONSTRAINT aircraft_pkey PRIMARY KEY ("Aircraft_ID");


--
-- Name: airport_aircraft airport_aircraft_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airport_aircraft
    ADD CONSTRAINT airport_aircraft_pkey PRIMARY KEY ("Airport_ID", "Aircraft_ID");


--
-- Name: airport airport_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airport
    ADD CONSTRAINT airport_pkey PRIMARY KEY ("Airport_ID");


--
-- Name: match match_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT match_pkey PRIMARY KEY ("Round");


--
-- Name: pilot pilot_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pilot
    ADD CONSTRAINT pilot_pkey PRIMARY KEY ("Pilot_Id");


--
-- PostgreSQL database dump complete
--

