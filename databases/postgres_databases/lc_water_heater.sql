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
-- Name: energy_consumption_analysis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_consumption_analysis (
    id integer NOT NULL,
    heater_id integer,
    analysis_date character varying(255),
    total_energy_consumed numeric(10,2),
    average_daily_energy numeric(10,2),
    peak_energy_time timestamp without time zone,
    peak_energy_value numeric(10,2),
    low_energy_time timestamp without time zone,
    low_energy_value numeric(10,2),
    energy_cost numeric(10,2),
    energy_saving_tips text,
    avg_daily_consumption numeric(10,2)
);


ALTER TABLE public.energy_consumption_analysis OWNER TO postgres;

--
-- Name: environment_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.environment_data (
    id integer NOT NULL,
    heater_id integer,
    record_date character varying(255),
    ambient_temperature numeric(10,2),
    humidity numeric(10,2),
    water_inlet_temperature numeric(10,2),
    water_outlet_temperature numeric(10,2),
    water_pressure numeric(10,2),
    air_pressure numeric(10,2),
    wind_speed numeric(10,2),
    solar_radiation numeric(10,2)
);


ALTER TABLE public.environment_data OWNER TO postgres;

--
-- Name: water_heater_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.water_heater_info (
    id integer NOT NULL,
    brand character varying(100),
    model character varying(100),
    capacity numeric(10,2),
    power_rating numeric(10,2),
    voltage numeric(10,2),
    heating_time numeric(10,2),
    energy_efficiency_rating character varying(10),
    weight numeric(10,2),
    dimensions character varying(50),
    warranty_period integer,
    manufacture_date date,
    price numeric(10,2)
);


ALTER TABLE public.water_heater_info OWNER TO postgres;

--
-- Name: water_heater_usage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.water_heater_usage (
    id integer NOT NULL,
    heater_id integer,
    usage_date character varying(255),
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    water_used numeric(10,2),
    energy_consumed numeric(10,2),
    temperature_set numeric(10,2),
    initial_temperature numeric(10,2),
    final_temperature numeric(10,2),
    ambient_temperature numeric(10,2),
    user_feedback character varying(255)
);


ALTER TABLE public.water_heater_usage OWNER TO postgres;

