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
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: energy_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_data (
    device_id integer,
    energy_saved numeric(10,2),
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.energy_data OWNER TO postgres;

--
-- Name: fuzzy_membership; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fuzzy_membership (
    id integer NOT NULL,
    variable_name character varying(50),
    membership_level character varying(50),
    threshold_value numeric(10,2)
);


ALTER TABLE public.fuzzy_membership OWNER TO postgres;

--
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturer_id integer NOT NULL,
    manufacturer_name character varying(255) NOT NULL,
    country character varying(100),
    revenue_usd numeric(15,2),
    profit_usd numeric(15,2),
    market_share_percent numeric(5,2),
    employees integer,
    founded_year integer,
    headquarters character varying(255),
    website character varying(255),
    contact_email character varying(255)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: mice; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mice (
    mouse_id integer NOT NULL,
    model character varying(255) NOT NULL,
    manufacturer_id integer,
    sensor_type character varying(50),
    dpi integer,
    buttons integer,
    weight_grams numeric(10,2),
    is_wireless smallint,
    battery_life_hours integer,
    release_date date,
    price_usd numeric(10,2),
    tracking_speed_ips numeric(10,2),
    acceleration_g numeric(10,2),
    polling_rate_hz integer,
    cable_length_meters numeric(5,2)
);


ALTER TABLE public.mice OWNER TO postgres;

--
-- Name: sensor_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensor_data (
    sensor_id integer NOT NULL,
    mouse_id integer,
    sensor_type character varying(50),
    max_dpi integer,
    tracking_speed_ips numeric(10,2),
    acceleration_g numeric(10,2),
    polling_rate_hz integer,
    lift_off_distance_mm numeric(5,2),
    sensor_life_hours integer,
    calibration_count integer,
    last_calibration_date date
);


ALTER TABLE public.sensor_data OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    record_id integer NOT NULL,
    mouse_id integer,
    user_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    distance_moved_meters numeric(10,2),
    clicks integer,
    scrolls integer,
    average_dpi integer,
    max_dpi integer,
    usage_duration_minutes integer,
    energy_consumed_joules numeric(10,2)
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, manufacturer_name, country, revenue_usd, profit_usd, market_share_percent, employees, founded_year, headquarters, website, contact_email) FROM stdin;
1	Logitech	Switzerland	5000000000.00	1200000000.00	25.50	8000	1981	Lausanne, Switzerland	https://www.logitech.com	support@logitech.com
2	Razer	USA	1200000000.00	300000000.00	15.00	1500	2005	Irvine, California, USA	https://www.razer.com	support@razer.com
3	Corsair	USA	1800000000.00	400000000.00	12.00	2000	1994	Fremont, California, USA	https://www.corsair.com	support@corsair.com
4	SteelSeries	USA	2500000000.00	500000000.00	18.00	3000	2001	California, USA	https://www.steelseries.com 	support@steelseries.com 
5	HighFreq Inc	USA	1000000000.00	200000000.00	8.50	1000	2010	New York, USA	https://www.highfreq.com	support@highfreq.com
6	ThermoMice Co	USA	800000000.00	150000000.00	8.00	1200	2018	100 Heat St, San Jose	www.thermomice.com	support@thermomice.com
7	SpeedPower Tech	USA	900000000.00	180000000.00	7.50	1500	2017	200 Fast St, Austin	www.speedpower.com	support@speedpower.com
8	PrecisionTech Ltd	Germany	600000000.00	100000000.00	4.00	800	2015	Berlin, Germany	www.precisiontech.de	support@precisiontech.de
9	PowerTech Inc	Germany	750000000.00	140000000.00	6.00	1200	2010	Munich, Germany	www.powertech.de	support@powertech.de
10	QuantumClick Labs	Japan	500000000.00	80000000.00	3.00	600	2020	Tokyo, Japan	www.quantumclick.jp	support@quantumclick.jp
11	HeavyDuty Mice	South Korea	900000000.00	200000000.00	12.50	1800	2012	Seoul, South Korea	www.heavydutymice.kr	support@heavydutymice.kr
12	ExtremeMotion Tech	South Korea	1200000000.00	300000000.00	9.00	2500	2018	Seoul, South Korea	www.extrememotion.kr	support@extrememotion.kr
13	EMI Solutions	USA	1000000000.00	250000000.00	9.00	2000	2016	Austin, Texas	www.emisolutions.com	support@emisolutions.com
14	EMI Solutions	USA	1000000000.00	250000000.00	9.00	2000	2016	Austin, Texas	www.emisolutions.com	support@emisolutions.com
15	EMI Solutions	USA	1000000000.00	250000000.00	9.00	2000	2016	Austin, Texas	www.emisolutions.com	support@emisolutions.com
16	EMI Solutions	USA	1000000000.00	250000000.00	9.00	2000	2016	Austin, Texas	www.emisolutions.com	support@emisolutions.com
17	QuantumClick Labs	Japan	750000000.00	150000000.00	4.00	1000	2018	Tokyo, Japan	www.quantumclick.jp	support@quantumclick.jp
18	ChaosTech Inc	Canada	900000000.00	200000000.00	18.00	3000	2008	Vancouver, Canada	www.chaostech.ca	support@chaostech.ca
19	LowPower Mice	Germany	650000000.00	120000000.00	7.00	1000	2016	Berlin, Germany	www.lowpowermice.de	support@lowpowermice.de
20	UltraCable Tech	China	400000000.00	80000000.00	5.00	500	2020	Shenzhen, China	www.ultracabletech.cn	support@ultracabletech.cn
21	LegacyPower Corp	USA	2000000000.00	500000000.00	15.00	2000	1990	San Francisco, USA	www.legacypower.com	support@legacypower.com
22	ShortCable Ltd	Japan	500000000.00	100000000.00	6.00	800	2005	Osaka, Japan	www.shortcable.jp	support@shortcable.jp
23	NoPDProtocol Co	China	300000000.00	60000000.00	3.50	400	2010	Shanghai, China	www.noprotocol.cn	support@noprotocol.cn
24	PowerLeakage Inc	South Korea	400000000.00	70000000.00	4.00	600	2015	Seoul, South Korea	www.powerleakage.kr	support@powerleakage.kr
25	ShortLifeTech	USA	350000000.00	60000000.00	3.00	500	2020	Austin, Texas	www.shortlifetech.com	support@shortlifetech.com
26	ValueMice Inc	Germany	450000000.00	90000000.00	5.00	800	2020	Berlin, Germany	www.valuemice.de	support@valuemice.de
27	UniqueCableTech	USA	500000000.00	100000000.00	6.00	1000	2000	Austin, USA	www.uniquecabletech.com	support@uniquecabletech.com
28	BatteryMismatch Co	China	700000000.00	140000000.00	9.00	1200	2010	Shenzhen, China	www.batterymismatch.cn	support@batterymismatch.cn
101	Logitech	Switzerland	5000000000.00	800000000.00	25.50	7000	1981	Lausanne, Switzerland	https://www.logitech.com 	contact@logitech.com
102	Razer	USA	3000000000.00	450000000.00	15.20	3500	2005	San Diego, USA	https://www.razer.com 	support@razer.com
103	Corsair	USA	2000000000.00	300000000.00	10.80	2000	1994	Fremont, USA	https://www.corsair.com 	info@corsair.com
104	SteelSeries	USA	1500000000.00	200000000.00	8.30	1200	2001	Chicago, USA	https://www.steelseries.com 	sales@steelseries.com
105	Xiaomi	China	4000000000.00	600000000.00	18.70	5000	2010	Beijing, China	https://www.mi.com 	service@mi.com
9999	Test Manufacturer	USA	100000000.00	10000000.00	15.50	500	2010	123 Test St, Test City	www.testmanufacturer.com	contact@testmanufacturer.com
\.


