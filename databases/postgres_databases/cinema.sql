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
-- Name: cinema; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cinema (
    "Cinema_ID" integer NOT NULL,
    "Name" text,
    "Openning_year" integer,
    "Capacity" integer,
    "Location" text
);


ALTER TABLE public.cinema OWNER TO postgres;

--
-- Name: film; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film (
    "Film_ID" integer NOT NULL,
    "Rank_in_series" integer,
    "Number_in_season" integer,
    "Title" text,
    "Directed_by" text,
    "Original_air_integer" text,
    "Production_code" text
);


ALTER TABLE public.film OWNER TO postgres;

--
-- Name: schedule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.schedule (
    "Cinema_ID" integer NOT NULL,
    "Film_ID" integer NOT NULL,
    "integer" text,
    "Show_times_per_day" integer,
    "Price" real
);


ALTER TABLE public.schedule OWNER TO postgres;

--
-- Data for Name: cinema; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cinema ("Cinema_ID", "Name", "Openning_year", "Capacity", "Location") FROM stdin;
1	Codling	2010	1100	County Wicklow
2	Carrowleagh	2012	368	County Cork
3	Dublin Array	2015	364	County Dublin
4	Glenmore	2009	305	County Clare
5	Glenough	2010	325	County Tipperary
6	Gortahile	2010	208	County Laois
7	Grouse Lodge	2011	203	County Tipperary
8	Moneypoint	2011	225	County Clare
9	Mount Callan	2011	908	County Clare
10	Oriel	2013	330	County Louth
\.


--
-- Data for Name: film; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film ("Film_ID", "Rank_in_series", "Number_in_season", "Title", "Directed_by", "Original_air_integer", "Production_code") FROM stdin;
1	26	1	The Case of the Mystery Weekend	Bill Schreiner	September 21–25, 1992	50021–50025
2	27	2	The Case of the Smart Dummy	Bill Schreiner	September 28–October 2, 1992	50231–50235
3	28	3	The Case: Off the Record	Bill Schreiner	October 5–9, 1992	50011–50015
4	29	4	The Case of the Bermuda Triangle	Jesus Salvador Treviño	October 12–16, 1992	50251–50255
5	30	5	The Case of the Piggy Banker	Bill Schreiner	October 19–23, 1992	50241–50245
\.


--
-- Data for Name: schedule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.schedule ("Cinema_ID", "Film_ID", "integer", "Show_times_per_day", "Price") FROM stdin;
1	1	21 May	5	12.99
1	2	21 May	3	12.99
1	3	21 Jun	2	8.99
2	1	11 July	5	9.99
6	5	2 Aug	4	12.99
9	4	20 May	5	9.99
10	1	19 May	5	15.99
\.


--
-- Name: cinema cinema_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cinema
    ADD CONSTRAINT cinema_pkey PRIMARY KEY ("Cinema_ID");


--
-- Name: film film_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film
    ADD CONSTRAINT film_pkey PRIMARY KEY ("Film_ID");


--
-- Name: schedule schedule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.schedule
    ADD CONSTRAINT schedule_pkey PRIMARY KEY ("Cinema_ID", "Film_ID");


--
-- PostgreSQL database dump complete
--

