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
-- Name: Accounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Accounts" (
    account_id integer NOT NULL,
    customer_id integer,
    integer_account_opened text,
    account_name text,
    other_account_details text
);


ALTER TABLE public."Accounts" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    customer_id integer NOT NULL,
    customer_first_name text,
    customer_middle_initial text,
    customer_last_name text,
    gender text,
    email_address text,
    login_name text,
    login_password text,
    phone_number text,
    town_city text,
    state_county_province text,
    country text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Financial_Transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Financial_Transactions" (
    transaction_id integer,
    account_id integer,
    invoice_number integer,
    transaction_type text,
    transaction_integer text,
    transaction_amount numeric(19,4),
    transaction_comment text,
    other_transaction_details text
);


ALTER TABLE public."Financial_Transactions" OWNER TO postgres;

--
-- Name: Invoice_Line_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Invoice_Line_Items" (
    order_item_id integer,
    invoice_number integer,
    product_id integer,
    product_title text,
    product_quantity text,
    product_price numeric(19,4),
    derived_product_cost numeric(19,4),
    derived_vat_payable numeric(19,4),
    derived_total_cost numeric(19,4)
);


ALTER TABLE public."Invoice_Line_Items" OWNER TO postgres;

--
-- Name: Invoices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Invoices" (
    invoice_number integer NOT NULL,
    order_id integer,
    invoice_integer text
);


ALTER TABLE public."Invoices" OWNER TO postgres;

--
-- Name: Order_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_Items" (
    order_item_id integer NOT NULL,
    order_id integer,
    product_id integer,
    product_quantity text,
    other_order_item_details text
);


ALTER TABLE public."Order_Items" OWNER TO postgres;

--
-- Name: Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Orders" (
    order_id integer NOT NULL,
    customer_id integer,
    integer_order_placed text,
    order_details text
);


ALTER TABLE public."Orders" OWNER TO postgres;

--
-- Name: Product_Categories; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Product_Categories" (
    production_type_code text NOT NULL,
    product_type_description text,
    vat_rating numeric(19,4)
);


ALTER TABLE public."Product_Categories" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    product_id integer NOT NULL,
    parent_product_id integer,
    production_type_code text,
    unit_price numeric(19,4),
    product_name text,
    product_color text,
    product_size text
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Data for Name: Accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Accounts" (account_id, customer_id, integer_account_opened, account_name, other_account_details) FROM stdin;
1	8	2016-07-30 22:22:24	900	Regular
2	3	2017-05-29 16:45:17	520	VIP
3	8	2012-05-04 18:50:32	323	Regular
4	15	2011-03-29 15:06:59	390	VIP
5	15	2014-08-11 18:15:14	935	Regular
6	12	2014-05-30 12:16:52	371	Regular
7	13	2015-11-03 08:04:15	398	VIP
8	9	2009-06-13 11:41:52	710	Regular
9	8	2010-10-22 13:33:45	337	Regular
10	15	2016-04-25 21:49:17	429	VIP
11	13	2012-07-09 23:40:15	191	VIP
12	8	2015-02-02 09:47:08	601	Regular
13	13	2010-06-16 09:35:00	272	Regular
14	13	2014-12-28 07:29:42	861	VIP
15	6	2008-05-04 22:15:56	662	VIP
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, customer_first_name, customer_middle_initial, customer_last_name, gender, email_address, login_name, login_password, phone_number, town_city, state_county_province, country) FROM stdin;
1	Dee	A	Larkin	1	thora.torphy@example.org	xhartmann	77789d292604ea04406f	241.796.1219x37862	North Nellie	WestVirginia	USA
2	Brennon	H	Weimann	0	roosevelt.collier@example.org	shayne.lesch	ce97a3e4539347daab96	(943)219-4234x415	South Isabell	Oklahoma	USA
3	Joesph	K	Schaefer	0	homenick.ambrose@example.net	feeney.lauriane	a6c7a7064c36b038d402	(488)524-5345	New Nikolas	Arkansas	USA
4	Zita	L	Trantow	0	destinee06@example.com	rubye.padberg	eb32d2933362d38faff7	(193)465-6674x4952	Ellaburgh	Colorado	USA
5	Murl	B	Shanahan	1	jovani64@example.com	jankunding	398c1603aec3e9de2684	1-546-447-9843x13741	North Helmerbury	Idaho	USA
6	Vesta	E	Leuschke	1	philip94@example.org	zdeckow	bdbc3c18cf28303c4f6a	+69(0)7149212554	North Devonte	Mississippi	USA
7	Dangelo	M	Spinka	1	zullrich@example.net	camilla.dubuque	180a37476c537e78d3de	1-904-787-7320	West Khaliltown	Kansas	USA
8	Meaghan	M	Keeling	0	pyundt@example.org	lowe.wilber	e67856613cd71f1b2884	06015518212	Kenshire	Mississippi	USA
9	Abbey	B	Ruecker	0	anastacio45@example.org	dubuque.gina	d7629de5171fe29106c8	1-344-593-4896x425	Bruenchester	California	USA
10	Devin	V	Glover	0	udeckow@example.com	ypowlowski	604f9062a5a0de83ef9d	197-955-3766	Lake Eusebiomouth	Florida	USA
11	Neoma	G	Hauck	1	michel92@example.org	ahmad.hagenes	035f2ba1e2a675c4f426	+95(0)1523064649	New Rachellefort	Alabama	USA
12	Jensen	M	Muller	0	lew.nicolas@example.org	pbecker	5fe7c12dc3176ddf67c4	(650)406-8761	Carleefort	Montana	USA
13	Kieran	A	Auer	0	nnolan@example.org	sophia97	d4ade599672bccdabeee	(157)046-6255x98627	Lake Freemanville	Kentucky	USA
14	Percival	B	Kessler	1	jacobi.shanon@example.org	lucy.jast	178613c20728eec256db	(791)562-7792x45732	Port Hollie	Louisiana	USA
15	Ruby	K	Boyle	0	gwolff@example.net	dthiel	eff2c0dbf972481ba23c	1-546-302-5676	East Stephaniafort	SouthDakota	USA
\.


