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
    id integer NOT NULL,
    bluetooth_version character varying(50),
    frequency_response_hz character varying(50),
    total_harmonic_distortion_percent double precision
);


ALTER TABLE public.audio_data OWNER TO postgres;

--
-- Name: battery_usage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.battery_usage (
    battery_usage_id integer NOT NULL,
    computer_id integer,
    usage_date character varying(255),
    usage_duration_hours numeric(5,2),
    battery_health_percent numeric(5,2),
    battery_capacity_wh numeric(5,2),
    power_consumption_watts numeric(5,2),
    temperature_celsius numeric(5,2)
);


ALTER TABLE public.battery_usage OWNER TO postgres;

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
-- Name: computer_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.computer_info (
    computer_id integer NOT NULL,
    manufacturer character varying(100) NOT NULL,
    model character varying(100) NOT NULL,
    production_year integer,
    cpu_model character varying(100),
    cpu_cores integer,
    cpu_threads integer,
    cpu_base_frequency_ghz numeric(5,2),
    cpu_max_frequency_ghz numeric(5,2),
    ram_size_gb integer,
    ram_type character varying(50),
    storage_size_gb integer,
    storage_type character varying(50),
    gpu_model character varying(100),
    gpu_vram_gb integer,
    screen_size_inches numeric(5,2),
    screen_resolution character varying(20),
    weight_kg numeric(5,2),
    battery_capacity_wh numeric(5,2)
);


ALTER TABLE public.computer_info OWNER TO postgres;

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
-- Name: performance_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance_tests (
    test_id integer NOT NULL,
    computer_id integer,
    test_date character varying(255),
    test_type character varying(100),
    cpu_score numeric(10,2),
    gpu_score numeric(10,2),
    ram_score numeric(10,2),
    storage_score numeric(10,2),
    overall_score numeric(10,2),
    temperature_celsius numeric(5,2),
    power_consumption_watts numeric(5,2)
);


ALTER TABLE public.performance_tests OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    usage_id integer NOT NULL,
    computer_id integer,
    usage_date character varying(255),
    usage_duration_hours numeric(5,2),
    usage_type character varying(100),
    cpu_usage_percent numeric(5,2),
    gpu_usage_percent numeric(5,2),
    ram_usage_percent numeric(5,2),
    storage_usage_percent numeric(5,2),
    power_consumption_watts numeric(5,2),
    temperature_celsius numeric(5,2)
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Data for Name: audio_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.audio_data (id, bluetooth_version, frequency_response_hz, total_harmonic_distortion_percent) FROM stdin;
\.