--
-- Data for Name: energy_consumption_analysis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_consumption_analysis (id, heater_id, analysis_date, total_energy_consumed, average_daily_energy, peak_energy_time, peak_energy_value, low_energy_time, low_energy_value, energy_cost, energy_saving_tips, avg_daily_consumption) FROM stdin;
1	1	2023-09-30	45.00	1.50	2023-09-30 07:30:00	2.00	2023-09-30 23:00:00	0.50	27.00	建议在非高峰时段使用	\N
2	2	2023-09-30	36.00	1.20	2023-09-30 08:35:00	1.80	2023-09-30 22:00:00	0.40	21.60	建议降低设定温度	\N
3	3	2023-09-30	54.00	1.80	2023-09-30 09:28:00	2.20	2023-09-30 21:00:00	0.60	32.40	建议定期清洗加热棒	\N
4	4	2023-09-30	60.00	2.00	2023-09-30 10:25:00	2.50	2023-09-30 20:00:00	0.70	36.00	建议使用节能模式	\N
5	5	2023-09-30	45.00	1.50	2023-09-30 11:30:00	2.00	2023-09-30 19:00:00	0.50	27.00	建议减少使用频率	\N
68	\N	\N	500.00	\N	\N	10.00	\N	1.00	\N	\N	\N
69	\N	\N	500.00	\N	\N	20.00	\N	1.00	\N	\N	\N
70	\N	\N	500.00	\N	\N	10.00	\N	5.00	\N	\N	\N
71	\N	\N	400.00	\N	\N	10.00	\N	1.00	\N	\N	\N
72	\N	\N	300.00	10.00	\N	15.00	\N	5.00	\N	\N	\N
73	\N	\N	300.00	10.00	\N	20.00	\N	5.00	\N	\N	\N
74	\N	\N	400.00	10.00	\N	15.00	\N	5.00	\N	\N	\N
75	\N	\N	300.00	12.00	\N	15.00	\N	5.00	\N	\N	\N
76	161	\N	\N	\N	\N	20.00	\N	2.00	\N	\N	\N
77	162	\N	\N	\N	\N	15.00	\N	5.00	\N	\N	\N
78	163	\N	\N	\N	\N	10.00	\N	5.00	\N	\N	\N
79	\N	\N	1000000.00	\N	\N	10000.00	\N	0.10	\N	\N	\N
80	\N	\N	1000000.00	\N	\N	5000.00	\N	0.10	\N	\N	\N
81	\N	\N	500000.00	\N	\N	10000.00	\N	0.10	\N	\N	\N
82	\N	\N	1000000.00	\N	\N	10000.00	\N	1.00	\N	\N	\N
83	\N	\N	500.00	\N	\N	10.00	\N	1.00	300.00	\N	\N
84	\N	\N	500.00	\N	\N	15.00	\N	2.00	350.00	\N	\N
85	\N	\N	400.00	\N	\N	10.00	\N	1.00	240.00	\N	\N
86	\N	\N	400.00	\N	\N	20.00	\N	5.00	240.00	\N	\N
87	1	\N	\N	\N	\N	15.00	\N	3.00	200.00	reduce usage during peak hours	\N
88	2	\N	\N	\N	\N	12.00	\N	4.00	250.00	regularly clean the heating elements	\N
89	\N	\N	1000000.00	\N	\N	50000.00	\N	0.10	1000000.00	\N	10000.00
92	1000	2025-11-27	150.00	5.00	2025-11-27 18:30:00	6.00	2025-11-27 04:00:00	1.00	90.00	Keep heating settings consistent	\N
93	99999	\N	\N	5.00	\N	\N	\N	\N	\N	\N	\N
94	10004	2025-11-28	150.00	4.00	\N	\N	\N	\N	\N	\N	\N
96	10005	2025-11-27	\N	\N	2025-11-27 18:00:00	25.00	2025-11-27 04:00:00	1.50	\N	\N	\N
97	10006	2025-11-27	900.00	2.50	\N	\N	\N	\N	550.00	\N	\N
98	10008	2025-11-27	150.00	4.50	\N	\N	\N	\N	\N	\N	\N
99	10009	2025-11-27	150.00	4.50	\N	\N	\N	\N	\N	\N	\N
100	9999	2025-11-27	150.00	4.50	2025-11-27 18:00:00	6.00	2025-11-27 04:00:00	1.00	90.00	Checked OK	\N
101	10015	2025-11-15	350.00	10.00	2025-11-15 19:30:00	8.00	2025-11-15 03:00:00	0.50	210.00	Peak and low times logged.	\N
102	10016	2025-11-28	120.00	4.00	\N	5.00	\N	1.00	72.00	Excellent efficiency.	\N
103	10017	2025-11-28	180.00	6.00	\N	7.50	\N	1.50	108.00	Good efficiency.	\N
104	10018	2025-12-15	500.00	16.13	\N	\N	\N	\N	\N	\N	\N
105	10018	2025-07-15	150.00	4.84	\N	\N	\N	\N	\N	\N	\N
106	10019	2025-11-28	15000.00	50.00	\N	10.00	\N	1.00	9000.00	Extreme consumption recorded.	\N
107	10029	2025-11-20	350.00	11.66	\N	\N	\N	\N	\N	\N	\N
108	10028	2025-11-21	300.00	10.00	\N	\N	\N	\N	\N	\N	\N
109	10029	2025-11-22	250.00	8.33	\N	\N	\N	\N	\N	\N	\N
110	10030	2025-11-23	200.00	6.66	\N	\N	\N	\N	\N	\N	\N
111	10028	2025-11-24	150.00	5.00	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: environment_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.environment_data (id, heater_id, record_date, ambient_temperature, humidity, water_inlet_temperature, water_outlet_temperature, water_pressure, air_pressure, wind_speed, solar_radiation) FROM stdin;
1	1	2023-09-30	20.00	60.00	15.00	45.00	2.50	1013.25	3.00	500.00
2	2	2023-09-30	22.00	58.00	18.00	40.00	2.60	1012.50	2.80	480.00
3	3	2023-09-30	25.00	55.00	20.00	50.00	2.70	1011.75	3.20	520.00
4	4	2023-09-30	28.00	50.00	22.00	55.00	2.80	1010.00	3.50	550.00
5	5	2023-09-30	21.00	62.00	16.00	45.00	2.40	1013.00	2.90	490.00
6	3	\N	\N	\N	-273.00	1000.00	\N	\N	\N	1000000.00
7	\N	\N	45.00	\N	\N	\N	\N	\N	\N	\N
8	\N	\N	35.00	\N	\N	\N	\N	\N	\N	\N
9	\N	\N	42.00	\N	\N	\N	\N	\N	\N	\N
10	168	\N	35.00	\N	\N	\N	\N	\N	\N	\N
11	1	\N	35.00	\N	\N	\N	\N	\N	\N	\N
12	1	\N	35.00	\N	\N	\N	\N	\N	\N	\N
13	171	2023-11-08	30.00	70.00	10.00	35.00	2.00	1010.00	4.00	600.00
14	100	2023-11-08	30.00	70.00	10.00	35.00	2.00	1010.00	4.00	600.00
16	10007	2025-11-27	32.00	\N	\N	\N	\N	\N	\N	550.00
17	10008	2025-11-27	15.00	\N	\N	\N	4.00	\N	12.00	\N
18	10009	2025-11-27	15.00	65.00	10.00	45.00	4.00	1013.00	12.00	200.00
19	9999	2025-11-27	15.00	65.00	10.00	45.00	4.00	1013.00	12.00	200.00
20	10010	2025-11-27	5.00	85.00	5.00	45.00	3.00	1010.00	1.00	50.00
21	10011	2025-11-27	35.00	30.00	15.00	55.00	4.00	1000.00	60.00	600.00
22	10012	\N	35.00	50.00	25.00	45.00	2.50	1010.00	2.00	800.00
23	10012	\N	10.00	70.00	10.00	45.00	2.50	1015.00	1.00	50.00
24	10013	2025-07-01	35.00	50.00	25.00	45.00	2.50	1010.00	2.00	800.00
25	10013	2025-12-01	10.00	70.00	10.00	45.00	2.50	1015.00	1.00	50.00
26	10025	2025-08-01	40.00	50.00	30.00	60.00	3.00	1010.00	5.00	900.00
27	10026	2025-08-02	38.00	55.00	28.00	58.00	3.20	1009.00	4.50	850.00
28	10025	2025-08-03	35.00	60.00	25.00	55.00	3.10	1008.00	4.00	800.00
29	10027	2025-08-04	33.00	65.00	23.00	53.00	3.30	1007.00	3.50	750.00
30	10026	2025-08-05	31.00	70.00	21.00	51.00	3.40	1006.00	3.00	700.00
31	10034	2025-11-28	25.00	60.00	10.00	45.00	\N	\N	\N	\N
32	10035	2025-11-28	25.00	55.00	15.00	45.00	\N	\N	\N	\N
33	10036	2025-11-28	25.00	58.00	12.00	40.00	\N	\N	\N	\N
34	10037	2025-11-28	25.00	62.00	10.00	35.00	\N	\N	\N	\N
35	10038	2025-11-28	25.00	50.00	13.00	35.00	\N	\N	\N	\N
36	10039	2025-11-28	30.00	60.00	15.00	40.00	\N	\N	\N	\N
37	10040	2025-11-28	30.00	55.00	15.00	40.00	\N	\N	\N	\N
38	10041	2025-11-28	30.00	58.00	15.00	40.00	\N	\N	\N	\N
39	10042	2025-11-28	30.00	62.00	15.00	40.00	\N	\N	\N	\N
40	10043	2025-11-28	30.00	50.00	15.00	40.00	\N	\N	\N	\N
\.


