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
-- Name: Addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Addresses" (
    address_id integer NOT NULL,
    line_1_number_building text,
    city text,
    zip_postcode text,
    state_province_county text,
    country text
);


ALTER TABLE public."Addresses" OWNER TO postgres;

--
-- Name: Contacts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Contacts" (
    contact_id integer NOT NULL,
    customer_id integer,
    gender text,
    first_name text,
    last_name text,
    contact_phone text
);


ALTER TABLE public."Contacts" OWNER TO postgres;

--
-- Name: Customer_Address_History; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customer_Address_History" (
    customer_id integer,
    address_id integer,
    integer_from text,
    integer_to text
);


ALTER TABLE public."Customer_Address_History" OWNER TO postgres;

--
-- Name: Customer_Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customer_Orders" (
    order_id integer NOT NULL,
    customer_id integer,
    order_integer text,
    order_status_code text
);


ALTER TABLE public."Customer_Orders" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    customer_id integer NOT NULL,
    payment_method_code text,
    customer_number text,
    customer_name text,
    customer_address text,
    customer_phone text,
    customer_email text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Order_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_Items" (
    order_item_id integer,
    order_id integer,
    product_id integer,
    order_quantity text
);


ALTER TABLE public."Order_Items" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    product_id integer NOT NULL,
    product_type_code text,
    product_name text,
    product_price real
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" (address_id, line_1_number_building, city, zip_postcode, state_province_county, country) FROM stdin;
1	4315 Kerluke Canyon Apt. 800	Hertafurt	740	Nevada	USA
2	319 Kozey Highway Suite 973	Edgardoberg	282	Colorado	USA
3	592 Frederique Ridge	Gilbertmouth	167	Virginia	USA
4	01868 Laverna Green	Lake Floyd	041	Oklahoma	USA
5	6017 Price Greens	Gibsonfurt	873	District of Columbia	USA
6	037 Luella Path	North Jairo	126	Maryland	USA
7	044 Greenfelder Fort	East Rickey	564	Louisiana	USA
8	2676 Connelly Islands Apt. 199	West Kaiatown	770	Oregon	USA
9	6830 Alexanne Forks Apt. 925	Agustinstad	248	Illinois	USA
10	918 Lauren Drive	Gleasonland	116	Kentucky	USA
11	70345 Marvin Glens Apt. 669	Lake Katheryn	505	Kentucky	USA
12	65854 McKenzie Tunnel	North Lisandroport	202	Maine	USA
13	494 Bruen Radial Apt. 723	Estaland	381	Idaho	USA
14	794 Doyle Lake Apt. 531	West Muriel	571	Vermont	USA
15	9590 Rogahn Point Apt. 466	Port Montytown	037	SouthDakota	USA
\.


--
-- Data for Name: Contacts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Contacts" (contact_id, customer_id, gender, first_name, last_name, contact_phone) FROM stdin;
1	4	male	Cierra	Collins	+73(2)0854391820
2	6	male	Jennifer	Doyle	482-949-1364x17500
3	8	female	Carli	Blick	(608)868-5069x554
4	14	female	Gustave	Ebert	00414184198
5	3	male	Danika	Bauch	1-368-227-6322
6	9	female	Rachelle	Stamm	048-342-0880x5170
7	10	male	Sid	Legros	658.850.7946x9993
8	7	female	Adella	Streich	1-613-226-7727
9	4	male	Etha	Raynor	385-123-4556
10	15	female	Skye	Ratke	+62(3)0497423927
11	10	female	Leif	Buckridge	+96(5)1807022818
12	6	female	Shyann	Hills	(842)564-7057x121
13	3	male	Darion	Leannon	1-279-181-8737
14	8	female	Amani	Kunze	405-058-1659
15	14	female	Hellen	Little	136.724.5322
\.


--
-- Data for Name: Customer_Address_History; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customer_Address_History" (customer_id, address_id, integer_from, integer_to) FROM stdin;
12	7	2015-07-23 14:37:18	2018-03-07 12:04:20
12	2	2016-11-06 14:33:12	2018-03-14 21:36:28
3	9	2011-11-19 12:17:36	2018-03-22 10:20:16
13	15	2009-02-16 23:04:20	2018-03-07 17:47:47
3	12	2008-06-22 21:50:44	2018-03-13 00:08:29
11	10	2012-04-09 18:10:36	2018-03-11 20:16:56
11	10	2014-11-17 15:11:26	2018-03-08 23:31:30
2	13	2011-01-02 21:42:29	2018-02-25 19:55:00
13	11	2015-05-01 12:44:46	2018-03-24 06:20:36
12	3	2011-06-02 02:53:28	2018-03-10 00:47:18
6	1	2013-06-14 23:07:04	2018-03-16 14:49:28
14	12	2008-10-13 04:37:27	2018-03-19 10:10:53
13	5	2012-03-16 17:42:30	2018-02-27 07:31:19
7	13	2012-11-19 09:20:49	2018-03-11 20:11:21
7	3	2012-11-09 07:15:16	2018-03-09 12:03:31
2	4	2011-11-02 17:31:41	2018-03-07 05:29:10
9	13	2010-03-25 08:23:20	2018-03-09 16:41:55
6	12	2017-10-25 07:35:59	2018-03-11 21:40:52
7	3	2009-05-22 04:42:28	2018-03-18 11:13:27
12	9	2016-12-23 04:42:07	2018-03-20 01:13:38
\.


