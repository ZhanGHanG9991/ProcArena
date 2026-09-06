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
-- Name: hardware_specs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hardware_specs (
    spec_id integer NOT NULL,
    phone_id integer,
    cpu_clock_speed_ghz double precision,
    gpu_cores integer,
    ram_gb integer,
    storage_gb integer,
    storage_read_speed_mbps integer,
    storage_write_speed_mbps integer,
    camera_main_mp double precision,
    camera_front_mp double precision,
    battery_life_hours double precision,
    charging_speed_watts double precision,
    wireless_charging_speed_watts double precision
);


ALTER TABLE public.hardware_specs OWNER TO postgres;

--
-- Name: network_performance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.network_performance (
    network_id integer NOT NULL,
    phone_id integer,
    download_speed_mbps double precision,
    upload_speed_mbps double precision,
    latency_ms double precision,
    signal_strength_dbm double precision,
    wifi_speed_mbps double precision,
    bluetooth_range_meters double precision
);


ALTER TABLE public.network_performance OWNER TO postgres;

--
-- Name: performance_metrics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance_metrics (
    metric_id integer NOT NULL,
    phone_id integer,
    geekbench_single_core_score integer,
    geekbench_multi_core_score integer,
    antutu_score integer,
    gfxbench_fps double precision,
    pcmark_score integer,
    battery_life_video_playback_hours double precision,
    battery_life_web_browsing_hours double precision,
    thermal_throttling_percentage double precision
);


ALTER TABLE public.performance_metrics OWNER TO postgres;

--
-- Name: phones; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phones (
    phone_id integer NOT NULL,
    release_year integer,
    weight_grams double precision,
    screen_size_inches double precision,
    screen_resolution_width integer,
    screen_resolution_height integer,
    battery_capacity_mah integer,
    price_usd numeric(10,2),
    thickness_mm double precision,
    width_mm double precision,
    height_mm double precision,
    pixel_density_ppi integer
);


ALTER TABLE public.phones OWNER TO postgres;

--
-- Name: sales_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales_data (
    sale_id integer NOT NULL,
    phone_id integer,
    units_sold integer,
    revenue_usd numeric(15,2),
    sale_year integer,
    sale_month integer,
    discount_percentage double precision,
    customer_satisfaction_score double precision,
    return_rate_percentage double precision
);


ALTER TABLE public.sales_data OWNER TO postgres;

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
-- Data for Name: hardware_specs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hardware_specs (spec_id, phone_id, cpu_clock_speed_ghz, gpu_cores, ram_gb, storage_gb, storage_read_speed_mbps, storage_write_speed_mbps, camera_main_mp, camera_front_mp, battery_life_hours, charging_speed_watts, wireless_charging_speed_watts) FROM stdin;
1	1	3.2	6	8	128	2100	1200	12	8	24	25	15
2	2	3.8	8	12	256	3500	2500	50	12	30	65	20
3	3	2.8	4	6	64	1800	900	16	5	20	18	10
4	4	4	12	16	512	5000	4000	108	16	36	120	30
5	5	3	5	8	256	2500	1500	12	10	22	30	18
6	22	3.5	8	16	1024	6000	5000	200	40	1110	100	50
7	23	4.2	12	24	2048	7000	6000	250	60	1500	240	80
8	36	3	6	8	128	2000	1000	12	8	30	25	15
9	39	2.5	6	8	128	2000	1000	12	8	18	18	10
10	40	3.2	8	12	256	500	300	108	16	20	65	30
11	42	5	12	1024	2048	100000	50000	200	40	20	100	50
12	43	4	8	12	1024	5000	4000	50	20	50	1000	500
15	47	4.5	12	24	4096	8000	6000	150	60	900000	100	50
16	48	5	12	32	2048	10000	8000	200	40	1500	1200	600
17	49	3.8	10	16	512	4500	3000	64	20	20	65	30
18	50	3.5	8	12	256	3000	1500	50	16	18	65	30
\.


