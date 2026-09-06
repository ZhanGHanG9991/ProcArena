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
-- Name: Customer_Addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customer_Addresses" (
    customer_id integer,
    premise_id integer,
    integer_address_from text,
    address_type_code text,
    integer_address_to text
);


ALTER TABLE public."Customer_Addresses" OWNER TO postgres;

--
-- Name: Customer_Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customer_Orders" (
    order_id integer NOT NULL,
    customer_id integer,
    order_status_code text,
    shipping_method_code text,
    order_placed_text text,
    order_delivered_text text,
    order_shipping_charges text
);


ALTER TABLE public."Customer_Orders" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    customer_id integer NOT NULL,
    payment_method text,
    customer_name text,
    customer_phone text,
    customer_email text,
    customer_address text,
    customer_login text,
    customer_password text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Mailshot_Campaigns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Mailshot_Campaigns" (
    mailshot_id integer NOT NULL,
    product_category text,
    mailshot_name text,
    mailshot_start_integer text,
    mailshot_end_integer text
);


ALTER TABLE public."Mailshot_Campaigns" OWNER TO postgres;

--
-- Name: Mailshot_Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Mailshot_Customers" (
    mailshot_id integer,
    customer_id integer,
    outcome_code text,
    mailshot_customer_integer text
);


ALTER TABLE public."Mailshot_Customers" OWNER TO postgres;

--
-- Name: Order_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_Items" (
    item_id integer,
    order_item_status_code text,
    order_id integer,
    product_id integer,
    item_status_code text,
    item_delivered_text text,
    item_order_quantity text
);


ALTER TABLE public."Order_Items" OWNER TO postgres;

--
-- Name: Premises; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Premises" (
    premise_id integer NOT NULL,
    premises_type text,
    premise_details text
);


ALTER TABLE public."Premises" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    product_id integer NOT NULL,
    product_category text,
    product_name text
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Data for Name: Customer_Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customer_Addresses" (customer_id, premise_id, integer_address_from, address_type_code, integer_address_to) FROM stdin;
15	1	1992-08-23 21:17:38	Billing	2018-02-28 20:54:58
2	2	2010-02-23 02:49:50	Billing	2018-03-15 18:34:41
1	1	1975-12-24 10:01:37	Shipping	2018-03-08 08:03:51
3	2	1995-03-26 17:39:46	Shipping	2018-02-27 17:42:19
7	1	1929-05-14 04:29:43	Billing	2018-03-16 18:51:47
8	4	1939-01-15 17:55:39	Shipping	2018-03-13 08:21:27
5	5	1931-03-24 11:44:07	Shipping	2018-03-05 02:34:01
11	6	1975-04-23 20:41:01	Billing	2018-03-04 03:08:46
11	3	1920-08-18 04:42:55	Shipping	2018-03-22 22:46:52
11	5	1960-07-31 06:10:20	Shipping	2018-03-09 03:34:11
13	6	1990-12-19 22:02:27	Billing	2018-03-24 07:12:35
4	8	1985-03-18 20:46:30	Shipping	2018-02-27 16:47:24
10	10	1972-06-06 01:50:40	Billing	2018-03-08 21:09:30
8	12	1984-06-16 10:10:37	Billing	2018-03-05 11:26:03
3	14	2002-02-01 02:55:13	Billing	2018-03-16 11:55:11
\.