--
-- Data for Name: battery_usage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.battery_usage (battery_usage_id, computer_id, usage_date, usage_duration_hours, battery_health_percent, battery_capacity_wh, power_consumption_watts, temperature_celsius) FROM stdin;
1	1	2023-10-01	4.00	95.00	52.00	45.00	35.00
2	2	2023-10-02	6.00	90.00	100.00	50.00	40.00
3	3	2023-10-03	5.00	85.00	57.00	35.00	38.00
4	4	2023-10-04	7.00	80.00	66.00	42.00	42.00
5	5	2023-10-05	3.00	75.00	76.00	55.00	45.00
6	8	2025-11-26	0.00	90.00	60.00	45.00	30.00
15	15	2025-11-26	3.00	90.00	60.00	50.00	25.00
16	16	2024-11-26	2.00	200.00	100.00	500.00	35.00
17	17	2025-11-26	0.00	200.00	100.00	500.00	40.00
18	18	2024-01-01	10.00	200.00	100.00	500.00	40.00
20	18	2025-11-26	3.00	90.00	60.00	50.00	30.00
24	15	2025-11-26	3.00	90.00	60.00	50.00	25.00
101	100	2025-11-26	3.00	90.00	60.00	50.00	25.00
107	1	2025-11-26	4.00	100.00	56.00	14.00	35.00
108	1	2025-11-26	4.00	100.00	56.00	14.00	35.00
115	1	2023-11-26	1.50	85.00	60.00	30.00	25.00
118	116	2025-11-26	4.00	100.00	56.00	14.00	35.00
120	333	2023-12-10	8.00	68.57	70.00	60.00	45.00
121	337	2023-11-15	10.00	83.33	60.00	50.00	40.00
122	338	2023-12-05	8.00	85.00	70.00	45.00	42.00
123	339	2023-11-25	6.00	75.00	50.00	40.00	38.00
124	340	2023-12-20	24.00	200.00	100.00	200.00	85.00
125	359	2024-01-30	3.50	65.00	48.00	55.00	45.00
126	365	2024-01-30	3.50	65.00	48.00	55.00	45.00
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: computer_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.computer_info (computer_id, manufacturer, model, production_year, cpu_model, cpu_cores, cpu_threads, cpu_base_frequency_ghz, cpu_max_frequency_ghz, ram_size_gb, ram_type, storage_size_gb, storage_type, gpu_model, gpu_vram_gb, screen_size_inches, screen_resolution, weight_kg, battery_capacity_wh) FROM stdin;
1	Dell	XPS 13	2022	Intel Core i7-1165G7	4	8	2.80	4.70	16	DDR4	512	SSD	Intel Iris Xe	4	13.40	1920x1200	1.27	52.00
2	Apple	MacBook Pro 16	2021	Apple M1 Pro	10	10	3.20	3.20	32	LPDDR5	1024	SSD	Apple M1 Pro GPU	16	16.20	3456x2234	2.15	100.00
3	Lenovo	ThinkPad X1 Carbon	2023	Intel Core i5-1240P	12	16	1.70	4.40	16	DDR5	512	SSD	Intel Iris Xe	4	14.00	1920x1200	1.13	57.00
4	HP	Spectre x360	2022	Intel Core i7-1260P	12	16	2.10	4.70	16	DDR4	1024	SSD	Intel Iris Xe	4	13.50	3000x2000	1.34	66.00
5	Asus	ROG Zephyrus G14	2023	AMD Ryzen 9 7940HS	8	16	4.00	5.20	32	DDR5	1024	SSD	NVIDIA RTX 4060	8	14.00	2560x1600	1.72	76.00
6	Generic	Workstation Pro	2024	Intel Core i7-13700K	8	16	3.50	4.20	16	DDR5	512	SSD	NVIDIA RTX 4070	8	15.60	1920x1080	2.10	85.00
7	Generic	MemoryTest PC	2024	Intel Core i5-12400	6	12	2.50	4.40	16	DDR4	512	SSD	Intel UHD Graphics 730	2	14.00	1920x1080	1.50	60.00
8	Generic	BatteryTest PC	2024	Intel Core i5-12400	6	12	2.50	4.40	16	DDR4	512	SSD	Intel UHD Graphics 730	2	14.00	1920x1080	1.50	60.00
9	SuperCompute	MegaCPU Station	2025	Xeon Ultra	128	256	1.00	10.00	1024	DDR5	4096	SSD	NVIDIA A100	80	27.00	7680x4320	25.00	500.00
10	SuperCompute	MegaCPU Station	2025	Xeon Ultra	128	256	1.00	10.00	1024	DDR5	4096	SSD	NVIDIA A100	80	27.00	7680x4320	25.00	500.00
11	NvidiaWorks	GPUPro 9000	2025	Ryzen 9 7950X	16	32	3.50	5.00	64	DDR5	2048	SSD	NVIDIA RTX 4090	8	24.00	3840x2160	3.50	200.00
15	MSI	Stealth 15M	2023	Intel Core i9-12900H	16	32	2.50	5.00	32	DDR5	1024	SSD	NVIDIA RTX 3070	8	15.60	2560x1440	2.10	80.00
16	MSI	Stealth 15M	2023	Intel Core i9-12900H	16	32	2.50	5.00	32	DDR5	1024	SSD	NVIDIA RTX 3070	8	15.60	2560x1440	2.10	80.00
17	Generic	UltraPower 17	2025	Intel Xeon Platinum 8380	128	256	3.00	5.00	512	DDR5	4096	SSD	NVIDIA RTX 9000	128	17.00	3840x2160	15.00	100.00
18	Supermicro	UltraServer X	2024	AMD EPYC 9654	128	256	1.00	5.00	512	DDR5	8192	SSD	NVIDIA H100	256	17.00	3840x2160	25.00	100.00
22	Generic	MegaComp 16	2024	Intel Xeon X999	64	128	2.50	5.00	256	DDR5	2048	SSD	NVIDIA RTX 8000	64	15.60	1920x1080	10.00	100.00
23	TestBrand	TestModel	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	60.00
24	TestBrand	TestModel	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	60.00
100	TestBrand	TestModel	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	60.00
107	ExtremeTech	X200	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	100.00
116	Generic	Model56	2025	Intel i5-12400	6	12	2.50	4.00	16	DDR4	512	SSD	Intel UHD	4	15.60	1920x1080	1.80	56.00
200	ExtremeTech	X1000	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	200.00
324	TestBrand	TestModel	2025	TestCPU	4	8	2.50	4.00	16	DDR4	512	SSD	TestGPU	4	15.60	1920x1080	1.50	60.00
326	TestBrand2	TestModel2	2025	TestCPU2	4	8	2.50	4.00	16	DDR4	512	SSD	TestGPU2	4	15.60	1920x1080	1.50	50.00
328	TestBrand3	TestModel3	2025	TestCPU3	4	8	2.60	4.20	16	DDR4	512	SSD	TestGPU3	4	15.60	1920x1080	1.60	80.00
329	Custom	Test Model	2023	Test CPU	8	16	2.00	4.50	16	DDR4	512	SSD	Test GPU	4	15.00	1920x1080	2.00	60.00
330	HighPerformance	Server Edition	2024	Server CPU	128	256	1.00	10.00	512	DDR5	2048	NVMe SSD	Server GPU	32	17.00	3840x2160	3.50	200.00
331	MemoryTest	Bandwidth Pro	2023	Standard CPU	8	16	2.50	4.00	32	DDR4	1000	SSD	Integrated GPU	2	15.60	1920x1080	2.10	60.00
332	BatteryTest	Power Saver	2023	Efficient CPU	4	8	1.80	3.50	16	DDR4	512	SSD	Integrated GPU	2	14.00	1920x1080	1.50	70.00
333	BatteryTest	Power Saver	2023	Efficient CPU	4	8	1.80	3.50	16	DDR4	512	SSD	Integrated GPU	2	14.00	1920x1080	1.50	70.00
334	ExtremePerformance	Super Computer	2024	High-End Server CPU	64	128	0.50	20.00	256	DDR5	4096	NVMe SSD	High-End GPU	48	19.00	5120x2880	5.00	500.00
335	ExtremePerformance	Super Computer	2024	High-End Server CPU	64	128	0.50	20.00	256	DDR5	4096	NVMe SSD	High-End GPU	48	19.00	5120x2880	5.00	500.00
336	ExtremePerformance	Super Computer	2024	High-End Server CPU	64	128	0.50	20.00	256	DDR5	4096	NVMe SSD	High-End GPU	48	19.00	5120x2880	5.00	500.00
337	BatteryHealth	Efficiency Pro	2023	Low Power CPU	4	8	1.50	3.00	8	DDR4	256	SSD	Integrated GPU	1	13.30	1920x1080	1.20	60.00
338	BatteryAnalysis	Capacity Tester	2023	Standard CPU	6	12	2.00	4.00	16	DDR4	512	SSD	Integrated GPU	2	15.60	1920x1080	1.80	70.00
339	BatteryReplacement	Health Monitor	2023	Efficient CPU	4	8	1.80	3.50	8	DDR4	256	SSD	Integrated GPU	1	14.00	1920x1080	1.50	50.00
340	BatteryAbnormal	Faulty Unit	2023	Standard CPU	8	16	2.50	4.50	16	DDR4	512	SSD	Dedicated GPU	4	15.60	1920x1080	2.00	100.00
341	PerformanceTest	Power Efficiency Pro	2023	High Performance CPU	12	24	3.00	5.00	32	DDR5	1000	NVMe SSD	High End GPU	8	16.00	2560x1600	2.30	90.00
342	ComponentAnalysis	Balance Pro	2023	Multi Core CPU	8	16	2.80	4.70	16	DDR4	512	SSD	Mid Range GPU	6	15.60	1920x1080	1.90	70.00
343	CoolingTest	Thermal Pro	2023	High Power CPU	16	32	3.50	5.50	64	DDR5	2000	NVMe SSD	High End GPU	16	17.30	3840x2160	3.20	99.00
344	ExtremePerformance	Super Computer Pro	2024	Ultra High End CPU	128	256	4.00	6.00	512	DDR5	8192	NVMe SSD	Ultra High End GPU	64	27.00	7680x4320	15.00	100.00
345	ExtremePerformance	Super Computer Pro	2024	Ultra High End CPU	128	256	4.00	6.00	512	DDR5	8192	NVMe SSD	Ultra High End GPU	64	27.00	7680x4320	15.00	999.99
346	HighPower	PowerMax 1000	2024	Extreme CPU	32	64	3.80	5.80	128	DDR5	4096	NVMe SSD	Extreme GPU	32	18.00	3840x2160	4.50	250.00
347	PowerGaming	GameMaster Pro	2024	Gaming CPU	16	32	3.50	5.50	64	DDR5	2048	NVMe SSD	Gaming GPU	16	17.30	2560x1440	3.80	180.00
348	WorkstationPro	WorkStation 5000	2024	Workstation CPU	24	48	3.20	5.00	96	DDR5	3072	NVMe SSD	Workstation GPU	24	21.50	3840x2160	6.20	300.00
349	ServerMax	Server Pro 9000	2024	Server CPU	48	96	3.00	4.80	256	DDR5	8192	NVMe SSD	Server GPU	48	24.00	1920x1080	12.50	500.00
350	UltraGaming	GameUltra X	2024	Extreme Gaming CPU	12	24	4.00	6.00	32	DDR5	1024	NVMe SSD	Extreme Gaming GPU	12	15.60	3840x2160	2.80	150.00
351	EnergySaver	Eco Pro 100	2023	Low Power CPU	4	8	1.50	3.00	8	DDR4	256	SSD	Integrated GPU	2	13.30	1920x1080	1.10	45.00
352	OfficePro	Business Plus	2023	Office CPU	6	12	2.00	4.00	16	DDR4	512	SSD	Integrated GPU	2	15.60	1920x1080	1.80	60.00
353	GamingElite	GameMaster X	2023	Gaming CPU	8	16	3.50	5.00	32	DDR5	1024	NVMe SSD	Gaming GPU	8	17.30	2560x1440	2.50	80.00
354	WorkstationPro	Design Master	2023	Workstation CPU	16	32	3.20	4.80	64	DDR5	2048	NVMe SSD	Workstation GPU	16	21.50	3840x2160	4.20	120.00
355	ServerMax	Data Center Pro	2023	Server CPU	32	64	2.80	4.20	128	DDR5	4096	NVMe SSD	Server GPU	32	24.00	1920x1080	8.50	200.00
356	SuperComputer	Extreme Performance	2024	Ultra CPU	64	128	4.50	6.00	512	DDR5	8192	NVMe SSD	Ultra GPU	128	27.00	7680x4320	12.00	800.00
357	HeatGenerator	Thermal Extreme	2024	High Heat CPU	32	64	4.00	5.80	256	DDR5	4096	NVMe SSD	High Heat GPU	64	24.00	3840x2160	8.50	400.00
358	PowerHungry	Energy Max Pro	2024	High Power CPU	24	48	3.80	5.50	128	DDR5	2048	NVMe SSD	High Power GPU	32	21.50	3840x2160	5.80	350.00
359	OldTech	Vintage Pro 2017	2017	Legacy CPU	2	4	2.20	3.20	4	DDR3	128	HDD	Integrated GPU	1	15.60	1366x768	2.50	48.00
360	SuperComputer	Theoretical Max	2024	Ultra High CPU	128	256	99.99	99.99	999	DDR5	9999	NVMe SSD	Ultra High GPU	255	32.00	7680x4320	99.99	999.99
361	SuperComputer	Theoretical Max	2024	Ultra High CPU	128	256	50.00	100.00	512	DDR5	8192	NVMe SSD	Ultra High GPU	256	32.00	7680x4320	25.00	999.99
362	SuperComputer	Theoretical Max	2024	Ultra High CPU	128	256	300.00	600.00	1024	DDR5	16384	NVMe SSD	Ultra High GPU	512	32.00	7680x4320	25.00	999.99
363	FastDischarge	Power Drain Pro	2024	High Drain CPU	16	32	3.80	5.20	64	DDR5	1024	NVMe SSD	High Drain GPU	16	17.30	2560x1440	2.80	80.00
364	LongRunning	Workhorse Pro	2023	Server Grade CPU	24	48	2.80	4.20	128	DDR4	2048	SSD	Workstation GPU	8	21.50	1920x1080	5.20	150.00
365	OldTech	Vintage Pro 2017	2017	Legacy CPU	2	4	2.20	3.20	4	DDR3	128	HDD	Integrated GPU	1	15.60	1366x768	2.50	48.00
366	UltraBattery	LongLife Pro	2024	Efficient CPU	8	16	2.00	3.50	16	DDR4	512	SSD	Integrated GPU	2	14.00	1920x1080	1.80	999.99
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
-- Data for Name: performance_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance_tests (test_id, computer_id, test_date, test_type, cpu_score, gpu_score, ram_score, storage_score, overall_score, temperature_celsius, power_consumption_watts) FROM stdin;
1	1	2023-10-01	Cinebench R23	12345.00	6789.00	9876.00	5432.00	8500.00	75.50	45.00
2	2	2023-10-02	Geekbench 5	15000.00	12000.00	11000.00	10000.00	12000.00	68.00	50.00
3	3	2023-10-03	3DMark	8000.00	9000.00	7000.00	6000.00	7500.00	72.30	40.50
4	4	2023-10-04	PCMark 10	9500.00	8500.00	9000.00	8000.00	8800.00	70.00	42.00
5	5	2023-10-05	Cinebench R23	14000.00	11000.00	10000.00	9500.00	11000.00	78.00	55.00
101	1	2025-11-26	Extreme Stress Test	100000.00	80000.00	60000.00	40000.00	90000.00	500.00	200.00
102	2	2025-11-26	Extreme Stress Test	100000.00	80000.00	60000.00	40000.00	90000.00	500.00	200.00
103	2	2025-11-26	Extreme Stress Test	100000.00	80000.00	60000.00	40000.00	90000.00	500.00	200.00
105	2	2025-11-26	High Load Test	100000.00	80000.00	60000.00	40000.00	90000.00	500.00	500.00
106	1	2025-11-26	Long Load Test	12000.00	11000.00	10000.00	9000.00	11500.00	80.00	900.00
111	1	2023-11-26	Stress Test	12000.00	11000.00	10000.00	9500.00	11500.00	75.00	300.00
112	2	2023-11-26	Stress Test	12500.00	11500.00	10500.00	9800.00	11800.00	78.00	400.00
113	1	2025-11-26	Extreme Load Test	12000.00	11000.00	10000.00	9000.00	11500.00	80.00	55.00
115	1	2023-11-26	Custom Test	1000.00	700.00	500.00	400.00	800.00	80.00	150.00
116	1	2023-11-26	Extreme Test	100000.00	80000.00	60000.00	40000.00	90000.00	500.00	200.00
201	1	\N	\N	1200.00	800.00	\N	\N	950.00	75.00	150.00
202	2	\N	\N	1500.00	1000.00	800.00	600.00	1200.00	\N	\N
203	341	2023-11-30	Comprehensive Test	1200.00	1500.00	1800.00	2000.00	1625.00	75.00	200.00
204	342	2023-12-15	Component Test	1000.00	1200.00	800.00	600.00	3600.00	65.00	120.00
205	343	2023-12-18	Thermal Test	1500.00	1800.00	1200.00	900.00	3000.00	80.00	180.00
206	345	2024-01-20	Extreme Test	10000.00	15000.00	8000.00	7000.00	25000.00	200.00	999.99
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (usage_id, computer_id, usage_date, usage_duration_hours, usage_type, cpu_usage_percent, gpu_usage_percent, ram_usage_percent, storage_usage_percent, power_consumption_watts, temperature_celsius) FROM stdin;
1	1	2023-10-01	5.50	Gaming	85.00	90.00	70.00	50.00	60.00	75.00
2	2	2023-10-02	8.00	Video Editing	95.00	80.00	85.00	60.00	70.00	80.00
3	3	2023-10-03	6.00	Programming	50.00	20.00	40.00	30.00	35.00	65.00
4	4	2023-10-04	7.50	Graphic Design	75.00	70.00	60.00	55.00	50.00	72.00
5	5	2023-10-05	4.00	Gaming	90.00	95.00	80.00	70.00	65.00	78.00
6	6	2025-11-26	4.00	Programming	80.00	50.00	60.00	40.00	65.00	70.00
7	7	2025-11-26	3.50	Programming	50.00	40.00	75.00	35.00	55.00	65.00
10	10	2025-11-26	2.00	High Performance Compute	200.00	50.00	60.00	40.00	999.99	70.00
11	11	2025-11-26	3.00	Rendering Task	75.00	90.00	50.00	40.00	450.00	65.00
15	15	2023-11-02	7.00	Gaming	85.00	90.00	75.00	60.00	120.00	78.00
16	16	2023-11-02	7.00	Gaming	85.00	90.00	75.00	60.00	120.00	78.00
18	17	2025-11-26	4.00	Standard Use	50.00	40.00	60.00	50.00	75.00	25.00
19	18	2025-11-26	5.00	Mixed Workload	80.00	60.00	50.00	30.00	65.00	70.00
23	15	2025-11-26	3.00	Testing	80.00	60.00	50.00	30.00	50.00	25.00
24	15	2025-11-26	3.00	Testing	80.00	60.00	50.00	30.00	50.00	25.00
102	100	2025-11-26	3.00	Testing	80.00	60.00	50.00	30.00	50.00	25.00
106	1	2025-11-26	2.00	Simulation	80.00	50.00	60.00	40.00	95.00	45.00
108	107	2025-11-26	24.00	StressTest	100.00	80.00	90.00	80.00	100.00	100.00
115	1	2023-11-26	1.50	General Use	50.00	40.00	30.00	20.00	30.00	25.00
200	200	\N	24.00	\N	\N	\N	\N	\N	100.00	\N
325	324	2025-11-26	1.50	TestUsage	50.00	50.00	50.00	50.00	30.00	35.00
327	326	2025-11-26	2.00	TestUsage2	50.00	50.00	50.00	50.00	20.00	35.00
329	328	2025-11-26	4.00	TestUsage3	60.00	55.00	50.00	45.00	18.00	36.00
330	329	2023-10-06	5.00	Testing	90.00	80.00	70.00	50.00	120.00	75.00
331	330	2024-01-15	24.00	Server Operations	200.00	60.00	85.00	40.00	450.00	65.00
332	331	2023-11-20	6.50	Memory Intensive	65.00	45.00	80.00	35.00	85.00	68.00
333	332	2023-12-10	8.00	Office Work	40.00	20.00	50.00	25.00	60.00	45.00
334	333	2023-12-10	8.00	Office Work	40.00	20.00	50.00	25.00	60.00	45.00
335	335	2024-02-01	2.00	Heavy Computing	500.00	95.00	90.00	60.00	999.99	95.00
336	336	2024-02-01	2.00	Heavy Computing	500.00	95.00	90.00	60.00	999.99	95.00
337	346	2024-01-25	3.00	Full Load Test	100.00	100.00	100.00	100.00	350.00	85.00
338	347	2024-01-25	4.00	Gaming	100.00	100.00	100.00	100.00	320.00	82.00
339	348	2024-01-25	6.00	Rendering	100.00	100.00	100.00	100.00	380.00	78.00
340	349	2024-01-25	24.00	Server Operations	100.00	100.00	100.00	100.00	450.00	72.00
341	350	2024-01-25	5.00	Extreme Gaming	100.00	100.00	100.00	100.00	400.00	88.00
342	351	2024-01-20	8.00	Office Work	30.00	15.00	40.00	20.00	25.00	42.00
343	351	2024-01-21	7.50	Web Browsing	25.00	10.00	35.00	15.00	22.00	40.00
344	352	2024-01-20	9.00	Business Apps	45.00	20.00	50.00	30.00	40.00	48.00
345	352	2024-01-21	8.50	Video Calls	50.00	25.00	55.00	25.00	45.00	50.00
346	353	2024-01-20	6.00	Gaming	85.00	95.00	70.00	40.00	180.00	75.00
347	353	2024-01-21	5.00	Streaming	70.00	80.00	60.00	35.00	150.00	68.00
348	354	2024-01-20	10.00	3D Rendering	95.00	90.00	80.00	50.00	280.00	82.00
349	354	2024-01-21	9.00	Video Editing	90.00	85.00	75.00	45.00	250.00	78.00
350	355	2024-01-20	24.00	Server Operations	65.00	50.00	70.00	60.00	320.00	65.00
351	355	2024-01-21	24.00	Data Processing	70.00	55.00	75.00	65.00	340.00	68.00
352	357	2024-01-30	12.00	Full Load Stress Test	100.00	100.00	100.00	100.00	450.00	95.00
353	358	2024-01-30	16.00	High Performance Computing	95.00	90.00	85.00	70.00	380.00	88.00
354	358	2024-01-29	14.00	Data Analysis	85.00	75.00	80.00	65.00	320.00	82.00
355	358	2024-01-28	18.00	Scientific Computing	98.00	92.00	88.00	75.00	420.00	92.00
356	363	2024-02-01	2.50	Full Load Gaming	100.00	100.00	100.00	100.00	180.00	85.00
357	364	2024-01-15	24.00	Server Operations	65.00	40.00	70.00	55.00	120.00	58.00
358	364	2024-01-16	24.00	Data Processing	70.00	45.00	75.00	60.00	130.00	62.00
359	364	2024-01-17	24.00	Web Services	60.00	35.00	65.00	50.00	110.00	55.00
360	366	2024-02-01	5.00	Full Load Test	100.00	100.00	100.00	100.00	0.50	45.00
\.


--
-- Name: audio_data audio_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.audio_data
    ADD CONSTRAINT audio_data_pkey PRIMARY KEY (id);


--
-- Name: battery_usage battery_usage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.battery_usage
    ADD CONSTRAINT battery_usage_pkey PRIMARY KEY (battery_usage_id);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: computer_info computer_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.computer_info
    ADD CONSTRAINT computer_info_pkey PRIMARY KEY (computer_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: performance_tests performance_tests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance_tests
    ADD CONSTRAINT performance_tests_pkey PRIMARY KEY (test_id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (usage_id);


--
-- PostgreSQL database dump complete
--

