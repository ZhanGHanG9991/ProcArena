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
-- Name: device; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.device (
    "Device_ID" integer NOT NULL,
    "Device" text,
    "Carrier" text,
    "Package_Version" text,
    "Applications" text,
    "Software_Platform" text
);


ALTER TABLE public.device OWNER TO postgres;

--
-- Name: shop; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shop (
    "Shop_ID" integer NOT NULL,
    "Shop_Name" text,
    "Location" text,
    "Open_integer" text,
    "Open_Year" integer
);


ALTER TABLE public.shop OWNER TO postgres;

--
-- Name: stock; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stock (
    "Shop_ID" integer NOT NULL,
    "Device_ID" integer NOT NULL,
    "Quantity" integer
);


ALTER TABLE public.stock OWNER TO postgres;

--
-- Data for Name: device; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.device ("Device_ID", "Device", "Carrier", "Package_Version", "Applications", "Software_Platform") FROM stdin;
1	BlackBerry Storm 9530	MTS Mobility	5.0.0.808	5.0.0.419	Android
2	Apple	Verizon Wireless	5.0.0.328	5.0.0.328	iOS
3	Huawei	Telus Mobility	5.0.0.419	5.0.0.419	Android
4	Xiaomi	Bell Mobility	5.0.0.419	5.0.0.419	Android
5	Samsung	Iusacell	4.7.0.208	4.7.0.151	Android
6	Galaxy	Vodafone AU	5.0.0.742	5.0.0.451	Android
\.


--
-- Data for Name: shop; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shop ("Shop_ID", "Shop_Name", "Location", "Open_integer", "Open_Year") FROM stdin;
1	Dinas Device	Dinas	1 January	2014
2	Best Buy	Cymmer	15 July	2006
3	Ferndale	Blaenllechau	8 November	2009
4	Apple	Blaenllechau	10 June	2009
5	Pentre store	Pentre	24 February	2011
6	Tynewydd repair	Porth	11 April	2007
7	Dinas store	Dinas	13 January	2009
8	Naval repair	Penygraig	10 December	2010
9	Gelli repair	Gelli	21 August	2013
10	Naval's shop	Penygraig	27 January	2014
11	ATnT	Maerdy	23–24 December	2015
12	National Cellphone	Wattstown	18 February	2017
\.


--
-- Data for Name: stock; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stock ("Shop_ID", "Device_ID", "Quantity") FROM stdin;
1	6	100
2	6	110
3	6	134
4	6	56
1	4	200
11	6	112
3	4	124
9	4	51
\.


--
-- Name: device device_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.device
    ADD CONSTRAINT device_pkey PRIMARY KEY ("Device_ID");


--
-- Name: shop shop_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shop
    ADD CONSTRAINT shop_pkey PRIMARY KEY ("Shop_ID");


--
-- Name: stock stock_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stock
    ADD CONSTRAINT stock_pkey PRIMARY KEY ("Shop_ID", "Device_ID");


--
-- PostgreSQL database dump complete
--

