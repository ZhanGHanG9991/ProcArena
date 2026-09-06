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
-- Name: cars; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cars (
    car_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    model character varying(100) NOT NULL,
    year integer NOT NULL,
    weight numeric(10,2) NOT NULL,
    fuel_efficiency_city numeric(5,2) NOT NULL,
    fuel_efficiency_highway numeric(5,2) NOT NULL,
    fuel_tank_capacity numeric(7,2),
    battery_capacity numeric(6,2),
    range integer,
    seating_capacity integer NOT NULL,
    cargo_capacity numeric(5,2) NOT NULL,
    production_volume integer
);


ALTER TABLE public.cars OWNER TO postgres;

--
-- Name: dimensions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dimensions (
    dimension_id integer NOT NULL,
    car_id integer NOT NULL,
    length numeric(5,2) NOT NULL,
    width numeric(5,2) NOT NULL,
    height numeric(5,2) NOT NULL,
    wheelbase numeric(5,2) NOT NULL,
    ground_clearance numeric(4,2),
    curb_weight numeric(6,2),
    gross_weight numeric(6,2),
    trunk_capacity numeric(5,2),
    cargo_capacity numeric(5,2)
);


ALTER TABLE public.dimensions OWNER TO postgres;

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
-- Name: energyefficiency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energyefficiency (
    id integer NOT NULL,
    deviceid character varying(50),
    energysaved numeric(10,2),
    "timestamp" timestamp without time zone
);


ALTER TABLE public.energyefficiency OWNER TO postgres;

--
-- Name: engine_specs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.engine_specs (
    engine_id integer NOT NULL,
    car_id integer NOT NULL,
    displacement numeric(6,2) NOT NULL,
    horsepower integer NOT NULL,
    torque integer NOT NULL,
    cylinder_count integer NOT NULL,
    compression_ratio numeric(4,2),
    max_rpm integer,
    fuel_consumption_city numeric(5,2),
    fuel_consumption_highway numeric(5,2),
    co2_emissions numeric(6,2)
);


ALTER TABLE public.engine_specs OWNER TO postgres;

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
    name character varying(100) NOT NULL,
    revenue numeric(15,2),
    employee_count integer,
    market_cap numeric(15,2),
    production_volume_total integer,
    "r&d_spending" numeric(15,2),
    profit_margin numeric(5,2),
    annual_sales integer,
    average_price numeric(15,2)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: performance_metrics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance_metrics (
    performance_id integer NOT NULL,
    car_id integer NOT NULL,
    top_speed integer NOT NULL,
    acceleration_0_to_100 numeric(4,2) NOT NULL,
    braking_distance numeric(5,2) NOT NULL,
    drag_coefficient numeric(3,2),
    power_to_weight_ratio numeric(6,2),
    turning_radius numeric(4,2),
    range_electric integer,
    range_hybrid integer,
    range_gasoline integer
);


ALTER TABLE public.performance_metrics OWNER TO postgres;

--
-- Name: prices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prices (
    price_id integer NOT NULL,
    car_id integer NOT NULL,
    base_price numeric(15,2) NOT NULL,
    optional_features_price numeric(15,2),
    total_price numeric(15,2) NOT NULL,
    tax_rate numeric(5,2),
    insurance_cost numeric(10,2),
    maintenance_cost numeric(10,2),
    depreciation_rate numeric(5,2),
    resale_value numeric(15,2)
);


ALTER TABLE public.prices OWNER TO postgres;

--
-- Name: safety_features; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.safety_features (
    safety_id integer NOT NULL,
    car_id integer NOT NULL,
    airbag_count integer NOT NULL,
    abs_effectiveness numeric(4,2),
    esc_effectiveness numeric(4,2),
    lane_assist_accuracy numeric(4,2),
    brake_assist_response_time numeric(4,2),
    crash_test_rating numeric(3,1),
    pedestrian_detection_accuracy numeric(4,2),
    night_vision_range numeric(5,2),
    tire_pressure_monitoring_accuracy numeric(4,2)
);


