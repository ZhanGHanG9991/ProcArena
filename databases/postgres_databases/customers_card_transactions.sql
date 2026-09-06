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
    customer_last_name text,
    customer_address text,
    customer_phone text,
    customer_email text,
    other_customer_details text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Customers_Cards; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers_Cards" (
    card_id integer NOT NULL,
    customer_id integer,
    card_type_code text,
    card_number text,
    integer_valid_from text,
    integer_valid_to text,
    other_card_details text
);


ALTER TABLE public."Customers_Cards" OWNER TO postgres;

--
-- Name: Financial_Transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Financial_Transactions" (
    transaction_id integer,
    previous_transaction_id integer,
    account_id integer,
    card_id integer,
    transaction_type text,
    transaction_integer text,
    transaction_amount real,
    transaction_comment text,
    other_transaction_details text
);


ALTER TABLE public."Financial_Transactions" OWNER TO postgres;

--
-- Data for Name: Accounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Accounts" (account_id, customer_id, account_name, other_account_details) FROM stdin;
1	6	338	Regular
2	14	562	VIP
3	9	162	VIP
4	12	038	Regular
5	13	858	Regular
6	12	262	Regular
7	9	621	Regular
8	8	381	Regular
9	9	546	Regular
10	4	767	VIP
11	4	022	VIP
12	2	866	VIP
13	10	234	VIP
14	9	557	VIP
15	4	725	VIP
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, customer_first_name, customer_last_name, customer_address, customer_phone, customer_email, other_customer_details) FROM stdin;
1	Aniyah	Feest	55975 Theodore Estates Lake Brody, VT 57078	(673)872-5338	fahey.dorian@example.com	\N
2	Susie	Wiza	6478 Moen Isle Suite 910 Schimmelmouth, VT 96364-4898	679-845-8645x94312	idickinson@example.com	\N
3	Marcel	Brekke	1965 Abernathy Plains Port Lilla, LA 44867	1-511-656-6664	nichole.rodriguez@example.com	\N
4	Art	Turcotte	6862 Domenic Port New Elbert, DE 86980-8517	941-213-6716x675	enrique59@example.com	\N
5	Armani	Farrell	3031 Ludwig Square Unaview, SC 86336-3287	224-123-1012	dauer@example.net	\N
6	Kiel	Schinner	19935 Allie Bypass Apt. 409 Coleberg, FL 69194-5357	1-564-044-3909	ebert.omer@example.net	\N
7	Izabella	Erdman	23793 Athena Inlet Apt. 455 Schmidtmouth, NH 15794	751.049.9948	kling.catalina@example.com	\N
8	Elyssa	Lind	094 Julianne Mill Webstertown, KY 91980-4004	+12(6)9024410984	dell13@example.com	\N
9	Faustino	Langworth	0748 Lola Union Apt. 874 Reynoldsfurt, NM 94584-3767	284.749.0453	ahomenick@example.org	\N
10	Axel	Effertz	936 Lula Overpass East Alisonville, NH 14890	+90(8)1290735932	kyra.murazik@example.org	\N
11	Frederic	Swift	7127 Hilpert Parks South Johnfort, SD 67577-9504	1-207-977-5182	keegan16@example.com	\N
12	Bryce	Rath	74962 Hugh Mills North Laurenland, KY 46376	(415)237-0701x3115	grady.general@example.org	\N
13	Serenity	Effertz	71560 Eulah Squares Torphyberg, OK 34312-0380	1-894-567-2283	schaden.katrina@example.net	\N
14	Blanche	Huels	47286 Mraz Park Apt. 424 Jocelynfurt, OH 59023-2787	(703)950-4708x8972	huels.antonina@example.com	\N
15	Nat	Davis	163 Collier Square New Ceciltown, AL 64723-5646	246-469-4472x359	earlene.carroll@example.net	\N
\.