--
-- Data for Name: mice; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mice (mouse_id, model, manufacturer_id, sensor_type, dpi, buttons, weight_grams, is_wireless, battery_life_hours, release_date, price_usd, tracking_speed_ips, acceleration_g, polling_rate_hz, cable_length_meters) FROM stdin;
1	G502 HERO	1	Optical	16000	11	121.00	0	\N	2020-01-01	79.99	400.00	10.00	1000	2.10
2	DeathAdder V2	2	Optical	20000	8	82.00	0	\N	2021-03-15	69.99	450.00	50.00	1000	1.80
3	Dark Core RGB Pro	3	Optical	18000	8	133.00	1	50	2022-05-10	99.99	400.00	40.00	2000	\N
4	Wireless Eco	2	Optical	8000	6	101.00	1	60	2023-06-01	69.99	200.00	20.00	500	0.00
5	Rival 800X	4	Optical	16000	8	105.00	1	80	2023-08-20	89.99	350.00	35.00	1000	0.00
6	Viper 9000	2	Optical	18000	12	98.00	1	70	2023-01-01	129.99	420.00	45.00	2000	2.00
7	HyperWire X	2	Laser	20000	10	120.00	1	90	2023-03-15	149.99	500.00	55.00	4000	0.00
8	HeatBlade X	6	Optical	12000	6	90.00	1	48	2023-05-10	59.99	300.00	35.00	500	1.50
9	HyperWire X	2	Optical	16000	8	120.00	1	70	2022-12-01	89.99	450.00	8.00	1000	1.50
10	HyperSpeed X1	7	Optical	16000	8	85.00	1	48	2023-02-10	129.99	401.00	30.00	1001	0.00
11	HyperOptic X	7	Optical	18000	8	90.00	1	60	2023-03-15	149.99	500.00	50.00	2000	2.00
12	PowerBlade X	9	Optical	20000	10	100.00	1	90	2023-04-01	159.99	500.00	60.00	4000	0.00
13	Q-Blade X	10	Laser	20000	12	80.00	1	100	2023-06-01	199.99	600.00	70.00	8000	0.00
14	TitanBlade X	11	Optical	16000	10	155.00	0	\N	2022-09-01	179.99	450.00	30.00	1000	1.80
15	HyperG Force	12	Laser	20000	12	200.00	1	90	2023-07-20	249.99	400.00	85.00	2000	2.00
16	EMI-Blade X	14	Optical	16000	8	155.00	1	72	2023-07-15	149.99	400.00	35.00	2000	1.50
17	EMI-Blade X	15	Optical	16000	8	155.00	1	72	2023-07-15	149.99	400.00	35.00	2000	1.50
18	EMI-Blade X	16	Optical	16000	8	155.00	1	72	2023-07-15	149.99	400.00	35.00	2000	1.50
19	DPI-Blade X	17	Optical	16000	8	120.00	1	90	2023-05-10	129.99	450.00	55.00	2000	0.00
20	FractalBlade Z	18	Laser	16000	10	120.00	1	90	2023-06-01	179.99	500.00	70.00	4000	0.00
21	LowPower Blade	19	Optical	12000	6	130.00	1	1	2023-08-01	49.99	300.00	25.00	500	1.80
22	UltraCable X1	20	Optical	12000	8	125.00	0	\N	2023-09-01	39.99	250.00	20.00	250	1.20
23	LegacyBlade X	21	Optical	16000	8	95.00	0	\N	2022-10-01	80.00	400.00	30.00	1000	1.80
24	ShortBlade X	22	Optical	16000	7	160.00	0	\N	2023-03-10	69.99	400.00	40.00	1000	0.80
25	NoPD Blade X	23	Optical	18000	7	120.00	1	5	2023-09-01	30.00	400.00	30.00	1000	0.00
26	LeakBlade X	24	Laser	12000	6	100.00	1	50	2023-05-01	59.99	300.00	25.00	500	0.00
27	ShortLife Blade	25	Optical	12000	6	100.00	1	50	2023-01-15	49.99	300.00	20.00	250	0.00
28	ValueBlade X	26	Optical	16000	8	90.00	1	80	2023-07-01	50.00	400.00	30.00	1000	0.00
29	CableBlade X	27	Optical	12000	6	120.00	0	\N	2023-05-10	39.99	200.00	15.00	250	1.20
30	Wireless NoBattery X	28	Laser	20000	10	85.00	1	\N	2023-06-01	129.99	500.00	60.00	4000	0.00
31	DPI-Polling Glitch	28	Optical	16000	8	110.00	1	72	2023-08-01	149.99	450.00	50.00	500	1.50
101	MX Master 3	101	Optical	4000	9	140.50	1	720	2020-09-01	99.99	1.50	12.00	1000	1.00
102	DeathAdder V3	102	Optical	20000	8	89.00	1	1440	2022-03-15	89.99	2.00	50.00	4000	0.00
103	Sabre RGB Pro	103	Laser	16000	7	120.00	0	\N	2021-11-20	59.99	1.20	30.00	1000	1.80
104	Rival 600	104	Optical	12000	8	98.30	0	\N	2019-05-10	69.99	1.00	20.00	500	2.00
105	Mi Wireless Mouse	105	Optical	800	6	105.00	1	360	2023-01-25	29.99	0.80	10.00	125	0.00
9999	HyperCalibrate_Mouse	9999	Optical	16000	8	80.00	1	100	2023-01-01	100.00	10.00	50.00	1000	2.00
\.