ALTER TABLE public.safety_features OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: cars; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cars (car_id, manufacturer_id, model, year, weight, fuel_efficiency_city, fuel_efficiency_highway, fuel_tank_capacity, battery_capacity, range, seating_capacity, cargo_capacity, production_volume) FROM stdin;
1	1	Corolla	2022	1325.00	12.50	15.00	50.00	\N	\N	5	370.00	1500000
2	2	Model 3	2023	1611.00	0.00	0.00	\N	75.00	500	5	425.00	500000
3	3	X5	2022	2240.00	8.50	10.50	85.00	\N	\N	7	650.00	200000
4	4	Mustang	2022	1500.00	9.00	12.00	60.00	\N	\N	4	382.00	100000
5	5	Golf	2022	1300.00	13.00	16.00	50.00	\N	\N	5	380.00	800000
6	6	Civic	2022	1275.00	12.00	15.00	47.00	\N	\N	5	420.00	1200000
7	7	Altima	2022	1450.00	11.00	14.00	55.00	\N	\N	5	435.00	600000
8	8	Tucson	2022	1550.00	10.00	13.00	60.00	\N	\N	5	620.00	700000
9	9	C-Class	2022	1600.00	9.50	12.50	66.00	\N	\N	5	455.00	300000
10	10	A4	2022	1580.00	10.00	13.00	58.00	\N	\N	5	460.00	250000
11	1	Camry	2020	1500.00	13.50	16.00	60.00	\N	\N	5	450.00	100000
12	2	Civic	2020	1300.00	15.00	18.00	40.00	\N	\N	5	400.00	150000
13	3	F-150	2020	2200.00	8.50	11.00	91.00	\N	\N	5	100.00	200000
14	4	Model S	2020	2100.00	0.00	0.00	0.00	100.00	500	5	300.00	500
15	5	Golf TSI	2020	1400.00	12.00	15.00	50.00	\N	\N	5	350.00	80000
16	6	Corvette ZR1	2020	1570.00	7.80	10.50	70.00	\N	\N	2	150.00	1000
17	7	S-Class	2020	2000.00	9.00	12.00	80.00	\N	\N	5	500.00	12000
18	1	Model A	2020	1500.00	13.50	16.00	60.00	\N	\N	5	450.00	90000
19	1	Model B	2020	1400.00	12.00	15.00	50.00	\N	\N	5	350.00	100000
20	1	Model C	2020	1700.00	9.00	12.00	70.00	\N	\N	5	500.00	110000
21	1	Model D	2020	1600.00	10.00	14.00	65.00	\N	\N	5	400.00	120000
22	1	Model E	2020	1500.00	11.00	13.50	60.00	\N	\N	5	300.00	70000
23	1	Model F	2020	1550.00	10.50	13.00	60.00	\N	\N	5	320.00	130000
24	1	Model A	2020	1500.00	13.50	16.00	60.00	\N	\N	5	450.00	90000
25	2	Model B	2020	1400.00	12.00	15.00	50.00	\N	\N	5	350.00	100000
26	3	Model C	2020	1700.00	9.00	12.00	70.00	\N	\N	5	500.00	110000
27	4	Model D	2020	1600.00	10.00	14.00	65.00	\N	\N	5	400.00	120000
28	5	Model E	2020	1500.00	11.00	13.50	60.00	\N	\N	5	300.00	70000
29	6	Model F	2020	1550.00	10.50	13.00	60.00	\N	\N	5	320.00	130000
30	1	Toyota Camry	2020	1500.00	13.50	16.00	60.00	\N	\N	5	450.00	100000
31	2	Honda Civic	2021	1300.00	15.00	18.00	40.00	\N	\N	5	400.00	150000
32	3	Ford Explorer	2020	2200.00	10.00	12.00	50.00	\N	\N	7	700.00	80000
33	4	Tesla Model S	2020	2100.00	0.00	0.00	0.00	100.00	500	5	300.00	50000
34	5	Volkswagen Golf	2020	1400.00	12.00	15.00	50.00	\N	\N	5	350.00	90000
123	101	ExampleCar	2022	1500.00	12.00	15.00	50.00	\N	\N	5	400.00	1000
300	123	NewModelX	2023	1450.00	13.00	16.00	55.00	\N	\N	5	420.00	50000
400	123	FuelTestCar	2023	1500.00	10.00	15.00	60.00	\N	\N	5	400.00	10000
500	123	HighRPMCar	2023	1500.00	12.00	15.00	60.00	\N	\N	5	400.00	10000
600	123	EnergyTestCar	2023	1800.00	10.00	13.00	60.00	\N	\N	5	450.00	10000
700	123	RainTestCar	2023	1400.00	12.00	15.00	50.00	\N	\N	5	400.00	10000
800	123	SuperEngineCar	2023	2000.00	5.00	7.00	100.00	\N	\N	2	300.00	100
900	600	AirPowerCar	2023	1500.00	0.50	15.00	1000.00	\N	\N	5	400.00	10000
950	123	RangeTestCar	2023	1600.00	10.00	13.00	60.00	\N	\N	5	450.00	10000
980	123	LapTestEV	2024	2000.00	0.00	0.00	\N	85.00	500	5	500.00	1000
990	123	AbsurdCar	2024	3000.00	2.00	3.00	2.00	\N	\N	2	100.00	10
995	123	AccelTestCar	2024	1500.00	10.00	12.00	55.00	\N	\N	5	400.00	500
999	123	SuperPowerCar	2024	1.00	0.00	0.00	1.00	\N	\N	1	10.00	1
1000	1000	指定车型	2024	1500.00	10.00	13.00	60.00	\N	\N	5	450.00	5000
1100	123	指定SUV车型	2024	2000.00	8.00	10.00	70.00	\N	\N	7	600.00	5000
1200	123	指定跑车型号	2024	1200.00	8.00	12.00	60.00	\N	\N	2	300.00	2000
1300	123	某款汽车	2024	1500.00	10.00	12.00	60.00	\N	\N	5	400.00	5000
1400	1400	某车型A	2024	1500.00	10.00	12.00	55.00	\N	\N	5	400.00	5000
1401	1400	某车型B	2024	1600.00	9.00	11.00	60.00	\N	\N	5	420.00	4000
1402	1400	某车型C	2024	1700.00	8.00	10.00	65.00	\N	\N	5	450.00	3000
1500	123	2020款A车	2020	1400.00	12.00	15.00	50.00	\N	\N	5	400.00	10000
1501	123	2020款B车	2020	1500.00	10.00	13.00	55.00	\N	\N	5	420.00	8000
1600	123	TestFuelMonster	2024	3000.00	1.00	2.00	999.99	\N	\N	2	100.00	1
1601	123	TestFuelMonster	2024	3000.00	1.00	2.00	999.99	\N	\N	2	100.00	1
1700	123	2020安全车A	2020	1400.00	12.00	15.00	50.00	\N	\N	5	400.00	10000
1800	123	FuelTestMonster	2024	3000.00	0.50	1.00	999.99	\N	\N	2	100.00	1
\.


