--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Debian 12.22-1.pgdg120+1)
-- Dumped by pg_dump version 12.22 (Debian 12.22-1.pgdg120+1)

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
-- Name: conventionaltrains; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conventionaltrains (
    train_id integer NOT NULL,
    train_name character varying(100) NOT NULL,
    manufacturer character varying(100),
    passenger_capacity_open integer NOT NULL,
    design_speed integer NOT NULL,
    weight_tons numeric(10,2),
    passenger_capacity_closed integer NOT NULL
);


ALTER TABLE public.conventionaltrains OWNER TO postgres;

--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customer_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    gender text NOT NULL,
    date_of_birth date NOT NULL,
    email character varying(100) NOT NULL,
    phone_number character varying(20) NOT NULL,
    address character varying(255) NOT NULL,
    city character varying(100) NOT NULL,
    province character varying(100) NOT NULL,
    country character varying(100) NOT NULL,
    postal_code character varying(20) NOT NULL,
    membership_level character varying(10),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: order_detail; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_detail (
    order_detail_id integer NOT NULL,
    order_id integer NOT NULL,
    phone_id integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    total_price numeric(10,2) NOT NULL,
    discount numeric(10,2) DEFAULT 0.00,
    tax numeric(10,2) DEFAULT 0.00,
    warranty_period integer,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.order_detail OWNER TO postgres;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    order_date timestamp without time zone NOT NULL,
    total_amount numeric(10,2) NOT NULL,
    payment_method character varying(50),
    payment_status text NOT NULL,
    shipping_address character varying(255) NOT NULL,
    shipping_method character varying(50),
    order_status text NOT NULL,
    discount numeric(10,2) DEFAULT 0.00,
    tax numeric(10,2) DEFAULT 0.00,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: phone; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phone (
    phone_id integer NOT NULL,
    phone_name character varying(100) NOT NULL,
    brand character varying(50) NOT NULL,
    model character varying(50) NOT NULL,
    release_date date NOT NULL,
    operating_system character varying(50) NOT NULL,
    screen_size numeric(4,2) NOT NULL,
    screen_resolution character varying(20) NOT NULL,
    storage_capacity integer NOT NULL,
    ram_capacity integer NOT NULL,
    battery_capacity integer NOT NULL,
    camera_resolution character varying(50) NOT NULL,
    processor character varying(100) NOT NULL,
    color character varying(50) NOT NULL,
    weight numeric(5,2) NOT NULL,
    price numeric(10,2) NOT NULL,
    stock_quantity integer NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.phone OWNER TO postgres;

--
-- Data for Name: conventionaltrains; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conventionaltrains (train_id, train_name, manufacturer, passenger_capacity_open, design_speed, weight_tons, passenger_capacity_closed) FROM stdin;
1	Regional Express 100	CRRC	100	120	400.00	0
2	Regional Express 200	CRRC	200	120	600.00	0
3	Capacity Test Model	CRRC	100	120	500.00	150
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customer_id, first_name, last_name, gender, date_of_birth, email, phone_number, address, city, province, country, postal_code, membership_level, created_at, updated_at) FROM stdin;
1	张	伟	Male	1990-05-15	zhangwei@example.com	13800138000	北京市朝阳区	北京	北京	中国	100000	黄金	2025-01-23 22:28:07	2025-01-23 22:28:07
2	李	娜	Female	1985-08-20	lina@example.com	13900139000	上海市浦东新区	上海	上海	中国	200000	钻石	2025-01-23 22:28:07	2025-01-23 22:28:07
3	王	强	Male	1992-03-10	wangqiang@example.com	13700137000	深圳市南山区	深圳	广东	中国	518000	白银	2025-01-23 22:28:07	2025-01-23 22:28:07
4	赵	敏	Female	1988-11-25	zhaomin@example.com	13600136000	成都市武侯区	成都	四川	中国	610000	普通	2025-01-23 22:28:07	2025-01-23 22:28:07
5	刘	洋	Male	1995-07-05	liuyang@example.com	13500135000	西安市雁塔区	西安	陕西	中国	710000	黄金	2025-01-23 22:28:07	2025-01-23 22:28:07
6	Alice	Johnson	Female	1990-05-15	alice.johnson@example.com	+1-555-1234	123 Main St	New York	New York	USA	10001	黄金	2025-11-26 21:26:39	2025-11-26 21:26:39
7	Bob	Smith	Male	1985-08-22	bob.smith@example.com	+1-555-5678	456 Oak Ave	Los Angeles	California	USA	90210	钻石	2025-11-26 21:26:39	2025-11-26 21:26:39
8	Charlie	Brown	Male	1995-12-03	charlie.brown@example.com	+1-555-9012	789 Pine Rd	Chicago	Illinois	USA	60601	白银	2025-11-26 21:26:39	2025-11-26 21:26:39
16	Margaret	Wilson	Female	1955-03-12	margaret.wilson@example.com	+1-555-2345	101 Elm St	Boston	Massachusetts	USA	02101	钻石	2025-11-26 21:27:38	2025-11-26 21:27:38
17	Robert	Taylor	Male	1958-07-22	robert.taylor@example.com	+1-555-3456	202 Maple Ave	Seattle	Washington	USA	98101	钻石	2025-11-26 21:27:38	2025-11-26 21:27:38
18	Helen	Brown	Female	1963-11-30	helen.brown@example.com	+1-555-4567	303 Cedar Rd	Portland	Oregon	USA	97201	钻石	2025-11-26 21:27:38	2025-11-26 21:27:38
19	Margaret	Wilson	Female	1955-03-12	margaret.wilson@example.com	+1-555-2345	101 Elm St	Boston	Massachusetts	USA	02101	钻石	2025-11-26 21:29:24	2025-11-26 21:29:24
20	Robert	Taylor	Male	1958-07-22	robert.taylor@example.com	+1-555-3456	202 Maple Ave	Seattle	Washington	USA	98101	钻石	2025-11-26 21:29:24	2025-11-26 21:29:24
21	Helen	Brown	Female	1963-11-30	helen.brown@example.com	+1-555-4567	303 Cedar Rd	Portland	Oregon	USA	97201	钻石	2025-11-26 21:29:24	2025-11-26 21:29:24
22	Margaret	Wilson	Female	1955-03-12	margaret.wilson@example.com	+1-555-2345	101 Elm St	Boston	Massachusetts	USA	02101	Diamond	2025-11-26 21:31:08	2025-11-26 21:31:08
23	Robert	Taylor	Male	1958-07-22	robert.taylor@example.com	+1-555-3456	202 Maple Ave	Seattle	Washington	USA	98101	Diamond	2025-11-26 21:31:08	2025-11-26 21:31:08
24	Helen	Brown	Female	1963-11-30	helen.brown@example.com	+1-555-4567	303 Cedar Rd	Portland	Oregon	USA	97201	Diamond	2025-11-26 21:31:08	2025-11-26 21:31:08
25	Emily	Davis	Female	1990-04-18	emily.davis@example.com	+1-555-6789	404 Ocean Blvd	San Diego	California	USA	92101	Gold	2025-11-26 21:32:49	2025-11-26 21:32:49
26	James	Miller	Male	1988-09-05	james.miller@example.com	+1-555-7890	505 Harbor Dr	Seattle	Washington	USA	98101	Diamond	2025-11-26 21:32:49	2025-11-26 21:32:49
27	Sophia	Garcia	Female	1992-12-20	sophia.garcia@example.com	+1-555-8901	606 Bay St	Miami	Florida	USA	33101	Gold	2025-11-26 21:32:49	2025-11-26 21:32:49
28	Alice	Lopez	Female	1990-02-14	alice.lopez@example.com	+1-555-1111	101 Alpha St	Austin	Texas	USA	73301	普通	2025-11-26 21:35:13	2025-11-26 21:35:13
29	Andrew	Martinez	Male	1985-07-23	andrew.martinez@example.com	+1-555-2222	202 Beta Ave	Boston	Massachusetts	USA	02101	白银	2025-11-26 21:35:13	2025-11-26 21:35:13
30	Amanda	Gonzalez	Female	1993-11-05	amanda.gonzalez@example.com	+1-555-3333	303 Gamma Rd	Chicago	Illinois	USA	60601	黄金	2025-11-26 21:35:13	2025-11-26 21:35:13
31	Aaron	Rodriguez	Male	1988-04-17	aaron.rodriguez@example.com	+1-555-4444	404 Delta Ln	Denver	Colorado	USA	80201	钻石	2025-11-26 21:35:13	2025-11-26 21:35:13
32	Ava	Hernandez	Female	1995-09-30	ava.hernandez@example.com	+1-555-5555	505 Epsilon Blvd	Miami	Florida	USA	33101	黄金	2025-11-26 21:35:13	2025-11-26 21:35:13
33	Wei	Zhang	Male	1992-05-14	zhangwei@gmail.com	13800138001	1101 Haidian St	Beijing	Beijing	China	100080	黄金	2025-11-26 21:36:07	2025-11-26 21:36:07
34	Min	Li	Female	1988-09-23	limin@gmail.com	13800138002	2202 Pudong Ave	Shanghai	Shanghai	China	200120	钻石	2025-11-26 21:36:07	2025-11-26 21:36:07
35	Tao	Chen	Male	1995-12-07	chentao@gmail.com	13800138003	3303 Nanshan Rd	Shenzhen	Guangdong	China	518050	白银	2025-11-26 21:36:07	2025-11-26 21:36:07
36	Fiona	Chen	Female	1995-10-10	fiona.chen@example.com	+1-555-9999	888 Test Ave	San Jose	California	USA	95101	Gold	2025-11-26 21:50:02	2025-11-26 21:50:02
37	Fiona	Chen	Female	1995-10-10	fiona.chen@example.com	+1-555-9999	888 Test Ave	San Jose	California	USA	95101	Gold	2025-11-26 21:51:28	2025-11-26 21:51:28
38	Fiona	Chen	Female	1995-10-10	fiona.chen@example.com	+1-555-9999	888 Test Ave	San Jose	California	USA	95101	Gold	2025-11-26 21:52:24	2025-11-26 21:52:24
39	Fiona	Chen	Female	1995-10-10	fiona.chen@example.com	+1-555-9999	888 Test Ave	San Jose	California	USA	95101	Gold	2025-11-26 21:55:29	2025-11-26 21:55:29
40	Fiona	Chen	Female	1995-10-10	fiona.chen@example.com	+1-555-9999	888 Test Ave	San Jose	California	USA	95101	Gold	2025-11-26 21:56:50	2025-11-26 21:56:50
41	Fiona	Chen	Female	1995-10-10	fiona.chen@example.com	+1-555-9999	888 Test Ave	San Jose	California	USA	95101	Gold	2025-11-26 21:57:41	2025-11-26 21:57:41
\.


--
-- Data for Name: order_detail; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_detail (order_detail_id, order_id, phone_id, quantity, unit_price, total_price, discount, tax, warranty_period, notes, created_at, updated_at) FROM stdin;
1	1	1	1	5999.00	5999.00	0.00	0.00	12	无	2025-01-23 22:28:42	2025-01-23 22:28:42
2	2	2	1	4999.00	4999.00	100.00	200.00	12	无	2025-01-23 22:28:42	2025-01-23 22:28:42
3	3	3	1	3699.00	3699.00	0.00	0.00	12	无	2025-01-23 22:28:42	2025-01-23 22:28:42
4	4	4	1	4999.00	4999.00	50.00	100.00	12	无	2025-01-23 22:28:42	2025-01-23 22:28:42
5	5	5	1	5299.00	5299.00	0.00	0.00	12	无	2025-01-23 22:28:42	2025-01-23 22:28:42
6	6	1	1	5999.00	5999.00	0.00	0.00	\N	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
7	7	2	1	4999.00	4999.00	0.00	0.00	\N	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
8	8	3	1	3699.00	3699.00	0.00	0.00	\N	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
9	9	5	1	5299.00	5299.00	0.00	0.00	\N	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
10	10	4	1	4999.00	4999.00	0.00	0.00	\N	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
11	11	1	1	5999.00	5999.00	0.00	0.00	\N	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
17	6	22	20	2999.00	59980.00	0.00	0.00	\N	\N	2025-11-26 21:39:11	2025-11-26 21:39:11
18	7	21	20	3499.00	69980.00	0.00	0.00	\N	\N	2025-11-26 21:39:11	2025-11-26 21:39:11
20	4	5	6	799.00	4794.00	0.00	0.00	\N	\N	2025-11-26 21:41:28	2025-11-26 21:41:28
22	1	1	1	999.00	999.00	0.00	0.00	18	\N	2025-11-26 21:42:34	2025-05-15 00:00:00
23	2	2	2	499.00	998.00	0.00	0.00	24	\N	2025-11-26 21:42:34	2024-10-20 00:00:00
24	3	3	3	199.00	597.00	0.00	0.00	15	\N	2025-11-26 21:42:34	2025-01-01 00:00:00
26	29	34	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:52:24	2025-11-26 21:52:24
27	29	34	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:55:29	2025-11-26 21:55:29
28	31	37	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:56:40	2025-11-26 21:56:40
29	29	34	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:56:50	2025-11-26 21:56:50
30	32	38	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:56:50	2025-11-26 21:56:50
31	29	34	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:57:41	2025-11-26 21:57:41
32	33	39	1	300.00	300.00	0.00	0.00	24	\N	2025-11-26 21:57:41	2025-11-26 21:57:41
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (order_id, customer_id, order_date, total_amount, payment_method, payment_status, shipping_address, shipping_method, order_status, discount, tax, notes, created_at, updated_at) FROM stdin;
1	1	2023-10-01 10:00:00	5999.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	无	2025-01-23 22:28:35	2025-01-23 22:28:35
2	2	2023-10-02 11:00:00	4999.00	微信支付	Paid	上海市浦东新区	快递	Shipped	100.00	200.00	尽快发货	2025-01-23 22:28:35	2025-01-23 22:28:35
3	3	2023-10-03 12:00:00	3699.00	信用卡	Pending	深圳市南山区	自提	Processing	0.00	0.00	自提	2025-01-23 22:28:35	2025-01-23 22:28:35
4	4	2023-10-04 13:00:00	4999.00	支付宝	Paid	成都市武侯区	物流	Delivered	50.00	100.00	无	2025-01-23 22:28:35	2025-01-23 22:28:35
5	5	2023-10-05 14:00:00	5299.00	微信支付	Failed	西安市雁塔区	快递	Cancelled	0.00	0.00	支付失败	2025-01-23 22:28:35	2025-01-23 22:28:35
6	6	2024-01-10 09:00:00	5999.00	信用卡	Paid	123 Main St	快递	Delivered	0.00	0.00	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
7	6	2024-01-20 10:30:00	4999.00	支付宝	Paid	123 Main St	快递	Shipped	0.00	0.00	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
8	7	2024-02-01 14:15:00	3699.00	微信支付	Paid	456 Oak Ave	物流	Delivered	0.00	0.00	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
9	7	2024-02-15 11:45:00	5299.00	支付宝	Paid	456 Oak Ave	快递	Processing	0.00	0.00	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
10	8	2024-01-05 16:20:00	4999.00	信用卡	Pending	789 Pine Rd	自提	Processing	0.00	0.00	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
11	8	2024-01-25 13:10:00	5999.00	信用卡	Paid	789 Pine Rd	快递	Delivered	0.00	0.00	\N	2025-11-26 21:26:39	2025-11-26 21:26:39
12	1	2025-03-01 10:00:00	59980.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	\N	2025-11-26 21:36:50	2025-11-26 21:36:50
13	2	2025-03-05 14:30:00	69980.00	微信支付	Paid	上海市浦东新区	快递	Shipped	0.00	0.00	\N	2025-11-26 21:36:50	2025-11-26 21:36:50
14	1	2025-03-01 10:00:00	59980.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	\N	2025-11-26 21:37:59	2025-11-26 21:37:59
15	2	2025-03-05 14:30:00	69980.00	微信支付	Paid	上海市浦东新区	快递	Shipped	0.00	0.00	\N	2025-11-26 21:37:59	2025-11-26 21:37:59
16	1	2025-03-01 10:00:00	59980.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	\N	2025-11-26 21:39:11	2025-11-26 21:39:11
17	2	2025-03-05 14:30:00	69980.00	微信支付	Paid	上海市浦东新区	快递	Shipped	0.00	0.00	\N	2025-11-26 21:39:11	2025-11-26 21:39:11
18	1	2025-04-10 09:15:00	4794.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	\N	2025-11-26 21:40:02	2025-11-26 21:40:02
19	1	2025-04-10 09:15:00	4794.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	\N	2025-11-26 21:41:28	2025-11-26 21:41:28
20	1	2025-01-10 11:00:00	17998.00	支付宝	Paid	北京市朝阳区	快递	Delivered	0.00	0.00	\N	2025-11-26 21:42:05	2025-11-26 21:42:05
21	1	2025-01-10 10:00:00	1200.00	Credit Card	Paid	101 Oak St, City A	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:43:51	2025-11-26 21:43:51
22	2	2025-05-20 14:30:00	350.50	PayPal	Paid	202 Pine Ave, City B	Express Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:43:51	2025-11-26 21:43:51
23	3	2025-11-01 09:00:00	89.99	AliPay	Paid	303 Maple Rd, City C	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:43:51	2025-11-26 21:43:51
24	1	2025-06-01 11:00:00	1500.00	Credit Card	Paid	404 Beach Blvd, LA	Standard Shipping	Delivered	120.00	45.00	\N	2025-11-26 21:45:22	2025-11-26 21:45:22
25	2	2025-07-15 15:30:00	800.00	PayPal	Paid	505 Mountain View, SF	Express Shipping	Shipped	200.00	20.00	\N	2025-11-26 21:45:22	2025-11-26 21:45:22
26	3	2025-09-20 19:00:00	3000.00	Bank Transfer	Paid	606 River Walk, Chicago	Standard Shipping	Processing	350.00	35.00	\N	2025-11-26 21:45:22	2025-11-26 21:45:22
29	36	2021-06-01 12:00:00	300.00	Credit Card	Paid	10 Elm St, NY	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:51:28	2025-11-26 21:51:28
30	36	2021-06-01 12:00:00	300.00	Credit Card	Paid	10 Elm St, NY	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:52:24	2025-11-26 21:52:24
31	36	2021-06-01 12:00:00	300.00	Credit Card	Paid	10 Elm St, NY	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:55:29	2025-11-26 21:55:29
32	36	2021-06-01 12:00:00	300.00	Credit Card	Paid	10 Elm St, NY	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:56:50	2025-11-26 21:56:50
33	36	2021-06-01 00:00:00	300.00	Credit Card	Paid	10 Elm St, NY	Standard Shipping	Delivered	0.00	0.00	\N	2025-11-26 21:57:41	2025-11-26 21:57:41
34	1	2023-10-01 10:00:00	1500.00	WeChat Pay	Paid	北京市朝阳区	express delivery	Shipped	0.00	0.00	\N	2023-10-01 10:00:00	2025-11-26 22:13:57
35	1	2023-10-01 00:00:00	1500.00	WeChat Pay	Paid	北京市朝阳区	express delivery	Shipped	0.00	0.00	\N	2023-10-01 00:00:00	2025-11-26 22:14:28
36	1	2023-10-01 00:00:00	1500.00	WeChat Pay	Paid	BeiJing	express delivery	Shipped	0.00	0.00	\N	2023-10-01 00:00:00	2025-11-26 22:14:50
\.


--
-- Data for Name: phone; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phone (phone_id, phone_name, brand, model, release_date, operating_system, screen_size, screen_resolution, storage_capacity, ram_capacity, battery_capacity, camera_resolution, processor, color, weight, price, stock_quantity, created_at, updated_at) FROM stdin;
1	iPhone 14	Apple	A2884	2022-09-16	iOS 16	6.10	2532x1170	128	6	3279	12MP+12MP	A15 Bionic	黑色	172.00	5999.00	100	2025-01-23 22:27:50	2025-01-23 22:27:50
2	Galaxy S22	Samsung	SM-S9010	2022-02-25	Android 12	6.10	2340x1080	256	8	3700	50MP+12MP+10MP	Snapdragon 8 Gen 1	白色	167.00	4999.00	150	2025-01-23 22:27:50	2025-01-23 22:27:50
3	Xiaomi 12	Xiaomi	2201123C	2021-12-28	Android 12	6.28	2400x1080	128	8	4500	50MP+13MP+5MP	Snapdragon 8 Gen 1	蓝色	180.00	3699.00	200	2025-01-23 22:27:50	2025-01-23 22:27:50
4	Mate 50	Huawei	NOH-AN00	2022-09-21	HarmonyOS 3	6.70	2700x1224	256	8	4460	50MP+13MP+12MP	Snapdragon 8+ Gen 1	银色	202.00	4999.00	120	2025-01-23 22:27:50	2025-01-23 22:27:50
5	OnePlus 10 Pro	OnePlus	NE2210	2022-01-11	Android 12	6.70	3216x1440	256	12	5000	48MP+50MP+8MP	Snapdragon 8 Gen 1	绿色	200.00	5299.00	80	2025-01-23 22:27:50	2025-01-23 22:27:50
6	Pixel 7	Google	GR1YH	2022-10-13	Android 13	6.30	2400x1080	128	8	4355	50MP+12MP	Google Tensor G2	Lemongrass	197.00	4499.00	90	2025-11-26 21:26:39	2025-11-26 21:26:39
19	LightPhone X	TechBrand	TB-2025	2025-01-15	Android 14	6.10	2400x1080	256	8	4000	50MP+12MP	Snapdragon 8 Gen 2	White	185.00	2999.00	200	2025-11-26 21:36:50	2025-11-26 21:36:50
20	SlimPro	NextGen	NG-S1	2024-11-10	Android 13	6.30	2340x1080	512	12	4500	64MP+16MP+8MP	Dimensity 9200	Black	195.50	3499.00	150	2025-11-26 21:36:50	2025-11-26 21:36:50
21	LightPhone X	TechBrand	TB-2025	2025-01-15	Android 14	6.10	2400x1080	256	8	4000	50MP+12MP	Snapdragon 8 Gen 2	White	185.00	2999.00	200	2025-11-26 21:37:59	2025-11-26 21:37:59
22	SlimPro	NextGen	NG-S1	2024-11-10	Android 13	6.30	2340x1080	512	12	4500	64MP+16MP+8MP	Dimensity 9200	Black	195.50	3499.00	150	2025-11-26 21:37:59	2025-11-26 21:37:59
23	LightPhone X	TechBrand	TB-2025	2025-01-15	Android 14	6.10	2400x1080	256	8	4000	50MP+12MP	Snapdragon 8 Gen 2	White	185.00	2999.00	200	2025-11-26 21:39:11	2025-11-26 21:39:11
24	SlimPro	NextGen	NG-S1	2024-11-10	Android 13	6.30	2340x1080	512	12	4500	64MP+16MP+8MP	Dimensity 9200	Black	195.50	3499.00	150	2025-11-26 21:39:11	2025-11-26 21:39:11
25	BudgetPhone A1	EcoMobile	EM-A1	2025-02-01	Android 13	6.00	1600x720	64	4	5000	13MP	MediaTek Helio G35	Black	190.00	799.00	300	2025-11-26 21:40:02	2025-11-26 21:40:02
26	BudgetPhone A1	EcoMobile	EM-A1	2025-02-01	Android 13	6.00	1600x720	64	4	5000	13MP	MediaTek Helio G35	Black	190.00	799.00	300	2025-11-26 21:41:28	2025-11-26 21:41:28
27	ProPhone Elite	TechGlobal	TGE-2025	2024-06-15	Android 14	6.70	3200x1440	512	16	6000	200MP+50MP+12MP	Snapdragon 8 Gen 3	Titanium Gray	210.00	8999.00	100	2025-11-26 21:42:05	2025-11-26 21:42:05
28	iPhone 15 Pro Max	Apple	A2890	2023-09-22	iOS 17	6.70	2796x1290	512	8	4422	48MP	A17 Bionic	Titanium Black	221.00	1199.00	150	2025-11-26 21:45:55	2025-11-26 21:45:55
29	iPhone SE (3rd Gen)	Apple	A2783	2022-03-18	iOS 15	4.70	1334x750	64	4	2018	12MP	A15 Bionic	Midnight	144.00	429.00	250	2025-11-26 21:45:55	2025-11-26 21:45:55
30	Samsung Galaxy S24 Ultra	Samsung	SM-S928B	2024-01-31	Android 14	6.80	3120x1440	256	12	5000	200MP	Snapdragon 8 Gen 3	Titanium Gray	232.00	1299.00	100	2025-11-26 21:45:55	2025-11-26 21:45:55
31	Example Battery Phone	TechCorp	SpecificPhoneModel	2025-06-01	Android 15	6.50	2400x1080	128	8	4000	48MP	PowerEfficient Chip	Gray	180.00	899.00	100	2025-11-26 21:47:13	2025-11-26 21:47:13
32	Luxury Model X	EliteMobile	SpecificPhoneModel	2025-01-01	ProprietaryOS	6.80	3088x1440	1024	16	5000	108MP	A-Power Z1	Silver	210.00	5000.00	50	2025-11-26 21:48:06	2025-11-26 21:48:06
33	Vintage X	ClassicTech	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:48:52	2025-11-26 21:48:52
34	SpecificPhoneModel	TechBrand	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:50:02	2025-11-26 21:50:02
35	SpecificPhoneModel	TechBrand	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:51:28	2025-11-26 21:51:28
36	SpecificPhoneModel	TechBrand	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:52:24	2025-11-26 21:52:24
37	SpecificPhoneModel	TechBrand	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:55:29	2025-11-26 21:55:29
38	SpecificPhoneModel	TechBrand	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:56:50	2025-11-26 21:56:50
39	SpecificPhoneModel	TechBrand	SpecificPhoneModel	2020-01-01	OldOS 10	5.50	1920x1080	64	4	3000	12MP	Snapdragon 650	Silver	160.00	300.00	50	2025-11-26 21:57:41	2025-11-26 21:57:41
40	Phone X Base	Apple	A15	2023-09-01	iOS	6.10	2556x1179	64	6	3279	12MP	A16 Bionic	Starlight	172.00	799.00	400	2025-11-26 22:05:41	2025-11-26 22:05:41
41	UltraCam 200	GlobalTech	UC-200	2025-08-01	Android	6.90	3200x1440	1024	16	5500	200MP	Snapdragon 8 Gen 4	Cosmic Gray	230.00	1499.00	50	2025-11-26 22:06:16	2025-11-26 22:06:16
42	Model A2884 Black	Apple	A2884	2025-01-01	iOS	6.10	2556x1179	128	6	3000	48MP	A18 Bionic	Black	180.00	999.00	100	2025-11-26 22:06:48	2025-11-26 22:06:48
43	Flagship Model Z	PremiumTech	ModelZ1	2025-10-01	Android 16	6.70	3088x1440	512	16	5000	50MP	100000	Black	200.00	5000.00	200	2025-11-26 22:07:45	2025-11-26 22:07:45
44	Premium Phone A	BrandX	A2884	2025-01-01	iOS	6.50	2532x1170	256	8	4000	50MP	High-End Model	Black	200.00	6000.00	100	2025-11-26 22:08:49	2025-11-26 22:08:49
45	Thermal Test Model	ExtremeTech	TestModelX	2026-03-01	Android 16	7.00	3840x2160	1024	32	8000	150MP	1000000	Black	250.00	10000.00	10	2025-11-26 22:10:08	2025-11-26 22:10:08
46	Thermal Test Model - Rainbow	ExtremeTech	TestModelX	2026-03-01	Android 16	7.00	3840x2160	1024	32	8000	150MP	1000000	rainbow color	250.00	15000.00	10	2025-11-26 22:10:08	2025-11-26 22:10:08
\.


--
-- Name: conventionaltrains conventionaltrains_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conventionaltrains
    ADD CONSTRAINT conventionaltrains_pkey PRIMARY KEY (train_id);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customer_id);


--
-- Name: order_detail order_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_detail
    ADD CONSTRAINT order_detail_pkey PRIMARY KEY (order_detail_id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (order_id);


--
-- Name: phone phone_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone
    ADD CONSTRAINT phone_pkey PRIMARY KEY (phone_id);


--
-- PostgreSQL database dump complete
--