--
-- Data for Name: Customer_Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customer_Orders" (order_id, customer_id, order_status_code, shipping_method_code, order_placed_text, order_delivered_text, order_shipping_charges) FROM stdin;
1	2	Cancelled	Unspecified	2015-06-15 18:19:26	2018-03-20 12:00:00	85.79
2	8	Cancelled	Unspecified	2009-07-05 20:02:55	2018-03-20 12:00:00	98.4
3	9	Cancelled	FedEx	2008-11-15 12:22:36	2018-03-20 12:00:00	36.87
4	1	Delivered	UPS	2008-10-23 06:42:10	2018-03-20 12:00:00	98.73
5	7	Paid	FedEx	2017-05-28 05:48:26	2018-03-20 12:00:00	35.63
6	2	Cancelled	Unspecified	2014-06-24 13:53:54	2018-03-20 12:00:00	99.26
7	15	Cancelled	FedEx	2014-08-28 15:08:12	2018-03-20 12:00:00	26.56
8	2	Delivered	Unspecified	2012-06-05 09:05:34	2018-03-20 12:00:00	77.32
9	1	Cancelled	FedEx	2009-05-30 16:13:26	2018-03-20 12:00:00	57.36
10	14	Paid	Unspecified	2013-08-29 03:17:04	2018-03-20 12:00:00	33.58
11	1	Paid	Unspecified	2015-12-29 10:39:56	2018-03-20 12:00:00	22.84
12	12	Cancelled	Unspecified	2016-10-20 20:59:35	2018-03-20 12:00:00	21.24
13	12	Paid	FedEx	2013-06-16 17:51:45	2018-03-20 12:00:00	31.33
14	14	Paid	UPS	2010-04-29 08:21:49	2018-03-20 12:00:00	46.4
15	5	Delivered	FedEx	2009-01-18 20:06:19	2018-03-20 12:00:00	74.28
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, payment_method, customer_name, customer_phone, customer_email, customer_address, customer_login, customer_password) FROM stdin;
1	Credit Card	Wendell	(773)971-9411x759	rodriguez.nathanael@example.net	618 Webster Stream Apt. 161	\N	b4459ad261
2	Direct Debit	Gage	(402)890-2603x6005	stark.elna@example.net	0260 Walker Trace	\N	7905d7f1b1
3	Direct Debit	Elvera	1-878-600-7193x8180	madyson.mclaughlin@example.org	280 Landen Lake	\N	0b9f651030
4	Direct Debit	Stella	+43(3)1861877192	kristina85@example.org	5607 Ryann Canyon	\N	f64f0fd096
5	Credit Card	Magdalena	1-352-291-1721x265	franecki.danial@example.com	523 Mose Hills	\N	bdfdc8e91a
6	Direct Debit	Carlotta	+66(7)1491041398	fstanton@example.net	31932 Kailey Lodge	\N	a8467590fd
7	Direct Debit	Leanna	203-036-0511x96487	marc.schiller@example.com	94105 Bahringer Oval Suite 178	\N	67e9037197
8	Direct Debit	Ruthie	(840)754-4148x20545	elva.mccullough@example.org	5514 Ophelia Cliffs Apt. 266	\N	280160b7b3
9	Credit Card	Donnie	(030)521-0681x0191	saul30@example.net	115 Farrell Squares Suite 599	\N	22dc8bfaf5
10	Direct Debit	Shanel	1-957-676-9414	kheathcote@example.org	80569 Crona Path Suite 165	\N	d93857e0c2
11	Direct Debit	Osborne	232.171.7032	vpowlowski@example.net	509 Isabelle Route	\N	b00e35cc0a
12	Direct Debit	Kyle	291-425-7193	davis.rosamond@example.net	056 Ibrahim Path Suite 669	\N	341f672c2c
13	Credit Card	Annabel	100.220.3484	yoshiko.balistreri@example.org	56955 Desmond Lake Apt. 120	\N	9dc50bc5b6
14	Direct Debit	Geovanny	205.496.0690x53058	jesus.robel@example.org	0813 Carolina Bridge Suite 488	\N	49f32173a2
15	Direct Debit	Mitchell	698-327-5792	princess75@example.com	6735 Daron Lane Apt. 271	\N	791b1b3e64
\.


--
-- Data for Name: Mailshot_Campaigns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Mailshot_Campaigns" (mailshot_id, product_category, mailshot_name, mailshot_start_integer, mailshot_end_integer) FROM stdin;
1	food	US	2018-02-15 09:52:17	2018-03-08 14:40:20
2	clothes	US	2017-09-14 12:05:30	2018-03-15 01:06:16
3	food	FED	2017-06-16 11:18:45	2018-03-13 14:42:26
4	clothes	USPS	2017-09-27 02:35:45	2018-03-18 11:29:56
5	food	AL	2017-05-20 20:05:09	2018-03-02 21:41:46
6	clothes	FED	2017-10-23 05:41:45	2018-03-03 08:01:57
7	food	FED	2017-11-25 03:14:25	2018-03-05 03:08:48
8	clothes	AL	2017-10-22 08:46:29	2018-03-01 13:42:09
9	food	US	2017-11-12 08:26:08	2018-02-27 07:58:02
10	clothes	USPS	2018-01-14 21:03:10	2018-03-19 13:07:33
11	food	US	2017-12-13 01:40:06	2018-03-24 02:05:36
12	clothes	USPS	2018-01-20 05:22:29	2018-03-23 07:48:46
13	food	AL	2017-05-08 21:14:52	2018-03-12 12:06:50
14	clothes	AL	2017-06-11 23:24:31	2018-03-23 03:36:49
15	food	FED	2017-11-29 00:56:35	2018-03-17 07:54:46
16	clothes	US	2017-11-02 17:26:30	2018-03-02 17:07:50
17	food	FED	2018-02-04 13:13:36	2018-02-26 16:12:30
18	clothes	USPS	2017-12-08 10:24:12	2018-03-20 20:10:16
19	food	US	2017-06-25 11:43:09	2018-03-15 11:58:52
20	food	US	2017-11-15 15:58:17	2018-03-15 06:00:47
\.


