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
-- Name: Attribute_Definitions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Attribute_Definitions" (
    attribute_id integer NOT NULL,
    attribute_name text,
    attribute_data_type text
);


ALTER TABLE public."Attribute_Definitions" OWNER TO postgres;

--
-- Name: Catalog_Contents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Catalog_Contents" (
    catalog_entry_id integer NOT NULL,
    catalog_level_number integer,
    parent_entry_id integer,
    previous_entry_id integer,
    next_entry_id integer,
    catalog_entry_name text,
    product_stock_number text,
    price_in_dollars real,
    price_in_euros real,
    price_in_pounds real,
    capacity text,
    length text,
    height text,
    width text
);


ALTER TABLE public."Catalog_Contents" OWNER TO postgres;

--
-- Name: Catalog_Contents_Additional_Attributes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Catalog_Contents_Additional_Attributes" (
    catalog_entry_id integer,
    catalog_level_number integer,
    attribute_id integer,
    attribute_value text
);


ALTER TABLE public."Catalog_Contents_Additional_Attributes" OWNER TO postgres;

--
-- Name: Catalog_Structure; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Catalog_Structure" (
    catalog_level_number integer NOT NULL,
    catalog_id integer,
    catalog_level_name text
);


ALTER TABLE public."Catalog_Structure" OWNER TO postgres;

--
-- Name: Catalogs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Catalogs" (
    catalog_id integer NOT NULL,
    catalog_name text,
    catalog_publisher text,
    integer_of_publication text,
    integer_of_latest_revision text
);


ALTER TABLE public."Catalogs" OWNER TO postgres;

--
-- Data for Name: Attribute_Definitions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Attribute_Definitions" (attribute_id, attribute_name, attribute_data_type) FROM stdin;
1	Green	text
2	Black	text
3	Yellow	text
4	Sweet	text
\.


--
-- Data for Name: Catalog_Contents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Catalog_Contents" (catalog_entry_id, catalog_level_number, parent_entry_id, previous_entry_id, next_entry_id, catalog_entry_name, product_stock_number, price_in_dollars, price_in_euros, price_in_pounds, capacity, length, height, width) FROM stdin;
1	1	5	9	7	Cola	89 cp	200.78	159.84	172.17	1	3	9	5
2	8	6	9	8	Root beer	37 hq	687.59	590.11	471.78	8	6	5	6
3	8	6	6	1	Cream Soda	52 ee	360.5	202.32	110.32	5	9	7	8
4	1	7	8	6	Carbonated Water	15 mr	667.89	458.45	349.01	8	6	2	1
5	9	4	7	6	Ginger Beer	42 cp	616.22	537.66	405.75	5	5	7	9
6	1	3	4	8	Tizer	61 py	642.37	434.21	331.43	6	6	7	1
7	9	7	3	3	Vimto	01 ap	745.02	510.32	497.4	6	9	6	5
8	8	6	5	3	Ramune	53 bg	574.35	441.82	440.52	4	4	7	5
9	1	7	9	9	Sprite Lemo	24 ec	952.37	703.17	433.82	8	7	1	3
10	8	5	6	6	Dr Pepper	26 op	777.41	616.54	572.41	1	6	1	6
11	1	3	6	9	Diet Pepsi	49 jg	808.31	643.77	515.62	9	8	3	3
12	8	4	5	3	Diet Mountain Dew	96 zx	883.43	752.87	678.01	8	8	1	3
13	1	5	9	1	Mountain Dew	49 cz	475.79	457.4	335.63	7	8	4	5
14	9	3	5	8	Fenta Orange	65 wc	415.92	385.85	371.9	7	4	3	7
15	1	6	8	9	Wanglaoji	51 kr	533.6	498.62	422.71	4	5	8	8
\.


--
-- Data for Name: Catalog_Contents_Additional_Attributes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Catalog_Contents_Additional_Attributes" (catalog_entry_id, catalog_level_number, attribute_id, attribute_value) FROM stdin;
5	8	4	1
15	9	3	0
11	1	2	0
12	1	4	0
1	8	3	1
8	1	3	1
14	9	2	0
15	9	2	0
15	1	3	1
1	8	4	0
11	1	3	1
8	9	3	0
2	8	4	1
6	1	1	1
4	8	4	0
\.


--
-- Data for Name: Catalog_Structure; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Catalog_Structure" (catalog_level_number, catalog_id, catalog_level_name) FROM stdin;
1	1	Category
8	2	Sub-Category
9	8	Product
\.


--
-- Data for Name: Catalogs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Catalogs" (catalog_id, catalog_name, catalog_publisher, integer_of_publication, integer_of_latest_revision) FROM stdin;
1	Chocolate	Koepp-Rutherford handmade chocolate store	2013-03-15 05:09:17	2017-09-26 12:10:36
2	Coffee Bean	Murray Coffee shop	2012-04-13 06:37:09	2017-10-26 01:16:51
3	Lemonade	Russel-Gislason Lemon shop	2012-11-27 19:29:22	2017-12-04 06:48:13
4	Breakfast Tea	Grady & Kautzer	2011-07-22 04:57:19	2017-03-30 09:15:37
5	Coco powder	Lidl	2013-03-15 05:09:17	2017-09-26 12:10:36
6	Latte	Murray Coffee shop	2012-04-13 06:37:09	2017-10-26 01:16:51
7	Sparkling Water	Russel-Gislason Lemon shop	2012-11-27 19:29:22	2017-12-04 06:48:13
8	Jam	Grady & Kautzer	2011-07-22 04:57:19	2017-03-30 09:15:37
\.


--
-- Name: Attribute_Definitions Attribute_Definitions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Attribute_Definitions"
    ADD CONSTRAINT "Attribute_Definitions_pkey" PRIMARY KEY (attribute_id);


--
-- Name: Catalog_Contents Catalog_Contents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Catalog_Contents"
    ADD CONSTRAINT "Catalog_Contents_pkey" PRIMARY KEY (catalog_entry_id);


--
-- Name: Catalog_Structure Catalog_Structure_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Catalog_Structure"
    ADD CONSTRAINT "Catalog_Structure_pkey" PRIMARY KEY (catalog_level_number);


--
-- Name: Catalogs Catalogs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Catalogs"
    ADD CONSTRAINT "Catalogs_pkey" PRIMARY KEY (catalog_id);


--
-- PostgreSQL database dump complete
--