--
-- Data for Name: Financial_Transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Financial_Transactions" (transaction_id, account_id, invoice_number, transaction_type, transaction_integer, transaction_amount, transaction_comment, other_transaction_details) FROM stdin;
1	13	12	Payment	2018-03-15 21:13:57	613.9600	\N	\N
2	9	1	Payment	2018-03-13 13:27:46	368.4600	\N	\N
3	6	1	Refund	2018-03-03 01:50:25	1598.2500	\N	\N
4	9	12	Payment	2018-03-10 13:46:48	540.7300	\N	\N
5	9	2	Payment	2018-03-23 04:56:12	1214.2200	\N	\N
6	12	3	Refund	2018-03-22 21:58:37	1903.4100	\N	\N
7	13	14	Payment	2018-03-12 03:06:52	1585.0300	\N	\N
8	14	15	Payment	2018-03-11 21:57:47	1425.4100	\N	\N
9	8	12	Payment	2018-03-07 04:32:54	1517.7700	\N	\N
10	6	15	Payment	2018-03-14 19:09:07	1477.5700	\N	\N
11	6	13	Refund	2018-03-12 22:51:05	1567.6400	\N	\N
12	9	6	Refund	2018-03-05 19:55:23	1781.2400	\N	\N
13	13	12	Refund	2018-03-24 12:05:11	899.8700	\N	\N
14	11	5	Refund	2018-03-13 03:51:59	1462.6200	\N	\N
15	4	14	Refund	2018-02-27 14:58:30	1979.6600	\N	\N
\.


--
-- Data for Name: Invoice_Line_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Invoice_Line_Items" (order_item_id, invoice_number, product_id, product_title, product_quantity, product_price, derived_product_cost, derived_vat_payable, derived_total_cost) FROM stdin;
14	9	5	prod_name	4	742.3700	191.1100	\N	69.8200
3	9	15	prod_name	1	814.8700	176.2900	\N	59.5600
4	10	15	prod_name	8	943.0700	73.1400	\N	59.9300
6	15	14	prod_name	2	749.6000	197.0600	\N	82.7700
8	11	10	prod_name	2	942.9900	88.4300	\N	86.5600
9	11	9	prod_name	6	486.6900	64.6700	\N	83.4000
8	14	3	prod_name	3	995.3400	28.1800	\N	58.2400
11	1	6	prod_name	9	429.0500	254.0800	\N	79.4800
15	9	3	prod_name	4	727.4100	66.0000	\N	53.5300
7	9	14	prod_name	9	559.9500	89.1600	\N	45.6600
5	7	8	prod_name	6	787.6100	150.0400	\N	51.2700
10	10	1	prod_name	9	781.4600	256.8400	\N	71.2200
10	14	11	prod_name	7	884.4000	249.1900	\N	78.2600
10	5	11	prod_name	5	556.3600	295.2600	\N	61.0000
8	12	6	prod_name	8	597.2800	188.7100	\N	98.7700
\.


