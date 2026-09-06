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
-- Name: Bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Bookings" (
    booking_id integer NOT NULL,
    customer_id integer,
    booking_status_code text,
    returned_damaged_yn text,
    booking_start_integer text,
    booking_end_integer text,
    count_hired text,
    amount_payable numeric(19,4),
    amount_of_discount numeric(19,4),
    amount_outstanding numeric(19,4),
    amount_of_refund numeric(19,4)
);


ALTER TABLE public."Bookings" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    customer_id integer NOT NULL,
    coupon_id integer,
    good_or_bad_customer text,
    first_name text,
    last_name text,
    gender_mf text,
    integer_became_customer text,
    integer_last_hire text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Discount_Coupons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Discount_Coupons" (
    coupon_id integer NOT NULL,
    integer_issued text,
    coupon_amount numeric(19,4)
);


ALTER TABLE public."Discount_Coupons" OWNER TO postgres;

--
-- Name: Payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Payments" (
    payment_id integer NOT NULL,
    booking_id integer,
    customer_id integer,
    payment_type_code text,
    amount_paid_in_full_yn text,
    payment_integer text,
    amount_due numeric(19,4),
    amount_paid numeric(19,4)
);


ALTER TABLE public."Payments" OWNER TO postgres;

--
-- Name: Products_Booked; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products_Booked" (
    booking_id integer NOT NULL,
    product_id integer NOT NULL,
    returned_yn text,
    returned_late_yn text,
    booked_count integer,
    booked_amount real
);


ALTER TABLE public."Products_Booked" OWNER TO postgres;

--
-- Name: Products_for_Hire; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products_for_Hire" (
    product_id integer NOT NULL,
    product_type_code text,
    daily_hire_cost numeric(19,4),
    product_name text,
    product_description text
);


ALTER TABLE public."Products_for_Hire" OWNER TO postgres;

--
-- Name: View_Product_Availability; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."View_Product_Availability" (
    product_id integer,
    booking_id integer,
    status_integer text NOT NULL,
    available_yn text
);


ALTER TABLE public."View_Product_Availability" OWNER TO postgres;

--
-- Data for Name: Bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Bookings" (booking_id, customer_id, booking_status_code, returned_damaged_yn, booking_start_integer, booking_end_integer, count_hired, amount_payable, amount_of_discount, amount_outstanding, amount_of_refund) FROM stdin;
1	7	Provisional	1	2016-12-07 23:39:17	2018-02-01 16:39:13	298	214.3900	71.4500	28.2200	179.1400
2	15	Confirmed	1	2017-06-16 11:42:31	2018-02-19 21:53:31	331	386.9200	83.8200	57.6200	183.6800
3	3	Confirmed	1	2017-04-04 11:02:43	2018-02-01 09:30:50	729	351.3200	49.2600	66.0100	135.9400
4	7	Provisional	0	2017-06-05 17:56:01	2017-12-02 00:37:00	152	272.0800	45.0600	38.8700	100.7800
5	7	Provisional	1	2016-11-06 20:54:26	2017-10-11 03:00:15	546	338.1000	79.3400	32.9900	191.3100
6	10	Confirmed	0	2016-06-05 05:18:17	2018-01-14 00:29:01	282	209.4100	27.7800	52.6200	192.0200
7	3	Provisional	1	2017-07-15 06:28:54	2017-11-28 08:11:52	236	322.8700	39.2700	56.0200	126.1000
8	11	Provisional	0	2016-09-26 01:09:20	2018-03-24 21:21:32	746	303.3000	61.5500	68.0200	145.6300
9	10	Provisional	0	2017-05-24 16:16:29	2018-03-07 17:39:04	846	374.5900	50.9300	26.0400	130.8700
10	3	Confirmed	1	2016-05-06 03:50:49	2017-08-30 04:33:23	857	320.7300	39.1600	27.8100	112.6300
11	9	Provisional	1	2017-04-11 00:39:03	2017-10-02 07:28:09	488	273.2800	48.7300	73.8800	181.1900
12	3	Provisional	1	2017-02-27 12:04:35	2018-02-06 19:27:09	914	281.0900	26.3700	22.9700	110.3900
13	8	Provisional	0	2016-11-27 17:19:40	2018-03-04 21:42:45	499	286.4700	89.0500	36.7900	143.9900
14	8	Confirmed	1	2016-04-25 11:04:18	2018-01-01 10:19:20	843	221.5700	24.1900	64.0100	161.9000
15	9	Provisional	1	2017-04-28 08:35:56	2018-01-18 23:54:44	994	306.2600	78.3100	93.8800	124.9500
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" (customer_id, coupon_id, good_or_bad_customer, first_name, last_name, gender_mf, integer_became_customer, integer_last_hire) FROM stdin;
1	12	good	Geovany	Homenick	0	2017-10-20 12:13:17	2018-02-27 18:55:26
2	14	good	Jailyn	Gerlach	0	2015-04-06 21:18:37	2018-01-30 04:47:13
3	7	good	Rosalee	Kessler	0	2016-02-03 16:58:11	2018-03-04 21:30:23
4	12	bad	Reba	Jacobs	1	2016-06-17 14:11:50	2018-02-19 06:04:01
5	10	good	Ericka	Greenholt	0	2016-08-11 01:50:37	2018-02-25 04:40:15
6	14	bad	Bridget	Ankunding	1	2015-04-24 02:38:16	2018-02-10 19:44:08
7	12	good	Marilou	Strosin	1	2015-12-16 08:05:53	2018-02-01 16:48:30
8	6	good	Elinore	Crona	0	2017-07-27 08:04:22	2018-03-04 08:59:40
9	7	good	German	Little	1	2017-02-28 14:40:25	2018-03-13 21:20:05
10	1	bad	Layne	Terry	1	2015-05-05 20:29:01	2018-02-04 08:56:55
11	10	good	Maximilian	Murphy	0	2015-07-21 09:24:57	2018-03-12 09:23:41
12	11	good	Vergie	Nicolas	0	2016-02-03 10:31:18	2018-03-03 23:37:31
13	2	good	Laury	Lemke	1	2017-03-18 04:37:59	2018-03-18 17:35:43
14	6	good	Tyler	Breitenberg	1	2016-04-20 21:04:35	2018-03-03 13:46:38
15	3	bad	Jamir	Schroeder	1	2016-05-25 01:12:49	2018-02-24 11:15:29
\.


