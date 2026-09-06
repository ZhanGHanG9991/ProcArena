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
-- Name: passenger; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.passenger (
    passenger_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    gender text NOT NULL,
    date_of_birth date NOT NULL,
    nationality character varying(50) NOT NULL,
    passport_number character varying(50),
    id_card_number character varying(50),
    contact_number character varying(20) NOT NULL,
    email character varying(100),
    address character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.passenger OWNER TO postgres;

--
-- Name: station; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.station (
    station_id integer NOT NULL,
    station_name character varying(100) NOT NULL,
    station_code character varying(20) NOT NULL,
    city character varying(100) NOT NULL,
    province character varying(100) NOT NULL,
    country character varying(100) NOT NULL,
    latitude numeric(9,6) NOT NULL,
    longitude numeric(9,6) NOT NULL,
    address character varying(255) NOT NULL,
    contact_number character varying(20),
    platform_count integer NOT NULL,
    station_status character varying(50) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.station OWNER TO postgres;

--
-- Name: ticket; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket (
    ticket_id integer NOT NULL,
    train_id integer NOT NULL,
    passenger_id integer NOT NULL,
    departure_station_id integer NOT NULL,
    arrival_station_id integer NOT NULL,
    seat_number character varying(10) NOT NULL,
    ticket_price numeric(10,2) NOT NULL,
    ticket_status text NOT NULL,
    booking_time timestamp without time zone NOT NULL,
    departure_time timestamp without time zone NOT NULL,
    arrival_time timestamp without time zone NOT NULL,
    payment_method character varying(50) NOT NULL,
    payment_status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.ticket OWNER TO postgres;

--
-- Name: train; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.train (
    train_id integer NOT NULL,
    train_number character varying(20) NOT NULL,
    train_name character varying(100) NOT NULL,
    train_type character varying(50) NOT NULL,
    departure_station character varying(100) NOT NULL,
    arrival_station character varying(100) NOT NULL,
    departure_time timestamp without time zone NOT NULL,
    arrival_time timestamp without time zone NOT NULL,
    total_seats integer NOT NULL,
    available_seats integer NOT NULL,
    train_status character varying(50) NOT NULL,
    operator character varying(100) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.train OWNER TO postgres;

--
-- Data for Name: passenger; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.passenger (passenger_id, first_name, last_name, gender, date_of_birth, nationality, passport_number, id_card_number, contact_number, email, address, created_at, updated_at) FROM stdin;
1	张	伟	Male	1990-05-15	中国	E12345678	110105199005150123	13800138000	zhangwei@example.com	北京市朝阳区	2025-01-23 22:18:24	2025-01-23 22:18:24
2	李	娜	Female	1985-08-20	中国	E87654321	310115198508200456	13900139000	lina@example.com	上海市浦东新区	2025-01-23 22:18:24	2025-01-23 22:18:24
3	王	强	Male	1992-03-10	中国	\N	440305199203101234	13700137000	wangqiang@example.com	深圳市南山区	2025-01-23 22:18:24	2025-01-23 22:18:24
4	赵	敏	Female	1988-11-25	中国	E98765432	510106198811250789	13600136000	zhaomin@example.com	成都市武侯区	2025-01-23 22:18:24	2025-01-23 22:18:24
5	刘	洋	Male	1995-07-05	中国	\N	610103199507051234	13500135000	liuyang@example.com	西安市雁塔区	2025-01-23 22:18:24	2025-01-23 22:18:24
6	Emma	Wilson	Female	1990-04-12	USA	P800001	\N	15511110001	emma.wilson@example.com	New York, USA	2025-11-26 12:16:12	2025-11-26 12:16:12
7	Liam	Taylor	Male	1988-07-22	Canada	P800002	\N	15511110002	liam.taylor@example.com	Toronto, Canada	2025-11-26 12:16:12	2025-11-26 12:16:12
8	Sophia	Anderson	Female	1992-09-18	UK	P800003	\N	15511110003	sophia.anderson@example.com	London, UK	2025-11-26 12:16:12	2025-11-26 12:16:12
13	John	Smith	Male	1990-01-01	USA	P10000001	\N	15500000001	john.smith@example.com	New York	2025-11-26 11:58:23	2025-11-26 11:58:23
14	Emma	Johnson	Female	1992-02-02	USA	P10000002	\N	15500000002	emma.johnson@example.com	Los Angeles	2025-11-26 11:58:23	2025-11-26 11:58:23
15	Michael	Brown	Male	1988-03-03	USA	P10000003	\N	15500000003	michael.brown@example.com	Chicago	2025-11-26 11:58:23	2025-11-26 11:58:23
16	Sophia	Davis	Female	1995-04-04	USA	P10000004	\N	15500000004	sophia.davis@example.com	Houston	2025-11-26 11:58:23	2025-11-26 11:58:23
17	David	Miller	Male	1985-05-05	USA	P10000005	\N	15500000005	david.miller@example.com	Phoenix	2025-11-26 11:58:23	2025-11-26 11:58:23
18	John	Smith	Male	1990-01-01	USA	P10000001	\N	15500000001	john.smith@example.com	New York	2025-11-26 11:58:30	2025-11-26 11:58:30
19	Emma	Johnson	Female	1992-02-02	USA	P10000002	\N	15500000002	emma.johnson@example.com	Los Angeles	2025-11-26 11:58:30	2025-11-26 11:58:30
20	Michael	Brown	Male	1988-03-03	USA	P10000003	\N	15500000003	michael.brown@example.com	Chicago	2025-11-26 11:58:30	2025-11-26 11:58:30
21	Sophia	Davis	Female	1995-04-04	USA	P10000004	\N	15500000004	sophia.davis@example.com	Houston	2025-11-26 11:58:30	2025-11-26 11:58:30
22	David	Miller	Male	1985-05-05	USA	P10000005	\N	15500000005	david.miller@example.com	Phoenix	2025-11-26 11:58:30	2025-11-26 11:58:30
23	Alan	Cooper	Male	1990-01-01	USA	P900001	123456199001010011	12300000001	alan.cooper@example.com	New York	2025-11-26 12:06:53	2025-11-26 12:06:53
24	Bella	Adams	Female	1992-02-02	USA	P900002	987654199202020022	98700000002	bella.adams@example.com	Los Angeles	2025-11-26 12:06:53	2025-11-26 12:06:53
25	Chris	Baker	Male	1985-03-03	USA	P900003	555666198503030033	55500000003	chris.baker@example.com	Chicago	2025-11-26 12:06:53	2025-11-26 12:06:53
26	Emma	Wilson	Female	1990-04-12	USA	P800001	\N	15511110001	emma.wilson@example.com	New York	2025-11-26 12:09:08	2025-11-26 12:09:08
27	Liam	Taylor	Male	1988-07-22	Canada	P800002	\N	15511110002	liam.taylor@example.com	Toronto	2025-11-26 12:09:08	2025-11-26 12:09:08
28	Sophia	Anderson	Female	1992-09-18	UK	P800003	\N	15511110003	sophia.anderson@example.com	London	2025-11-26 12:09:08	2025-11-26 12:09:08
29	Emma	Wilson	Female	1990-04-12	USA	P800001	\N	15511110001	emma.wilson@example.com	New York	2025-11-26 12:11:37	2025-11-26 12:11:37
30	Liam	Taylor	Male	1988-07-22	Canada	P800002	\N	15511110002	liam.taylor@example.com	Toronto	2025-11-26 12:11:37	2025-11-26 12:11:37
31	Sophia	Anderson	Female	1992-09-18	UK	P800003	\N	15511110003	sophia.anderson@example.com	London	2025-11-26 12:11:37	2025-11-26 12:11:37
32	Emma	Wilson	Female	1990-04-12	USA	P800001	\N	15511110001	emma.wilson@example.com	New York	2025-11-26 12:13:16	2025-11-26 12:13:16
33	Liam	Taylor	Male	1988-07-22	Canada	P800002	\N	15511110002	liam.taylor@example.com	Toronto	2025-11-26 12:13:16	2025-11-26 12:13:16
34	Sophia	Anderson	Female	1992-09-18	UK	P800003	\N	15511110003	sophia.anderson@example.com	London	2025-11-26 12:13:16	2025-11-26 12:13:16
35	John	Smith	Male	1950-03-15	USA	P1234567	500000195003150011	13855550001	john.smith@example.com	New York, USA	2025-11-26 12:31:15	2025-11-26 12:31:15
36	Mary	Johnson	Female	1958-07-22	UK	P9876543	500000195807220022	13855550002	mary.johnson@example.com	London, UK	2025-11-26 12:31:15	2025-11-26 12:31:15
37	Robert	Brown	Male	1945-11-10	Canada	P1122334	500000194511100033	13855550003	robert.brown@example.com	Toronto, Canada	2025-11-26 12:31:15	2025-11-26 12:31:15
38	Alice	Green	Female	1990-01-10	USA	US1000001	\N	15500000020	alice.green@example.com	New York, USA	2025-11-26 12:35:02	2025-11-26 12:35:02
39	Brian	White	Male	1985-05-20	USA	US1000002	\N	15500000021	brian.white@example.com	Los Angeles, USA	2025-11-26 12:35:02	2025-11-26 12:35:02
40	Chen	Wang	Male	1992-03-15	China	CN1000003	\N	15500000022	chen.wang@example.com	Beijing, China	2025-11-26 12:35:02	2025-11-26 12:35:02
41	Diana	Brown	Female	1988-07-08	UK	UK1000004	\N	15500000023	diana.brown@example.com	London, UK	2025-11-26 12:35:02	2025-11-26 12:35:02
42	Ethan	Taylor	Male	1995-09-30	China	CN1000005	\N	15500000024	ethan.taylor@example.com	Shanghai, China	2025-11-26 12:35:02	2025-11-26 12:35:02
\.


--
-- Data for Name: station; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.station (station_id, station_name, station_code, city, province, country, latitude, longitude, address, contact_number, platform_count, station_status, created_at, updated_at) FROM stdin;
1	北京南站	BJN	北京	北京	中国	39.865042	116.378837	北京市丰台区	010-12345678	10	运营中	2025-01-23 22:18:17	2025-01-23 22:18:17
2	上海虹桥站	SHQ	上海	上海	中国	31.194355	121.319809	上海市闵行区	021-87654321	15	运营中	2025-01-23 22:18:17	2025-01-23 22:18:17
3	广州站	GZ	广州	广东	中国	23.148536	113.259294	广州市越秀区	020-12345678	8	运营中	2025-01-23 22:18:17	2025-01-23 22:18:17
4	成都东站	CDD	成都	四川	中国	30.631478	104.140205	成都市成华区	028-87654321	12	运营中	2025-01-23 22:18:17	2025-01-23 22:18:17
5	西安站	XA	西安	陕西	中国	34.278739	108.956856	西安市新城区	029-12345678	9	运营中	2025-01-23 22:18:17	2025-01-23 22:18:17
9	Central City Station	CCS	New York	New York	USA	40.712776	-74.005974	New York Central District	13800000001	8	Operating	2025-11-26 12:08:42	2025-11-26 12:08:42
10	Central East Station	CES	Boston	Massachusetts	USA	42.360082	-71.058880	Boston Central Area	13800000002	6	Operating	2025-11-26 12:08:42	2025-11-26 12:08:42
11	Central West Station	CWS	Chicago	Illinois	USA	41.878113	-87.629799	Chicago Central Zone	13800000003	7	Operating	2025-11-26 12:08:42	2025-11-26 12:08:42
\.


--
-- Data for Name: ticket; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket (ticket_id, train_id, passenger_id, departure_station_id, arrival_station_id, seat_number, ticket_price, ticket_status, booking_time, departure_time, arrival_time, payment_method, payment_status, created_at, updated_at) FROM stdin;
1	1	1	1	2	A01	553.50	Booked	2023-09-25 10:00:00	2023-10-01 08:00:00	2023-10-01 12:30:00	支付宝	Paid	2025-01-23 22:18:30	2025-01-23 22:18:30
2	2	2	3	4	B12	120.00	Booked	2023-09-26 11:00:00	2023-10-02 09:00:00	2023-10-02 11:30:00	微信支付	Paid	2025-01-23 22:18:30	2025-01-23 22:18:30
3	3	3	5	1	C05	200.00	Cancelled	2023-09-27 12:00:00	2023-10-03 10:00:00	2023-10-03 12:00:00	信用卡	Failed	2025-01-23 22:18:30	2025-01-23 22:18:30
4	4	4	2	5	D08	300.00	Used	2023-09-28 13:00:00	2023-10-04 14:00:00	2023-10-04 20:00:00	支付宝	Paid	2025-01-23 22:18:30	2025-01-23 22:18:30
5	5	5	4	3	E10	80.00	Booked	2023-09-29 14:00:00	2023-10-05 16:00:00	2023-10-05 17:30:00	微信支付	Pending	2025-01-23 22:18:30	2025-01-23 22:18:30
14	1	1	1	2	A01	500.00	Booked	2025-11-26 00:12:28	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 00:12:28	2025-11-26 00:12:28
15	1	2	1	2	A02	500.00	Booked	2025-11-26 00:12:28	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 00:12:28	2025-11-26 00:12:28
16	1	3	1	2	A03	500.00	Booked	2025-11-26 00:12:28	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 00:12:28	2025-11-26 00:12:28
17	1	4	1	2	A04	500.00	Booked	2025-11-26 00:12:28	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 00:12:28	2025-11-26 00:12:28
18	1	5	1	2	A05	500.00	Booked	2025-11-26 00:12:28	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 00:12:28	2025-11-26 00:12:28
19	1	1	1	2	A01	500.00	Booked	2023-10-01 10:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	支付宝	Paid	2025-11-26 11:51:39	2025-11-26 11:51:39
20	1	2	1	2	A02	500.00	Booked	2023-10-01 11:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	微信支付	Paid	2025-11-26 11:51:39	2025-11-26 11:51:39
21	1	3	1	2	A03	500.00	Booked	2023-10-01 12:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	信用卡	Paid	2025-11-26 11:51:39	2025-11-26 11:51:39
22	1	1	1	2	A01	500.00	Booked	2023-10-01 10:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	ailpay	Paid	2025-11-26 11:52:04	2025-11-26 11:52:04
23	1	2	1	2	A02	500.00	Booked	2023-10-01 11:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	wechat	Paid	2025-11-26 11:52:04	2025-11-26 11:52:04
24	1	3	1	2	A03	500.00	Booked	2023-10-01 12:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	visa	Paid	2025-11-26 11:52:04	2025-11-26 11:52:04
35	1	1	1	2	A01	500.00	Booked	2025-11-26 11:59:56	2025-11-26 08:00:00	2025-11-26 12:30:00	Online Payment	Paid	2025-11-26 11:59:56	2025-11-26 11:59:56
36	1	2	1	2	A02	500.00	Booked	2025-11-26 11:59:56	2025-11-26 08:00:00	2025-11-26 12:30:00	Online Payment	Paid	2025-11-26 11:59:56	2025-11-26 11:59:56
37	1	3	1	2	A03	500.00	Booked	2025-11-26 11:59:56	2025-11-26 08:00:00	2025-11-26 12:30:00	Online Payment	Paid	2025-11-26 11:59:56	2025-11-26 11:59:56
38	1	4	1	2	A04	500.00	Booked	2025-11-26 11:59:56	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 11:59:56	2025-11-26 11:59:56
39	1	5	1	2	A05	500.00	Booked	2025-11-26 11:59:56	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 11:59:56	2025-11-26 11:59:56
40	1	1	1	2	A11	500.00	Booked	2023-10-01 10:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:01:54	2025-11-26 12:01:54
41	1	2	1	2	A12	500.00	Booked	2023-10-01 10:05:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:01:54	2025-11-26 12:01:54
42	1	3	1	2	A13	500.00	Booked	2023-10-01 10:10:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Cash	Paid	2025-11-26 12:01:54	2025-11-26 12:01:54
43	1	4	1	2	A14	500.00	Booked	2023-10-01 10:15:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Cash	Paid	2025-11-26 12:01:54	2025-11-26 12:01:54
44	1	5	1	2	A15	500.00	Booked	2023-10-01 10:20:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:01:54	2025-11-26 12:01:54
45	1	1	1	2	B01	500.00	Booked	2025-11-26 12:04:16	2025-11-26 08:00:00	2025-11-26 12:30:00	Online Payment	Paid	2025-11-26 12:04:16	2025-11-26 12:04:16
46	1	2	1	2	B02	500.00	Booked	2025-11-26 12:04:16	2025-11-26 08:00:00	2025-11-26 12:30:00	Online Payment	Paid	2025-11-26 12:04:16	2025-11-26 12:04:16
47	1	3	1	2	B03	500.00	Booked	2025-11-26 12:04:16	2025-11-26 08:00:00	2025-11-26 12:30:00	Online Payment	Paid	2025-11-26 12:04:16	2025-11-26 12:04:16
48	1	4	1	2	B04	500.00	Booked	2025-11-26 12:04:16	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 12:04:16	2025-11-26 12:04:16
49	1	5	1	2	B05	500.00	Booked	2025-11-26 12:04:16	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 12:04:16	2025-11-26 12:04:16
50	1	1	1	2	C01	500.00	Booked	2023-10-01 10:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:04:53	2025-11-26 12:04:53
51	1	2	1	2	C02	500.00	Booked	2023-10-01 10:05:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:04:53	2025-11-26 12:04:53
52	1	3	1	2	C03	500.00	Booked	2023-10-01 10:10:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Credit Card	Paid	2025-11-26 12:04:53	2025-11-26 12:04:53
53	1	1	1	2	D01	500.00	Booked	2025-11-26 12:05:37	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 12:05:37	2025-11-26 12:05:37
54	1	2	1	2	D02	500.00	Booked	2025-11-26 12:05:37	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 12:05:37	2025-11-26 12:05:37
55	1	3	1	2	D03	500.00	Booked	2025-11-26 12:05:37	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 12:05:37	2025-11-26 12:05:37
56	1	4	1	2	D04	500.00	Booked	2025-11-26 12:05:37	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 12:05:37	2025-11-26 12:05:37
57	1	5	1	2	D05	500.00	Booked	2025-11-26 12:05:37	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 12:05:37	2025-11-26 12:05:37
58	1	1	1	2	E01	500.00	Booked	2023-10-01 10:00:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:06:26	2025-11-26 12:06:26
59	1	2	1	2	E02	500.00	Booked	2023-10-01 10:05:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Online Payment	Paid	2025-11-26 12:06:26	2025-11-26 12:06:26
60	1	3	1	2	E03	500.00	Booked	2023-10-01 10:10:00	2023-10-10 10:00:00	2023-10-10 14:30:00	Cash	Paid	2025-11-26 12:06:26	2025-11-26 12:06:26
70	1	6	1	2	F01	200.00	Booked	2025-11-26 12:16:16	2025-11-26 08:00:00	2025-11-26 10:00:00	Online Payment	Paid	2025-11-26 12:16:16	2025-11-26 12:16:16
71	1	7	2	3	F02	150.00	Booked	2025-11-26 12:16:16	2025-11-26 09:00:00	2025-11-26 11:30:00	Online Payment	Paid	2025-11-26 12:16:16	2025-11-26 12:16:16
72	1	8	3	4	F03	180.00	Booked	2025-11-26 12:16:16	2025-11-26 07:30:00	2025-11-26 10:30:00	Cash	Paid	2025-11-26 12:16:16	2025-11-26 12:16:16
73	1	1	3	3	G01	50.00	Booked	2025-11-26 12:17:38	2025-11-26 08:00:00	2025-11-26 09:30:00	Online Payment	Paid	2025-11-26 12:17:38	2025-11-26 12:17:38
74	1	2	3	3	G02	75.00	Booked	2025-11-26 12:17:38	2025-11-26 10:00:00	2025-11-26 11:30:00	Cash	Paid	2025-11-26 12:17:38	2025-11-26 12:17:38
75	1	3	3	3	G03	150.00	Booked	2025-11-26 12:17:38	2025-11-26 12:00:00	2025-11-26 13:30:00	Online Payment	Paid	2025-11-26 12:17:38	2025-11-26 12:17:38
76	1	1	1	1	H01	60.00	Booked	2025-11-26 12:19:55	2025-11-26 08:00:00	2025-11-26 09:00:00	Online Payment	Paid	2025-11-26 12:19:55	2025-11-26 12:19:55
77	1	2	2	2	H02	80.00	Booked	2025-11-26 12:19:55	2025-11-26 10:00:00	2025-11-26 11:00:00	Cash	Paid	2025-11-26 12:19:55	2025-11-26 12:19:55
78	1	3	3	3	H03	120.00	Booked	2025-11-26 12:19:55	2025-11-26 12:00:00	2025-11-26 13:30:00	Online Payment	Paid	2025-11-26 12:19:55	2025-11-26 12:19:55
79	1	1	1	2	N01	300.00	Booked	2025-11-26 12:21:12	2025-11-26 08:00:00	2025-11-26 12:00:00	Online Payment	Paid	2025-11-26 12:21:12	2025-11-26 12:21:12
80	1	2	1	2	N02	300.00	Booked	2025-11-26 12:21:12	2025-11-26 09:00:00	2025-11-26 13:00:00	Online Payment	Paid	2025-11-26 12:21:12	2025-11-26 12:21:12
81	1	3	1	2	N03	300.00	Booked	2025-11-26 12:21:12	2025-11-26 10:00:00	2025-11-26 14:00:00	Cash	Paid	2025-11-26 12:21:12	2025-11-26 12:21:12
82	1	4	1	2	N04	300.00	Booked	2025-11-26 12:21:12	2025-11-26 11:00:00	2025-11-26 15:00:00	Cash	Paid	2025-11-26 12:21:12	2025-11-26 12:21:12
83	1	5	1	2	N05	300.00	Booked	2025-11-26 12:21:12	2025-11-26 12:00:00	2025-11-26 16:00:00	Online Payment	Paid	2025-11-26 12:21:12	2025-11-26 12:21:12
84	1	1	1	2	000001	500.00	Booked	2025-11-26 12:23:39	2025-11-26 08:00:00	2025-11-26 12:00:00	Online	Paid	2025-11-26 12:23:39	2025-11-26 12:23:39
85	1	2	1	2	000002	500.00	Booked	2025-11-26 12:23:39	2025-11-26 08:05:00	2025-11-26 12:05:00	Online	Paid	2025-11-26 12:23:39	2025-11-26 12:23:39
86	1	3	1	2	000003	500.00	Booked	2025-11-26 12:23:39	2025-11-26 08:10:00	2025-11-26 12:10:00	Cash	Paid	2025-11-26 12:23:39	2025-11-26 12:23:39
87	1	1	1	2	X30	260.00	Cancelled	2025-11-26 12:26:05	2025-11-26 08:00:00	2025-11-26 10:00:00	Online	Failed	2025-11-26 12:26:05	2025-11-26 12:26:05
88	1	2	1	2	X25	240.00	Cancelled	2025-11-26 12:26:05	2025-11-26 09:00:00	2025-11-26 11:00:00	Cash	Failed	2025-11-26 12:26:05	2025-11-26 12:26:05
89	1	3	1	2	X10	180.00	Cancelled	2025-11-26 12:26:05	2025-11-26 07:30:00	2025-11-26 09:30:00	Online	Failed	2025-11-26 12:26:05	2025-11-26 12:26:05
90	1	1	1	2	U01	500.00	Used	2025-11-26 12:26:52	2025-11-26 08:00:00	2025-11-26 12:00:00	Online	Paid	2025-11-26 12:26:52	2025-11-26 12:26:52
91	1	2	1	2	U02	500.00	Used	2025-11-26 12:26:52	2025-11-26 08:10:00	2025-11-26 12:10:00	Cash	Paid	2025-11-26 12:26:52	2025-11-26 12:26:52
92	1	3	1	2	U03	500.00	Used	2025-11-26 12:26:52	2025-11-26 08:20:00	2025-11-26 12:20:00	Online	Paid	2025-11-26 12:26:52	2025-11-26 12:26:52
93	1	1	1	2	C01	200.00	Cancelled	2025-11-20 08:00:00	2025-11-26 08:00:00	2025-11-26 10:00:00	Online	Failed	2025-11-26 12:27:28	2025-11-26 12:27:28
94	1	2	1	2	C02	220.00	Cancelled	2025-11-21 09:15:00	2025-11-26 09:00:00	2025-11-26 11:30:00	Cash	Failed	2025-11-26 12:27:28	2025-11-26 12:27:28
95	1	3	1	2	C03	180.00	Cancelled	2025-11-22 07:45:00	2025-11-26 07:30:00	2025-11-26 10:30:00	Online	Failed	2025-11-26 12:27:28	2025-11-26 12:27:28
96	1	1	1	2	B001	300.00	Booked	2025-11-20 08:00:00	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 12:28:01	2025-11-26 12:28:01
97	1	2	1	2	B001	300.00	Booked	2025-11-20 08:05:00	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 12:28:01	2025-11-26 12:28:01
98	1	3	1	2	B002	300.00	Booked	2025-11-20 09:10:00	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 12:28:01	2025-11-26 12:28:01
99	1	4	1	2	B002	300.00	Booked	2025-11-20 09:25:00	2025-11-26 08:00:00	2025-11-26 12:30:00	Online	Paid	2025-11-26 12:28:01	2025-11-26 12:28:01
100	1	5	1	2	B003	300.00	Booked	2025-11-20 10:00:00	2025-11-26 08:00:00	2025-11-26 12:30:00	Cash	Paid	2025-11-26 12:28:01	2025-11-26 12:28:01
101	1	1	1	2	CX01	220.00	Cancelled	2025-11-18 09:00:00	2025-11-26 06:00:00	2025-11-26 10:00:00	Online	Failed	2025-11-26 12:28:33	2025-11-26 12:28:33
102	1	2	1	2	CX02	250.00	Cancelled	2025-11-18 10:00:00	2025-11-26 07:00:00	2025-11-26 11:00:00	Cash	Failed	2025-11-26 12:28:33	2025-11-26 12:28:33
103	1	3	1	2	CX03	200.00	Cancelled	2025-11-18 11:00:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Online	Failed	2025-11-26 12:28:33	2025-11-26 12:28:33
104	1	1	1	2	U10	300.00	Used	2025-11-15 08:00:00	2025-11-26 06:00:00	2025-11-26 08:00:00	Online	Paid	2025-11-26 12:29:24	2025-11-26 12:29:24
105	1	2	1	2	U11	320.00	Used	2025-11-15 09:00:00	2025-11-26 06:30:00	2025-11-26 08:30:00	Cash	Paid	2025-11-26 12:29:24	2025-11-26 12:29:24
106	1	3	1	2	U12	310.00	Used	2025-11-15 10:00:00	2025-11-26 07:00:00	2025-11-26 09:30:00	Online	Paid	2025-11-26 12:29:24	2025-11-26 12:29:24
107	1	4	1	2	U13	330.00	Used	2025-11-15 11:00:00	2025-11-26 07:30:00	2025-11-26 10:00:00	Online	Paid	2025-11-26 12:29:24	2025-11-26 12:29:24
108	1	5	1	2	U14	295.00	Used	2025-11-15 12:00:00	2025-11-26 08:00:00	2025-11-26 11:00:00	Cash	Paid	2025-11-26 12:29:24	2025-11-26 12:29:24
109	1	1	1	2	CC01	350.00	Booked	2025-11-10 08:00:00	2025-11-26 06:00:00	2025-11-26 10:00:00	Credit Card	Paid	2025-11-26 12:29:54	2025-11-26 12:29:54
110	1	2	1	2	CC02	360.00	Booked	2025-11-11 09:00:00	2025-11-26 07:00:00	2025-11-26 11:00:00	Credit Card	Paid	2025-11-26 12:29:54	2025-11-26 12:29:54
111	1	3	1	2	CC03	340.00	Booked	2025-11-12 10:00:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Credit Card	Paid	2025-11-26 12:29:54	2025-11-26 12:29:54
112	1	4	1	2	F100	480.00	Booked	2025-11-14 08:00:00	2025-11-26 06:00:00	2025-11-26 10:00:00	Online	Failed	2025-11-26 12:30:38	2025-11-26 12:30:38
113	1	5	1	2	F101	450.00	Booked	2025-11-14 09:00:00	2025-11-26 07:00:00	2025-11-26 11:00:00	Cash	Failed	2025-11-26 12:30:38	2025-11-26 12:30:38
114	1	3	1	2	F102	420.00	Booked	2025-11-14 10:00:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Credit Card	Failed	2025-11-26 12:30:38	2025-11-26 12:30:38
115	1	20	1	2	S001	500.00	Booked	2025-11-20 08:00:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Online	Paid	2025-11-26 12:34:32	2025-11-26 12:34:32
116	1	21	1	2	S002	520.00	Booked	2025-11-20 08:10:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Credit Card	Paid	2025-11-26 12:34:32	2025-11-26 12:34:32
117	1	22	1	2	S003	480.00	Booked	2025-11-20 08:20:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Cash	Paid	2025-11-26 12:34:32	2025-11-26 12:34:32
118	1	23	1	2	S004	550.00	Booked	2025-11-20 08:30:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Online	Paid	2025-11-26 12:34:32	2025-11-26 12:34:32
119	1	24	1	2	S005	510.00	Booked	2025-11-20 08:40:00	2025-11-26 08:00:00	2025-11-26 12:00:00	Online	Paid	2025-11-26 12:34:32	2025-11-26 12:34:32
120	1	1	1	2	FST01	850.00	Used	2023-09-20 10:00:00	2023-10-01 08:00:00	2023-10-01 12:28:00	Credit Card	Paid	2025-11-26 13:23:38	2025-11-26 13:23:38
121	1	2	1	2	SEC15	553.50	Used	2023-09-21 11:00:00	2023-10-01 08:00:00	2023-10-01 12:35:00	Cash	Paid	2025-11-26 13:23:38	2025-11-26 13:23:38
122	1	3	1	2	FST08	850.00	Used	2023-09-22 12:20:00	2023-10-01 08:00:00	2023-10-01 12:40:00	Credit Card	Paid	2025-11-26 13:23:38	2025-11-26 13:23:38
123	1	4	1	2	SEC22	553.50	Used	2023-09-23 14:10:00	2023-10-01 08:00:00	2023-10-01 12:33:00	Alipay	Paid	2025-11-26 13:23:38	2025-11-26 13:23:38
124	1	5	1	2	BUS01	1200.00	Used	2023-09-24 16:00:00	2023-10-01 08:00:00	2023-10-01 12:31:00	WeChat Pay	Paid	2025-11-26 13:23:38	2025-11-26 13:23:38
\.


--
-- Data for Name: train; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.train (train_id, train_number, train_name, train_type, departure_station, arrival_station, departure_time, arrival_time, total_seats, available_seats, train_status, operator, created_at, updated_at) FROM stdin;
1	G101	复兴号	High-speed	Beijing South Station	Shanghai Hongqiao Station	2023-10-01 08:00:00	2023-10-01 12:30:00	1000	0	Running	China Railway	2025-01-23 22:18:11	2025-11-26 13:20:00
2	K123	和谐号	普快	广州站	深圳站	2023-10-02 09:00:00	2023-10-02 11:30:00	1200	1000	运行中	广铁集团	2025-01-23 22:18:11	2025-01-23 22:18:11
3	D456	动车组	动车	成都东站	重庆北站	2023-10-03 10:00:00	2023-10-03 12:00:00	600	550	运行中	成都铁路局	2025-01-23 22:18:11	2025-01-23 22:18:11
4	Z789	直达特快	特快	西安站	兰州站	2023-10-04 14:00:00	2023-10-04 20:00:00	800	700	运行中	西安铁路局	2025-01-23 22:18:11	2025-01-23 22:18:11
5	C202	城际列车	城际	杭州东站	宁波站	2023-10-05 16:00:00	2023-10-05 17:30:00	400	350	运行中	上海铁路局	2025-01-23 22:18:11	2025-01-23 22:18:11
9	T6001	Average Speed Test	High-speed	1	2	2025-11-26 08:00:00	2025-11-26 12:00:00	500	480	Operating	China Railway	2025-11-26 12:20:34	2025-11-26 12:20:34
10	HS101	High Speed 101	高铁	1	2	2023-10-01 08:00:00	2023-10-01 12:30:00	500	450	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
11	HS102	High Speed 102	高铁	1	2	2023-10-01 08:30:00	2023-10-01 13:00:00	500	460	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
12	HS103	High Speed 103	高铁	1	2	2023-10-01 09:00:00	2023-10-01 13:30:00	500	470	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
13	HS104	High Speed 104	高铁	1	2	2023-10-01 09:30:00	2023-10-01 14:00:00	500	480	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
14	HS105	High Speed 105	高铁	1	2	2023-10-01 10:00:00	2023-10-01 14:30:00	500	490	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
15	HS106	High Speed 106	高铁	1	2	2023-10-01 10:30:00	2023-10-01 15:00:00	500	495	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
16	HS107	High Speed 107	高铁	1	2	2023-10-01 11:00:00	2023-10-01 15:30:00	500	498	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
17	HS108	High Speed 108	高铁	1	2	2023-10-01 11:30:00	2023-10-01 16:00:00	500	499	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
18	HS109	High Speed 109	高铁	1	2	2023-10-01 12:00:00	2023-10-01 16:30:00	500	480	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
19	HS110	High Speed 110	高铁	1	2	2023-10-01 12:30:00	2023-10-01 17:00:00	500	470	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
20	HS111	High Speed 111	高铁	1	2	2023-10-01 13:00:00	2023-10-01 17:30:00	500	460	Running	China Railway	2025-11-26 12:37:21	2025-11-26 12:37:21
21	HSLOAD001	High Speed Load Test	High-speed	Beijing South Station	Shanghai Hongqiao Station	2023-10-01 08:00:00	2023-10-01 12:30:00	1000	0	Running	China Railway	2025-11-26 12:38:29	2025-11-26 12:38:29
22	HS9001	HighSpeed Alpha	High-speed	1	2	2025-11-26 08:00:00	2025-11-26 12:00:00	1000	50	Running	China Railway	2025-11-26 13:18:32	2025-11-26 13:18:32
23	HS9002	HighSpeed Beta	High-speed	2	3	2025-11-26 09:00:00	2025-11-26 13:00:00	800	30	Running	China Railway	2025-11-26 13:18:32	2025-11-26 13:18:32
24	HS9003	HighSpeed Gamma	High-speed	3	4	2025-11-26 10:00:00	2025-11-26 14:00:00	600	20	Running	China Railway	2025-11-26 13:18:32	2025-11-26 13:18:32
25	HS9004	HighSpeed Delta	High-speed	4	5	2025-11-26 11:00:00	2025-11-26 15:00:00	500	40	Running	China Railway	2025-11-26 13:18:32	2025-11-26 13:18:32
26	CR001	China High Speed A	High-speed	1	2	2025-12-01 08:00:00	2025-12-01 12:00:00	800	200	运行	China Railway	2025-11-26 13:21:55	2025-11-26 13:21:55
27	CR002	China High Speed B	High-speed	2	3	2025-12-01 09:00:00	2025-12-01 13:00:00	600	150	运行	China Railway	2025-11-26 13:21:55	2025-11-26 13:21:55
28	CR003	China High Speed C	High-speed	3	4	2025-12-01 10:00:00	2025-12-01 14:00:00	700	100	运行	China Railway	2025-11-26 13:21:55	2025-11-26 13:21:55
\.


--
-- Name: passenger passenger_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.passenger
    ADD CONSTRAINT passenger_pkey PRIMARY KEY (passenger_id);


--
-- Name: station station_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_pkey PRIMARY KEY (station_id);


--
-- Name: ticket ticket_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket
    ADD CONSTRAINT ticket_pkey PRIMARY KEY (ticket_id);


--
-- Name: train train_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.train
    ADD CONSTRAINT train_pkey PRIMARY KEY (train_id);


--
-- PostgreSQL database dump complete
--

