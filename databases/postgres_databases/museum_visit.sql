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
-- Name: museum; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.museum (
    "Museum_ID" integer NOT NULL,
    "Name" text,
    "Num_of_Staff" integer,
    "Open_Year" text
);


ALTER TABLE public.museum OWNER TO postgres;

--
-- Name: visit; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.visit (
    "Museum_ID" integer NOT NULL,
    "visitor_ID" text NOT NULL,
    "Num_of_Ticket" integer,
    "Total_spent" real
);


ALTER TABLE public.visit OWNER TO postgres;

--
-- Name: visitor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.visitor (
    "ID" integer NOT NULL,
    "Name" text,
    "Level_of_membership" integer,
    "Age" integer
);


ALTER TABLE public.visitor OWNER TO postgres;

--
-- Data for Name: museum; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.museum ("Museum_ID", "Name", "Num_of_Staff", "Open_Year") FROM stdin;
1	Plaza Museum	62	2000
2	Capital Plaza Museum	25	2012
3	Jefferson Development Museum	18	2010
4	Willow Grande Museum	17	2011
5	RiverPark Museum	16	2008
6	Place Tower Museum	16	2008
7	Central City District Residential Museum	15	2010
8	ZirMed Gateway Museum	12	2009
\.


--
-- Data for Name: visit; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.visit ("Museum_ID", "visitor_ID", "Num_of_Ticket", "Total_spent") FROM stdin;
1	5	20	320.14
2	5	4	89.98
4	3	10	320.44
2	3	24	209.98
4	6	3	20.44
8	6	2	19.98
\.


--
-- Data for Name: visitor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.visitor ("ID", "Name", "Level_of_membership", "Age") FROM stdin;
1	Gonzalo Higuaín 	8	35
2	Guti Midfielder	5	28
3	Arjen Robben	1	27
4	Raúl Brown	2	56
5	Fernando Gago	6	36
6	Rafael van der Vaart	1	25
\.


--
-- Name: museum museum_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.museum
    ADD CONSTRAINT museum_pkey PRIMARY KEY ("Museum_ID");


--
-- Name: visit visit_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visit
    ADD CONSTRAINT visit_pkey PRIMARY KEY ("Museum_ID", "visitor_ID");


--
-- Name: visitor visitor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.visitor
    ADD CONSTRAINT visitor_pkey PRIMARY KEY ("ID");


--
-- PostgreSQL database dump complete
--

