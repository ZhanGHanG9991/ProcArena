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
-- Name: historicalrainfallanalysis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.historicalrainfallanalysis (
    id integer NOT NULL,
    gaugeid integer,
    analysistime character varying(20),
    datastarttime character varying(20),
    dataendtime character varying(20),
    totalrainfallmm numeric(15,2),
    averagerainfallintensitymmh numeric(10,2),
    maxrainfallintensitymmh numeric(10,2),
    minrainfallintensitymmh numeric(10,2),
    analysisresult text
);


ALTER TABLE public.historicalrainfallanalysis OWNER TO postgres;

--
-- Name: rainfalldata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rainfalldata (
    id integer NOT NULL,
    gaugeid integer,
    collectiontime character varying(20),
    rainfallmm numeric(10,2),
    rainfallintensitymmh numeric(10,2),
    temperaturecelsius numeric(10,2),
    humiditypercent numeric(10,2),
    windspeedmps numeric(10,2),
    winddirectiondegrees numeric(10,2),
    atmosphericpressurehpa numeric(10,2),
    notes text
);


ALTER TABLE public.rainfalldata OWNER TO postgres;

--
-- Name: rainfallwarningrule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rainfallwarningrule (
    id integer NOT NULL,
    rulename character varying(100),
    parametertype character varying(100),
    thresholdvalue numeric(15,2),
    thresholdunit character varying(50),
    conditionoperator character varying(10),
    severitylevel integer,
    actiontype character varying(100),
    ruledescription text,
    isactive smallint
);


ALTER TABLE public.rainfallwarningrule OWNER TO postgres;

--
-- Name: raingauge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.raingauge (
    id integer NOT NULL,
    gaugemodel character varying(100),
    installationlocation character varying(255),
    manufacturedate character varying(20),
    installationdate character varying(20),
    manufacturer character varying(100),
    status character varying(50),
    latitude numeric(10,6),
    longitude numeric(10,6),
    elevationmeters numeric(10,2),
    notes text
);


ALTER TABLE public.raingauge OWNER TO postgres;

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
-- Data for Name: historicalrainfallanalysis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.historicalrainfallanalysis (id, gaugeid, analysistime, datastarttime, dataendtime, totalrainfallmm, averagerainfallintensitymmh, maxrainfallintensitymmh, minrainfallintensitymmh, analysisresult) FROM stdin;
1	1	2023-10-01 14:30:00	2023-09-01 00:00:00	2023-09-30 23:59:59	150.50	5.20	15.00	0.50	September rainfall analysis: Moderate rainfall with occasional heavy downpours.
2	2	2023-09-25 08:15:00	2023-08-01 00:00:00	2023-08-31 23:59:59	200.75	6.80	20.00	1.00	August rainfall analysis: Heavy rainfall with consistent intensity.
3	3	2023-08-15 12:45:00	2023-07-01 00:00:00	2023-07-31 23:59:59	300.20	10.50	25.00	2.00	July rainfall analysis: Extreme rainfall with high intensity.
4	4	2023-07-10 16:20:00	2023-06-01 00:00:00	2023-06-30 23:59:59	100.00	3.50	12.00	0.20	June rainfall analysis: Moderate rainfall with light intensity.
5	5	2023-06-05 09:00:00	2023-05-01 00:00:00	2023-05-31 23:59:59	50.00	1.80	8.00	0.10	May rainfall analysis: Light rainfall with low intensity.
6	6	2023-05-20 11:10:00	2023-04-01 00:00:00	2023-04-30 23:59:59	120.30	4.00	10.00	0.50	April rainfall analysis: Moderate rainfall with occasional heavy downpours.
7	7	2023-04-15 18:30:00	2023-03-01 00:00:00	2023-03-31 23:59:59	80.00	2.70	7.00	0.30	March rainfall analysis: Light rainfall with consistent intensity.
8	1	2023-11-01 10:00:00	2023-10-01 00:00:00	2023-10-31 23:59:59	10500.00	15.20	35.00	2.50	Extreme rainfall in October
9	1	2023-12-01 10:00:00	2023-11-01 00:00:00	2023-11-30 23:59:59	12000.00	18.80	40.00	3.00	Record-breaking November rainfall
11	8	2023-12-31 23:59:59	2023-01-01 00:00:00	2023-12-31 23:59:59	1600.00	5.00	100.00	0.00	High annual rainfall
12	8	2022-12-31 23:59:59	2022-01-01 00:00:00	2022-12-31 23:59:59	1550.00	4.80	95.00	0.00	High annual rainfall
13	8	2021-12-31 23:59:59	2021-01-01 00:00:00	2021-12-31 23:59:59	1520.00	4.60	90.00	0.00	High annual rainfall
16	2	2023-07-05 15:00:00	2023-07-01 00:00:00	2023-07-04 23:59:59	850.00	120.50	1050.00	15.00	Extreme rainfall event in July
17	2	2023-08-10 09:30:00	2023-08-05 00:00:00	2023-08-09 23:59:59	920.00	135.75	1200.00	20.00	Record-breaking rainfall intensity
18	2	2023-09-15 14:45:00	2023-09-10 00:00:00	2023-09-14 23:59:59	780.00	110.25	1500.00	18.00	Typhoon-induced heavy rainfall
\.


