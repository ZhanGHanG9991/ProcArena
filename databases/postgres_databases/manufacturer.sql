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
-- Name: furniture; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.furniture (
    "Furniture_ID" integer NOT NULL,
    "Name" text,
    "Num_of_Component" integer,
    "Market_Rate" real
);


ALTER TABLE public.furniture OWNER TO postgres;

--
-- Name: furniture_manufacte; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.furniture_manufacte (
    "Manufacturer_ID" integer NOT NULL,
    "Furniture_ID" integer NOT NULL,
    "Price_in_Dollar" real
);


ALTER TABLE public.furniture_manufacte OWNER TO postgres;

--
-- Name: manufacturer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturer (
    "Manufacturer_ID" integer NOT NULL,
    "Open_Year" real,
    "Name" text,
    "Num_of_Factories" integer,
    "Num_of_Shops" integer
);


ALTER TABLE public.manufacturer OWNER TO postgres;

--
-- Data for Name: furniture; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.furniture ("Furniture_ID", "Name", "Num_of_Component", "Market_Rate") FROM stdin;
1	Billiard table	14	52.5
2	Chabudai	4	40
3	Bookcase	6	1
4	Hatstand	5	0.5
5	Bench	5	3.5
6	Four-poster bed	3	2
7	Dining set	12	0.5
\.


--
-- Data for Name: furniture_manufacte; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.furniture_manufacte ("Manufacturer_ID", "Furniture_ID", "Price_in_Dollar") FROM stdin;
1	3	239
4	2	450
7	7	2124
5	1	443
7	4	1234
\.


--
-- Data for Name: manufacturer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturer ("Manufacturer_ID", "Open_Year", "Name", "Num_of_Factories", "Num_of_Shops") FROM stdin;
1	1980	Chevrolet House	36	8
2	1990	IKEA	21	19
3	1991	Ford Make	12	2
4	1992	Jiaju	1	35
5	2000	Chevrolet	38	24
6	2001	Dodge	3	7
7	2008	Tomorrow	12	4
\.


--
-- Name: furniture_manufacte furniture_manufacte_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.furniture_manufacte
    ADD CONSTRAINT furniture_manufacte_pkey PRIMARY KEY ("Manufacturer_ID", "Furniture_ID");


--
-- Name: furniture furniture_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.furniture
    ADD CONSTRAINT furniture_pkey PRIMARY KEY ("Furniture_ID");


--
-- Name: manufacturer manufacturer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturer
    ADD CONSTRAINT manufacturer_pkey PRIMARY KEY ("Manufacturer_ID");


--
-- PostgreSQL database dump complete
--

