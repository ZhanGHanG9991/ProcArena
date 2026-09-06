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
-- Name: Investors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Investors" (
    investor_id integer NOT NULL,
    "Investor_details" text
);


ALTER TABLE public."Investors" OWNER TO postgres;

--
-- Name: Lots; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Lots" (
    lot_id integer NOT NULL,
    investor_id integer,
    lot_details text
);


ALTER TABLE public."Lots" OWNER TO postgres;

--
-- Name: Purchases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Purchases" (
    purchase_transaction_id integer,
    purchase_details text
);


ALTER TABLE public."Purchases" OWNER TO postgres;

--
-- Name: Ref_Transaction_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Transaction_Types" (
    transaction_type_code text NOT NULL,
    transaction_type_description text
);


ALTER TABLE public."Ref_Transaction_Types" OWNER TO postgres;

--
-- Name: Sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Sales" (
    sales_transaction_id integer NOT NULL,
    sales_details text
);


ALTER TABLE public."Sales" OWNER TO postgres;

--
-- Name: Transactions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Transactions" (
    transaction_id integer NOT NULL,
    investor_id integer,
    transaction_type_code text,
    integer_of_transaction text,
    amount_of_transaction numeric(19,4),
    share_count text,
    other_details text
);


ALTER TABLE public."Transactions" OWNER TO postgres;

--
-- Name: Transactions_Lots; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Transactions_Lots" (
    transaction_id integer,
    lot_id integer
);


ALTER TABLE public."Transactions_Lots" OWNER TO postgres;

--
-- Data for Name: Investors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Investors" (investor_id, "Investor_details") FROM stdin;
1	z
2	z
3	d
4	d
5	b
6	k
7	l
8	t
9	y
10	r
11	q
12	c
13	o
14	w
15	i
16	y
17	k
18	w
19	l
20	j
\.


--
-- Data for Name: Lots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Lots" (lot_id, investor_id, lot_details) FROM stdin;
1	13	r
2	16	z
3	10	s
4	19	s
5	6	q
6	20	d
7	7	m
8	7	h
9	20	z
10	9	x
11	1	d
12	19	m
13	7	z
14	6	d
15	1	h
\.


--
-- Data for Name: Purchases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Purchases" (purchase_transaction_id, purchase_details) FROM stdin;
1	c
2	y
3	i
4	x
5	y
6	a
7	r
8	a
9	r
10	l
11	z
12	h
13	t
14	o
15	x
\.


--
-- Data for Name: Ref_Transaction_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Transaction_Types" (transaction_type_code, transaction_type_description) FROM stdin;
SALE	Sale
PUR	Purchase
\.


--
-- Data for Name: Sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Sales" (sales_transaction_id, sales_details) FROM stdin;
1	x
2	o
3	a
4	f
5	y
6	x
7	p
8	e
9	p
10	s
11	s
12	t
13	p
14	n
15	e
\.


--
-- Data for Name: Transactions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Transactions" (transaction_id, investor_id, transaction_type_code, integer_of_transaction, amount_of_transaction, share_count, other_details) FROM stdin;
1	6	SALE	1988-09-16 19:02:51	302507.6996	8718572	\N
2	18	PUR	1982-06-06 17:19:00	27.2570	9	\N
3	2	SALE	1979-04-27 06:03:59	48777.9690	8580	\N
4	14	PUR	2001-11-28 15:06:25	4.5263	8040	\N
5	8	PUR	1977-08-17 13:13:30	0.0000	930	\N
6	19	PUR	1985-10-08 13:13:39	207484122.2796	2751	\N
7	7	PUR	1990-12-02 09:03:38	822.8030	1522	\N
8	17	SALE	2004-01-18 20:37:50	78035671.4424	96178	\N
9	20	PUR	1977-08-13 02:18:47	82057.2070		\N
10	2	SALE	1981-01-28 08:07:03	29.3534	1654756	\N
11	3	SALE	2000-04-03 20:55:43	0.0000	674529892	\N
12	18	SALE	1983-11-01 17:57:27	1.0000	587	\N
13	3	SALE	2002-04-07 20:28:37	183.2000		\N
14	3	PUR	2002-09-13 03:04:56	0.0000	630021	\N
15	19	PUR	1997-12-30 05:05:40	8.9000	93191	\N
\.


--
-- Data for Name: Transactions_Lots; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Transactions_Lots" (transaction_id, lot_id) FROM stdin;
3	11
3	8
2	11
3	14
12	10
15	10
10	10
1	1
1	14
3	4
14	9
7	1
12	15
6	3
2	1
\.


--
-- Name: Investors Investors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Investors"
    ADD CONSTRAINT "Investors_pkey" PRIMARY KEY (investor_id);


--
-- Name: Lots Lots_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Lots"
    ADD CONSTRAINT "Lots_pkey" PRIMARY KEY (lot_id);


--
-- Name: Ref_Transaction_Types Ref_Transaction_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Transaction_Types"
    ADD CONSTRAINT "Ref_Transaction_Types_pkey" PRIMARY KEY (transaction_type_code);


--
-- Name: Sales Sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Sales"
    ADD CONSTRAINT "Sales_pkey" PRIMARY KEY (sales_transaction_id);


--
-- Name: Transactions Transactions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transactions"
    ADD CONSTRAINT "Transactions_pkey" PRIMARY KEY (transaction_id);


--
-- PostgreSQL database dump complete
--