--
-- Data for Name: rainfalldata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rainfalldata (id, gaugeid, collectiontime, rainfallmm, rainfallintensitymmh, temperaturecelsius, humiditypercent, windspeedmps, winddirectiondegrees, atmosphericpressurehpa, notes) FROM stdin;
1	1	2023-10-01 14:30:00	15.50	5.20	22.30	65.00	3.50	120.00	1013.25	Moderate rainfall with light wind.
2	2	2023-09-25 08:15:00	8.75	2.10	18.50	70.00	2.00	90.00	1012.50	Light rainfall with calm wind.
3	3	2023-08-15 12:45:00	30.20	10.50	25.00	80.00	5.00	150.00	1010.00	Heavy rainfall with moderate wind.
4	4	2023-07-10 16:20:00	5.00	1.50	20.00	60.00	1.50	180.00	1014.00	Light rainfall with calm wind.
5	5	2023-06-05 09:00:00	50.00	15.00	28.00	85.00	7.00	200.00	1008.00	Extreme rainfall with strong wind.
6	6	2023-05-20 11:10:00	12.30	3.80	19.50	75.00	4.00	100.00	1011.50	Moderate rainfall with light wind.
7	7	2023-04-15 18:30:00	25.00	8.00	24.00	78.00	6.00	170.00	1009.00	Heavy rainfall with moderate wind.
10	1	2023-06-01 08:00:00	15.00	5.00	22.00	65.00	3.50	120.00	1013.25	Morning rainfall
11	1	2023-06-01 10:00:00	25.00	8.00	23.00	68.00	4.00	125.00	1012.50	Increasing intensity
12	1	2023-07-15 14:00:00	10.00	3.00	26.00	70.00	2.50	110.00	1011.00	Afternoon light rain
13	1	2023-07-15 17:00:00	30.00	10.00	24.00	75.00	5.00	130.00	1010.00	Heavy rain later
14	1	2023-09-01 09:30:00	8.00	2.50	20.00	60.00	3.00	100.00	1014.00	Early September rain
15	1	2023-09-01 11:00:00	20.00	6.50	21.00	65.00	4.50	115.00	1013.00	Intensity increased
20	3	2023-08-15 14:30:00	0.00	0.00	105.50	220.00	0.00	0.00	1010.00	Sensor malfunction during heat wave
21	4	2023-07-20 12:45:00	0.00	0.00	120.00	250.00	0.00	0.00	1008.00	Extreme conditions - possible sensor failure
22	5	2023-09-05 16:20:00	0.00	0.00	110.20	210.00	0.00	0.00	1012.00	Abnormal readings after lightning strike
23	3	2023-08-16 15:00:00	0.00	0.00	102.00	205.00	0.00	0.00	1011.00	Continued sensor issues
24	2	2023-07-28 18:00:00	10500.00	350.00	25.00	95.00	12.00	180.00	1005.00	Extreme flood event - typhoon rainfall
25	2	2023-08-15 12:00:00	12000.00	400.00	24.50	98.00	15.00	170.00	1003.00	Record-breaking rainfall - station flooded
26	2	2023-09-02 06:00:00	15000.00	500.00	23.00	99.00	18.00	160.00	1002.00	Catastrophic rainfall - sensor damage suspected
30	3	2023-03-10 08:00:00	12.00	4.00	18.00	75.00	3.00	120.00	1012.00	Morning light rain
31	3	2023-03-10 10:30:00	25.00	8.50	19.00	80.00	4.50	130.00	1011.00	Increasing intensity
32	3	2023-06-15 14:00:00	8.00	2.50	26.00	85.00	8.00	150.00	1005.00	Pre-typhoon rain
33	3	2023-06-15 16:45:00	50.00	20.00	24.00	90.00	15.00	160.00	1002.00	Typhoon heavy rain
34	3	2023-09-05 09:15:00	15.00	5.00	22.00	78.00	4.00	110.00	1010.00	September shower
35	3	2023-09-05 12:00:00	10.00	3.00	23.00	75.00	5.00	120.00	1009.00	Rain decreasing
40	3	2023-07-10 14:30:00	150.00	1000.00	25.00	95.00	15.00	180.00	1000.00	Extreme rainfall intensity - typhoon event
41	3	2023-08-05 18:45:00	200.00	1000.00	24.00	98.00	18.00	170.00	998.00	Record rainfall intensity - sensor check needed
42	3	2023-09-12 16:20:00	180.00	1000.00	23.50	97.00	16.00	160.00	1001.00	Catastrophic rainfall - possible sensor error
43	2	2024-01-15 02:30:00	0.00	0.00	-220.00	5.00	0.80	270.00	1012.00	极寒天气测试数据
46	1	2024-02-01 10:00:00	55.00	10.00	25.00	80.00	4.50	180.00	1008.00	Exceeds threshold
47	2	2024-02-01 12:00:00	60.00	12.00	24.00	85.00	5.00	200.00	1006.50	Exceeds threshold
48	3	2024-02-01 14:00:00	70.00	15.00	26.00	90.00	6.00	220.00	1005.00	Exceeds threshold
49	1	2024-03-01 10:00:00	10000.00	500.00	25.00	80.00	6.00	180.00	1000.00	Extreme rainfall event
50	2	2024-03-01 12:00:00	12000.00	600.00	24.00	85.00	7.00	200.00	995.00	Record-breaking rainfall
51	3	2024-03-01 14:00:00	15000.00	750.00	26.00	90.00	8.00	220.00	990.00	Historical flood level
52	1	2024-04-01 10:00:00	50.00	5.00	25.00	80.00	120.00	180.00	1005.00	High wind speed
53	2	2024-04-01 12:00:00	60.00	6.00	24.00	85.00	150.00	200.00	1003.50	Extreme wind event
54	3	2024-04-01 14:00:00	70.00	7.00	26.00	90.00	90.00	800.00	1002.00	Abnormal wind direction
61	3	2024-07-01 10:00:00	60.00	100.00	25.00	80.00	5.00	180.00	1010.00	Exceeds threshold
62	3	2024-07-01 12:00:00	70.00	100.00	24.00	85.00	6.00	200.00	1008.00	Exceeds threshold
63	3	2024-07-01 14:00:00	80.00	100.00	26.00	90.00	7.00	220.00	1005.00	Exceeds threshold
\.