--
-- Data for Name: dimensions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dimensions (dimension_id, car_id, length, width, height, wheelbase, ground_clearance, curb_weight, gross_weight, trunk_capacity, cargo_capacity) FROM stdin;
11	1	4.63	1.78	1.45	2.70	0.15	1325.00	1800.00	300.00	500.00
12	2	4.69	1.85	1.44	2.88	0.14	1611.00	2100.00	425.00	425.00
13	3	4.92	2.00	1.74	2.97	0.21	2240.00	2800.00	650.00	650.00
14	4	4.79	1.91	1.38	2.72	0.13	1700.00	2200.00	382.00	382.00
15	5	4.26	1.79	1.46	2.63	0.15	1300.00	1800.00	380.00	380.00
16	6	4.63	1.80	1.41	2.70	0.14	1275.00	1800.00	420.00	420.00
17	7	4.86	1.83	1.44	2.77	0.15	1450.00	2000.00	435.00	435.00
18	8	4.63	1.86	1.66	2.68	0.18	1550.00	2100.00	620.00	620.00
19	9	4.75	1.82	1.43	2.84	0.14	1600.00	2200.00	455.00	455.00
20	10	4.76	1.84	1.43	2.82	0.14	1580.00	2100.00	460.00	460.00
21	123	4.75	1.82	1.43	2.84	0.14	1500.00	2000.00	450.00	450.00
22	600	4.80	1.85	1.45	2.80	0.14	1800.00	2200.00	450.00	450.00
23	900	4.75	1.82	1.43	2.84	0.14	1500.00	2000.00	450.00	450.00
24	980	4.80	1.90	1.50	2.90	0.15	2000.00	2500.00	500.00	500.00
25	995	4.75	1.85	1.45	2.85	0.15	1500.00	2000.00	400.00	400.00
26	999	1.00	1.00	1.00	1.00	0.01	1.00	2.00	1.00	1.00
27	1000	4.80	1.85	1.45	2.85	0.15	1500.00	2000.00	450.00	450.00
28	1100	4.90	1.95	1.75	2.90	0.20	2000.00	2500.00	600.00	600.00
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: energyefficiency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyefficiency (id, deviceid, energysaved, "timestamp") FROM stdin;
1	DeviceA	100.50	2025-03-24 15:14:31
2	DeviceA	200.75	2024-08-24 15:14:31
3	DeviceB	150.25	2025-04-24 15:14:31
4	DeviceB	180.00	2024-10-24 15:14:31
5	DeviceC	300.00	2024-12-24 15:14:31
6	DeviceD	50.00	2025-05-24 15:14:31
7	DeviceE	400.00	2024-07-24 15:14:31
8	DeviceF	250.00	2025-01-24 15:14:31
9	DeviceG	500.00	2025-02-24 15:14:31
\.


