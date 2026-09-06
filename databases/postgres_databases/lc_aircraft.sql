--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Debian 12.22-1.pgdg120+1)
-- Dumped by pg_dump version 12.22 (Debian 12.22-1.pgdg120+1)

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
    aircraft_id integer NOT NULL,
    aircraft character varying(50) NOT NULL,
    description character varying(50) NOT NULL,
    max_gross_weight double precision NOT NULL,
    total_disk_area double precision NOT NULL,
    max_disk_loading double precision NOT NULL
);


ALTER TABLE public.aircraft OWNER TO postgres;

--
-- Name: airport; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airport (
    airport_id integer NOT NULL,
    airport_name character varying(255),
    total_passengers double precision,
    change_2019 character varying(255),
    international_passengers double precision,
    domestic_passengers double precision,
    transit_passengers double precision,
    aircraft_movements double precision,
    freight_tonnes double precision
);


ALTER TABLE public.airport OWNER TO postgres;

--
-- Name: airport_aircraft; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airport_aircraft (
    id integer,
    airport_id integer NOT NULL,
    aircraft_id integer NOT NULL
);


ALTER TABLE public.airport_aircraft OWNER TO postgres;

--
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: energy_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_data (
    device_id integer,
    energy_saved numeric(10,2),
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.energy_data OWNER TO postgres;

--
-- Name: fuzzy_membership; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fuzzy_membership (
    id integer NOT NULL,
    variable_name character varying(50),
    membership_level character varying(50),
    threshold_value numeric(10,2)
);


ALTER TABLE public.fuzzy_membership OWNER TO postgres;

--
-- Name: match; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.match (
    round integer NOT NULL,
    location character varying(255),
    country character varying(255),
    date character varying(255),
    fastest_qualifying character varying(255),
    winning_pilot integer,
    winning_aircraft integer
);


ALTER TABLE public.match OWNER TO postgres;

--
-- Name: pilot; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pilot (
    pilot_id integer NOT NULL,
    name character varying(50) NOT NULL,
    age integer NOT NULL
);


ALTER TABLE public.pilot OWNER TO postgres;

--
-- Data for Name: aircraft; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.aircraft (aircraft_id, aircraft, description, max_gross_weight, total_disk_area, max_disk_loading) FROM stdin;
1	Robinson R-22	Light utility helicopter	635	46.2	14
2	Bell 206B3 JetRanger	Turboshaft utility helicopter	1451	81.1	18
3	CH-47D Chinook	Tandem rotor helicopter	22680	526	43
4	Mil Mi-26	Heavy-lift helicopter	56000	789	71
5	CH-53E Super Stallion	Heavy-lift helicopter	33300	460	72
6	Robinson R-22	轻型双座直升机	1370	497	2.6
7	Bell 206 JetRanger	经典单发多用途直升机	3200	800	4
8	Custom Helicopter	实验型号	1000000	1000000	1
1001	Robinson R-22	Light utility helicopter	635	46.2	14
\.


--
-- Data for Name: airport; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airport (airport_id, airport_name, total_passengers, change_2019, international_passengers, domestic_passengers, transit_passengers, aircraft_movements, freight_tonnes) FROM stdin;
1	London Heathrow	67054700	1.5%	61344400	5562520	147791	478693	1397050
2	London Gatwick	34205900	2.9%	30431100	3730960	43873	263653	107702
3	London Stansted	22360400	6.0%	19996900	2343430	19989	193282	197738
4	Manchester	21219200	4.0%	18119200	2943720	156246	204610	141781
5	London Luton	10180700	2.6%	8853220	1320680	6832	117859	40518
6	Birmingham Airport	9627590	4.3%	8105160	1471540	50889	112227	12192
7	Edinburgh	9006700	0.5%	3711140	5281040	14524	125550	12418
8	Glasgow International	8178890	7.0%	3943140	4192120	43631	100087	3546
9	Bristol	6267110	5.7%	5057050	1171600	38458	76517	3
10	East Midlands	5620670	3.8%	4870180	746094	4395	93038	261507
\.


--
-- Data for Name: airport_aircraft; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airport_aircraft (id, airport_id, aircraft_id) FROM stdin;
1	1	1
3	1	2
2	2	1
1	6	5
4	9	3
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: match; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.match (round, location, country, date, fastest_qualifying, winning_pilot, winning_aircraft) FROM stdin;
1	Mina' Zayid , Abu Dhabi	United Arab Emirates	March 26–27	Hannes Arch	1	1
2	Swan River , Perth	Australia	April 17–18	Paul Bonhomme	4	6
3	Flamengo Beach , Rio de Janeiro	Brazil	May 8–9	Hannes Arch	6	2
4	Windsor , Ontario	Canada	June 5–6	Nigel Lamb	4	4
5	New York City	United States	June 19–20	Hannes Arch	9	3
6	EuroSpeedway Lausitz	Germany	August 7–8	Paul Bonhomme	2	4
7	River Danube , Budapest	Hungary	Cancelled	Cancelled	6	5
\.


--
-- Data for Name: pilot; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pilot (pilot_id, name, age) FROM stdin;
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
1001	Prof. Zackery Collina	23
\.


--
-- Name: aircraft aircraft_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.aircraft
    ADD CONSTRAINT aircraft_pkey PRIMARY KEY (aircraft_id);


--
-- Name: airport_aircraft airport_aircraft_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airport_aircraft
    ADD CONSTRAINT airport_aircraft_pkey PRIMARY KEY (airport_id, aircraft_id);


--
-- Name: airport airport_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airport
    ADD CONSTRAINT airport_pkey PRIMARY KEY (airport_id);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: match match_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT match_pkey PRIMARY KEY (round);


--
-- Name: pilot pilot_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pilot
    ADD CONSTRAINT pilot_pkey PRIMARY KEY (pilot_id);


--
-- PostgreSQL database dump complete
--

