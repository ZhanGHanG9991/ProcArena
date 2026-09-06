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
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    "City_ID" integer NOT NULL,
    "Official_Name" text,
    "Status" text,
    "Area_km_2" real,
    "Population" real,
    "Census_Ranking" text
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: competition_record; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competition_record (
    "Competition_ID" integer NOT NULL,
    "Farm_ID" integer NOT NULL,
    "Rank" integer
);


ALTER TABLE public.competition_record OWNER TO postgres;

--
-- Name: farm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.farm (
    "Farm_ID" integer NOT NULL,
    "Year" integer,
    "Total_Horses" real,
    "Working_Horses" real,
    "Total_Cattle" real,
    "Oxen" real,
    "Bulls" real,
    "Cows" real,
    "Pigs" real,
    "Sheep_and_Goats" real
);


ALTER TABLE public.farm OWNER TO postgres;

--
-- Name: farm_competition; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.farm_competition (
    "Competition_ID" integer NOT NULL,
    "Year" integer,
    "Theme" text,
    "Host_city_ID" integer,
    "Hosts" text
);


ALTER TABLE public.farm_competition OWNER TO postgres;

--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city ("City_ID", "Official_Name", "Status", "Area_km_2", "Population", "Census_Ranking") FROM stdin;
1	Grand Falls/Grand-Sault	Town	18.06	5706	636 of 5008
2	Perth-Andover	Village	8.89	1778	1442 of 5,008
3	Plaster Rock	Village	3.09	1135	1936 of 5,008
4	Drummond	Village	8.91	775	2418 of 5008
5	Aroostook	Village	2.24	351	3460 of 5008
\.


--
-- Data for Name: competition_record; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competition_record ("Competition_ID", "Farm_ID", "Rank") FROM stdin;
1	8	1
1	2	2
1	3	3
2	1	3
2	4	1
2	3	2
3	7	1
3	1	3
4	3	2
4	1	4
5	5	1
5	3	2
\.


--
-- Data for Name: farm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.farm ("Farm_ID", "Year", "Total_Horses", "Working_Horses", "Total_Cattle", "Oxen", "Bulls", "Cows", "Pigs", "Sheep_and_Goats") FROM stdin;
1	1927	5056.5	3900.1	8374.5	805.5	31.6	3852.1	4412.4	7956.3
2	1928	5486.9	4090.5	8604.8	895.3	32.8	3987	6962.9	8112.2
3	1929	5607.5	4198.8	7611	593.7	26.9	3873	4161.2	7030.8
4	1930	5308.2	3721.6	6274.1	254.8	49.6	3471.6	3171.8	4533.4
5	1931	4781.3	3593.7	6189.5	113.8	40	3377	3373.3	3364.8
6	1932	3658.9	3711.6	5006.7	105.2	71.6	2739.5	2623.7	2109.5
7	1933	2604.8	3711.2	4446.3	116.9	37.6	2407.2	2089.2	2004.7
8	1934	2546.9	2197.3	5277.5	156.5	46.7	2518	4236.7	2197.1
\.


--
-- Data for Name: farm_competition; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.farm_competition ("Competition_ID", "Year", "Theme", "Host_city_ID", "Hosts") FROM stdin;
1	2013	Carnival M is back!	1	Miley Cyrus Jared Leto and Karen Mok
2	2006	Codehunters	2	Leehom Wang and Kelly Rowland
3	2005	MTV Asia Aid	3	Alicia Keys
4	2004	Valentine's Day	4	Vanness Wu and Michelle Branch
5	2003	MTV Cube	5	Shaggy and Coco Lee
6	2002	Aliens	5	Mandy Moore and Ronan Keating
\.


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY ("City_ID");


--
-- Name: competition_record competition_record_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competition_record
    ADD CONSTRAINT competition_record_pkey PRIMARY KEY ("Competition_ID", "Farm_ID");


--
-- Name: farm_competition farm_competition_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.farm_competition
    ADD CONSTRAINT farm_competition_pkey PRIMARY KEY ("Competition_ID");


--
-- Name: farm farm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.farm
    ADD CONSTRAINT farm_pkey PRIMARY KEY ("Farm_ID");


--
-- PostgreSQL database dump complete
--

