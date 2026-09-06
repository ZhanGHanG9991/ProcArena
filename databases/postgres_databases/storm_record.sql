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
-- Name: affected_region; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.affected_region (
    "Region_id" integer NOT NULL,
    "Storm_ID" integer NOT NULL,
    "Number_city_affected" real
);


ALTER TABLE public.affected_region OWNER TO postgres;

--
-- Name: region; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.region (
    "Region_id" integer NOT NULL,
    "Region_code" text,
    "Region_name" text
);


ALTER TABLE public.region OWNER TO postgres;

--
-- Name: storm; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.storm (
    "Storm_ID" integer NOT NULL,
    "Name" text,
    integers_active text,
    "Max_speed" integer,
    "Damage_millions_USD" real,
    "Number_Deaths" integer
);


ALTER TABLE public.storm OWNER TO postgres;

--
-- Data for Name: affected_region; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.affected_region ("Region_id", "Storm_ID", "Number_city_affected") FROM stdin;
1	1	10
2	1	15
3	3	30
1	4	22
12	5	37
2	5	12
\.


--
-- Data for Name: region; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.region ("Region_id", "Region_code", "Region_name") FROM stdin;
1	AF	Afghanistan
2	AL	Albania
3	DZ	Algeria
4	DS	American Samoa
5	AD	Andorra
6	AO	Angola
7	AI	Anguilla
8	AQ	Antarctica
9	AG	Antigua and Barbuda
10	CY	Cyprus
11	CZ	Czech Republic
12	DK	Denmark
13	DJ	Djibouti
\.


--
-- Data for Name: storm; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.storm ("Storm_ID", "Name", integers_active, "Max_speed", "Damage_millions_USD", "Number_Deaths") FROM stdin;
1	One	May19–May25	995	13	0
2	Two	August3–August10	972	10.75	7
3	Three	August5–August14	972	13	52
4	Four	August26–September2	961	4.05	7
5	Five	September7–September17	988	1.49	3
6	Six	September18–September25	1002	0.039	2
7	Seven	September22–September28	977	13	0
8	Eight	October20–October24	983	13	0
9	Nine	October24–October26	1007	13	0
10	9 cyclones	May19 –October26	961	29.3	71
\.


--
-- Name: affected_region affected_region_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.affected_region
    ADD CONSTRAINT affected_region_pkey PRIMARY KEY ("Region_id", "Storm_ID");


--
-- Name: region region_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.region
    ADD CONSTRAINT region_pkey PRIMARY KEY ("Region_id");


--
-- Name: storm storm_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.storm
    ADD CONSTRAINT storm_pkey PRIMARY KEY ("Storm_ID");


--
-- PostgreSQL database dump complete
--