--
-- Data for Name: Customers_Cards; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers_Cards" (card_id, customer_id, card_type_code, card_number, integer_valid_from, integer_valid_to, other_card_details) FROM stdin;
1	14	Credit	4560596484842	2011-04-17 09:05:28	2018-03-07 17:06:19	5567915676420343
2	9	Credit	4859448397570735	2012-05-22 02:05:41	2018-02-25 15:43:32	4539333582760
3	6	Debit	348237249146948	2014-08-01 14:26:45	2018-03-24 15:29:00	4916210554814
4	15	Credit	4485460762694	2009-11-05 09:26:01	2018-03-19 05:34:08	5296134475180061
5	13	Credit	5122249720639438	2015-12-21 22:07:49	2018-03-22 08:31:28	5388642773088467
6	10	Debit	5102229294602335	2017-01-01 13:34:04	2018-03-11 01:12:33	5513587359761653
7	9	Credit	4716674779726	2016-12-11 03:01:12	2018-03-15 06:27:45	6011771512810699
8	12	Credit	6011225247353230	2016-09-17 13:31:05	2018-03-24 00:38:54	5428692691195935
9	3	Debit	4929590358481	2015-03-27 02:01:12	2018-03-12 02:16:45	5307019264041461
10	10	Debit	4532488235104	2011-06-15 23:10:10	2018-03-17 21:27:32	5571147786750739
11	8	Debit	4707949584519	2013-11-17 02:58:22	2018-03-14 14:00:07	377852690396160
12	3	Debit	4929896676202959	2015-05-09 04:05:26	2018-03-16 16:00:19	4556142375374
13	2	Credit	5484846021884483	2008-08-20 17:59:51	2018-03-20 02:08:02	4916493714393
14	5	Debit	4929384762825	2013-05-23 07:55:36	2018-03-11 06:05:44	4485258248930151
15	2	Debit	345475370003028	2014-07-03 20:19:31	2018-02-28 22:26:31	4716851737494984
\.


--
-- Data for Name: Financial_Transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Financial_Transactions" (transaction_id, previous_transaction_id, account_id, card_id, transaction_type, transaction_integer, transaction_amount, transaction_comment, other_transaction_details) FROM stdin;
1	925	15	1	Payment	2018-03-24 06:41:41	1701.23	\N	\N
2	494	3	2	Refund	2018-03-24 12:08:55	1931.76	\N	\N
3	642	4	3	Payment	2018-03-24 09:08:27	486.56	\N	\N
4	457	15	4	Refund	2018-03-23 21:59:28	1336.21	\N	\N
5	947	13	5	Refund	2018-03-23 21:43:32	357.06	\N	\N
6	958	12	6	Refund	2018-03-24 11:48:28	1967.75	\N	\N
7	368	1	6	Refund	2018-03-24 05:13:42	1483.05	\N	\N
8	924	6	7	Refund	2018-03-24 14:47:05	1194.48	\N	\N
9	296	9	6	Payment	2018-03-24 05:31:43	1475.56	\N	\N
10	495	5	7	Payment	2018-03-24 05:45:57	1795.66	\N	\N
11	333	11	7	Refund	2018-03-24 10:39:09	462.63	\N	\N
12	986	10	9	Payment	2018-03-24 15:17:49	1658.32	\N	\N
13	885	14	11	Refund	2018-03-24 17:00:41	1298.73	\N	\N
14	965	10	12	Refund	2018-03-24 16:31:34	945.43	\N	\N
15	203	8	12	Payment	2018-03-24 10:48:34	1529.97	\N	\N
\.


--
-- Name: Accounts Accounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Accounts"
    ADD CONSTRAINT "Accounts_pkey" PRIMARY KEY (account_id);


--
-- Name: Customers_Cards Customers_Cards_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers_Cards"
    ADD CONSTRAINT "Customers_Cards_pkey" PRIMARY KEY (card_id);


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY (customer_id);


--
-- PostgreSQL database dump complete
--

