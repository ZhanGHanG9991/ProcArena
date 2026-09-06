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
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturer_id integer NOT NULL,
    manufacturer_name character varying(255) NOT NULL,
    country character varying(100),
    revenue_usd numeric(15,2),
    profit_usd double precision,
    market_share_percent numeric(5,2),
    employees integer,
    founded_year integer,
    headquarters character varying(255),
    website character varying(255),
    contact_email character varying(255)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: sensor_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensor_data (
    sensor_id integer NOT NULL,
    watch_id integer,
    heart_rate_sensor smallint,
    gps smallint,
    accelerometer smallint,
    gyroscope smallint,
    blood_oxygen_sensor smallint,
    ecg_sensor smallint,
    temperature_sensor smallint,
    altimeter smallint,
    ambient_light_sensor smallint
);


ALTER TABLE public.sensor_data OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    record_id integer NOT NULL,
    watch_id integer,
    user_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    steps integer,
    calories_burned numeric(10,2),
    heart_rate_avg_bpm integer,
    sleep_duration_minutes integer,
    distance_km numeric(10,2),
    activity_type character varying(50),
    battery_consumed_percent integer
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Name: watches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.watches (
    watch_id integer NOT NULL,
    model character varying(255) NOT NULL,
    manufacturer_id integer,
    release_date date,
    price_usd numeric(10,2),
    weight_grams numeric(10,2),
    water_resistance_meters integer,
    battery_life_days integer,
    screen_size_inches numeric(5,2),
    is_smartwatch smallint,
    operating_system character varying(50),
    storage_gb integer,
    ram_gb integer,
    connectivity character varying(50)
);


ALTER TABLE public.watches OWNER TO postgres;

--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, manufacturer_name, country, revenue_usd, profit_usd, market_share_percent, employees, founded_year, headquarters, website, contact_email) FROM stdin;
1	Apple	USA	365000000000.00	95000000000	30.00	147000	1976	Cupertino, California, USA	https://www.apple.com	support@apple.com
2	Samsung	South Korea	200000000000.00	30000000000	20.00	287000	1938	Suwon, South Korea	https://www.samsung.com	support@samsung.com
3	Garmin	USA	5000000000.00	1000000000	10.00	18000	1989	Olathe, Kansas, USA	https://www.garmin.com	support@garmin.com
4	Fitbit	USA	2000000000.00	300000000	4.50	1800	2007	San Francisco, California, USA	https://www.fitbit.com\r\n	support@fitbit.com\r\n
5	Casio	Japan	3000000000.00	500000000	3.00	12000	1974	Tokyo, Japan	https://www.casio.com\r\n	support@casio.com\r\n
6	Seiko	Japan	2500000000.00	400000000	2.50	13000	1937	Tokyo, Japan	https://www.seikowatches.com\r\n	support@seiko.com\r\n
7	Fossil	USA	1500000000.00	200000000	1.50	10000	1984	Richardson, Texas, USA	https://www.fossil.com\r\n	support@fossil.com\r\n
8	Global Precision Time	Germany	800000000.00	100000000	1.80	20000	1990	Berlin, Germany (CET)	https://www.gptime.com\r\n	info@gptime.com\r\n
9	Harbor Port Time	USA	500000000.00	60000000	1.20	12000	2005	Harbor Port City, USA (PST)	https://www.harborporttime.com\r\n	support@harborporttime.com\r\n
10	Ocean Coast Watch	USA	300000000.00	25000000	0.80	8000	2010	Ocean Coast City, USA	https://www.oceancoastwatch.com\r\n	info@oceancoastwatch.com\r\n
11	Mega Workforce Industries	USA	500000000.00	80000000	2.00	400000000	2000	Dallas, Texas, USA	https://www.megaworkforce.com\r\n	contact@megaworkforce.com\r\n
12	Era20Alpha Watches	UK	1000000000.00	200000000	60.00	10000	2003	London, UK	https://www.era20alpha.com\r\n	info@era20alpha.com\r\n
13	Era20Beta Wearables	France	700000000.00	150000000	30.00	8000	2006	Paris, France	https://www.era20beta.com\r\n	info@era20beta.com\r\n
14	Era20Gamma Tech	Germany	300000000.00	50000000	10.00	6000	2010	Munich, Germany	https://www.era20gamma.com\r\n	info@era20gamma.com\r\n
15	Lean Hyper Growth Labs	USA	120000000.00	9000000	6.50	50	2018	Austin, Texas, USA	https://www.leanhglabs.com\r\n	contact@leanhglabs.com\r\n
16	Global Corp A	USA	\N	100000000000000	\N	1000	\N	\N	\N	\N
17	World Corp B	USA	\N	100000000000000	\N	10000	\N	\N	\N	\N
18	Asian Heavy Industry	China	\N	100000000000000	\N	500	\N	\N	\N	\N
19	Pacific Rail Systems	China	\N	100000000000000	\N	5000	\N	\N	\N	\N
20	European Transport Solutions	Germany	\N	100000000000000	\N	1500	\N	\N	\N	\N
21	Nippon Rail Innovators	Japan	\N	1000000000000	\N	10000	\N	\N	\N	\N
31	TechCorp America	USA	\N	\N	\N	\N	\N	\N	\N	\N
32	Euro Watchworks	Germany	\N	\N	\N	\N	\N	\N	\N	\N
33	Asia Smart Devices	China	\N	\N	\N	\N	\N	\N	\N	\N
41	Watch Maker 1	USA	\N	\N	\N	\N	\N	\N	\N	\N
42	Watch Maker 2	DEU	\N	\N	\N	\N	\N	\N	\N	\N
51	Activity Trackers Inc	Global	\N	\N	\N	\N	\N	\N	\N	\N
56	Titan Dynamics	JPN	\N	100000000000000	\N	1	\N	\N	\N	\N
57	Rising Sun Corp	JPN	\N	100000000000000	\N	2	\N	\N	\N	\N
58	Zenith Tech	KOR	\N	100000000000000	\N	1	\N	\N	\N	\N
59	Galaxy Systems	KOR	\N	100000000000000	\N	5	\N	\N	\N	\N
\.