--
-- Data for Name: Mailshot_Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Mailshot_Customers" (mailshot_id, customer_id, outcome_code, mailshot_customer_integer) FROM stdin;
4	3	Order	2018-03-15 15:43:14
10	1	No Response	2018-03-04 13:06:55
15	9	No Response	2018-03-11 11:32:20
20	11	Order	2018-03-01 21:39:07
7	1	Order	2018-03-13 05:18:16
10	4	No Response	2018-03-15 04:05:08
15	6	Order	2018-03-06 21:21:38
10	13	Order	2018-02-26 02:17:16
15	13	Order	2018-03-07 11:19:43
17	11	Order	2018-03-05 20:48:13
18	14	Order	2018-03-14 01:08:29
15	6	Order	2018-02-27 20:51:37
18	2	Order	2018-03-20 23:40:02
7	1	No Response	2018-03-03 15:29:56
6	6	No Response	2018-03-05 17:35:24
\.


--
-- Data for Name: Order_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Order_Items" (item_id, order_item_status_code, order_id, product_id, item_status_code, item_delivered_text, item_order_quantity) FROM stdin;
1	Delivered	10	13	good	2018-02-25 18:22:10	6
2	Paid	6	7	good	2018-02-27 18:04:55	7
3	Cancelled	8	1	good	2018-03-16 15:58:27	4
4	Cancelled	13	11	good	2018-03-04 18:19:12	3
5	Paid	11	5	good	2018-03-07 12:35:59	6
6	Delivered	6	10	good	2018-03-03 22:22:38	5
7	Delivered	7	14	good	2018-03-04 01:39:37	6
8	Delivered	2	5	good	2018-03-05 14:33:02	4
9	Delivered	6	6	good	2018-03-22 04:33:17	6
10	Cancelled	7	9	good	2018-03-03 00:37:19	2
11	Paid	15	3	good	2018-03-12 20:01:38	1
12	Delivered	11	9	good	2018-03-03 00:19:41	5
13	Paid	14	1	good	2018-03-07 15:53:54	5
14	Paid	15	13	good	2018-03-17 07:10:51	9
15	Paid	14	9	good	2018-03-05 12:04:23	4
\.


--
-- Data for Name: Premises; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Premises" (premise_id, premises_type, premise_details) FROM stdin;
1	Warehouse	036 Lueilwitz Harbor
2	Warehouse	676 Kelly Spur
3	Residence	27839 Carissa Tunnel Suite 048
4	Residence	2219 Barrows Tunnel Apt. 893
5	Office	38291 Jerde Light Apt. 713
6	Office	5585 Abbott Walk
7	Residence	5510 Veum Green
8	Warehouse	7230 Tillman Glens Suite 202
9	Warehouse	62282 Wiza Glen Apt. 430
10	Office	07318 Annetta Motorway
11	Office	00100 Green Mountains Apt. 653
12	Office	33294 William Lodge Apt. 953
13	Office	2760 Austin Station
14	Residence	5109 Jules Squares Apt. 082
15	Office	867 Emard Drives Apt. 066
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" (product_id, product_category, product_name) FROM stdin;
1	Food	Coffee Bean
2	Electronics	Keyboard
3	Books	Four Seasons
4	Hardware	Mouse
5	Books	Life of Van gogh
6	Hardware	Monitor
7	Electronics	MP3
8	Books	Learning French
9	Books	How to read a book
10	Electronics	iWatch
11	Books	IOS Programming
12	Books	Everything about Amazon
13	Hardware	Drive
14	Food	Chocolate
15	Electronics	iPhone
\.


--
-- Name: Customer_Orders Customer_Orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customer_Orders"
    ADD CONSTRAINT "Customer_Orders_pkey" PRIMARY KEY (order_id);


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY (customer_id);


--
-- Name: Mailshot_Campaigns Mailshot_Campaigns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Mailshot_Campaigns"
    ADD CONSTRAINT "Mailshot_Campaigns_pkey" PRIMARY KEY (mailshot_id);


--
-- Name: Premises Premises_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Premises"
    ADD CONSTRAINT "Premises_pkey" PRIMARY KEY (premise_id);


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (product_id);


--
-- PostgreSQL database dump complete
--