--
-- Data for Name: Customer_Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customer_Orders" (order_id, customer_id, order_integer, order_status_code) FROM stdin;
1	2	2009-07-19 13:40:49	Completed
2	2	1976-05-28 15:02:44	Part
3	6	1979-03-29 02:47:13	Completed
4	4	2003-01-17 00:06:12	Part
5	13	1992-04-19 21:42:58	Completed
6	4	1972-03-17 21:42:29	Part
7	10	2002-01-20 01:52:53	Part
8	2	1985-01-03 05:22:09	Part
9	9	2016-09-17 03:00:47	Completed
10	5	1971-12-04 19:14:18	Completed
11	10	1993-05-08 14:12:06	Completed
12	10	1998-06-14 21:22:53	Completed
13	9	1997-08-02 09:44:57	Part
14	3	1979-07-13 17:19:40	Part
15	1	2007-01-19 07:54:50	Completed
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, payment_method_code, customer_number, customer_name, customer_address, customer_phone, customer_email) FROM stdin;
1	Credit Card	456	Kayley	636 Chanelle Isle Apt. 846	+87(9)5279161988	antonette73@example.com
2	Credit Card	553	Sterling	12174 Boyer Crossroad	896.685.8228x2786	stroman.chadd@example.net
3	Credit Card	951	Buford	650 Spencer Way Apt. 584	(192)144-4687	pattie.mayer@example.net
4	Direct Debit	497	Caterina	075 Skiles Expressway	387.053.1225	dbeahan@example.net
5	Direct Debit	752	Raymond	8497 Huel Stravenue	1-513-427-0125	bergnaum.ashton@example.com
6	Direct Debit	838	Cheyenne	058 Ben Street Apt. 034	009-136-4509x19635	rhayes@example.org
7	Direct Debit	429	Cecelia	4065 Forest Vista Apt. 103	672-559-0630x7875	caesar.lemke@example.net
8	Credit Card	564	Brenna	440 Aiden Ports	1-271-345-4681x1131	macy.huel@example.org
9	Credit Card	525	Lela	13256 Valentina Valleys Suite 292	838.718.8618x23239	vandervort.helena@example.org
10	Credit Card	795	Cleo	91702 Hilpert Pines Suite 177	1-202-928-5395	xrosenbaum@example.org
11	Direct Debit	233	Shany	55270 Carter Street Apt. 214	936.929.9929	kling.jesus@example.com
12	Credit Card	586	Madaline	8428 Cecile Land Apt. 192	097-514-4641	brady.ernser@example.net
13	Direct Debit	445	Melissa	251 Botsford Harbors Suite 399	529.148.1926	howard27@example.com
14	Direct Debit	735	Orion	10823 Rollin Spur	479-171-6355x66065	kip.abernathy@example.com
15	Direct Debit	523	Ottilie	4098 Kreiger Knoll Suite 758	393-750-2077x72779	morton06@example.net
\.


--
-- Data for Name: Order_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Order_Items" (order_item_id, order_id, product_id, order_quantity) FROM stdin;
1	9	15	3
2	8	12	7
3	11	9	9
4	15	2	male
5	13	3	3
6	3	6	4
7	7	4	8
8	6	2	7
9	3	15	2
10	4	12	5
11	14	11	8
12	6	2	7
13	7	5	9
14	5	13	4
15	7	3	8
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" (product_id, product_type_code, product_name, product_price) FROM stdin;
1	Hardware	Apple	5.4753984e+07
2	Clothes	jcrew	3.059093e+07
3	Hardware	Apple	10268.853
4	Hardware	Apple	2.2956668e+07
5	Clothes	jcrew	5.927022e+06
6	Hardware	Apple	77.10996
7	Hardware	Apple	450.39233
8	Hardware	Sony	4.446238e+06
9	Clothes	jcrew	622.7928
10	Hardware	Sony	7171.5933
11	Clothes	jcrew	149.95518
12	Clothes	gucci	593.8052
13	Clothes	gucci	11388.263
14	Hardware	Sony	389.91544
15	Clothes	gucci	3.1048826e+08
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY (address_id);


--
-- Name: Contacts Contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Contacts"
    ADD CONSTRAINT "Contacts_pkey" PRIMARY KEY (contact_id);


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
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (product_id);


--
-- PostgreSQL database dump complete
--