--
-- Data for Name: rainfallwarningrule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rainfallwarningrule (id, rulename, parametertype, thresholdvalue, thresholdunit, conditionoperator, severitylevel, actiontype, ruledescription, isactive) FROM stdin;
1	Heavy Rainfall Alert	Rainfall	50.00	mm	>	9	Issue Public Warning	Triggered when rainfall exceeds 50 mm. Indicates potential flooding risk.	1
2	High Rainfall Intensity Alert	Rainfall Intensity	10.00	mm/h	>	8	Notify Authorities	Triggered when rainfall intensity exceeds 10 mm/h. Indicates heavy downpour.	1
3	Low Rainfall Alert	Rainfall	5.00	mm	<	6	Monitor Drought Conditions	Triggered when rainfall drops below 5 mm. Indicates potential drought.	1
4	Extreme Rainfall Alert	Rainfall	100.00	mm	>	10	Evacuate Affected Areas	Triggered when rainfall exceeds 100 mm. Indicates severe flooding risk.	1
5	Moderate Rainfall Intensity Alert	Rainfall Intensity	5.00	mm/h	>	7	Issue Local Warning	Triggered when rainfall intensity exceeds 5 mm/h. Indicates moderate rain.	1
6	Light Rainfall Alert	Rainfall	1.00	mm	<	5	Monitor Water Supply	Triggered when rainfall drops below 1 mm. Indicates very dry conditions.	1
7	High Wind with Rainfall Alert	Wind Speed	10.00	m/s	>	8	Issue Storm Warning	Triggered when wind speed exceeds 10 m/s during rainfall. Indicates storm conditions.	1
8	Heavy Rainfall Alert	Rainfall	50.00	mm	>	9	Issue Public Warning	Triggered when rainfall exceeds 50 mm	1
9	Extreme Rainfall Alert	Rainfall	5000.00	mm	>	10	Evacuate Affected Areas	Triggered when rainfall exceeds 5000 mm	1
10	High Rainfall Alert	Rainfall	50.00	mm	>	8	Notify Authorities	Triggered when rainfall exceeds 50 mm	1
\.