--
-- Data for Name: engine_specs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.engine_specs (engine_id, car_id, displacement, horsepower, torque, cylinder_count, compression_ratio, max_rpm, fuel_consumption_city, fuel_consumption_highway, co2_emissions) FROM stdin;
61	1	1.80	139	173	4	10.50	6500	8.00	6.50	120.00
62	2	0.00	283	450	0	\N	\N	0.00	0.00	0.00
63	3	4.40	523	750	8	10.00	7000	12.00	9.00	220.00
64	4	5.00	450	510	8	11.00	7500	14.00	10.00	250.00
65	5	2.00	170	200	4	10.50	6500	7.50	6.00	110.00
66	6	1.50	180	177	4	10.20	6600	7.80	6.20	115.00
67	7	2.50	188	180	4	10.00	6500	8.20	6.50	118.00
68	8	2.00	185	175	4	10.30	6500	8.50	6.80	120.00
69	9	2.00	255	273	4	10.50	6700	9.00	7.00	130.00
70	10	2.00	248	273	4	10.00	8000	8.80	6.90	125.00
71	123	2.00	200	250	4	10.50	7000	8.00	6.50	120.00
72	123	2.00	200	250	4	10.50	7000	8.00	6.50	120.00
76	500	3.00	400	500	6	11.00	10000	10.00	7.00	180.00
78	800	100.00	1500	2000	16	10.00	6000	50.00	30.00	500.00
79	950	2.00	180	250	4	10.00	6000	8.00	6.50	150.00
80	990	20.00	500	1000	16	8.00	5000	60.00	50.00	500.00
81	995	2.50	300	450	6	10.00	6000	10.00	7.00	180.00
82	999	100.00	100000	10000	16	10.00	10000	100.00	80.00	500.00
83	1300	2.00	250	350	4	10.00	6500	10.00	7.00	180.00
84	1400	2.00	200	300	4	10.00	6500	8.00	6.50	150.00
85	1401	2.50	220	320	4	10.00	6500	9.00	7.00	170.00
86	1402	3.00	250	350	6	10.00	6500	10.00	8.00	190.00
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, name, revenue, employee_count, market_cap, production_volume_total, "r&d_spending", profit_margin, annual_sales, average_price) FROM stdin;
1	Toyota	275000000000.00	366283	250000000000.00	10000000	10000000000.00	8.50	9500000	29000.00
2	Tesla	31536000000.00	70757	800000000000.00	500000	1500000000.00	4.20	500000	55000.00
3	BMW	111239000000.00	133778	60000000000.00	2500000	7000000000.00	6.80	2200000	45000.00
4	Ford	127144000000.00	186000	50000000000.00	4000000	8000000000.00	3.50	3900000	35000.00
5	Volkswagen	254000000000.00	662275	90000000000.00	11000000	12000000000.00	7.00	10000000	40000.00
6	Honda	138000000000.00	215638	55000000000.00	5000000	6000000000.00	5.50	4800000	32000.00
7	Nissan	78000000000.00	136134	30000000000.00	3500000	4000000000.00	2.80	3400000	28000.00
8	Hyundai	90000000000.00	104731	40000000000.00	4500000	5000000000.00	4.00	4300000	30000.00
9	Mercedes-Benz	150000000000.00	173000	70000000000.00	2000000	9000000000.00	9.00	1900000	60000.00
10	Audi	60000000000.00	90000	30000000000.00	1800000	3000000000.00	6.00	1700000	50000.00
11	某制造商	10000000000.00	10000	50000000000.00	1000000	500000000.00	5.00	800000	30000.00
12	指定制造商	1000000000.00	10000	50000000000.00	1000000	500000000.00	12.50	10000	40000.00
101	ExampleManufacturer	\N	\N	\N	\N	\N	\N	\N	\N
123	NewManufacturer	\N	\N	\N	\N	\N	5.50	\N	\N
200	TestManufacturer	\N	\N	\N	500000	200000000.00	8.00	450000	\N
500	某制造商	\N	\N	\N	100000	\N	8.00	\N	35000.00
600	某制造商	\N	\N	\N	\N	\N	5.00	\N	\N
1000	指定制造商名称	\N	\N	\N	\N	\N	10.00	\N	\N
1400	某制造商	\N	\N	\N	\N	\N	8.00	\N	\N
\.


