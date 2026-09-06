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
-- Name: audio_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.audio_data (
    audio_id integer NOT NULL,
    headphone_id integer,
    driver_type character varying(50),
    frequency_response_hz character varying(50),
    total_harmonic_distortion_percent numeric(5,2),
    sound_pressure_level_db numeric(5,1),
    impedance_ohms integer,
    sensitivity_db numeric(5,1),
    max_input_power_mw integer,
    audio_jack_type character varying(50),
    bluetooth_version character varying(50),
    audio_codec character varying(50)
);


ALTER TABLE public.audio_data OWNER TO postgres;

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
-- Name: computer_system; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.computer_system (
    cpu_score integer,
    gpu_score integer,
    memory_score integer,
    storage_score integer,
    overall_score integer,
    test_temperature_celsius integer,
    power_consumption_watts integer,
    rated_operating_temperature_celsius integer
);


ALTER TABLE public.computer_system OWNER TO postgres;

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
-- Name: headphones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.headphones (
    headphone_id integer NOT NULL,
    model character varying(255) NOT NULL,
    manufacturer_id integer,
    driver_type character varying(50),
    ompedance_ohms integer,
    sensitivity_db numeric(5,1),
    frequency_response_hz character varying(50),
    weight_grams numeric(10,2),
    is_wireless smallint,
    battery_life_hours integer,
    release_date date,
    price_usd numeric(10,2),
    noise_cancellation smallint,
    microphone smallint,
    water_resistance character varying(50),
    impedance_ohms integer
);


