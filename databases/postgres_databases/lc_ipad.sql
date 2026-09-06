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
-- Name: tabletbasicinfo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tabletbasicinfo (
    id integer NOT NULL,
    modelname character varying(255),
    releasedate character varying(20),
    weightgrams numeric(10,2),
    dimensions character varying(50),
    screensizeinches numeric(5,2),
    resolutionwidth integer,
    resolutionheight integer,
    batterycapacitymah integer,
    storageoptionsgb character varying(100),
    priceusd numeric(10,2)
);


ALTER TABLE public.tabletbasicinfo OWNER TO postgres;

--
-- Name: tabletbatteryperformance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tabletbatteryperformance (
    id integer NOT NULL,
    tabletid integer,
    batterylifehours numeric(5,2),
    chargingtimeminutes integer,
    standbytimehours numeric(5,2),
    fastchargingwattage numeric(5,2),
    wirelesscharging smallint,
    batteryhealthpercent numeric(5,2),
    chargecycles integer,
    dischargeratema numeric(10,2),
    temperaturecelsius numeric(5,2)
);


ALTER TABLE public.tabletbatteryperformance OWNER TO postgres;

--
-- Name: tabletcameraperformance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tabletcameraperformance (
    id integer NOT NULL,
    tabletid integer,
    rearcameramp numeric(5,2),
    frontcameramp numeric(5,2),
    aperturerear numeric(3,1),
    aperturefront numeric(3,1),
    videoresolution character varying(50),
    frameratefps integer,
    opticalzoomx numeric(3,1),
    digitalzoomx numeric(3,1),
    lowlightperformancedb numeric(5,2)
);


ALTER TABLE public.tabletcameraperformance OWNER TO postgres;

--
-- Name: tabletperformancedata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tabletperformancedata (
    id integer NOT NULL,
    tabletid integer,
    cpumodel character varying(100),
    cpucores integer,
    cpuspeedghz numeric(5,2),
    ramgb integer,
    gpumodel character varying(100),
    antutuscore integer,
    geekbenchsinglecore integer,
    geekbenchmulticore integer,
    thermalthrottlingpercent numeric(5,2)
);


ALTER TABLE public.tabletperformancedata OWNER TO postgres;