--
-- Data for Name: water_heater_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.water_heater_info (id, brand, model, capacity, power_rating, voltage, heating_time, energy_efficiency_rating, weight, dimensions, warranty_period, manufacture_date, price) FROM stdin;
1	海尔	ES50H-MG	50.00	2.00	220.00	30.00	一级	20.50	800x450x400	36	2022-01-15	1999.00
2	美的	F50-21A1	50.00	1.80	220.00	35.00	二级	19.80	780x430x390	24	2021-11-20	1799.00
3	格力	GD50-20	50.00	2.20	220.00	28.00	一级	21.00	810x460x410	36	2022-03-10	2099.00
4	史密斯	E50VAD	50.00	2.50	220.00	25.00	一级	22.50	820x470x420	60	2021-09-05	2599.00
5	万和	E50-T4	50.00	2.00	220.00	30.00	二级	20.00	800x450x400	24	2022-05-12	1899.00
38	\N	\N	\N	3.00	\N	30.00	\N	\N	\N	\N	\N	\N
39	\N	\N	\N	2.00	\N	30.00	\N	\N	\N	\N	\N	\N
40	\N	\N	\N	3.00	\N	45.00	\N	\N	\N	\N	\N	\N
41	\N	\N	\N	4.00	\N	60.00	\N	\N	\N	\N	\N	\N
71	\N	\N	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
72	\N	\N	40.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
73	\N	\N	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
74	\N	\N	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
81	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	\N
82	\N	\N	\N	\N	\N	\N	1	\N	\N	\N	\N	\N
83	\N	\N	\N	\N	\N	\N	3	\N	\N	\N	\N	\N
84	\N	\N	\N	\N	\N	\N	3	\N	\N	\N	\N	\N
85	\N	\N	\N	\N	\N	\N	2	\N	\N	\N	\N	\N
91	\N	\N	1000.00	100.00	\N	1.00	\N	\N	\N	\N	\N	\N
92	\N	\N	50.00	3.00	\N	30.00	\N	\N	\N	\N	\N	\N
93	\N	\N	1000.00	50.00	\N	1.00	\N	\N	\N	\N	\N	\N
94	\N	\N	1000.00	100.00	\N	2.00	\N	\N	\N	\N	\N	\N
100	NanoBrand	Nano-Mini-X1	20.00	1.00	220.00	15.00	一级	8.00	490x400x350	24	2023-01-01	999.00
101	\N	\N	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
102	\N	\N	60.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
103	\N	\N	70.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
104	\N	\N	80.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
111	\N	\N	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
112	\N	\N	80.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
113	\N	\N	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
114	\N	\N	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
121	\N	\N	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
124	\N	\N	60.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
131	\N	\N	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
132	\N	\N	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
133	\N	\N	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
161	BrandA	ModelX	50.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
162	BrandB	ModelY	60.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
163	BrandC	ModelZ	70.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
164	\N	ModelA	60.00	1.50	\N	\N	\N	\N	\N	\N	\N	\N
165	\N	ModelB	45.00	1.80	\N	\N	\N	\N	\N	\N	\N	\N
166	\N	ModelC	55.00	1.70	\N	\N	\N	\N	\N	\N	\N	\N
167	\N	EcoHeat-Slim-A1	\N	\N	\N	\N	\N	\N	450x450x450	\N	2022-03-15	\N
168	\N	EcoHeat-Slim-A1	\N	\N	\N	\N	\N	\N	450x450x450	\N	2022-03-15	\N
169	\N	EcoHeat-Slim-A1	\N	\N	\N	\N	\N	\N	450x450x450	\N	2022-03-15	\N
170	\N	EcoHeat-Slim-A1	\N	\N	\N	\N	\N	\N	450x450x450	\N	2022-03-15	\N
171	NanoBrand	Nano-Mini-X1	20.00	1.00	220.00	15.00	一级	8.00	490x400x350	24	2023-01-01	999.00
1000	UltraFlow	AquaMax-70	70.00	3.00	220.00	20.00	A+	25.00	600x400x400	36	2024-06-01	3500.00
9999	PressurePro	WindGuard-V2	60.00	3.00	220.00	30.00	A+	25.00	750x450x400	36	2024-03-01	4000.00
10003	MidSize-Pro	Ultra-75	75.00	\N	\N	\N	\N	\N	750x450x400	\N	2024-07-01	1800.00
10004	EcoGiant	HighEff-M1	\N	\N	\N	\N	\N	\N	900x500x500	\N	2023-10-01	3000.00
10005	ExtremeHeat	Peak-Pro-X	\N	\N	\N	\N	\N	\N	850x450x450	\N	2024-09-01	4500.00
10006	LongLife	Guarana-120	\N	\N	\N	\N	\N	\N	700x400x350	12	2024-08-01	2500.00
10007	SolarMax	Outdoor-H1	\N	\N	\N	\N	\N	\N	600x600x600	\N	2024-06-15	3200.00
10008	PressurePro	WindGuard-V2	\N	\N	\N	\N	\N	\N	750x450x400	\N	2024-03-01	4000.00
10009	PressurePro	WindGuard-V2	\N	\N	\N	\N	\N	\N	750x450x400	\N	2024-03-01	4000.00
10010	HumidityGuard	Winter-55	55.00	2.50	220.00	40.00	A	22.00	800x450x400	24	2024-11-01	2800.00
10011	ExtremeEnvironment	SolarWind-99	70.00	3.50	220.00	20.00	A+	30.00	900x500x450	36	2024-10-01	5500.00
10012	A	Alpha-3000	60.00	3.00	220.00	45.00	A+	28.00	800x400x400	36	2024-12-01	3000.00
10013	EnergyBrand	EcoTemp-X	50.00	2.00	220.00	30.00	A	20.00	700x400x400	36	2024-06-01	2000.00
10014	AnomalyTest	Extreme-Z	10.00	5.00	220.00	10.00	N/A	5.00	400x300x300	1	2025-01-01	100000.00
10015	TimeAnalyzer	Check-T1	50.00	2.00	220.00	30.00	A	20.00	750x400x350	24	2024-01-01	2000.00
10016	Haier	HighEff-P	60.00	3.00	220.00	30.00	A+	25.00	800x400x400	36	2024-01-01	3000.00
10017	Haier	Standard-A	50.00	2.50	220.00	40.00	A	22.00	750x450x350	24	2023-05-01	2000.00
10018	SeasonalTest	FourSeasons	80.00	3.00	220.00	40.00	A	35.00	850x500x400	36	2024-01-01	4000.00
10019	AnomalyCheck	HighLoad-15K	100.00	3.00	220.00	45.00	A	40.00	1000x500x500	60	2024-03-01	5000.00
10020	BrandA	Eco-P50	50.00	2.00	220.00	30.00	1	20.00	750x400x400	36	2024-05-01	1500.00
10021	BrandA	Eco-P60	60.00	2.20	220.00	35.00	1	22.00	800x450x450	36	2024-06-01	1800.00
10022	BrandB	Pro-V50	50.00	2.50	220.00	28.00	1	21.00	780x420x420	24	2024-07-01	2000.00
10023	BrandB	Pro-V70	70.00	3.00	220.00	30.00	1	25.00	900x480x480	24	2024-08-01	2200.00
10024	BrandC	Elite-M55	55.00	2.80	220.00	32.00	1	23.00	850x460x400	60	2024-09-01	2500.00
10025	HotEnv	Summer-1	60.00	3.00	220.00	30.00	A	25.00	700x400x400	36	2024-05-01	3000.00
10026	HotEnv	Summer-2	70.00	3.50	220.00	35.00	A+	30.00	800x450x450	36	2024-06-01	3500.00
10027	HotEnv	Summer-3	50.00	2.50	220.00	25.00	A	22.00	650x380x380	24	2024-07-01	2500.00
10028	BrandX	Eff-100	80.00	3.00	220.00	40.00	1	30.00	850x450x400	36	2024-05-01	3500.00
10029	BrandY	Con-120	100.00	3.50	220.00	45.00	1	40.00	950x500x450	60	2024-06-01	4000.00
10030	BrandZ	Eco-90	90.00	2.50	220.00	35.00	1	35.00	900x480x420	36	2024-07-01	3800.00
10031	UserTest	Feedback-1	60.00	3.00	220.00	30.00	A	25.00	700x400x400	36	2024-05-01	3000.00
10032	UserTest	Feedback-2	70.00	3.50	220.00	35.00	A+	30.00	800x450x450	36	2024-06-01	3500.00
10033	UserTest	Feedback-3	50.00	2.50	220.00	25.00	A	22.00	650x380x380	24	2024-07-01	2500.00
10034	A	ModelA-01	50.00	2.00	220.00	30.00	A+	20.00	700x400x400	36	2024-01-01	2500.00
10035	A	ModelA-02	60.00	2.50	220.00	35.00	A	25.00	800x450x450	24	2024-02-01	2800.00
10036	A	ModelA-03	40.00	1.80	220.00	25.00	A+	18.00	650x350x350	36	2024-03-01	2200.00
10037	A	ModelA-04	70.00	3.00	220.00	40.00	A	30.00	900x500x500	60	2024-04-01	3200.00
10038	A	ModelA-05	55.00	2.20	220.00	32.00	A+	23.00	750x420x420	48	2024-05-01	2600.00
10039	BrandX	ModelX200-A	50.00	2.00	220.00	30.00	A+	20.00	700x400x400	36	2024-01-01	2500.00
10040	BrandY	Con-X200-B	60.00	2.50	220.00	40.00	A	25.00	800x450x450	24	2024-02-01	2800.00
10041	BrandX	Eco-X200-C	40.00	1.80	220.00	25.00	A+	18.00	650x350x350	36	2024-03-01	2200.00
10042	BrandZ	Pro-X200-D	70.00	3.00	220.00	60.00	A	30.00	900x500x500	60	2024-04-01	3200.00
10043	BrandY	Max-X200-E	55.00	2.20	220.00	35.00	A+	23.00	750x420x420	48	2024-05-01	2600.00
99999	TestBrand	TestModel	\N	\N	\N	\N	\N	\N	500x500x500	\N	2020-01-01	0.00
\.