--
-- Data for Name: sensor_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensor_data (sensor_id, watch_id, heart_rate_sensor, gps, accelerometer, gyroscope, blood_oxygen_sensor, ecg_sensor, temperature_sensor, altimeter, ambient_light_sensor) FROM stdin;
1	1	1	1	1	1	1	1	1	1	1
2	2	1	1	1	1	1	0	1	1	1
3	3	1	1	1	1	1	0	0	1	0
4	4	0	1	1	1	1	1	1	1	1
5	5	0	1	1	1	1	1	0	1	1
6	6	1	1	1	1	1	1	1	1	1
7	9	1	1	1	1	1	1	0	0	1
8	10	1	1	1	1	1	0	0	0	1
9	7	1	0	1	1	0	0	0	1	0
10	11	1	1	1	1	1	1	0	0	1
11	31	1	\N	\N	\N	\N	\N	\N	\N	\N
12	32	1	\N	\N	\N	\N	\N	\N	\N	\N
13	33	1	\N	\N	\N	\N	\N	\N	\N	\N
14	34	0	\N	\N	\N	\N	\N	\N	\N	\N
15	35	1	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (record_id, watch_id, user_id, start_time, end_time, steps, calories_burned, heart_rate_avg_bpm, sleep_duration_minutes, distance_km, activity_type, battery_consumed_percent) FROM stdin;
1	1	101	2023-10-01 08:00:00	2023-10-01 20:00:00	10000	500.00	75	420	8.50	Running	30
2	2	102	2023-10-02 09:00:00	2023-10-02 21:00:00	8000	400.00	80	480	6.20	Cycling	25
3	3	103	2023-10-03 07:00:00	2023-10-03 19:00:00	12000	600.00	70	360	10.00	Swimming	40
9	4	201	2023-11-01 08:00:00	2023-11-01 10:00:00	150000	99999999.99	160	0	21.10	Running	80
10	5	202	2023-11-02 06:00:00	2023-11-02 22:00:00	100000000	5000.00	120	0	80.00	Walking	90
11	6	203	2023-11-03 22:00:00	2023-11-04 08:00:00	5000	600.00	65	600	3.00	Sleep	10
12	10	401	2023-12-01 10:00:00	2023-12-01 11:00:00	5000	600.00	120	0	3.00	Swimming	20
13	3	402	2023-12-02 23:00:00	2023-12-03 07:00:00	1000	800.00	105	480	1.00	Sleep	10
14	10	403	2023-12-02 12:00:00	2023-12-02 13:00:00	8000	1500.00	150	0	4.00	Swimming	25
15	1	501	2024-01-01 10:00:00	2024-01-01 11:00:00	8000	1500.00	155	0	6.00	游泳	25
16	41	\N	2025-01-01 10:00:00	2025-01-01 10:00:50	\N	\N	\N	\N	400000.00	\N	\N
17	42	\N	2025-01-01 11:00:00	2025-01-01 11:00:40	\N	\N	\N	\N	400000.00	\N	\N
18	43	\N	2025-01-01 12:00:00	2025-01-01 12:00:30	\N	\N	\N	\N	400000.00	\N	\N
19	51	\N	\N	\N	\N	500.00	150	\N	\N	Running	\N
20	52	\N	\N	\N	\N	500.00	150	\N	\N	Cycling	\N
21	53	\N	\N	\N	\N	400.00	150	\N	\N	Running	\N
22	54	\N	\N	\N	\N	500.00	140	\N	\N	Running	\N
\.


