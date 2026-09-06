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
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    id integer NOT NULL,
    name character varying(255),
    countrycode character varying(255),
    district character varying(255),
    population character varying(255)
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    code character varying(255) NOT NULL,
    name character varying(255),
    continent character varying(255),
    region character varying(255),
    surfacearea double precision,
    idepyear integer,
    population integer,
    lifeexpectancy double precision,
    gnp double precision,
    gnpold double precision,
    localname character varying(255),
    govermentform character varying(255),
    headofstate character varying(255),
    capital integer,
    code2 character varying(255)
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: countrylanguage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.countrylanguage (
    countrycode character varying(255) NOT NULL,
    language character varying(255) NOT NULL,
    isofficial character varying(255),
    percentage double precision
);


ALTER TABLE public.countrylanguage OWNER TO postgres;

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
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city (id, name, countrycode, district, population) FROM stdin;
\.


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.country (code, name, continent, region, surfacearea, idepyear, population, lifeexpectancy, gnp, gnpold, localname, govermentform, headofstate, capital, code2) FROM stdin;
ARB	阿拉伯联合共和国	Africa	North Africa	2000000	\N	40000000	70	8000	7500	United Arab Republic	Federal Republic	President Y	2	AR
AUS	澳大利亚	Oceania	Australia and New Zealand	7692024	\N	25788215	\N	1500000	\N	\N	\N	\N	\N	\N
BRA	巴西	South America	South America	8515767	\N	213993437	\N	1800000	\N	\N	\N	\N	\N	\N
CHE	Switzerland	Europe	Western Europe	41284	\N	8654622	83	700000	690000	瑞士联邦	Federal Republic	President Ueli Maurer	1003	\N
COD	刚果(金)	Africa	Central Africa	2344858	\N	108407742	\N	50000	\N	\N	\N	\N	\N	\N
DEU	德国	Europe	Europe	357022	\N	83240525	\N	4200000	\N	\N	\N	\N	\N	\N
GBR	United Kingdom	Europe	British Islands	242900	\N	67000000	80.7	3100000	3000000	United Kingdom of Great Britain and Northern Ireland	Constitutional Monarchy	Queen Elizabeth II	1	UK
JPN	日本	Asia	Eastern Asia	377975	\N	125681543	\N	4900000	10000	\N	\N	\N	\N	\N
MEX	墨西哥	North America	Central America	1964375	\N	127500000	\N	1300000	\N	\N	\N	\N	\N	\N
NOR	挪威	Europe	Nordic Countries	385207	\N	5421241	\N	500000	\N	\N	\N	\N	\N	\N
SGP	新加坡	Asia	Southeast Asia	725	\N	5704000	\N	360000	30030	\N	\N	\N	\N	\N
USA	美国	North America	North America	9833520	\N	331002651	\N	25000000	\N	\N	\N	\N	\N	\N
XYZ	幻想国	Asia	Far East	1000000	\N	5000000	75.5	11000	10000	Fantasy Land	Republic	President X	1	XY
ZMB	Zambia	Africa	Southern Africa	752618	\N	18383955	40	25000	24000	Republic of Zambia	Presidential Republic	President Edgar Lungu	1001	\N
\.


--
-- Data for Name: countrylanguage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.countrylanguage (countrycode, language, isofficial, percentage) FROM stdin;
ARB	Arabic	T	90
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
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY (id);


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY (code);


--
-- Name: countrylanguage countrylanguage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.countrylanguage
    ADD CONSTRAINT countrylanguage_pkey PRIMARY KEY (countrycode, language);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

