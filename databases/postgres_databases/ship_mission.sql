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
-- Name: mission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mission (
    "Mission_ID" integer NOT NULL,
    "Ship_ID" integer,
    "Code" text,
    "Launched_Year" integer,
    "Location" text,
    "Speed_knots" integer,
    "Fate" text
);


ALTER TABLE public.mission OWNER TO postgres;

--
-- Name: ship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ship (
    "Ship_ID" integer NOT NULL,
    "Name" text,
    "Type" text,
    "Nationality" text,
    "Tonnage" integer
);


ALTER TABLE public.ship OWNER TO postgres;

--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mission ("Mission_ID", "Ship_ID", "Code", "Launched_Year", "Location", "Speed_knots", "Fate") FROM stdin;
1	1	VMV-1	1930	Germany	25	Decommissioned 1950
2	2	VMV-2	1930	Germany	25	Decommissioned 1950
3	3	VMV-3	1930	Helsinki , Finland	23	Lost (burned) 1931
4	5	VMV-4 Former: Sterling	1916	Norway	16	Retired 1939
5	6	VMV-5	1931	Uusikaupunki , Finland	23	Decommissioned 1959
6	7	VMV-6	1931	Uusikaupunki , Finland	23	Decommissioned 1960
7	8	VMV-7	1932	Turku , Finland	23	Lost (burned and sunk) 1933
\.


--
-- Data for Name: ship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ship ("Ship_ID", "Name", "Type", "Nationality", "Tonnage") FROM stdin;
1	Corbridge	Cargo ship	United Kingdom	3687
2	Farringford	Battle ship	United States	3146
3	Dromonby	Cargo ship	United Kingdom	3627
4	Author	Cargo ship	United Kingdom	3496
5	Trader	Battle ship	United Kingdom	3608
6	Ariadne	Cargo ship	United States	3035
7	Appam	Battle ship	United Kingdom	7781
8	Clan McTavish	Cargo ship	United States	5816
\.


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY ("Mission_ID");


--
-- Name: ship ship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ship
    ADD CONSTRAINT ship_pkey PRIMARY KEY ("Ship_ID");


--
-- PostgreSQL database dump complete
--