--
-- Data for Name: Discount_Coupons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Discount_Coupons" (coupon_id, integer_issued, coupon_amount) FROM stdin;
1	2017-09-06 01:33:27	500.0000
2	2018-02-20 09:40:56	686.2500
3	2017-09-17 23:31:36	501.3000
4	2017-07-21 10:10:47	370.4400
5	2017-06-21 22:47:58	399.8900
6	2017-08-16 03:16:48	689.2900
7	2018-02-10 21:18:23	508.4400
8	2017-12-28 20:11:42	666.4600
9	2017-07-03 23:02:14	685.9600
10	2018-03-22 01:10:03	175.9400
11	2017-10-22 06:03:39	607.6200
12	2018-03-21 11:49:13	523.7800
13	2017-07-13 00:37:36	770.8200
14	2018-02-24 01:40:52	547.3900
15	2017-07-02 06:49:42	245.3600
\.


--
-- Data for Name: Payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Payments" (payment_id, booking_id, customer_id, payment_type_code, amount_paid_in_full_yn, payment_integer, amount_due, amount_paid) FROM stdin;
1	6	15	Check	1	2018-03-09 16:28:00	369.5200	206.2700
2	9	12	Cash	1	2018-03-03 13:39:44	278.6000	666.4500
3	5	7	Credit Card	0	2018-03-22 15:00:23	840.0600	135.7000
4	6	1	Check	0	2018-03-22 02:28:11	678.2900	668.4000
5	8	11	Cash	1	2018-03-23 20:36:04	830.2500	305.6500
6	15	8	Check	0	2018-03-19 12:39:31	410.1000	175.5400
7	1	8	Cash	1	2018-03-02 06:25:45	482.2600	602.8000
8	9	14	Cash	1	2018-03-12 23:00:55	653.1800	505.2300
9	3	7	Direct Debit	0	2018-03-12 23:23:56	686.8500	321.5800
10	13	10	Credit Card	1	2018-03-23 13:24:33	486.7500	681.2100
11	14	15	Credit Card	1	2018-03-03 03:07:00	259.1800	464.0600
12	14	9	Cash	0	2018-02-27 10:50:39	785.7300	685.3200
13	15	14	Direct Debit	0	2018-03-03 14:22:51	665.5800	307.1400
14	5	5	Direct Debit	1	2018-03-17 15:51:52	407.5100	704.4100
15	4	12	Credit Card	1	2018-03-17 03:07:45	631.9300	334.2000
\.


--
-- Data for Name: Products_Booked; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products_Booked" (booking_id, product_id, returned_yn, returned_late_yn, booked_count, booked_amount) FROM stdin;
4	1	1	1	5	309.73
14	1	1	0	3	102.76
13	3	1	0	4	151.68
11	1	1	1	1	344.38
15	3	1	0	2	236.13
10	4	1	0	6	123.43
14	5	1	1	6	351.38
11	5	1	1	3	146.01
3	5	1	1	3	189.16
15	1	1	0	1	398.68
2	4	1	1	9	290.72
1	2	1	0	5	110.2
\.


--
-- Data for Name: Products_for_Hire; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products_for_Hire" (product_id, product_type_code, daily_hire_cost, product_name, product_description) FROM stdin;
1	Cutlery	26.1500	Book collection C	Anna Karenina
2	Cutlery	15.6200	Book collection B	War and Peace
3	Cutlery	39.7300	Book collection A	The Great Gatsby
4	Din_Plates	18.5000	DVD collection A	Twilight
5	Cutlery	39.5800	DVD collection B	One Hundred Years of Solitude
\.


--
-- Data for Name: View_Product_Availability; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."View_Product_Availability" (product_id, booking_id, status_integer, available_yn) FROM stdin;
1	5	2018-03-18 05:25:55	1
2	5	2018-03-21 15:20:32	0
3	11	2018-03-25 10:20:15	1
5	11	2018-03-22 00:16:58	1
\.


--
-- Name: Bookings Bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Bookings"
    ADD CONSTRAINT "Bookings_pkey" PRIMARY KEY (booking_id);


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY (customer_id);


--
-- Name: Discount_Coupons Discount_Coupons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Discount_Coupons"
    ADD CONSTRAINT "Discount_Coupons_pkey" PRIMARY KEY (coupon_id);


--
-- Name: Payments Payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Payments"
    ADD CONSTRAINT "Payments_pkey" PRIMARY KEY (payment_id);


--
-- Name: Products_Booked Products_Booked_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products_Booked"
    ADD CONSTRAINT "Products_Booked_pkey" PRIMARY KEY (booking_id, product_id);


--
-- Name: Products_for_Hire Products_for_Hire_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products_for_Hire"
    ADD CONSTRAINT "Products_for_Hire_pkey" PRIMARY KEY (product_id);


--
-- Name: View_Product_Availability View_Product_Availability_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."View_Product_Availability"
    ADD CONSTRAINT "View_Product_Availability_pkey" PRIMARY KEY (status_integer);


--
-- PostgreSQL database dump complete
--