--
-- Data for Name: tabletbasicinfo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tabletbasicinfo (id, modelname, releasedate, weightgrams, dimensions, screensizeinches, resolutionwidth, resolutionheight, batterycapacitymah, storageoptionsgb, priceusd) FROM stdin;
1	iPad Pro 12.9 (2022)	2022-10-18	682.00	280.6x214.9x6.4	12.90	2732	2048	10758	128,256,512,1024	1099.00
2	Samsung Galaxy Tab S8 Ultra	2022-02-25	728.00	326.4x208.6x5.5	14.60	2960	1848	11200	128,256,512	1099.99
3	Microsoft Surface Pro 9	2022-10-25	891.00	287x209x9.3	13.00	2880	1920	9500	128,256,512,1024	999.99
4	Huawei MatePad Pro 12.6	2021-06-02	609.00	286.5x184.7x6.7	12.60	2560	1600	10050	128,256,512	899.00
5	Lenovo Tab P12 Pro	2021-09-09	565.00	285.6x184.5x5.6	12.60	2560	1600	10200	128,256	899.99
7	HeavyDutyTablet	\N	100000.00	\N	\N	\N	\N	\N	\N	\N
8	GiantScreenTablet	\N	\N	\N	100.00	\N	\N	\N	\N	\N
9	GiantDimensionTablet	\N	\N	10000x10000x10000	\N	\N	\N	\N	\N	\N
10	UltraResTablet	\N	\N	\N	\N	100000	\N	\N	\N	\N
11	UltraResTablet	\N	\N	\N	\N	\N	100000	\N	\N	\N
12	MegaBatteryTablet	\N	\N	\N	\N	\N	\N	1000000	\N	\N
15	ThousandCoreTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
16	UltraSpeedTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
17	UltraSpeedTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
18	HighRAMTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
19	HighAntutuTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
20	HighGeekbenchTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
21	ExtremeThermalTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
22	ExtremeThermalTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
23	ExtremeThermalTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
24	LongLifeBatteryTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
25	LongLifeBatteryTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
26	RecentPowerTablet	2024-11-26	\N	\N	\N	\N	\N	5000	\N	\N
27	FastChargeTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
28	SlowChargeTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
29	RecentStandbyTablet	2024-11-26	\N	\N	\N	\N	\N	8000	\N	\N
30	LongStandbyTablet	\N	\N	\N	\N	\N	\N	10000	\N	\N
31	LongStandbyTablet	\N	\N	\N	\N	\N	\N	10000	\N	\N
32	FastChargeAnalysisTablet	2024-11-26	\N	\N	\N	\N	\N	6000	\N	\N
33	HighPowerChargeTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
34	ExtremeFastChargeTablet	\N	\N	\N	\N	\N	\N	8000	\N	\N
35	HealthAnalysisTablet	2024-11-26	\N	\N	\N	\N	\N	7000	\N	\N
36	LowBatteryHealthTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
37	SuperHealthTablet	\N	\N	\N	\N	\N	\N	5000	\N	\N
38	CycleAnalysisTablet	2024-11-26	\N	\N	\N	\N	\N	6000	\N	\N
39	HighCycleTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
40	ExtremeCycleTablet	\N	\N	\N	\N	\N	\N	5000	\N	\N
41	DischargeAnalysisTablet	2024-11-26	\N	\N	\N	\N	\N	7500	\N	\N
42	HighDischargeTablet	\N	\N	\N	\N	\N	\N	10000	\N	\N
43	TempChargingAnalysisTablet	2024-11-26	\N	\N	\N	\N	\N	8000	\N	\N
44	HighTempTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
45	ExtremeTempTablet	\N	\N	\N	\N	\N	\N	5000	\N	\N
46	HighResCameraTablet	2024-11-26	\N	\N	\N	\N	\N	\N	\N	\N
47	100MPTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
48	PhotoStorageTablet	\N	\N	\N	\N	\N	\N	\N	32	\N
49	HighResPhotoTablet	\N	\N	\N	\N	\N	\N	10000	128	\N
50	LowLightTablet	2024-11-26	\N	\N	\N	\N	\N	\N	\N	\N
52	LowApertureTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
53	UltraApertureTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
54	ApertureComparisonTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
55	BrightnessCalcTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
56	PhotoStorage64GBTablet	\N	\N	\N	\N	\N	\N	\N	64	\N
57	UltraApertureDisplayTablet	\N	\N	\N	\N	2560	1600	\N	\N	\N
58	VideoDataAnalysisTablet	2024-11-26	\N	\N	\N	\N	\N	\N	\N	\N
59	UltraResVideoTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
60	LongLifeTablet	\N	\N	\N	\N	\N	\N	10000	\N	\N
61	HighDensityTablet	\N	\N	\N	10.50	2560	1600	\N	\N	\N
62	BatteryHealthTablet	\N	\N	\N	\N	\N	\N	8000	\N	\N
63	HighFPSRecordingTablet	\N	\N	\N	\N	\N	\N	50000	\N	\N
64	ZoomAnalysisTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
65	DualCameraStorageTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
66	ExtremeZoomTablet	\N	\N	\N	\N	2560	1600	\N	\N	\N
67	DigitalZoomHeightTablet	\N	\N	\N	10.00	\N	1600	\N	\N	\N
68	ExtremeDigitalZoomTablet	\N	\N	\N	\N	2560	1600	\N	\N	\N
69	LowLightCaptureTablet	\N	\N	\N	\N	\N	\N	\N	\N	\N
70	SNRLowLightTablet	\N	\N	\N	\N	2560	1600	\N	\N	\N
71	LowLightBatteryTablet	\N	\N	\N	\N	\N	\N	8000	\N	\N
72	ExtremeLowLightTablet	\N	\N	\N	\N	2560	1600	\N	\N	\N
\.


