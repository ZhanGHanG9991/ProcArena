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
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    customer_id integer NOT NULL,
    customer_name text,
    customer_details text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Invoices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Invoices" (
    invoice_number integer NOT NULL,
    invoice_integer text,
    invoice_details text
);


ALTER TABLE public."Invoices" OWNER TO postgres;

--
-- Name: Order_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_Items" (
    order_item_id integer NOT NULL,
    product_id integer,
    order_id integer,
    order_item_status text,
    order_item_details text
);


ALTER TABLE public."Order_Items" OWNER TO postgres;

--
-- Name: Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Orders" (
    order_id integer NOT NULL,
    customer_id integer,
    order_status text,
    integer_order_placed text,
    order_details text
);


ALTER TABLE public."Orders" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    product_id integer NOT NULL,
    product_name text,
    product_details text
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Name: Shipment_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Shipment_Items" (
    shipment_id integer,
    order_item_id integer
);


ALTER TABLE public."Shipment_Items" OWNER TO postgres;

--
-- Name: Shipments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Shipments" (
    shipment_id integer NOT NULL,
    order_id integer,
    invoice_number integer,
    shipment_tracking_number text,
    shipment_integer text,
    other_shipment_details text
);


ALTER TABLE public."Shipments" OWNER TO postgres;

--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, customer_name, customer_details) FROM stdin;
1	Savannah	rerum
2	George	est
3	Alberto	deleniti
4	Leilani	sequi
5	Hadley	corrupti
6	Chaz	nostrum
7	Violet	consectetur
8	Parker	rerum
9	Devan	doloribus
10	Beulah	commodi
11	Hershel	vel
12	Conrad	eligendi
13	Samson	dicta
14	Mabelle	quidem
15	Jeramie	officia
\.


--
-- Data for Name: Invoices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Invoices" (invoice_number, invoice_integer, invoice_details) FROM stdin;
1	1989-09-03 16:03:05	vitae
2	1989-12-11 16:40:57	magnam
3	1995-10-07 14:13:05	et
4	1985-04-27 08:38:49	tempore
5	1971-02-12 00:29:57	labore
6	2007-12-25 15:49:37	optio
7	1991-01-05 16:44:25	reiciendis
8	2012-06-12 07:34:17	doloremque
9	1974-07-27 16:18:49	quo
10	2005-02-27 19:53:13	eveniet
11	1972-08-12 05:48:49	earum
12	1987-11-15 15:41:40	ea
13	1981-03-28 20:01:44	voluptatem
14	1998-07-30 15:39:12	repellat
15	2012-12-08 02:21:54	voluptatem
\.


--
-- Data for Name: Order_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Order_Items" (order_item_id, product_id, order_id, order_item_status, order_item_details) FROM stdin;
1	4	6	Finish	\N
2	15	6	Finish	\N
3	12	15	Finish	\N
4	8	15	Payed	\N
5	11	6	Payed	\N
6	14	8	Payed	\N
7	3	5	Payed	\N
8	4	10	Cancel	\N
9	11	15	Cancel	\N
10	7	7	Cancel	\N
11	15	11	Cancel	\N
12	1	11	Cancel	\N
13	14	7	Payed	\N
14	15	14	Payed	\N
15	3	9	Payed	\N
\.


--
-- Data for Name: Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Orders" (order_id, customer_id, order_status, integer_order_placed, order_details) FROM stdin;
1	2	Shipped	2009-02-21 15:26:19	\N
2	11	Shipped	1974-06-24 22:10:26	\N
3	4	Shipped	1982-12-29 21:10:11	\N
4	15	Packing	1974-08-10 08:15:16	\N
5	5	Packing	2010-06-08 02:20:49	\N
6	7	Packing	1975-12-23 15:59:43	\N
7	15	Packing	1976-09-01 09:27:00	\N
8	10	On Road	1997-01-27 19:12:01	\N
9	3	On Road	1983-09-08 12:32:49	\N
10	2	On Road	1982-12-09 09:42:23	\N
11	9	On Road	1979-12-07 02:03:49	\N
12	2	On Road	1976-01-18 08:09:12	\N
13	15	On Road	2002-12-06 14:13:30	\N
14	10	On Road	2002-09-13 07:38:09	\N
15	8	On Road	1971-05-10 01:54:18	\N
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" (product_id, product_name, product_details) FROM stdin;
1	food	\N
2	book	\N
3	food	\N
4	food	\N
5	clothes	\N
6	clothes	\N
7	clothes	\N
8	book	\N
9	book	\N
10	phone	\N
11	phone	\N
12	phone	\N
13	phone	\N
14	music	\N
15	music	\N
\.


--
-- Data for Name: Shipment_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Shipment_Items" (shipment_id, order_item_id) FROM stdin;
11	12
10	15
10	12
2	2
14	10
3	7
4	5
13	7
12	10
5	13
15	4
4	11
12	15
5	5
2	10
\.


--
-- Data for Name: Shipments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Shipments" (shipment_id, order_id, invoice_number, shipment_tracking_number, shipment_integer, other_shipment_details) FROM stdin;
1	5	13	3452	1983-08-13 22:34:11	\N
2	7	2	0114	1977-11-10 12:11:25	\N
3	10	5	478	2006-01-17 03:08:05	\N
4	5	2	08858	1982-01-24 12:13:16	\N
5	6	15	35342	1981-11-13 23:20:42	\N
6	4	3	7480	1978-05-17 00:03:43	\N
7	13	15	7662	1999-10-12 10:41:49	\N
8	9	10	2323	1983-03-08 16:14:58	\N
9	8	10	5991	1986-06-07 13:54:27	\N
10	14	15	0182	1973-06-20 14:26:43	\N
11	8	2	1334	1992-08-13 04:04:52	\N
12	2	9	2421	1985-11-12 12:41:34	\N
13	3	10	2424	1970-02-02 05:23:57	\N
14	12	3	4029	2014-01-15 20:52:15	\N
15	7	9	2436	1991-04-01 15:24:24	\N
\.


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
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY (product_id);


--
-- Name: Shipments Shipments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shipments"
    ADD CONSTRAINT "Shipments_pkey" PRIMARY KEY (shipment_id);


--
-- PostgreSQL database dump complete
--

