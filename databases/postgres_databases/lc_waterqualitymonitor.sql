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
-- Name: waterqualitydata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.waterqualitydata (
    id integer NOT NULL,
    monitorid integer,
    collectiontime character varying(20),
    phvalue numeric(5,2),
    dissolvedoxygenmgl numeric(10,2),
    turbidityntu numeric(10,2),
    temperaturecelsius numeric(10,2),
    conductivityuscm numeric(10,2),
    totaldissolvedsolidsmgl numeric(10,2),
    ammonianitrogenmgl numeric(10,2),
    nitratenitrogenmgl numeric(10,2),
    notes text
);


ALTER TABLE public.waterqualitydata OWNER TO postgres;

--
-- Name: waterqualitymonitor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.waterqualitymonitor (
    id integer NOT NULL,
    monitormodel character varying(100),
    installationlocation character varying(255),
    manufacturedate character varying(20),
    installationdate character varying(20),
    manufacturer character varying(100),
    status character varying(50),
    latitude numeric(10,6),
    longitude numeric(10,6),
    watersourcetype character varying(100),
    notes text
);


ALTER TABLE public.waterqualitymonitor OWNER TO postgres;

--
-- Name: waterqualitywarningrule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.waterqualitywarningrule (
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


ALTER TABLE public.waterqualitywarningrule OWNER TO postgres;

--
-- Name: waterqualitywarningtriggerrecord; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.waterqualitywarningtriggerrecord (
    id integer NOT NULL,
    monitorid integer,
    ruleid integer,
    triggertime character varying(20),
    triggervalue numeric(15,2),
    triggerunit character varying(50),
    severitylevel integer,
    actiontaken character varying(255),
    isfalsealarm smallint,
    triggerdescription text
);


ALTER TABLE public.waterqualitywarningtriggerrecord OWNER TO postgres;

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
-- Data for Name: waterqualitydata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.waterqualitydata (id, monitorid, collectiontime, phvalue, dissolvedoxygenmgl, turbidityntu, temperaturecelsius, conductivityuscm, totaldissolvedsolidsmgl, ammonianitrogenmgl, nitratenitrogenmgl, notes) FROM stdin;
1	1	2023-10-01 08:00:00	7.20	8.50	5.30	22.50	450.00	300.00	0.15	1.20	Normal water quality parameters.
2	2	2023-10-01 09:00:00	6.80	7.80	10.50	24.00	500.00	350.00	0.20	1.50	Slightly elevated turbidity and ammonia levels.
3	3	2023-10-01 10:00:00	7.50	9.00	3.20	21.00	400.00	280.00	0.10	1.00	Optimal water quality conditions.
4	4	2023-10-01 11:00:00	6.90	6.50	15.00	25.50	600.00	400.00	0.30	2.00	High turbidity and temperature observed.
5	5	2023-10-01 12:00:00	7.10	8.00	8.00	23.00	480.00	320.00	0.18	1.30	Moderate water quality with slight variations.
6	6	2023-10-01 13:00:00	7.30	8.20	6.50	22.00	470.00	310.00	0.16	1.25	Stable water quality parameters.
7	7	2023-10-01 14:00:00	7.00	7.50	12.00	24.50	550.00	380.00	0.25	1.80	Increased turbidity and ammonia levels detected.
12	1	2023-10-01	7.00	8.50	2.00	15.00	300.00	200.00	0.10	1.00	Matching sample data for query test
13	1	2023-10-01	15.00	1000.00	10000.00	25.00	400.00	300.00	0.10	1.00	第十三条测试数据，用于验证查询
14	1	2023-10-01 00:00:00	6.80	8.50	5.30	22.50	450.00	300.00	0.15	1.20	用于验证 PHValue = 6.8 的查询
15	1	2023-10-01	7.00	2000.00	1000.00	22.50	450.00	300.00	0.15	1.20	用于验证 CASE WHEN 条件查询
17	1	2023-10-01 00:00:00	6.20	8.50	5.30	20.00	450.00	300.00	0.15	1.20	用于验证 IonStrength 和 IonStrengthCategory 计算
18	1	2023-10-01 00:00:00	8.00	9.00	4.50	30.00	800.00	500.00	0.20	1.50	用于验证复杂 IonStrength 公式
19	1	2023-10-01 12:00:00	7.50	8.00	2.00	25.00	400.00	250.00	0.10	1.00	用于验证溶解氧是否达到饱和状态
20	1	2023-10-01 14:00:00	7.00	8.00	50.00	22.00	420.00	280.00	0.05	1.10	用于验证浊度是否适合直接饮用
21	1	2023-10-01 16:00:00	7.20	8.50	10.00	30.00	2000.00	300.00	0.10	1.00	用于验证电导率估算总溶解固体
22	1	2023-10-01 18:00:00	7.40	9.00	6.00	25.00	460.00	310.00	2.50	10.00	用于验证氮类污染物是否超过安全限值
23	1	2023-10-01 20:00:00	7.00	2.00	4.00	50.00	500.00	320.00	0.08	0.90	用于验证氧气亏损计算
24	1	2023-10-01 22:00:00	7.50	8.00	5.00	25.00	3000.00	2000.00	0.10	1.00	用于验证总溶解固体与电导率合理性
25	1	2023-10-01 23:00:00	7.00	1.00	2.00	80.00	600.00	400.00	0.05	0.80	用于验证氧气亏损计算
26	1	2023-10-02 08:00:00	7.20	8.50	3.00	22.00	450.00	300.00	10.00	100.00	用于验证氮类污染物是否超过安全限值
27	1	2023-10-02 09:00:00	7.40	4.00	2.50	35.00	480.00	310.00	0.06	0.95	用于验证氧气亏损计算
28	1	2023-10-02 10:00:00	7.00	8.00	4.00	25.00	2000.00	1500.00	0.07	1.10	用于验证总溶解固体与电导率合理性
29	1	2023-10-02 11:00:00	7.60	6.00	2.00	20.00	420.00	280.00	0.04	0.70	用于验证氧气亏损计算
30	1	2023-10-02 12:00:00	7.80	9.00	1.50	10.00	400.00	260.00	0.03	0.60	用于验证氧气亏损计算
31	1	2023-10-02 13:00:00	7.50	8.20	2.00	22.00	430.00	290.00	0.30	10.00	用于验证氮类污染物安全限值状态
32	1	2023-10-02 14:00:00	6.50	8.00	3.00	25.00	410.00	270.00	0.05	0.90	用于验证氢离子浓度计算
33	1	2023-10-02 15:00:00	7.40	8.00	2.00	20.00	420.00	280.00	0.06	1.00	用于验证饱和溶解氧与氧气亏损计算
34	1	2023-10-02 16:00:00	7.20	8.40	50.00	15.00	400.00	260.00	0.04	0.80	用于验证悬浮物浓度计算
35	1	2023-10-02 17:00:00	7.00	8.60	100.00	24.00	430.00	290.00	0.07	1.20	用于验证浊度是否适合直接饮用
36	1	2023-10-02 18:00:00	7.30	8.30	4.00	25.00	500.00	337.00	0.05	0.90	用于验证电导率估算总溶解固体
37	1	2023-10-02 19:00:00	7.10	8.70	3.50	26.00	1000.00	670.00	0.06	1.10	用于验证电导率是否适合直接饮用
38	1	2023-10-02 20:00:00	7.00	8.50	2.80	24.00	750.00	500.00	0.04	0.95	用于验证总溶解固体与电导率关系
39	1	2023-10-02 21:00:00	7.40	8.20	5.00	23.00	1800.00	1200.00	0.08	1.30	用于验证总溶解固体是否适合直接饮用
40	1	2023-10-02 22:00:00	7.20	8.60	3.00	25.00	450.00	300.00	2.00	10.00	用于验证总氮含量计算
2001	1	2023-12-01 14:30:00	6.50	7.80	12.30	18.50	520.00	380.00	1.50	10.00	Routine monitoring - meets query conditions
3001	1	2023-12-05 11:00:00	8.50	8.20	2.10	15.50	350.00	220.00	0.80	20.00	Drinking water suitability test sample
4001	1	2023-12-10 09:30:00	9.00	7.50	5.20	22.00	600.00	420.00	0.30	15.00	Alkaline water sample with pH 9.0
5001	1	2023-12-15 13:45:00	7.20	5.80	25.60	25.00	1200.00	850.00	0.60	18.00	高电导率工业区下游水样
\.


--
-- Data for Name: waterqualitymonitor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.waterqualitymonitor (id, monitormodel, installationlocation, manufacturedate, installationdate, manufacturer, status, latitude, longitude, watersourcetype, notes) FROM stdin;
1	WQM-100	Yangtze River, Wuhan	2022-01-15	2022-02-10	AquaTech	Running	30.584356	114.298572	River	Monitoring water quality in the Yangtze River.
2	WQM-200	West Lake, Hangzhou	2021-11-20	2021-12-05	HydroSense	Maintenance	30.248593	120.152791	Lake	Currently under maintenance for sensor calibration.
3	WQM-150	Yellow River, Lanzhou	2023-03-01	2023-03-20	AquaTech	Running	36.061089	103.834305	River	Monitoring water quality in the Yellow River.
4	WQM-300	Groundwater Station, Beijing	2020-09-12	2020-10-01	HydroSense	Stopped	39.904202	116.407394	Groundwater	Station temporarily stopped due to low water levels.
5	WQM-250	Taihu Lake, Wuxi	2022-05-18	2022-06-05	AquaTech	Running	31.230416	120.137566	Lake	Monitoring water quality in Taihu Lake.
6	WQM-400	Pearl River, Guangzhou	2023-07-22	2023-08-10	HydroSense	Running	23.129110	113.264385	River	Monitoring water quality in the Pearl River.
7	WQM-350	Groundwater Station, Chengdu	2021-04-30	2021-05-15	AquaTech	Running	30.658601	104.064762	Groundwater	Monitoring groundwater quality in Chengdu.
\.


--
-- Data for Name: waterqualitywarningrule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.waterqualitywarningrule (id, rulename, parametertype, thresholdvalue, thresholdunit, conditionoperator, severitylevel, actiontype, ruledescription, isactive) FROM stdin;
1	pH High Alert	pH	8.50	pH	>	8	Notify Authorities	Triggered when pH exceeds 8.5. Indicates potential alkalinity issues.	1
2	Low Dissolved Oxygen	Dissolved Oxygen	4.00	mg/L	<	7	Aerate Water	Triggered when dissolved oxygen drops below 4 mg/L. Indicates poor water quality.	1
3	High Turbidity Alert	Turbidity	50.00	NTU	>	9	Issue Public Warning	Triggered when turbidity exceeds 50 NTU. Indicates potential contamination.	1
4	Low pH Alert	pH	6.00	pH	<	7	Add Alkaline Agents	Triggered when pH drops below 6.0. Indicates potential acidity issues.	1
5	High Nitrate Alert	Nitrate	10.00	mg/L	>	8	Notify Environmental Agency	Triggered when nitrate levels exceed 10 mg/L. Indicates potential pollution.	1
6	High Ammonia Alert	Ammonia	0.50	mg/L	>	9	Issue Immediate Warning	Triggered when ammonia levels exceed 0.5 mg/L. Indicates toxic conditions.	1
7	Low Chlorine Alert	Chlorine	0.20	mg/L	<	6	Add Chlorine	Triggered when chlorine levels drop below 0.2 mg/L. Indicates insufficient disinfection.	1
8	Low dissolved oxygen alert	Dissolved oxygen warning	5.00	mg/L	<	7	Activate aeration equipment	Trigger an alert when dissolved oxygen falls below 5 mg/L.	1
9	Ammonia-nitrogen exceedance warning	ammonia nitrogen	0.50	mg/L	>	8	Start the purification system.	Trigger an alert when the concentration of ammonia-nitrogen exceeds 0.5 mg/L.	1
\.


--
-- Data for Name: waterqualitywarningtriggerrecord; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.waterqualitywarningtriggerrecord (id, monitorid, ruleid, triggertime, triggervalue, triggerunit, severitylevel, actiontaken, isfalsealarm, triggerdescription) FROM stdin;
1	1	1	2023-10-01 14:30:00	8.75	pH	8	Notified local authorities and initiated water treatment.	0	pH level exceeded the threshold of 8.5.
2	2	2	2023-09-25 08:15:00	3.80	mg/L	7	Aeration system activated to increase dissolved oxygen levels.	0	Dissolved oxygen dropped below 4 mg/L.
3	3	3	2023-08-15 12:45:00	55.00	NTU	9	Public warning issued and water intake temporarily halted.	0	Turbidity exceeded 50 NTU.
4	4	4	2023-07-10 16:20:00	5.80	pH	7	Alkaline agents added to water to raise pH levels.	0	pH level dropped below 6.0.
5	5	5	2023-06-05 09:00:00	12.50	mg/L	8	Environmental agency notified for further investigation.	0	Nitrate levels exceeded 10 mg/L.
6	6	6	2023-05-20 11:10:00	0.60	mg/L	9	Immediate warning issued and water treatment initiated.	0	Ammonia levels exceeded 0.5 mg/L.
7	7	7	2023-04-15 18:30:00	0.15	mg/L	6	Chlorine added to water to restore disinfection levels.	0	Chlorine levels dropped below 0.2 mg/L.
10	1	1	2023-10-01 12:00:00	7.50	pH	5	Adjusted pH levels	0	pH slightly alkaline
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
-- Name: waterqualitydata waterqualitydata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.waterqualitydata
    ADD CONSTRAINT waterqualitydata_pkey PRIMARY KEY (id);


--
-- Name: waterqualitymonitor waterqualitymonitor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.waterqualitymonitor
    ADD CONSTRAINT waterqualitymonitor_pkey PRIMARY KEY (id);


--
-- Name: waterqualitywarningrule waterqualitywarningrule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.waterqualitywarningrule
    ADD CONSTRAINT waterqualitywarningrule_pkey PRIMARY KEY (id);


--
-- Name: waterqualitywarningtriggerrecord waterqualitywarningtriggerrecord_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.waterqualitywarningtriggerrecord
    ADD CONSTRAINT waterqualitywarningtriggerrecord_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