--
-- Data for Name: performance_metrics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance_metrics (performance_id, car_id, top_speed, acceleration_0_to_100, braking_distance, drag_coefficient, power_to_weight_ratio, turning_radius, range_electric, range_hybrid, range_gasoline) FROM stdin;
11	1	180	10.50	38.50	0.29	0.10	5.50	\N	\N	750
12	2	225	3.10	35.00	0.23	0.18	5.80	500	\N	\N
13	3	250	4.70	40.00	0.32	0.23	6.20	\N	\N	800
14	4	260	8.00	39.50	0.35	0.26	5.90	\N	\N	700
15	5	210	8.00	37.00	0.28	0.13	5.40	\N	\N	800
16	6	200	8.00	36.50	0.27	0.14	5.30	\N	\N	750
17	7	205	7.80	37.20	0.28	0.13	5.50	\N	\N	780
18	8	210	8.20	38.00	0.29	0.12	5.60	\N	\N	800
19	9	250	5.50	39.00	0.30	0.16	5.70	\N	\N	850
20	10	240	5.80	38.80	0.29	0.16	5.60	\N	\N	820
21	123	220	7.50	36.00	0.29	0.15	5.60	\N	\N	750
22	600	240	6.00	35.00	0.30	0.15	5.50	\N	\N	750
23	700	220	7.00	40.00	0.30	0.15	5.60	\N	\N	750
24	900	210	7.00	36.00	0.28	0.15	5.60	\N	\N	750
25	980	220	6.00	35.00	0.21	0.18	5.50	500	\N	\N
26	1000	220	6.00	35.00	0.28	0.15	5.50	\N	\N	750
27	1200	300	3.00	32.00	0.26	0.25	5.40	\N	\N	500
28	1300	220	6.50	35.00	0.30	0.15	5.50	\N	\N	700
\.