--
-- Data for Name: raingauge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.raingauge (id, gaugemodel, installationlocation, manufacturedate, installationdate, manufacturer, status, latitude, longitude, elevationmeters, notes) FROM stdin;
1	RG-100	Mountainside, Sichuan	2022-03-15	2022-04-10	RainTech	Running	30.658601	104.064762	1200.50	Monitoring rainfall in mountainous region.
2	RG-200	Urban Area, Beijing	2021-05-20	2021-06-05	HydroSense	Maintenance	39.904202	116.407394	50.00	Currently under maintenance for sensor calibration.
3	RG-150	Coastal Area, Shanghai	2023-01-10	2023-02-01	RainTech	Running	31.230416	121.473701	10.00	Monitoring rainfall in coastal region.
4	RG-300	Plateau, Tibet	2020-08-12	2020-09-01	HydroSense	Stopped	29.654084	91.110221	4500.00	Station temporarily stopped due to extreme weather conditions.
5	RG-250	Forest Area, Yunnan	2022-07-18	2022-08-05	RainTech	Running	25.045806	102.709999	1800.00	Monitoring rainfall in forested region.
6	RG-400	Desert Area, Xinjiang	2023-05-22	2023-06-10	HydroSense	Running	41.112900	85.240104	800.00	Monitoring rainfall in desert region.
7	RG-350	Rural Area, Henan	2021-04-30	2021-05-15	RainTech	Running	34.747847	113.624931	200.00	Monitoring rainfall in rural region.
8	RG-800	Mountainous Area, Yunnan	2020-06-15	2020-07-01	RainTech	Running	25.045806	102.709999	1000.00	Potential long-term monitoring site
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
-- Name: historicalrainfallanalysis historicalrainfallanalysis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historicalrainfallanalysis
    ADD CONSTRAINT historicalrainfallanalysis_pkey PRIMARY KEY (id);


--
-- Name: rainfalldata rainfalldata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rainfalldata
    ADD CONSTRAINT rainfalldata_pkey PRIMARY KEY (id);


--
-- Name: rainfallwarningrule rainfallwarningrule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rainfallwarningrule
    ADD CONSTRAINT rainfallwarningrule_pkey PRIMARY KEY (id);


--
-- Name: raingauge raingauge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.raingauge
    ADD CONSTRAINT raingauge_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