--
-- Data for Name: sensor_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensor_data (sensor_id, mouse_id, sensor_type, max_dpi, tracking_speed_ips, acceleration_g, polling_rate_hz, lift_off_distance_mm, sensor_life_hours, calibration_count, last_calibration_date) FROM stdin;
1	1	Optical	16000	400.00	40.00	1000	2.00	10000	5	2023-09-01
2	2	Optical	20000	450.00	50.00	1000	1.50	12000	3	2023-08-15
3	3	Optical	18000	400.00	40.00	2000	2.50	15000	7	2023-07-20
4	4	Optical	8000	200.00	20.00	500	1.00	20000	2	2023-10-01
5	5	Optical	16000	350.00	35.00	1000	1.20	18000	6	2023-09-15
6	5	Optical	16000	350.00	35.00	1000	1.20	18000	6	2023-08-20
7	5	Optical	16000	350.00	35.00	1000	1.20	18000	6	2023-08-01
8	5	Optical	16000	350.00	35.00	1000	1.20	18000	6	2023-07-05
29	8	Optical	12000	300.00	35.00	500	1.00	18000	2	2023-11-01
30	8	Optical	12000	300.00	35.00	500	1.00	18000	3	2023-11-06
35	11	Optical	18500	500.00	50.00	2000	1.40	25000	4	2023-10-15
36	13	Laser	20000	600.00	70.00	8000	0.80	30000	1	2023-08-20
37	15	Laser	20000	400.00	85.00	2000	1.00	20000	2	2023-10-15
38	16	Optical	16000	400.00	35.00	2000	1.20	20000	3	2023-11-01
39	16	Optical	16000	400.00	35.00	2000	1.20	20000	4	2023-11-03
42	19	Optical	16000	450.00	55.00	2000	1.00	25000	2	2023-10-15
43	20	Laser	16000	500.00	70.00	4000	1.20	30000	5	2023-10-20
44	20	Laser	16000	500.00	70.00	4000	1.20	30000	6	2023-10-25
45	25	Optical	18000	400.00	30.00	1000	1.50	15000	1	2023-10-10
46	27	Optical	12000	300.00	20.00	250	1.00	1	1	2023-10-01
47	29	Optical	12000	200.00	15.00	250	2.50	10000	3	2023-10-05
48	31	Optical	16000	450.00	50.00	500	1.00	20000	2	2023-09-20
101	101	Optical	4000	1.50	12.00	1000	2.50	50000	7	2023-10-05
102	101	Optical	4000	1.50	12.00	1000	2.50	50000	7	2023-10-10
103	101	Optical	4000	1.50	12.00	1000	2.50	50000	7	2023-10-15
104	101	Optical	4000	1.50	12.00	1000	2.50	50000	7	2023-10-20
105	101	Optical	4000	1.50	12.00	1000	2.50	50000	7	2023-10-25
106	101	Optical	4000	1.50	12.00	1000	2.50	50000	7	2023-10-30
107	102	Optical	20000	2.00	50.00	4000	1.80	80000	6	2023-09-01
108	102	Optical	20000	2.00	50.00	4000	1.80	80000	6	2023-09-10
109	102	Optical	20000	2.00	50.00	4000	1.80	80000	6	2023-09-20
110	102	Optical	20000	2.00	50.00	4000	1.80	80000	6	2023-09-28
111	102	Optical	20000	2.00	50.00	4000	1.80	80000	6	2023-10-05
112	102	Optical	20000	2.00	50.00	4000	1.80	80000	6	2023-10-12
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (record_id, mouse_id, user_id, start_time, end_time, distance_moved_meters, clicks, scrolls, average_dpi, max_dpi, usage_duration_minutes, energy_consumed_joules) FROM stdin;
1	1	101	2023-10-01 10:00:00	2023-10-01 12:00:00	1500.50	1200	300	8000	16000	120	5000.00
2	2	102	2023-10-02 14:00:00	2023-10-02 16:30:00	2000.75	1500	400	10000	20000	150	6000.00
3	3	103	2023-10-03 09:00:00	2023-10-03 11:00:00	1000.25	800	200	9000	18000	120	4500.00
4	4	104	2023-10-04 10:00:00	2023-10-04 10:30:00	0.50	10	5	5000	8000	30	21000.00
5	5	105	2023-09-01 09:00:00	2023-09-01 11:00:00	500.00	600	150	12000	16000	120	3000.00
6	7	106	2023-11-01 10:00:00	2023-11-01 12:00:00	500.00	800	200	4000	20000	120	10000.00
7	7	106	2023-11-02 14:00:00	2023-11-02 16:00:00	100.00	100	50	16000	20000	120	20000.00
8	1	201	2023-11-01 09:00:00	2023-11-01 09:06:00	10.50	601	100	16000	16000	6	3000.00
9	8	202	2023-11-01 10:00:00	2023-11-01 12:00:00	100.00	500	100	10000	12000	120	5000.00
11	10	204	2023-11-05 10:00:00	2023-11-05 12:00:00	50.00	300	80	15000	16000	120	100000.00
12	1	301	2023-11-01 10:00:00	2023-11-01 10:01:00	0.00	1201	0	8000	16000	1	10000.00
13	1	301	2023-11-01 10:01:00	2023-11-01 10:02:00	0.00	1201	0	8000	16000	1	10000.00
14	1	301	2023-11-01 10:02:00	2023-11-01 10:03:00	0.00	1201	0	8000	16000	1	10000.00
15	1	301	2023-11-01 10:03:00	2023-11-01 10:04:00	0.00	1201	0	8000	16000	1	10000.00
16	1	301	2023-11-01 10:04:00	2023-11-01 10:05:00	0.00	1201	0	8000	16000	1	10000.00
17	12	302	2023-11-10 09:00:00	2023-11-10 09:01:00	1000.00	100	50	18000	20000	1	50000.00
18	13	401	2023-11-15 10:00:00	2023-11-15 10:00:02	0.00	1024	0	18000	20000	2	5000.00
19	13	401	2023-11-15 10:00:03	2023-11-15 10:00:05	0.00	2048	0	18000	20000	2	6000.00
20	14	501	2023-11-01 08:00:00	2023-11-07 20:00:00	1000.00	1200	300	12000	16000	3420	50000.00
21	19	601	2023-11-01 09:00:00	2023-11-01 09:30:00	500.00	300	50	10000	20000	30	5000.00
22	20	801	2023-11-01 09:00:00	2023-11-01 09:05:00	0.00	100	0	8000	16000	5	500.00
23	20	801	2023-11-02 09:00:00	2023-11-02 09:05:00	0.00	100	0	8000	16000	5	500.00
24	20	801	2023-11-03 09:00:00	2023-11-03 09:05:00	0.00	100	0	8000	16000	5	500.00
25	20	801	2023-11-04 09:00:00	2023-11-04 09:05:00	0.00	100	0	8000	16000	5	500.00
26	20	801	2023-11-05 09:00:00	2023-11-05 09:05:00	0.00	100	0	8000	16000	5	500.00
27	20	801	2023-11-06 09:00:00	2023-11-06 09:05:00	0.00	100	0	8000	16000	5	500.00
28	20	801	2023-11-07 09:00:00	2023-11-07 09:05:00	0.00	100	0	8000	16000	5	500.00
29	20	801	2023-11-08 09:00:00	2023-11-08 09:05:00	0.00	100	0	8000	16000	5	500.00
30	20	801	2023-11-09 09:00:00	2023-11-09 09:05:00	0.00	100	0	8000	16000	5	500.00
31	20	801	2023-11-10 09:00:00	2023-11-10 09:05:00	0.00	100	0	8000	16000	5	500.00
32	21	901	2023-11-15 08:00:00	2023-11-15 09:01:00	0.00	50	10	10000	12000	61	10000.00
33	22	902	2023-11-20 08:00:00	2023-11-20 08:30:00	0.00	600	50	10000	12000	30	1500.00
34	22	902	2023-11-21 09:00:00	2023-11-21 09:15:00	0.00	300	20	10000	12000	15	750.00
35	24	903	2023-11-25 10:00:00	2023-11-25 10:10:00	0.00	50	300	15000	16000	10	2000.00
36	25	904	2023-11-25 10:00:00	2023-11-25 10:30:00	0.00	100	50	15000	18000	30	5000.00
37	26	905	2023-11-25 08:00:00	2023-11-25 08:10:00	0.00	10	5	10000	12000	10	5400000.00
38	27	906	2023-11-25 08:00:00	2023-11-25 15:13:00	0.00	10	5	10000	12000	433	1000.00
101	101	5001	2023-10-05 09:00:00	2023-10-05 17:30:00	1500.50	2500	300	4000	4000	510	15000.00
102	102	5002	2023-10-06 10:15:00	2023-10-06 18:45:00	1200.80	2000	250	18000	20000	500	12000.00
103	103	5003	2023-10-07 08:30:00	2023-10-07 16:00:00	900.30	1800	200	16000	16000	450	9000.00
104	104	5004	2023-10-08 11:00:00	2023-10-08 19:20:00	800.70	1500	180	12000	12000	500	8000.00
105	105	5005	2023-10-09 13:00:00	2023-10-09 20:00:00	600.20	1000	100	800	800	420	5000.00
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturer_id);


--
-- Name: mice mice_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mice
    ADD CONSTRAINT mice_pkey PRIMARY KEY (mouse_id);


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
-- PostgreSQL database dump complete
--