--
-- Data for Name: water_heater_usage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.water_heater_usage (id, heater_id, usage_date, start_time, end_time, water_used, energy_consumed, temperature_set, initial_temperature, final_temperature, ambient_temperature, user_feedback) FROM stdin;
1	1	2023-10-01	2023-10-01 07:00:00	2023-10-01 07:30:00	30.00	1.50	45.00	15.00	45.00	20.00	加热速度很快
2	2	2023-10-01	2023-10-01 08:00:00	2023-10-01 08:35:00	25.00	1.20	40.00	18.00	40.00	22.00	水温稳定
3	3	2023-10-01	2023-10-01 09:00:00	2023-10-01 09:28:00	35.00	1.80	50.00	20.00	50.00	25.00	加热效率高
4	4	2023-10-01	2023-10-01 10:00:00	2023-10-01 10:25:00	40.00	2.00	55.00	22.00	55.00	28.00	加热时间短
5	5	2023-10-01	2023-10-01 11:00:00	2023-10-01 11:30:00	30.00	1.50	45.00	16.00	45.00	21.00	节能效果好
60	71	\N	\N	\N	\N	\N	\N	10.00	60.00	\N	\N
61	72	\N	\N	\N	\N	\N	\N	10.00	60.00	\N	\N
62	73	\N	\N	\N	\N	\N	\N	20.00	60.00	\N	\N
63	74	\N	\N	\N	\N	\N	\N	10.00	70.00	\N	\N
64	81	\N	\N	\N	\N	0.80	\N	\N	\N	\N	\N
65	81	\N	\N	\N	\N	1.00	\N	\N	\N	\N	\N
66	82	\N	\N	\N	\N	0.90	\N	\N	\N	\N	\N
67	83	\N	\N	\N	\N	1.50	\N	\N	\N	\N	\N
68	83	\N	\N	\N	\N	1.70	\N	\N	\N	\N	\N
69	84	\N	\N	\N	\N	1.60	\N	\N	\N	\N	\N
70	85	\N	\N	\N	\N	1.20	\N	\N	\N	\N	\N
71	101	\N	\N	\N	10.00	5.00	50.00	10.00	50.00	\N	\N
72	102	\N	\N	\N	20.00	5.00	60.00	10.00	50.00	\N	\N
73	103	\N	\N	\N	10.00	6.00	50.00	10.00	50.00	\N	\N
74	104	\N	\N	\N	10.00	5.00	50.00	15.00	50.00	\N	\N
75	111	\N	\N	\N	\N	3.00	\N	15.00	45.00	\N	\N
76	112	\N	\N	\N	\N	3.00	\N	15.00	45.00	\N	\N
77	113	\N	\N	\N	\N	5.00	\N	15.00	45.00	\N	\N
78	114	\N	\N	\N	\N	2.00	\N	10.00	40.00	\N	\N
121	121	\N	\N	\N	\N	3.00	\N	5.00	45.00	5.00	\N
122	121	\N	\N	\N	\N	3.00	\N	25.00	45.00	25.00	\N
123	124	\N	\N	\N	\N	2.50	\N	15.00	40.00	15.00	\N
124	131	\N	\N	\N	1000000.00	1000000.00	\N	-273.00	1000.00	\N	\N
125	132	\N	\N	\N	1000000.00	500000.00	\N	10.00	50.00	\N	\N
126	133	\N	\N	\N	500000.00	1000000.00	\N	20.00	60.00	\N	\N
127	\N	\N	2025-11-27 17:00:00	2025-11-27 17:00:10	0.83	\N	\N	10.00	50.00	\N	\N
128	\N	\N	2025-11-27 17:00:00	2025-11-27 17:00:10	0.83	\N	\N	10.00	50.00	\N	\N
129	\N	\N	2025-11-27 17:00:00	2025-11-27 17:00:10	0.83	\N	\N	10.00	50.00	\N	\N
132	1000	2025-11-27	2025-11-27 18:00:00	2025-11-27 19:00:00	120.00	4.50	50.00	15.00	50.00	25.00	High water flow and quick heating
133	99999	2025-11-27	\N	\N	120.00	4.50	\N	\N	\N	\N	\N
134	10003	2025-11-28	2025-11-28 07:00:00	2025-11-28 07:45:00	80.00	2.90	\N	15.00	50.00	22.00	\N
135	10004	2025-11-28	\N	\N	150.00	3.50	\N	\N	\N	\N	\N
136	10007	2025-11-27	\N	\N	80.00	9.50	\N	\N	\N	\N	\N
137	10011	2025-11-27	\N	\N	150.00	50.00	50.00	15.00	50.00	35.00	\N
138	10012	2025-11-28	\N	\N	100.00	4.00	45.00	15.00	45.00	20.00	\N
139	10012	\N	\N	\N	50.00	1.50	45.00	25.00	45.00	35.00	\N
140	10012	\N	\N	\N	50.00	3.00	45.00	10.00	45.00	10.00	\N
141	10013	2025-07-01	\N	\N	50.00	1.50	45.00	25.00	45.00	35.00	\N
142	10013	2025-12-01	\N	\N	50.00	3.00	45.00	10.00	45.00	10.00	\N
143	10014	2025-11-28	2025-11-28 00:00:00	2025-11-28 00:01:00	1.00	10.00	1000.00	-200.00	1000.00	-273.00	System failure recorded
144	10032	2025-11-27	2025-11-27 10:00:00	2025-11-27 10:30:00	40.00	2.50	45.00	20.00	45.00	25.00	The performance is statisfy and quick.
145	10033	2025-11-26	2025-11-26 12:00:00	2025-11-26 12:40:00	35.00	2.80	50.00	18.00	50.00	22.00	Overall I am statisfy with the heating time.
146	10031	2025-11-25	2025-11-25 14:00:00	2025-11-25 14:20:00	30.00	1.90	40.00	22.00	40.00	28.00	Very statisfy. Good energy use.
147	10032	2025-11-24	2025-11-24 16:00:00	2025-11-24 16:35:00	45.00	3.20	55.00	15.00	55.00	20.00	The water volume is statisfy.
\.


--
-- Name: energy_consumption_analysis energy_consumption_analysis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energy_consumption_analysis
    ADD CONSTRAINT energy_consumption_analysis_pkey PRIMARY KEY (id);


--
-- Name: environment_data environment_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.environment_data
    ADD CONSTRAINT environment_data_pkey PRIMARY KEY (id);


--
-- Name: water_heater_info water_heater_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.water_heater_info
    ADD CONSTRAINT water_heater_info_pkey PRIMARY KEY (id);


--
-- Name: water_heater_usage water_heater_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.water_heater_usage
    ADD CONSTRAINT water_heater_usage_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