ALTER TABLE public.headphones OWNER TO postgres;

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
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    record_id integer NOT NULL,
    headphone_id integer,
    user_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    usage_duration_minutes integer,
    volume_level_percent integer,
    battery_consumed_percent integer,
    noise_cancellation_used smallint,
    microphone_used smallint,
    audio_quality_rating integer,
    comfort_rating integer
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Data for Name: audio_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audio_data (audio_id, headphone_id, driver_type, frequency_response_hz, total_harmonic_distortion_percent, sound_pressure_level_db, impedance_ohms, sensitivity_db, max_input_power_mw, audio_jack_type, bluetooth_version, audio_codec) FROM stdin;
1	1	Dynamic	4-40000	0.02	104.5	32	104.5	1500	3.5mm	5.0	LDAC
2	2	Dynamic	10-24000	0.01	110.0	20	110.0	1000	3.5mm	5.1	AAC
3	3	Dynamic	10-41000	0.05	104.0	150	104.0	200	6.35mm	\N	\N
9	1	Dynamic	20-20000	0.00	100.0	32	100.0	1000	3.5mm	5.0	SBC
10	2	Dynamic	15-22000	0.00	102.0	30	102.0	1200	USB-C	5.1	AAC
11	3	Balanced Armature	10-25000	0.00	98.5	24	98.5	800	\N	5.2	LDAC
12	4	Dynamic	18-20000	0.01	105.0	32	105.0	1500	3.5mm	5.0	SBC
13	5	Hybrid	10-40000	0.01	108.0	20	108.0	2000	USB-C	5.3	LDAC
14	101	\N	15-22000	0.00	\N	32	102.0	\N	\N	5.2	SBC
15	102	\N	18-21000	0.00	\N	24	98.0	\N	\N	5.0	SBC
16	103	\N	10-25000	0.00	\N	40	105.0	\N	\N	5.3	SBC
17	1	Dynamic	20-20000	0.00	100.0	32	100.0	1000	3.5mm	5.0	SBC
18	2	Dynamic	15-22000	0.00	102.0	30	102.0	1200	USB-C	5.1	AAC
19	3	Balanced Armature	10-25000	0.00	98.5	24	98.5	800	\N	5.2	LDAC
20	4	Dynamic	18-20000	0.01	105.0	32	105.0	1500	3.5mm	5.0	SBC
21	5	Hybrid	10-40000	0.01	108.0	20	108.0	2000	USB-C	5.3	LDAC
22	101	\N	15-22000	0.00	\N	32	102.0	\N	\N	5.2	SBC
23	102	\N	18-21000	0.00	\N	24	98.0	\N	\N	5.0	SBC
24	103	\N	10-25000	0.00	\N	40	105.0	\N	\N	5.3	SBC
25	1	Dynamic	20-20000	0.00	100.0	32	100.0	1000	3.5mm	5.0	SBC
26	2	Dynamic	15-22000	0.00	102.0	30	102.0	1200	USB-C	5.1	AAC
27	3	Balanced Armature	10-25000	0.00	98.5	24	98.5	800	\N	5.2	LDAC
28	4	Dynamic	18-20000	0.01	105.0	32	105.0	1500	3.5mm	5.0	SBC
29	5	Hybrid	10-40000	0.01	108.0	20	108.0	2000	USB-C	5.3	LDAC
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: computer_system; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.computer_system (cpu_score, gpu_score, memory_score, storage_score, overall_score, test_temperature_celsius, power_consumption_watts, rated_operating_temperature_celsius) FROM stdin;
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
-- Data for Name: headphones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.headphones (headphone_id, model, manufacturer_id, driver_type, ompedance_ohms, sensitivity_db, frequency_response_hz, weight_grams, is_wireless, battery_life_hours, release_date, price_usd, noise_cancellation, microphone, water_resistance, impedance_ohms) FROM stdin;
1	WH-1000XM4	1	Dynamic	32	104.5	4-40000	254.00	1	30	2020-08-06	349.99	1	1	\N	\N
2	QuietComfort 45	2	Dynamic	20	110.0	10-24000	240.00	1	24	2021-09-23	329.00	1	1	\N	\N
3	HD 660 S	3	Dynamic	150	104.0	10-41000	260.00	0	\N	2017-02-01	499.95	0	0	\N	\N
4	ModelA	1	Dynamic	\N	100.0	20-20000	200.00	1	15	2022-01-15	80.00	1	1	IPX7	32
5	ModelB	2	Dynamic	\N	102.0	15-22000	250.00	1	20	2022-03-10	90.00	1	1	IPX7	30
6	ModelC	3	Balanced Armature	\N	98.5	10-25000	300.00	1	18	2022-05-20	95.00	1	0	IPX7	24
7	ModelD	1	Dynamic	\N	105.0	18-20000	180.00	0	\N	2021-11-05	90.00	0	1	\N	32
8	ModelE	2	Hybrid	\N	108.0	10-40000	220.00	1	25	2023-02-14	85.00	1	1	IPX5	20
9	ModelF	3	Dynamic	\N	100.0	20-20000	150.00	1	10	2023-04-01	120.00	1	1	IPX4	32
10	ModelG	1	Dynamic	\N	101.0	18-22000	180.00	1	12	2023-06-10	110.00	1	0	IPX6	28
11	ModelH	2	Dynamic	\N	102.0	20-20000	210.00	1	30	2023-08-22	999999.00	1	1	IPX7	32
12	ModelI	3	Dynamic	\N	100.0	19-21000	190.00	1	28	2023-09-30	500000.00	1	1	IPX7	30
101	AquaBuds Pro	100	\N	\N	\N	\N	45.00	1	25	\N	89.99	1	\N	IPX7	\N
102	ClearTone Mini	101	\N	\N	\N	\N	40.00	1	20	\N	79.99	0	\N	IPX7	\N
103	SoundShield X1	102	\N	\N	\N	\N	50.00	1	30	\N	95.00	1	\N	IPX7	\N
104	ModelA	1	Dynamic	\N	100.0	20-20000	200.00	1	15	2022-01-15	80.00	1	1	IPX7	32
105	ModelB	2	Dynamic	\N	102.0	15-22000	250.00	1	20	2022-03-10	90.00	1	1	IPX7	30
106	ModelC	3	Balanced Armature	\N	98.5	10-25000	300.00	1	18	2022-05-20	95.00	1	0	IPX7	24
107	ModelD	1	Dynamic	\N	105.0	18-20000	180.00	0	\N	2021-11-05	90.00	0	1	\N	32
108	ModelE	2	Hybrid	\N	108.0	10-40000	220.00	1	25	2023-02-14	85.00	1	1	IPX5	20
109	ModelF	3	Dynamic	\N	100.0	20-20000	150.00	1	10	2023-04-01	120.00	1	1	IPX4	32
110	ModelG	1	Dynamic	\N	101.0	18-22000	180.00	1	12	2023-06-10	110.00	1	0	IPX6	28
111	ModelH	2	Dynamic	\N	102.0	20-20000	210.00	1	30	2023-08-22	999999.00	1	1	IPX7	32
112	ModelI	3	Dynamic	\N	100.0	19-21000	190.00	1	28	2023-09-30	500000.00	1	1	IPX7	30
113	ModelA	1	Dynamic	\N	100.0	20-20000	200.00	1	15	2022-01-15	80.00	1	1	IPX7	32
114	ModelB	2	Dynamic	\N	102.0	15-22000	250.00	1	20	2022-03-10	90.00	1	1	IPX7	30
115	ModelC	3	Balanced Armature	\N	98.5	10-25000	300.00	1	18	2022-05-20	95.00	1	0	IPX7	24
116	ModelD	1	Dynamic	\N	105.0	18-20000	180.00	0	\N	2021-11-05	90.00	0	1	\N	32
117	ModelE	2	Hybrid	\N	108.0	10-40000	220.00	1	25	2023-02-14	85.00	1	1	IPX5	20
118	ModelF	3	Dynamic	\N	100.0	20-20000	150.00	1	10	2023-04-01	120.00	1	1	IPX4	32
119	ModelG	1	Dynamic	\N	101.0	18-22000	180.00	1	12	2023-06-10	110.00	1	0	IPX6	28
120	ModelH	2	Dynamic	\N	102.0	20-20000	210.00	1	30	2023-08-22	999999.00	1	1	IPX7	32
121	ModelI	3	Dynamic	\N	100.0	19-21000	190.00	1	28	2023-09-30	500000.00	1	1	IPX7	30
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, manufacturer_name, country, revenue_usd, profit_usd, market_share_percent, employees, founded_year, headquarters, website, contact_email) FROM stdin;
1	Sony	Japan	80000000000.00	6000000000.00	20.50	110000	1946	Tokyo, Japan	https://www.sony.com	support@sony.com
2	Bose	USA	3000000000.00	500000000.00	15.00	9000	1964	Framingham, Massachusetts, USA	https://www.bose.com	support@bose.com
3	Sennheiser	Germany	700000000.00	100000000.00	10.00	2800	1945	Wedemark, Germany	https://www.sennheiser.com	support@sennheiser.com
4	ManuA	USA	5000000000.00	500000000.00	20.00	500000	1980	New York, USA	https://www.manua.com	contact@manua.com
5	ManuB	Germany	7000000000.00	800000000.00	30.00	800000	1970	Berlin, Germany	https://www.manub.de	info@manub.de
6	ManuC	Japan	1000000000.00	100000000.00	2.00	500	1990	Osaka, Japan	https://www.manuc.jp	support@manuc.jp
7	ManuD	South Korea	1500000000.00	150000000.00	3.00	800	1985	Seoul, South Korea	https://www.manud.kr	help@manud.kr
8	ManuE	China	20000000000.00	2000000000.00	25.00	2000000	1960	Shenzhen, China	https://www.manue.cn	service@manue.cn
9	ManuF	France	18000000000.00	1800000000.00	22.00	1500000	1965	Paris, France	https://www.manuf.fr	contact@manuf.fr
100	Acme Audio	USA	\N	\N	3.20	150000000	1950	\N	\N	\N
101	Vintage Sound Co.	UK	\N	\N	4.10	120000000	1965	\N	\N	\N
102	RetroWave Electronics	Germany	\N	\N	2.80	110000000	1970	\N	\N	\N
103	ManuA	USA	5000000000.00	500000000.00	20.00	500000	1980	New York, USA	https://www.manua.com	contact@manua.com
104	ManuB	Germany	7000000000.00	800000000.00	30.00	800000	1970	Berlin, Germany	https://www.manub.de	info@manub.de
105	ManuC	Japan	1000000000.00	100000000.00	2.00	500	1990	Osaka, Japan	https://www.manuc.jp	support@manuc.jp
106	ManuD	South Korea	1500000000.00	150000000.00	3.00	800	1985	Seoul, South Korea	https://www.manud.kr	help@manud.kr
107	ManuE	China	20000000000.00	2000000000.00	25.00	2000000	1960	Shenzhen, China	https://www.manue.cn	service@manue.cn
108	ManuF	France	18000000000.00	1800000000.00	22.00	1500000	1965	Paris, France	https://www.manuf.fr	contact@manuf.fr
110	Acme Audio	USA	\N	\N	3.20	150000000	1950	\N	\N	\N
111	Vintage Sound Co.	UK	\N	\N	4.10	120000000	1965	\N	\N	\N
112	RetroWave Electronics	Germany	\N	\N	2.80	110000000	1970	\N	\N	\N
113	ManuA	USA	5000000000.00	500000000.00	20.00	500000	1980	New York, USA	https://www.manua.com	contact@manua.com
114	ManuB	Germany	7000000000.00	800000000.00	30.00	800000	1970	Berlin, Germany	https://www.manub.de	info@manub.de
115	ManuC	Japan	1000000000.00	100000000.00	2.00	500	1990	Osaka, Japan	https://www.manuc.jp	support@manuc.jp
116	ManuD	South Korea	1500000000.00	150000000.00	3.00	800	1985	Seoul, South Korea	https://www.manud.kr	help@manud.kr
117	ManuE	China	20000000000.00	2000000000.00	25.00	2000000	1960	Shenzhen, China	https://www.manue.cn	service@manue.cn
118	ManuF	France	18000000000.00	1800000000.00	22.00	1500000	1965	Paris, France	https://www.manuf.fr	contact@manuf.fr
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (record_id, headphone_id, user_id, start_time, end_time, usage_duration_minutes, volume_level_percent, battery_consumed_percent, noise_cancellation_used, microphone_used, audio_quality_rating, comfort_rating) FROM stdin;
1	1	101	2023-10-01 10:00:00	2023-10-01 12:00:00	120	70	20	1	1	5	4
2	2	102	2023-10-02 14:00:00	2023-10-02 16:30:00	150	80	30	1	0	4	5
3	3	103	2023-10-03 09:00:00	2023-10-03 11:00:00	120	60	\N	0	0	5	5
10	1	201	2023-10-01 11:00:00	2023-10-01 11:45:00	45	75	60	1	1	4	4
11	2	202	2023-10-01 13:00:00	2023-10-01 13:50:00	50	80	55	1	0	3	5
12	3	203	2023-10-01 15:00:00	2023-10-01 15:55:00	55	85	70	1	1	5	5
100	101	\N	\N	\N	120	85	90	\N	\N	3	\N
101	102	\N	\N	\N	90	90	70	\N	\N	2	\N
102	103	\N	\N	\N	150	82	120	\N	\N	3	\N
103	1	201	2023-10-01 11:00:00	2023-10-01 11:45:00	45	75	60	1	1	4	4
104	2	202	2023-10-01 13:00:00	2023-10-01 13:50:00	50	80	55	1	0	3	5
105	3	203	2023-10-01 15:00:00	2023-10-01 15:55:00	55	85	70	1	1	5	5
106	1	201	2023-10-01 11:00:00	2023-10-01 11:45:00	45	75	60	1	1	4	4
107	2	202	2023-10-01 13:00:00	2023-10-01 13:50:00	50	80	55	1	0	3	5
108	3	203	2023-10-01 15:00:00	2023-10-01 15:55:00	55	85	70	1	1	5	5
\.


--
-- Name: audio_data audio_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audio_data
    ADD CONSTRAINT audio_data_pkey PRIMARY KEY (audio_id);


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
-- Name: headphones headphones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.headphones
    ADD CONSTRAINT headphones_pkey PRIMARY KEY (headphone_id);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturer_id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (record_id);


--
-- PostgreSQL database dump complete
--