--
-- Data for Name: watches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.watches (watch_id, model, manufacturer_id, release_date, price_usd, weight_grams, water_resistance_meters, battery_life_days, screen_size_inches, is_smartwatch, operating_system, storage_gb, ram_gb, connectivity) FROM stdin;
1	Apple Watch Series 8	1	2022-09-07	399.00	42.30	50	1	1.78	1	watchOS	32	1	Bluetooth, Wi-Fi, LTE
2	Galaxy Watch 5	2	2022-08-26	279.99	33.50	50	2	1.36	1	Wear OS	16	2	Bluetooth, Wi-Fi, LTE
3	Forerunner 955	3	2022-06-01	499.99	52.00	100	14	1.30	1	Garmin OS	32	2	Bluetooth, Wi-Fi
4	Cardio Pro X	4	2023-01-15	299.99	38.50	50	3	1.40	1	FitOS	16	1	Bluetooth, Wi-Fi
5	OxyTrack Elite	5	2023-03-10	349.99	40.00	100	5	1.50	1	Wear OS	32	2	Bluetooth, LTE
6	MedWatch 3	6	2023-05-20	399.99	45.00	30	2	1.60	1	MedOS	32	2	Bluetooth, Wi-Fi, LTE
7	Ocean Diver 100	7	2023-02-15	79.99	65.00	150	3	0.00	0	\N	\N	\N	None
8	River Guard 200	5	2023-04-20	59.99	70.00	200	5	0.00	0	\N	\N	\N	None
9	HealthBand Lite	4	2023-07-01	89.99	25.00	50	45	0.95	1	FitOS	4	1	Bluetooth Low Energy
10	Aqua Lite	4	2024-01-01	129.99	30.00	0	3	1.20	1	FitOS	8	1	Bluetooth
11	Ultra Sensor Test	8	2024-03-01	199.99	40.00	30	7	1.40	1	TestOS	1	1	Bluetooth
12	Heritage Platinum	1	2024-05-01	1500.00	80.00	30	5	0.00	0	\N	\N	\N	None
13	Entropy Giant Display	1	2025-01-01	9999.99	500.00	10	1	99.99	1	GiantOS	64	4	Bluetooth, Wi-Fi
31	Aqua Dive 500	31	\N	\N	\N	200	\N	\N	\N	\N	\N	\N	LTE
32	Sport Lite	31	\N	\N	\N	50	\N	\N	\N	\N	\N	\N	Wi-Fi
33	Deep Sea Master	32	\N	\N	\N	300	\N	\N	\N	\N	\N	\N	Bluetooth
34	Urban Tracker	33	\N	\N	\N	150	\N	\N	\N	\N	\N	\N	LTE
35	Elite Pro	33	\N	\N	\N	150	\N	\N	\N	\N	\N	\N	Wi-Fi
41	Model A	41	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	LTE
42	Model B	41	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	Wi-Fi
43	Model C	42	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	LTE
51	Athlete A	51	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	GPS
52	Cyclist B	51	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	GPS
53	Hiker C	51	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	GPS
54	Swimmer D	51	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	GPS
\.


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturer_id);


--
-- Name: sensor_data sensor_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensor_data
    ADD CONSTRAINT sensor_data_pkey PRIMARY KEY (sensor_id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (record_id);


--
-- Name: watches watches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.watches
    ADD CONSTRAINT watches_pkey PRIMARY KEY (watch_id);


--
-- PostgreSQL database dump complete
--

