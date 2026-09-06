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
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    "Country_ID" integer NOT NULL,
    "Name" text,
    "Population" integer,
    "Area" integer,
    "Languages" text
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: roller_coaster; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roller_coaster (
    "Roller_Coaster_ID" integer NOT NULL,
    "Name" text,
    "Park" text,
    "Country_ID" integer,
    "Length" real,
    "Height" real,
    "Speed" text,
    "Opened" text,
    "Status" text
);


ALTER TABLE public.roller_coaster OWNER TO postgres;

--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.country ("Country_ID", "Name", "Population", "Area", "Languages") FROM stdin;
1	Austria	8206524	83871	German
2	Finland	5261008	338145	Finnish Swedish
3	Sweden	9047752	449964	Swedish
\.


--
-- Data for Name: roller_coaster; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roller_coaster ("Roller_Coaster_ID", "Name", "Park", "Country_ID", "Length", "Height", "Speed", "Opened", "Status") FROM stdin;
1	Boardwalk Bullet	Kemah Boardwalk	1	3236	96	51	August 31, 2007	Operating
2	Dauling Dragon	Happy Valley	1	3914	105	55	2012	Operating
3	Hades 360	Mt. Olympus	1	4726	136	70	May 14, 2005	Operating
4	Ravine Flyer II	Waldameer	2	2900	120	57	May 17, 2008	Operating
5	Twister	Gröna Lund	2	1574	50	37.9	2011	Operating
6	The Voyage	Holiday World	3	6442	163	67	May 6, 2006	Operating
\.


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY ("Country_ID");


--
-- Name: roller_coaster roller_coaster_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roller_coaster
    ADD CONSTRAINT roller_coaster_pkey PRIMARY KEY ("Roller_Coaster_ID");


--
-- PostgreSQL database dump complete
--

