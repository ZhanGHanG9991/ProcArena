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
-- Name: district; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.district (
    "District_ID" integer NOT NULL,
    "District_name" text,
    "Headquartered_City" text,
    "City_Population" real,
    "City_Area" real
);


ALTER TABLE public.district OWNER TO postgres;

--
-- Name: product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.product (
    product_id integer NOT NULL,
    product text,
    dimensions text,
    dpi real,
    pages_per_minute_color real,
    max_page_size text,
    interface text
);


ALTER TABLE public.product OWNER TO postgres;

--
-- Name: store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store (
    "Store_ID" integer NOT NULL,
    "Store_Name" text,
    "Type" text,
    "Area_size" real,
    "Number_of_product_category" real,
    "Ranking" integer
);


ALTER TABLE public.store OWNER TO postgres;

--
-- Name: store_district; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_district (
    "Store_ID" integer NOT NULL,
    "District_ID" integer
);


ALTER TABLE public.store_district OWNER TO postgres;

--
-- Name: store_product; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store_product (
    "Store_ID" integer NOT NULL,
    "Product_ID" integer NOT NULL
);


ALTER TABLE public.store_product OWNER TO postgres;

--
-- Data for Name: district; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.district ("District_ID", "District_name", "Headquartered_City", "City_Population", "City_Area") FROM stdin;
1	Attock District	Attock City	94620	20
2	Bahawalnagar District	Bahawalnagar City	134936	13
3	Bahawalpur District	Bahawalpur City	530438	38
4	Bhakkar District	Bhakkar City	89380	15
5	Chakwal District	Chakwal City	113524	10
6	Chiniot District	Chiniot City	219254	12
7	Dera Ghazi Khan District	Dera Ghazi Khan City	464742	22
8	Faisalabad District	Faisalabad City	2.793721e+06	147
9	Gujranwala District	Gujranwala City	1.526168e+06	75
10	Gujrat District	Gujrat City	328512	25
11	Hafizabad District	Hafizabad City	165936	10
12	Jhang District	Jhang City	365198	28
13	Jhelum District	Jhelum City	172073	22
14	Kasur District	Kasur City	314617	18
15	Khanewal District	Khanewal City	165038	17
\.


--
-- Data for Name: product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.product (product_id, product, dimensions, dpi, pages_per_minute_color, max_page_size, interface) FROM stdin;
1	Fujitsu fi-6130 A4 Series Scanner	301 x 160 x 158	600	30	A4	USB 2.0
2	Plustek MobileOffice D28 Corporate	303 x 94 x 60	600	28	A4	USB 2.0
3	Xerox Travel Scanner 100	289 x 51 x 38	600	4	A4	USB 2.0
4	ScanShell 3000DN	300 x 50 x 45	600	3	A4	USB 2.0
5	Canon imageFORMULA P-150	280 x 95 x 40	600	10	216mm x 356mm	USB 2.0
6	Canon DR-2080C	298 x 209 x 99	600	36	216mm x 355mm	USB 2.0
\.


--
-- Data for Name: store; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store ("Store_ID", "Store_Name", "Type", "Area_size", "Number_of_product_category", "Ranking") FROM stdin;
1	Miramichi	City Mall	179.84	17811	2
2	Neguac	Village Store	26.69	1678	3
3	Rogersville	Village Store	7.23	1170	1
4	Blackville	Village Store	21.73	990	10
5	Doaktown	City Mall	28.74	793	9
\.


--
-- Data for Name: store_district; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_district ("Store_ID", "District_ID") FROM stdin;
1	15
2	15
3	11
4	4
5	3
\.


--
-- Data for Name: store_product; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store_product ("Store_ID", "Product_ID") FROM stdin;
1	1
1	2
1	3
1	4
1	6
2	1
3	2
2	3
3	4
2	6
5	1
5	2
5	3
5	4
5	6
\.


--
-- Name: district district_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.district
    ADD CONSTRAINT district_pkey PRIMARY KEY ("District_ID");


--
-- Name: product product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.product
    ADD CONSTRAINT product_pkey PRIMARY KEY (product_id);


--
-- Name: store_district store_district_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_district
    ADD CONSTRAINT store_district_pkey PRIMARY KEY ("Store_ID");


--
-- Name: store store_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store
    ADD CONSTRAINT store_pkey PRIMARY KEY ("Store_ID");


--
-- Name: store_product store_product_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store_product
    ADD CONSTRAINT store_product_pkey PRIMARY KEY ("Store_ID", "Product_ID");


--
-- PostgreSQL database dump complete
--