--
-- Data for Name: prices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prices (price_id, car_id, base_price, optional_features_price, total_price, tax_rate, insurance_cost, maintenance_cost, depreciation_rate, resale_value) FROM stdin;
11	1	20000.00	3000.00	23000.00	7.50	1200.00	800.00	15.00	17000.00
12	2	55000.00	10000.00	65000.00	7.50	2500.00	1200.00	20.00	45000.00
13	3	70000.00	15000.00	85000.00	7.50	3000.00	1500.00	18.00	60000.00
14	4	45000.00	8000.00	53000.00	7.50	2000.00	1000.00	17.00	40000.00
15	5	30000.00	5000.00	35000.00	7.50	1500.00	900.00	16.00	25000.00
16	6	28000.00	4000.00	32000.00	7.50	1400.00	850.00	15.00	23000.00
17	7	32000.00	6000.00	38000.00	7.50	1600.00	950.00	16.00	27000.00
18	8	35000.00	7000.00	42000.00	7.50	1800.00	1000.00	17.00	30000.00
19	9	60000.00	12000.00	72000.00	7.50	2800.00	1400.00	18.00	50000.00
20	10	55000.00	10000.00	65000.00	7.50	2500.00	1300.00	17.00	45000.00
21	300	32000.00	5000.00	37000.00	7.50	1500.00	900.00	15.00	25000.00
22	300	32000.00	5000.00	37000.00	7.50	1500.00	900.00	15.00	25000.00
\.


--
-- Data for Name: safety_features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.safety_features (safety_id, car_id, airbag_count, abs_effectiveness, esc_effectiveness, lane_assist_accuracy, brake_assist_response_time, crash_test_rating, pedestrian_detection_accuracy, night_vision_range, tire_pressure_monitoring_accuracy) FROM stdin;
11	1	8	95.00	92.00	85.00	0.25	4.5	90.00	\N	98.00
12	2	10	98.00	96.00	95.00	0.20	5.0	98.00	200.00	99.00
13	3	12	97.00	95.00	90.00	0.22	4.8	92.00	250.00	98.00
14	4	8	94.00	90.00	80.00	0.30	4.2	85.00	\N	95.00
15	5	8	93.00	91.00	82.00	0.28	4.3	88.00	\N	96.00
16	6	8	94.00	92.00	85.00	0.26	4.5	90.00	\N	97.00
17	7	8	93.00	91.00	83.00	0.27	4.4	89.00	\N	96.00
18	8	8	94.00	92.00	84.00	0.25	4.5	90.00	\N	97.00
19	9	10	96.00	94.00	88.00	0.23	4.7	92.00	220.00	98.00
20	10	10	95.00	93.00	87.00	0.24	4.6	91.00	210.00	97.00
21	700	8	95.00	90.00	85.00	0.25	4.5	90.00	\N	98.00
22	995	8	95.00	95.00	90.00	0.25	4.5	90.00	\N	98.00
23	1700	8	95.00	92.00	85.00	0.25	4.5	90.00	\N	98.00
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: cars cars_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cars
    ADD CONSTRAINT cars_pkey PRIMARY KEY (car_id);


--
-- Name: dimensions dimensions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimensions
    ADD CONSTRAINT dimensions_pkey PRIMARY KEY (dimension_id);


--
-- Name: energyefficiency energyefficiency_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energyefficiency
    ADD CONSTRAINT energyefficiency_pkey PRIMARY KEY (id);


--
-- Name: engine_specs engine_specs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.engine_specs
    ADD CONSTRAINT engine_specs_pkey PRIMARY KEY (engine_id);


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
-- Name: performance_metrics performance_metrics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance_metrics
    ADD CONSTRAINT performance_metrics_pkey PRIMARY KEY (performance_id);


--
-- Name: prices prices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prices
    ADD CONSTRAINT prices_pkey PRIMARY KEY (price_id);


--
-- Name: safety_features safety_features_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.safety_features
    ADD CONSTRAINT safety_features_pkey PRIMARY KEY (safety_id);


--
-- PostgreSQL database dump complete
--

