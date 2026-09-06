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
-- Name: employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employee (
    "Employee_ID" integer NOT NULL,
    "Name" text,
    "Age" integer,
    "City" text
);


ALTER TABLE public.employee OWNER TO postgres;

--
-- Name: evaluation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.evaluation (
    "Employee_ID" text NOT NULL,
    "Year_awarded" text NOT NULL,
    "Bonus" real
);


ALTER TABLE public.evaluation OWNER TO postgres;

--
-- Name: hiring; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hiring (
    "Shop_ID" integer,
    "Employee_ID" integer NOT NULL,
    "Start_from" text,
    "Is_full_time" text
);


ALTER TABLE public.hiring OWNER TO postgres;

--
-- Name: shop; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shop (
    "Shop_ID" integer NOT NULL,
    "Name" text,
    "Location" text,
    "District" text,
    "Number_products" integer,
    "Manager_name" text
);


ALTER TABLE public.shop OWNER TO postgres;

--
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employee ("Employee_ID", "Name", "Age", "City") FROM stdin;
1	George Chuter	23	Bristol
2	Lee Mears	29	Bath
3	Mark Regan	43	Bristol
4	Jason Hobson	30	Bristol
5	Tim Payne	29	Wasps
6	Andrew Sheridan	28	Sale
7	Matt Stevens	29	Bath
8	Phil Vickery	40	Wasps
9	Steve Borthwick	32	Bath
10	Louis Deacon	36	Leicester
\.


--
-- Data for Name: evaluation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.evaluation ("Employee_ID", "Year_awarded", "Bonus") FROM stdin;
1	2011	3000
2	2015	3200
1	2016	2900
4	2017	3200
7	2018	3200
10	2016	4000
\.


--
-- Data for Name: hiring; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hiring ("Shop_ID", "Employee_ID", "Start_from", "Is_full_time") FROM stdin;
1	1	2009	T
1	2	2003	T
8	3	2011	F
4	4	2012	T
5	5	2013	T
2	6	2010	F
6	7	2008	T
\.


--
-- Data for Name: shop; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shop ("Shop_ID", "Name", "Location", "District", "Number_products", "Manager_name") FROM stdin;
1	FC Haka	Valkeakoski	Tehtaan kenttä	3516	Olli Huttunen
2	HJK	Helsinki	Finnair Stadium	10770	Antti Muurinen
3	FC Honka	Espoo	Tapiolan Urheilupuisto	6000	Mika Lehkosuo
4	FC Inter	Turku	Veritas Stadion	10000	Job Dragtsma
5	FF Jaro	Jakobstad	Jakobstads Centralplan	5000	Mika Laurikainen
6	FC KooTeePee	Kotka	Arto Tolsa Areena	4780	Tommi Kautonen
7	KuPS	Kuopio	Magnum Areena	3500	Kai Nyyssönen
8	FC Lahti	Lahti	Lahden Stadion	15000	Ilkka Mäkelä
9	IFK Mariehamn	Mariehamn	Wiklöf Holding Arena	1600	Pekka Lyyski
\.


--
-- Name: employee employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT employee_pkey PRIMARY KEY ("Employee_ID");


--
-- Name: evaluation evaluation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.evaluation
    ADD CONSTRAINT evaluation_pkey PRIMARY KEY ("Employee_ID", "Year_awarded");


--
-- Name: hiring hiring_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hiring
    ADD CONSTRAINT hiring_pkey PRIMARY KEY ("Employee_ID");


--
-- Name: shop shop_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shop
    ADD CONSTRAINT shop_pkey PRIMARY KEY ("Shop_ID");


--
-- PostgreSQL database dump complete
--

