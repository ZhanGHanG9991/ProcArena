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
-- Name: crew; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.crew (
    crew_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    gender text NOT NULL,
    date_of_birth date NOT NULL,
    nationality character varying(100) NOT NULL,
    passport_number character varying(50) NOT NULL,
    ranks character varying(50) NOT NULL,
    license_number character varying(50) NOT NULL,
    experience_years integer NOT NULL,
    contact_number character varying(20) NOT NULL,
    email character varying(100),
    address character varying(255) NOT NULL,
    ship_id integer,
    status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.crew OWNER TO postgres;

--
-- Name: port; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.port (
    port_id integer NOT NULL,
    port_name character varying(100) NOT NULL,
    country character varying(100) NOT NULL,
    city character varying(100) NOT NULL,
    latitude numeric(9,6) NOT NULL,
    longitude numeric(9,6) NOT NULL,
    port_type text NOT NULL,
    berth_capacity integer NOT NULL,
    max_draft numeric(10,2) NOT NULL,
    contact_number character varying(20) NOT NULL,
    email character varying(100),
    website character varying(255),
    status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.port OWNER TO postgres;

--
-- Name: ship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ship (
    ship_id integer NOT NULL,
    ship_name character varying(100) NOT NULL,
    ship_type character varying(50) NOT NULL,
    imo_number character varying(20) NOT NULL,
    flag_country character varying(100) NOT NULL,
    build_date date NOT NULL,
    gross_tonnage numeric(10,2) NOT NULL,
    net_tonnage numeric(10,2) NOT NULL,
    length numeric(10,2) NOT NULL,
    width numeric(10,2) NOT NULL,
    draft numeric(10,2) NOT NULL,
    engine_power numeric(10,2) NOT NULL,
    max_speed numeric(10,2) NOT NULL,
    crew_capacity integer NOT NULL,
    passenger_capacity integer,
    status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.ship OWNER TO postgres;

--
-- Name: voyage_plan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.voyage_plan (
    voyage_id integer NOT NULL,
    ship_id integer NOT NULL,
    departure_port_id integer NOT NULL,
    arrival_port_id integer NOT NULL,
    departure_time timestamp without time zone NOT NULL,
    arrival_time timestamp without time zone NOT NULL,
    cargo_type character varying(100),
    cargo_weight numeric(10,2),
    passenger_count integer,
    voyage_status text NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.voyage_plan OWNER TO postgres;

--
-- Data for Name: crew; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.crew (crew_id, first_name, last_name, gender, date_of_birth, nationality, passport_number, ranks, license_number, experience_years, contact_number, email, address, ship_id, status, created_at, updated_at) FROM stdin;
1	John	Smith	Male	1980-05-15	United States	US12345678	Captain	CAP123456	20	+1-555-1234567	john.smith@example.com	123 Main St, New York, USA	1	Active	2025-01-23 22:33:13	2025-01-23 22:33:13
2	Maria	Garcia	Female	1985-08-20	Spain	ES87654321	First Officer	FO123456	15	+34-555-987654	maria.garcia@example.com	456 Calle Mayor, Madrid, Spain	2	Active	2025-01-23 22:33:13	2025-01-23 22:33:13
3	Li	Wei	Male	1990-03-10	China	CN12345678	Chief Engineer	CE123456	10	+86-13800138000	li.wei@example.com	789 Beijing Road, Shanghai, China	3	Active	2025-01-23 22:33:13	2025-01-23 22:33:13
4	Anna	Müller	Female	1988-11-25	Germany	DE98765432	Second Officer	SO123456	8	+49-555-123456	anna.muller@example.com	101 Berliner Str, Berlin, Germany	4	Active	2025-01-23 22:33:13	2025-01-23 22:33:13
5	James	Brown	Male	1995-07-05	United Kingdom	GB12345678	Deck Cadet	DC123456	3	+44-555-123456	james.brown@example.com	202 Oxford St, London, UK	5	On Leave	2025-01-23 22:33:13	2025-01-23 22:33:13
10	David	Walker	Male	1985-04-15	Canada	CA12345678	Able Seaman	AS123456	10	+1-555-7778888	david.walker@example.com	500 Ocean Ave, Vancouver, Canada	9999	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
200	Alice	Morgan	Female	1987-03-15	United Kingdom	UK20000001	Captain	CAP200001	15	+44-20-7000001	alice.morgan@example.com\r\n	1 Harbor St, London, UK	99901	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
201	Brian	Lopez	Male	1990-07-21	Spain	ES20000002	First Mate	FM200002	10	+34-91-7000002	brian.lopez@example.com\r\n	2 Dock Rd, Madrid, Spain	99902	Active	2025-02-01 12:05:00	2025-02-01 12:05:00
202	Chen	Hao	Male	1985-11-30	China	CN20000003	Engineer	ENG200003	12	+86-21-7000003	chen.hao@example.com\r\n	3 Port Ave, Shanghai, China	99903	Active	2025-02-01 12:10:00	2025-02-01 12:10:00
\.


--
-- Data for Name: port; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.port (port_id, port_name, country, city, latitude, longitude, port_type, berth_capacity, max_draft, contact_number, email, website, status, created_at, updated_at) FROM stdin;
1	Port of Shanghai	China	Shanghai	31.230416	121.473701	Commercial	200	15.00	+86-21-12345678	info@shanghaiport.com	https://www.shanghaiport.com	Operational	2025-01-23 22:33:28	2025-01-23 22:33:28
2	Port of Rotterdam	Netherlands	Rotterdam	51.922500	4.479167	Commercial	150	24.00	+31-10-1234567	info@rotterdamport.com	https://www.rotterdamport.com	Operational	2025-01-23 22:33:28	2025-01-23 22:33:28
3	Port of Singapore	Singapore	Singapore	1.290270	103.851959	Commercial	250	18.00	+65-12345678	info@singaporeport.com	https://www.singaporeport.com	Operational	2025-01-23 22:33:28	2025-01-23 22:33:28
4	Port of Los Angeles	United States	Los Angeles	33.716677	-118.272369	Commercial	100	16.00	+1-555-1234567	info@laport.com	https://www.laport.com	Operational	2025-01-23 22:33:28	2025-01-23 22:33:28
5	Port of Sydney	Australia	Sydney	-33.858667	151.214000	Recreational	50	12.00	+61-2-12345678	info@sydneyport.com	https://www.sydneyport.com	Operational	2025-01-23 22:33:28	2025-01-23 22:33:28
11	Port of Global Hub	United Arab Emirates	Dubai	25.255000	55.308000	Commercial	120	18.00	+971-4-0000001	info@globalhubport.ae\r\n	https://www.globalhubport.ae\r\n	Operational	2025-02-01 15:00:00	2025-02-01 15:00:00
12	Port of Global Hub	United Arab Emirates	Dubai	25.255000	55.308000	Commercial	120	18.00	+971-4-0000001	info@globalhubport.ae\r\n	https://www.globalhubport.ae\r\n	Operational	2025-02-01 15:00:00	2025-02-01 15:00:00
200	Port of Valencia	Spain	Valencia	39.469750	-0.377390	Commercial	80	16.00	+34-96-7000001	info@valenciaport.com\r\n	https://www.valenciaport.com\r\n	Operational	2025-02-01 12:15:00	2025-02-01 12:15:00
201	Port of Honolulu	United States	Honolulu	21.306944	-157.858333	Recreational	40	10.50	+1-808-7000002	info@honoluluport.com\r\n	https://www.honoluluport.com\r\n	Operational	2025-02-01 12:20:00	2025-02-01 12:20:00
300	Port of Reykjavik	Iceland	Reykjavik	64.146600	-21.942600	Commercial	20	11.00	+354-555-3000	info@reykjavikport.is\r\n	https://www.reykjavikport.is\r\n	Operational	2025-02-01 13:00:00	2025-02-01 13:00:00
301	Port of Bergen	Norway	Bergen	60.391300	5.322100	Recreational	30	12.50	+47-55-300001	info@bergenport.no\r\n	https://www.bergenport.no\r\n	Operational	2025-02-01 13:05:00	2025-02-01 13:05:00
400	Port of Test Harbor	Testland	Test City	10.000000	20.000000	Commercial	50	15.00	+1-000-0000000	info@testharbor.com	https://www.testharbor.com	Operational	2025-02-01 14:10:00	2025-02-01 14:10:00
500	Port of Deep Harbor	International Waters	Deep Harbor City	0.000000	0.000000	Commercial	100	1000.00	+1-000-0000001	info@deepharborport.com\r\n	https://www.deepharborport.com\r\n	Operational	2025-02-01 15:05:00	2025-02-01 15:05:00
501	Port of Deep Harbor	International Waters	Deep Harbor City	0.000000	0.000000	Commercial	100	1000.00	+1-000-0000001	info@deepharborport.com\r\n	https://www.deepharborport.com\r\n	Operational	2025-02-01 15:05:00	2025-02-01 15:05:00
600	Port of Ultra Deep	International Waters	Deep Ocean City	0.000000	0.000000	Commercial	200	1000.00	+1-000-6000000	info@ultradeepport.com	https://www.ultradeepport.com	Operational	2025-02-02 12:00:00	2025-02-02 12:00:00
\.


--
-- Data for Name: ship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ship (ship_id, ship_name, ship_type, imo_number, flag_country, build_date, gross_tonnage, net_tonnage, length, width, draft, engine_power, max_speed, crew_capacity, passenger_capacity, status, created_at, updated_at) FROM stdin;
1	Ever Given	Container Ship	9811000	Panama	2018-05-25	220940.00	99999.00	399.94	58.80	16.02	59500.00	22.80	25	\N	Active	2025-01-23 22:31:58	2025-01-23 22:31:58
2	Queen Mary 2	Passenger Ship	9241061	Bermuda	2003-12-26	148528.00	76000.00	345.03	41.00	10.00	86400.00	30.00	1253	2620	Active	2025-01-23 22:31:58	2025-01-23 22:31:58
3	Polar Star	Icebreaker	7382902	United States	1976-01-01	13000.00	3900.00	122.00	25.00	9.10	60000.00	18.00	150	\N	Active	2025-01-23 22:31:58	2025-01-23 22:31:58
4	Blue Marlin	Semi-Submersible	9229825	Norway	2000-01-01	76403.00	22832.00	217.00	42.00	13.30	12640.00	14.50	60	\N	Active	2025-01-23 22:31:58	2025-01-23 22:31:58
5	Costa Concordia	Cruise Ship	9320544	Italy	2005-07-02	114147.00	85666.00	290.20	35.50	8.20	75600.00	23.00	1100	3780	Inactive	2025-01-23 22:31:58	2025-01-23 22:31:58
6	Atlantic Voyager	Bulk Carrier	9900001	Liberia	2012-01-01	50000.00	30000.00	250.00	40.00	10.50	20000.00	14.00	30	\N	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
7	Global Titan	Mega Carrier	9900002	Malta	2018-08-08	1000000.00	600000.00	1000.00	200.00	25.00	50000.00	16.00	80	\N	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
10	Atlantic Voyager	Bulk Carrier	9901001	Liberia	2012-01-01	50000.00	30000.00	250.00	40.00	10.50	20000.00	14.00	30	\N	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
11	Global Titan	Mega Carrier	9901002	Malta	2018-08-08	1000000.00	600000.00	1000.00	200.00	25.00	50000.00	16.00	80	\N	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
12	Global Titan	Mega Carrier	9901002	Malta	2018-08-08	1000000.00	600000.00	1000.00	200.00	25.00	50000.00	16.00	80	\N	Active	2025-02-01 12:00:00	2025-02-01 12:00:00
300	Ocean Cargo One	Cargo	9903001	Panama	2015-06-01	50000.00	30000.00	260.00	40.00	11.00	22000.00	15.00	25	\N	Active	2025-02-01 13:10:00	2025-02-01 13:10:00
301	Sea Passenger One	Passenger	9903002	Bahamas	2012-04-10	40000.00	20000.00	220.00	32.00	8.50	25000.00	21.00	900	2500	Active	2025-02-01 13:15:00	2025-02-01 13:15:00
302	North Fishing One	Fishing	9903003	Iceland	2018-09-09	15000.00	7000.00	110.00	20.00	7.00	8000.00	13.00	40	\N	Active	2025-02-01 13:20:00	2025-02-01 13:20:00
303	Guardian Military One	Military	9903004	United States	2020-01-01	60000.00	35000.00	180.00	28.00	9.50	30000.00	24.00	150	\N	Active	2025-02-01 13:25:00	2025-02-01 13:25:00
400	Test Buoyancy	Cargo	9990400	Testland	2015-01-01	50000.00	30000.00	250.00	40.00	10.00	20000.00	15.00	30	\N	Active	2025-02-01 14:15:00	2025-02-01 14:15:00
501	High Load Express	Cargo	9990500	Panama	2016-05-01	50000.00	30000.00	260.00	40.00	11.00	20000.00	10.00	30	\N	Active	2025-02-01 15:10:00	2025-02-01 15:10:00
900	Speed Test Vessel	Cargo	9990900	Panama	2020-01-01	30000.00	15000.00	200.00	32.00	9.00	30000.00	20.00	25	\N	Active	2025-02-01 16:00:00	2025-02-01 16:00:00
7000	Million Cargo Vessel	Cargo	9997000	Panama	2018-06-01	250000.00	120000.00	300.00	45.00	12.00	40000.00	16.00	35	\N	Active	2025-02-02 12:30:00	2025-02-02 12:30:00
9100	Heavy Load Carrier	Cargo	9999100	Liberia	2019-01-01	100000.00	60000.00	250.00	40.00	12.00	20000.00	14.00	30	\N	Active	2025-02-02 10:00:00	2025-02-02 10:00:00
9200	Speed Limit Test	Cargo	9999200	Panama	2020-01-01	30000.00	15000.00	200.00	32.00	9.00	25000.00	1.00	25	\N	Active	2025-02-02 11:00:00	2025-02-02 11:00:00
\.


--
-- Data for Name: voyage_plan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.voyage_plan (voyage_id, ship_id, departure_port_id, arrival_port_id, departure_time, arrival_time, cargo_type, cargo_weight, passenger_count, voyage_status, notes, created_at, updated_at) FROM stdin;
1	1	1	2	2023-10-01 08:00:00	2023-10-15 18:00:00	Containers	50000.00	\N	Scheduled	Regular cargo voyage	2025-01-23 22:33:41	2025-01-23 22:33:41
2	2	3	4	2023-10-02 10:00:00	2023-10-10 12:00:00	\N	\N	2000	Scheduled	Passenger cruise	2025-01-23 22:33:41	2025-01-23 22:33:41
3	3	2	5	2023-10-03 12:00:00	2023-10-20 14:00:00	Oil	100000.00	\N	Scheduled	Oil transport	2025-01-23 22:33:41	2025-01-23 22:33:41
4	4	4	1	2023-10-04 14:00:00	2023-10-12 16:00:00	Heavy Machinery	30000.00	\N	Scheduled	Special cargo	2025-01-23 22:33:41	2025-01-23 22:33:41
5	5	5	3	2023-10-05 16:00:00	2023-10-18 20:00:00	\N	\N	1500	Scheduled	Passenger cruise	2025-01-23 22:33:41	2025-01-23 22:33:41
6	6	1	2	2025-03-01 08:00:00	2025-03-20 10:00:00	Metal Ore	1000000.00	\N	Scheduled	Heavy cargo transport	2025-02-01 12:00:00	2025-02-01 12:00:00
10	11	1	2	2025-03-01 08:00:00	2025-03-20 10:00:00	Bulk Cargo	1000000.00	\N	Scheduled	Long haul heavy cargo voyage	2025-02-01 12:00:00	2025-02-01 12:00:00
1000	9000	1	2	2025-04-01 08:00:00	2025-04-10 18:00:00	Heavy	500000.00	\N	Scheduled	Orphan ship for query tests	2025-02-01 14:00:00	2025-02-01 14:00:00
2000	900	1	2	2025-01-01 00:00:00	2025-01-01 00:00:01	Containers	500000.00	\N	Scheduled	High average speed test voyage	2025-02-01 16:05:00	2025-02-01 16:05:00
7000	7000	1	2	2025-04-01 08:00:00	2025-04-20 10:00:00	Bulk Cargo	1000000.00	\N	Scheduled	Large-scale heavy cargo test	2025-02-02 12:35:00	2025-02-02 12:35:00
9100	9100	1	2	2025-03-01 08:00:00	2025-03-10 18:00:00	Bulk Cargo	90000.00	0	Scheduled	Over 80 percent tonnage test	2025-02-02 10:05:00	2025-02-02 10:05:00
9200	9200	1	2	2025-01-01 00:00:00	2025-01-01 00:00:01	Containers	50000.00	100	Scheduled	High average speed test for > 90 percent of max speed	2025-02-02 11:05:00	2025-02-02 11:05:00
\.


--
-- Name: crew crew_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.crew
    ADD CONSTRAINT crew_pkey PRIMARY KEY (crew_id);


--
-- Name: port port_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.port
    ADD CONSTRAINT port_pkey PRIMARY KEY (port_id);


--
-- Name: ship ship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ship
    ADD CONSTRAINT ship_pkey PRIMARY KEY (ship_id);


--
-- Name: voyage_plan voyage_plan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voyage_plan
    ADD CONSTRAINT voyage_plan_pkey PRIMARY KEY (voyage_id);


--
-- PostgreSQL database dump complete
--