--
-- Data for Name: tabletbatteryperformance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tabletbatteryperformance (id, tabletid, batterylifehours, chargingtimeminutes, standbytimehours, fastchargingwattage, wirelesscharging, batteryhealthpercent, chargecycles, dischargeratema, temperaturecelsius) FROM stdin;
1	1	12.50	120	300.00	18.00	1	95.00	150	500.00	30.50
2	2	15.00	90	350.00	20.00	0	98.00	100	450.00	28.00
3	3	10.75	150	250.00	15.00	1	92.50	200	600.00	32.75
24	24	100.00	120	\N	\N	\N	\N	\N	\N	\N
25	25	100.00	120	\N	\N	\N	\N	\N	\N	\N
26	26	\N	90	\N	\N	\N	\N	\N	\N	\N
27	27	\N	45	\N	\N	\N	98.00	\N	\N	\N
28	28	\N	10000	\N	65.00	\N	95.00	\N	2000.00	25.00
29	29	\N	\N	500.00	\N	\N	\N	\N	\N	\N
31	31	\N	\N	100.00	\N	\N	97.00	\N	1000.00	22.00
32	32	\N	\N	\N	100.00	\N	\N	\N	\N	\N
33	33	\N	\N	\N	65.00	\N	96.00	\N	\N	\N
34	34	\N	\N	\N	100.00	\N	90.00	\N	3000.00	45.00
35	35	\N	\N	\N	\N	\N	92.00	\N	\N	\N
36	36	4.00	\N	\N	\N	\N	45.00	\N	\N	\N
37	37	20.00	\N	\N	\N	\N	100.00	\N	1500.00	25.00
38	38	\N	\N	\N	\N	\N	88.00	120	\N	\N
39	27	\N	\N	\N	\N	\N	40.00	600	\N	\N
40	40	\N	\N	\N	\N	\N	10.00	100000	500.00	50.00
41	41	\N	\N	\N	\N	\N	\N	\N	1500.00	\N
42	42	\N	\N	\N	\N	\N	85.00	\N	100000.00	35.00
43	43	\N	\N	\N	\N	\N	\N	\N	\N	40.00
44	44	\N	\N	\N	\N	\N	80.00	\N	\N	45.00
45	45	\N	\N	\N	\N	\N	20.00	\N	\N	100.00
49	49	\N	\N	\N	\N	\N	\N	\N	1000.00	\N
60	60	\N	\N	\N	\N	\N	\N	\N	2000.00	\N
62	62	\N	\N	\N	\N	\N	85.00	\N	\N	\N
63	63	\N	\N	\N	\N	\N	\N	\N	5000.00	\N
71	71	\N	\N	\N	\N	\N	\N	\N	500.00	\N
\.