--
-- Data for Name: Invoices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Invoices" (invoice_number, order_id, invoice_integer) FROM stdin;
1	9	2018-03-01 16:40:48
2	9	2018-03-20 00:21:41
3	3	2018-03-05 08:47:33
4	9	2018-02-28 19:01:06
5	13	2018-03-07 02:04:32
6	8	2018-03-16 21:57:43
7	10	2018-03-13 07:27:38
8	10	2018-03-19 17:06:30
9	12	2018-03-16 11:01:06
10	11	2018-03-01 01:44:08
11	5	2018-03-23 04:59:28
12	3	2018-03-15 21:24:13
13	3	2018-03-03 20:44:06
14	4	2018-03-19 22:38:10
15	14	2018-03-15 09:38:49
\.


--
-- Data for Name: Order_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Order_Items" (order_item_id, order_id, product_id, product_quantity, other_order_item_details) FROM stdin;
1	4	4	6	\N
2	4	10	7	\N
3	15	5	4	\N
4	1	3	9	\N
5	2	14	3	\N
6	13	12	8	\N
7	1	15	3	\N
8	10	4	4	\N
9	14	5	1	\N
10	13	9	2	\N
11	15	7	5	\N
12	4	14	4	\N
13	12	13	1	\N
14	13	14	2	\N
15	13	14	6	\N
\.


--
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Orders" (order_id, customer_id, integer_order_placed, order_details) FROM stdin;
1	12	2012-06-27 20:49:56	\N
2	12	2012-08-25 07:51:54	\N
3	8	2017-11-05 15:32:38	\N
4	5	2017-11-27 21:50:58	\N
5	15	2015-05-17 03:05:32	\N
6	5	2015-11-25 22:55:41	\N
7	3	2016-04-15 03:33:59	\N
8	3	2010-01-28 03:43:26	\N
9	2	2017-03-08 05:42:10	\N
10	11	2017-12-04 02:59:10	\N
11	14	2010-10-22 06:45:16	\N
12	1	2017-05-24 19:26:44	\N
13	10	2015-08-06 22:40:40	\N
14	10	2017-10-29 04:20:08	\N
15	6	2013-10-25 17:40:25	\N
\.


--
-- Data for Name: Product_Categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Product_Categories" (production_type_code, product_type_description, vat_rating) FROM stdin;
Food	Food	15.8400
DVDs	Dvd products	11.4000
Books	Books	13.9500
Electronics	Electrical devices	17.9000
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" (product_id, parent_product_id, production_type_code, unit_price, product_name, product_color, product_size) FROM stdin;
1	4	Food	617.9500	Coffee Bean	Red	Medium
2	4	Books	558.4900	Learning French	Yellow	Medium
3	8	Electronics	563.5800	Fans	Black	Medium
4	8	Electronics	985.7800	Hard Drive	Black	Small
5	7	DVDs	682.0600	Arts	Yellow	Small
6	7	Books	469.7100	Art History	Yellow	Small
7	5	Books	409.8300	Learning English	Red	Large
8	1	Books	49.6200	Menus	Black	Small
9	8	Food	694.3100	Beer Menus	Black	Small
10	9	Electronics	937.8500	TV	Red	Medium
11	8	DVDs	52.8800	Harry Potter 1	Black	Small
12	1	DVDs	729.0900	Harry Potter 2	Red	Medium
13	6	Food	639.7600	Chocolate	Yellow	Small
14	1	DVDs	469.8700	Harry Potter 3	Yellow	Small
15	2	DVDs	82.9600	Harry Potter 4	Yellow	Large
\.


--
-- Name: Accounts Accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Accounts"
    ADD CONSTRAINT "Accounts_pkey" PRIMARY KEY (account_id);


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY (customer_id);


--
-- Name: Invoices Invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Invoices"
    ADD CONSTRAINT "Invoices_pkey" PRIMARY KEY (invoice_number);


--
-- Name: Order_Items Order_Items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_Items"
    ADD CONSTRAINT "Order_Items_pkey" PRIMARY KEY (order_item_id);


--
-- Name: Orders Orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Orders"
    ADD CONSTRAINT "Orders_pkey" PRIMARY KEY (order_id);


--
-- Name: Product_Categories Product_Categories_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Product_Categories"
    ADD CONSTRAINT "Product_Categories_pkey" PRIMARY KEY (production_type_code);


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (product_id);


--
-- PostgreSQL database dump complete
--

