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
-- Name: Complaints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Complaints" (
    complaint_id integer,
    product_id integer,
    customer_id integer,
    complaint_outcome_code text,
    complaint_status_code text,
    complaint_type_code text,
    integer_complaint_raised text,
    integer_complaint_closed text,
    staff_id integer
);


ALTER TABLE public."Complaints" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    customer_id integer NOT NULL,
    customer_type_code text,
    address_line_1 text,
    address_line_2 text,
    town_city text,
    state text,
    email_address text,
    phone_number text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    product_id integer NOT NULL,
    parent_product_id integer,
    product_category_code text,
    integer_product_first_available text,
    integer_product_discontinued text,
    product_name text,
    product_description text,
    product_price numeric(19,4)
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Name: Staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Staff" (
    staff_id integer NOT NULL,
    gender text,
    first_name text,
    last_name text,
    email_address text,
    phone_number text
);


ALTER TABLE public."Staff" OWNER TO postgres;

--
-- Data for Name: Complaints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Complaints" (complaint_id, product_id, customer_id, complaint_outcome_code, complaint_status_code, complaint_type_code, integer_complaint_raised, integer_complaint_closed, staff_id) FROM stdin;
1	117	120	OK	Closed	Product Failure	2002-07-18 10:59:35	1976-04-19 11:03:06	114
2	118	113	OK	New	Product Unusable	1973-02-10 22:55:56	2013-09-14 02:59:10	120
3	119	114	OK	New	Product Unusable	2006-10-29 07:08:46	1995-09-11 14:48:46	115
4	120	114	OK	Closed	Product Unusable	1977-08-06 00:31:19	1970-10-14 00:57:25	114
5	117	118	OK	Open	Product Failure	2007-10-14 21:50:43	2000-08-17 17:02:48	116
6	118	114	OK	Open	Product Unusable	1987-07-11 14:40:30	1975-10-11 05:54:30	114
7	117	117	OK	New	Product Unusable	2002-07-18 10:59:35	1976-04-19 11:03:06	118
8	117	114	OK	New	Product Unusable	1973-02-10 22:55:56	2013-09-14 02:59:10	117
9	117	116	OK	New	Product Unusable	2006-10-29 07:08:46	1995-09-11 14:48:46	120
10	118	115	OK	New	Product Unusable	1977-08-06 00:31:19	1970-10-14 00:57:25	114
11	118	116	OK	Open	Product Unusable	2007-10-14 21:50:43	2000-08-17 17:02:48	115
12	117	116	OK	Open	Product Unusable	1987-07-11 14:40:30	1975-10-11 05:54:30	114
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, customer_type_code, address_line_1, address_line_2, town_city, state, email_address, phone_number) FROM stdin;
113	Good Credit Rating	144 Legros Landing	Apt. 551	Maryamport	Kansas	hsteuber@example.org	06963347450
114	Good Credit Rating	039 Jedidiah Estate Suite 537	Apt. 245	Sauerberg	Hawaii	cayla.satterfield@example.net	470-803-0244
115	Good Credit Rating	92189 Gulgowski Ranch Apt. 683	Apt. 828	Tyreekhaven	Tennessee	vida86@example.com	997.698.4779x882
116	Good Credit Rating	72144 Katlynn Flat Suite 512	Suite 959	Hansenbury	Tennessee	vbogisich@example.org	548.373.3603x59134
117	Good Credit Rating	1566 Ramona Overpass Apt. 464	Suite 151	North Alisaville	Florida	ubeier@example.org	044-468-4549
118	Defaults on payments	425 Roman Tunnel	Apt. 495	Funkstad	Colorado	lavonne.frami@example.com	+38(3)9011433816
119	Good Credit Rating	05355 Marcelle Radial	Suite 054	Port Joshuah	Pennsylvania	paige.hyatt@example.com	1-369-302-7623x576
120	Defaults on payments	518 Mann Park	Suite 035	West Annamariestad	Iowa	rzulauf@example.org	578.019.7943x328
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" (product_id, parent_product_id, product_category_code, integer_product_first_available, integer_product_discontinued, product_name, product_description, product_price) FROM stdin;
117	4	Food	1988-09-29 17:54:50	1987-12-20 13:46:16	Chocolate	Handmade chocolate	2.8800
118	3	Book	1974-06-25 12:26:47	1991-08-20 05:22:31	The Great Gatsby	American novel	35.0000
119	8	Hardware	1994-12-18 15:13:19	1997-07-02 18:26:16	Keyboard	Designed for games	109.9900
120	9	Hardware	1998-06-20 15:04:11	1980-06-26 10:40:19	Mouse	Blue tooth mouse	23.3500
\.


--
-- Data for Name: Staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Staff" (staff_id, gender, first_name, last_name, email_address, phone_number) FROM stdin;
114	0	Ward	Boehm	marcelle.ritchie@example.com	(379)551-0838x146
115	1	Lucie	Lowe	ohintz@example.org	142-311-6503x206
116	0	Dagmar	Erdman	wrau@example.com	345-656-5571
117	0	Bradly	Hahn	brett99@example.net	1-132-839-9409x288
118	0	Austin	Zieme	reichel.armani@example.org	(383)553-1035x20399
119	0	Dorian	Oberbrunner	richard.gutkowski@example.com	155-811-6153
120	0	Mikel	Lynch	glen.borer@example.com	751-262-8424x575
\.


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY (customer_id);


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (product_id);


--
-- Name: Staff Staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Staff"
    ADD CONSTRAINT "Staff_pkey" PRIMARY KEY (staff_id);


--
-- PostgreSQL database dump complete
--