--
-- Data for Name: network_performance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.network_performance (network_id, phone_id, download_speed_mbps, upload_speed_mbps, latency_ms, signal_strength_dbm, wifi_speed_mbps, bluetooth_range_meters) FROM stdin;
1	1	120	50	30	-70	600	10
2	2	150	60	25	-65	800	12
3	3	100	40	35	-75	500	8
4	4	200	80	20	-60	1000	15
5	5	110	45	32	-72	550	9
6	30	2500000	1000000	0.1	-50	2000000	100
7	33	100000	50000	0.05	-30	1000000	200
8	50	1000	500	15	-60	900	10
\.


--
-- Data for Name: performance_metrics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance_metrics (metric_id, phone_id, geekbench_single_core_score, geekbench_multi_core_score, antutu_score, gfxbench_fps, pcmark_score, battery_life_video_playback_hours, battery_life_web_browsing_hours, thermal_throttling_percentage) FROM stdin;
1	1	1200	3500	450000	60	8500	15	12	5
2	2	1600	4800	750000	90	12000	20	18	3
3	3	900	2800	300000	45	6000	12	10	8
4	4	1800	5500	950000	120	15000	25	22	2
5	5	1100	3200	400000	55	8000	14	11	6
6	24	1300	4000	500000	75	9000	25	20	4
7	26	1400	4200	600000	85	10000	150	130	3.5
12	44	2000	6000	1000000	150	20000	1000	900	1
13	45	1600	4800	750000	30	12000	148	130	3
14	46	1000	3000	400000	50	8500	15	12	200
\.


--
-- Data for Name: phones; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phones (phone_id, release_year, weight_grams, screen_size_inches, screen_resolution_width, screen_resolution_height, battery_capacity_mah, price_usd, thickness_mm, width_mm, height_mm, pixel_density_ppi) FROM stdin;
1	2022	189	6.1	1080	2340	4000	799.99	7.65	71.5	146.7	422
2	2023	203	6.7	1440	3200	5000	1099.99	8.1	75.9	160.9	515
3	2021	196	6.4	1080	2400	4500	699.99	8.3	73.3	159.8	411
4	2023	210	6.9	1440	3088	6000	1299.99	8.5	77.2	165.1	496
5	2022	174	5.8	1125	2436	3200	899.99	7.4	70.9	143.6	458
6	2022	189	6.1	1080	2340	4000	799.99	7.65	71.5	146.7	422
7	2023	203	6.7	1440	3200	5000	1099.99	8.1	75.9	160.9	515
8	2021	196	6.4	1080	2400	4500	699.99	8.3	73.3	159.8	411
9	2023	210	6.9	1440	3088	6000	1299.99	8.5	77.2	165.1	496
10	2022	174	5.8	1125	2436	3200	899.99	7.4	70.9	143.6	458
11	2022	189	6.1	1080	2340	4000	799.99	7.65	71.5	146.7	422
12	2023	203	6.7	1440	3200	5000	1099.99	8.1	75.9	160.9	515
13	2021	196	6.4	1080	2400	4500	699.99	8.3	73.3	159.8	411
14	2023	210	6.9	1440	3088	6000	1299.99	8.5	77.2	165.1	496
15	2022	174	5.8	1125	2436	3200	899.99	7.4	70.9	143.6	458
16	2022	189	6.1	1080	2340	4000	799.99	7.65	71.5	146.7	422
17	2023	203	6.7	1440	3200	5000	1099.99	8.1	75.9	160.9	515
18	2021	196	6.4	1080	2400	4500	699.99	8.3	73.3	159.8	411
19	2023	210	6.9	1440	3088	6000	1299.99	8.5	77.2	165.1	496
20	2022	174	5.8	1125	2436	3200	899.99	7.4	70.9	143.6	458
21	2023	195	6.5	1080	2400	4500	899.99	7.9	72.5	150	430
22	2024	250	6.8	1200	2600	150000	1299.99	9.5	78	162	500
23	2025	300	6.9	1440	3088	1500000	1999.99	10	80	170	550
24	2023	220	6.5	1080	2400	4500	499.99	8.2	74.5	158	450
25	2024	350	7.2	1440	3088	100000	1499.99	12	85	170	500
26	2023	280	6.5	1080	2400	80000	899.99	9.5	76	160	450
27	2020	210	6.2	1080	2340	4200	749.99	8	72	150	400
28	2020	205	6	720	1600	4050	699.99	8.5	73	148	380
29	2024	400	7.5	1440	3088	1000000	1000000.00	15	90	180	600
30	2024	150	5	1920	1080	2000	999.99	5	60	120	400
31	2021	180	6.1	1080	2340	4500	899.99	7.5	70	145	420
32	2021	190	6.4	1440	3088	5000	1099.99	8	76	160	515
33	2025	200	6	1920	1080	5000	1499.99	7	75	150	400
34	2023	185	5.9	1080	2200	4100	799.99	7.8	70	145	430
35	2025	300	100	100000	50000	2000	1999.99	20	2000	1000	11180
36	2023	220	6.2	1080	2340	4200	499.99	8	72	150	400
37	2024	149.99	6.2	1080	2340	3000	499.99	6.5	68	140	415
38	2025	200	10	100000	50000	2000	999.99	10	2000	1000	10000
39	2023	190	6.5	1080	2340	4000	799.99	8	73	155	420
40	2024	210	6.8	1440	3088	4500	899.99	8	74	158	500
41	2023	200	6.5	1080	2340	5000	799.99	8	73	155	420
42	2025	250	6.9	1440	3088	100000	1999.99	12	80	165	550
43	2025	300	6	1920	1080	100000	999999.99	15	75	150	300
44	2025	400	7	2000	3000	1000000	999999.99	20	80	180	600
45	2024	250	6.7	1440	3200	10000	899.99	8.5	75.9	160.9	515
46	2023	220	6.2	1080	2340	4000	799.99	7.8	71.5	146.7	422
47	2025	350	5.5	1440	2560	1000000	999999.99	18	70	140	500
48	2025	400	6.8	1440	3088	1200000	999999.99	20	85	170	550
49	2024	300	7.2	1440	3088	5000	1299.99	9	78	165	450
50	2023	220	6.5	1080	2400	5000	899.99	8.2	74	158	450
\.