--
-- Data for Name: tabletcameraperformance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tabletcameraperformance (id, tabletid, rearcameramp, frontcameramp, aperturerear, aperturefront, videoresolution, frameratefps, opticalzoomx, digitalzoomx, lowlightperformancedb) FROM stdin;
1	1	12.50	8.00	1.8	2.2	1920x1080	30	2.0	5.0	45.00
2	2	16.00	10.00	1.6	2.0	3840x2160	60	3.0	10.0	50.00
3	3	20.00	12.00	1.4	1.8	1920x1080	30	2.5	8.0	55.00
4	4	8.00	5.00	2.0	2.4	1280x720	30	1.5	3.0	40.00
5	5	48.00	16.00	1.7	2.2	3840x2160	60	5.0	12.0	60.00
6	6	12.30	7.50	1.9	2.1	1920x1080	30	2.0	6.0	47.50
7	7	64.00	20.00	1.5	1.8	7680x4320	120	10.0	20.0	65.00
46	46	48.00	\N	\N	\N	\N	\N	\N	\N	\N
47	47	100.00	\N	\N	\N	\N	\N	\N	\N	\N
48	48	\N	5.00	\N	\N	\N	\N	\N	\N	\N
49	49	\N	100.00	\N	\N	\N	\N	\N	\N	\N
50	50	\N	\N	1.8	\N	\N	\N	\N	\N	\N
52	52	\N	\N	3.2	\N	\N	\N	\N	\N	45.00
53	53	\N	\N	0.1	\N	\N	\N	\N	\N	\N
54	54	\N	\N	1.8	2.0	\N	\N	\N	\N	\N
55	55	\N	\N	1.6	2.4	\N	\N	\N	\N	\N
56	56	\N	\N	\N	2.2	\N	\N	\N	\N	\N
57	57	\N	\N	0.3	0.5	\N	\N	\N	\N	\N
58	58	\N	\N	\N	\N	3840x2160	60	\N	\N	\N
59	59	\N	\N	\N	\N	100000x100000	30	\N	\N	\N
64	64	\N	\N	\N	\N	\N	\N	5.0	10.0	\N
65	65	12.00	8.00	\N	\N	\N	\N	\N	\N	\N
66	66	\N	\N	\N	\N	\N	\N	10.0	20.0	\N
67	67	\N	\N	\N	\N	\N	\N	\N	10.0	\N
68	68	\N	\N	\N	\N	\N	\N	\N	10.0	\N
69	69	\N	\N	\N	\N	\N	\N	\N	\N	-10.00
70	70	\N	\N	\N	\N	\N	\N	\N	\N	-15.00
71	71	\N	\N	\N	\N	\N	\N	\N	\N	-12.00
72	72	\N	\N	\N	\N	\N	\N	\N	\N	-40.00
\.


--
-- Data for Name: tabletperformancedata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tabletperformancedata (id, tabletid, cpumodel, cpucores, cpuspeedghz, ramgb, gpumodel, antutuscore, geekbenchsinglecore, geekbenchmulticore, thermalthrottlingpercent) FROM stdin;
1	1	Snapdragon 888	8	2.84	8	Adreno 660	750000	1130	3700	5.00
2	2	Apple A14 Bionic	6	3.10	6	Apple GPU	800000	1600	4200	3.50
3	3	Exynos 2100	8	2.90	12	Mali-G78 MP14	730000	1100	3600	4.20
8	8	\N	1000	\N	\N	\N	\N	\N	\N	5.00
9	9	\N	\N	100.00	\N	\N	\N	\N	\N	10.00
10	10	\N	\N	\N	100	\N	\N	\N	\N	8.00
11	11	\N	\N	\N	\N	\N	1000000	\N	\N	7.50
12	12	\N	\N	\N	\N	\N	\N	100000	\N	6.00
13	13	\N	\N	3.00	\N	\N	\N	\N	\N	100.00
23	23	\N	\N	3.00	\N	\N	\N	\N	\N	100.00
27	27	\N	\N	\N	\N	\N	850000	1800	7200	5.20
33	33	\N	\N	\N	\N	\N	900000	1900	7500	6.50
36	36	\N	\N	\N	\N	\N	300000	800	3200	15.00
39	39	\N	\N	\N	\N	\N	250000	700	2800	18.00
44	44	\N	\N	\N	\N	\N	750000	1600	6400	12.50
52	52	\N	\N	\N	\N	\N	650000	1400	5600	\N
\.


--
-- Name: tabletbasicinfo tabletbasicinfo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tabletbasicinfo
    ADD CONSTRAINT tabletbasicinfo_pkey PRIMARY KEY (id);


--
-- Name: tabletbatteryperformance tabletbatteryperformance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tabletbatteryperformance
    ADD CONSTRAINT tabletbatteryperformance_pkey PRIMARY KEY (id);


--
-- Name: tabletcameraperformance tabletcameraperformance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tabletcameraperformance
    ADD CONSTRAINT tabletcameraperformance_pkey PRIMARY KEY (id);


--
-- Name: tabletperformancedata tabletperformancedata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tabletperformancedata
    ADD CONSTRAINT tabletperformancedata_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

