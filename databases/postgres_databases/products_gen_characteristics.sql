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
-- Name: Characteristics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Characteristics" (
    characteristic_id integer NOT NULL,
    characteristic_type_code text,
    characteristic_data_type text,
    characteristic_name text,
    other_characteristic_details text
);


ALTER TABLE public."Characteristics" OWNER TO postgres;

--
-- Name: Product_Characteristics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Product_Characteristics" (
    product_id integer,
    characteristic_id integer,
    product_characteristic_value text
);


ALTER TABLE public."Product_Characteristics" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    product_id integer NOT NULL,
    color_code text,
    product_category_code text,
    product_name text,
    typical_buying_price text,
    typical_selling_price text,
    product_description text,
    other_product_details text
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Name: Ref_Characteristic_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Characteristic_Types" (
    characteristic_type_code text NOT NULL,
    characteristic_type_description text
);


ALTER TABLE public."Ref_Characteristic_Types" OWNER TO postgres;

--
-- Name: Ref_Colors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Colors" (
    color_code text NOT NULL,
    color_description text
);


ALTER TABLE public."Ref_Colors" OWNER TO postgres;

--
-- Name: Ref_Product_Categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Product_Categories" (
    product_category_code text NOT NULL,
    product_category_description text,
    unit_of_measure text
);


ALTER TABLE public."Ref_Product_Categories" OWNER TO postgres;

--
-- Data for Name: Characteristics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Characteristics" (characteristic_id, characteristic_type_code, characteristic_data_type, characteristic_name, other_characteristic_details) FROM stdin;
1	Grade	numquam	slow	\N
2	Grade	doloribus	fast	\N
3	Purity	rem	warm	\N
4	Grade	aut	hot	\N
5	Purity	impedit	hot	\N
6	Purity	qui	warm	\N
7	Grade	et	cool	\N
8	Grade	dolores	cool	\N
9	Grade	quam	cool	\N
10	Grade	velit	fast	\N
11	Purity	at	fast	\N
12	Grade	totam	error	\N
13	Purity	mollitia	slow	\N
14	Purity	placeat	slow	\N
15	Grade	facere	slow	\N
\.


--
-- Data for Name: Product_Characteristics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Product_Characteristics" (product_id, characteristic_id, product_characteristic_value) FROM stdin;
13	13	low
11	2	low
5	15	low
1	13	low
7	12	low
11	6	low
7	2	medium
12	10	medium
8	11	high
14	4	medium
11	3	medium
6	15	high
11	3	high
6	10	high
12	2	high
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" (product_id, color_code, product_category_code, product_name, typical_buying_price, typical_selling_price, product_description, other_product_details) FROM stdin;
1	4	Spices	cumin		2878.3	et	\N
2	2	Spices	peper	352447.2874677	1892070.2803543	rerum	\N
3	9	Herbs	basil	503.8431967	0.1859512	officia	\N
4	1	Herbs	borage		10377614.847385	blanditiis	\N
5	4	Spices	chili		39446	eius	\N
6	4	Seeds	ginger	5.578	52735.6101	doloribus	\N
7	9	Seeds	sesame	1284268.0659	68205825.7	et	\N
8	9	Herbs	caraway	24493		nulla	\N
9	2	Herbs	catnip	12008702.623	21577.891642	vel	\N
10	5	Seeds	flax	339404395.7	59622629.74	et	\N
11	7	Herbs	chervil			minus	\N
12	4	Seeds	voluptatem	162	149	officia	\N
13	5	Spices	cinnam	1686539.4	17595111.4	nisi	\N
14	4	Seeds	lotus	43221310.465574	63589.4054376	exercitationem	\N
15	2	Herbs	laurel		57857	ut	\N
\.


--
-- Data for Name: Ref_Characteristic_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Characteristic_Types" (characteristic_type_code, characteristic_type_description) FROM stdin;
Grade	Grade
Purity	Purity
\.


--
-- Data for Name: Ref_Colors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Colors" (color_code, color_description) FROM stdin;
9	red
5	green
1	yellow
4	blue
7	black
2	white
8	purple
3	gray
\.


--
-- Data for Name: Ref_Product_Categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Product_Categories" (product_category_code, product_category_description, unit_of_measure) FROM stdin;
Herbs	Herbs	Handful             
Seeds	Seeds	Weight - pound,kilo.
Spices	Spices	Weight - pound,kilo.
\.


--
-- Name: Characteristics Characteristics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Characteristics"
    ADD CONSTRAINT "Characteristics_pkey" PRIMARY KEY (characteristic_id);


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (product_id);


--
-- Name: Ref_Characteristic_Types Ref_Characteristic_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Characteristic_Types"
    ADD CONSTRAINT "Ref_Characteristic_Types_pkey" PRIMARY KEY (characteristic_type_code);


--
-- Name: Ref_Colors Ref_Colors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Colors"
    ADD CONSTRAINT "Ref_Colors_pkey" PRIMARY KEY (color_code);


--
-- Name: Ref_Product_Categories Ref_Product_Categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Product_Categories"
    ADD CONSTRAINT "Ref_Product_Categories_pkey" PRIMARY KEY (product_category_code);


--
-- PostgreSQL database dump complete
--