--
-- Data for Name: sales_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sales_data (sale_id, phone_id, units_sold, revenue_usd, sale_year, sale_month, discount_percentage, customer_satisfaction_score, return_rate_percentage) FROM stdin;
1	1	50000	39999500.00	2022	10	0	4.5	2
2	2	30000	32999700.00	2023	3	5	4.8	1.5
3	3	80000	55999200.00	2021	7	10	4.2	3
4	4	20000	25999800.00	2023	5	0	4.9	1
5	5	60000	53999400.00	2022	12	15	4.6	2.5
6	27	10000	7499900.00	2020	11	5	3.8	6
7	28	15000	10499850.00	2020	9	0	4.5	2
8	29	5000	500000000.00	2024	1	0	3.5	5
9	31	100000	89999000.00	2021	5	5	8.5	4.5
10	32	80000	87999200.00	2021	8	10	9	3
11	1	5000	3999950.00	2022	1	0	4.5	2
12	1	6000	4799940.00	2022	2	0	4.5	2
13	1	9000	7199910.00	2022	3	0	4.5	2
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
-- Name: hardware_specs hardware_specs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hardware_specs
    ADD CONSTRAINT hardware_specs_pkey PRIMARY KEY (spec_id);


--
-- Name: network_performance network_performance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.network_performance
    ADD CONSTRAINT network_performance_pkey PRIMARY KEY (network_id);


--
-- Name: performance_metrics performance_metrics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance_metrics
    ADD CONSTRAINT performance_metrics_pkey PRIMARY KEY (metric_id);


--
-- Name: phones phones_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phones
    ADD CONSTRAINT phones_pkey PRIMARY KEY (phone_id);


--
-- Name: sales_data sales_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales_data
    ADD CONSTRAINT sales_data_pkey PRIMARY KEY (sale_id);


--
-- PostgreSQL database dump complete
--

