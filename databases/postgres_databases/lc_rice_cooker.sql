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
-- Name: maintenance_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenance_records (
    id integer NOT NULL,
    rice_cooker_id integer NOT NULL,
    maintenance_date character varying(255) NOT NULL,
    maintenance_type character varying(100),
    maintenance_cost double precision,
    maintenance_duration double precision,
    replaced_parts character varying(255),
    maintenance_notes text,
    technician_name character varying(100),
    technician_contact character varying(50),
    next_maintenance_date date
);


ALTER TABLE public.maintenance_records OWNER TO postgres;

--
-- Name: performance_tests; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance_tests (
    id integer NOT NULL,
    rice_cooker_id integer NOT NULL,
    test_date character varying(255) NOT NULL,
    test_type character varying(100),
    initial_temperature double precision,
    final_temperature double precision,
    time_to_boil double precision,
    energy_consumption double precision,
    rice_quality_score double precision,
    water_evaporation_rate double precision,
    test_notes text
);


ALTER TABLE public.performance_tests OWNER TO postgres;

--
-- Name: rice_cooker_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rice_cooker_info (
    id integer NOT NULL,
    model character varying(100) NOT NULL,
    brand character varying(100) NOT NULL,
    capacity double precision NOT NULL,
    power_rating double precision NOT NULL,
    voltage_rating double precision NOT NULL,
    weight double precision NOT NULL,
    material character varying(100),
    color character varying(50),
    warranty_period integer,
    production_date date,
    price double precision
);


ALTER TABLE public.rice_cooker_info OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    id integer NOT NULL,
    rice_cooker_id integer NOT NULL,
    start_time timestamp without time zone NOT NULL,
    end_time timestamp without time zone NOT NULL,
    duration double precision NOT NULL,
    temperature_setting double precision,
    actual_max_temperature double precision,
    energy_consumption double precision,
    rice_type character varying(50),
    rice_quantity double precision,
    water_quantity double precision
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
-- Data for Name: maintenance_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenance_records (id, rice_cooker_id, maintenance_date, maintenance_type, maintenance_cost, maintenance_duration, replaced_parts, maintenance_notes, technician_name, technician_contact, next_maintenance_date) FROM stdin;
1	1	2023-09-15	Cleaning	0	0.5	\N	Routine cleaning	John Doe	123-456-7890	2024-03-15
2	2	2023-08-20	Repair	50	1.5	Heating Element	Replaced heating element	Jane Smith	987-654-3210	2024-02-20
3	3	2023-07-10	Cleaning	0	0.75	\N	Routine cleaning	John Doe	123-456-7890	2024-01-10
6	9	2023-07-15	Cleaning	0	0.5	\N	Routine cleaning	Tech A	123456789	2024-01-15
7	15	2022-07-15	Repair	120	2	Heating Element	Burnt heating element	Tech John	123456789	2023-01-15
8	15	2023-02-10	Repair	90	1.5	Thermostat	Faulty thermostat	Tech John	123456789	2023-08-10
9	16	2022-05-20	Repair	150	2.5	Control Board	Board failure	Tech Anna	987654321	2023-05-20
10	16	2023-06-15	Repair	180	3	Inner Pot	Damaged inner pot	Tech Anna	987654321	2024-06-15
11	17	2022-09-05	Repair	100	2	Lid Seal	Leaking lid seal	Tech Mike	456789123	2023-03-05
12	17	2023-04-12	Repair	80	1.5	Power Cable	Broken cable	Tech Mike	456789123	2023-10-12
46	41	2023-08-20	Repair	80	1.5	Thermistor Sensor	Sensor replacement	Tech John	123456789	2024-02-20
47	42	2023-08-25	Cleaning	0	0.5	\N	Routine cleaning	Tech Anna	987654321	2024-02-25
48	43	2023-08-20	Repair	80	1.5	Thermistor Sensor	Sensor replacement	Tech John	123456789	2024-02-20
49	44	2023-08-25	Cleaning	0	0.5	\N	Routine cleaning	Tech Anna	987654321	2024-02-25
51	48	2023-08-20	Repair	80	1.5	Thermistor Sensor	Sensor replacement	Tech John	123456789	2024-02-20
52	49	2023-08-25	Cleaning	0	0.5	\N	Routine cleaning	Tech Anna	987654321	2024-02-25
53	52	2023-08-20	Repair	80	1.5	\N	内胆轻微变形，请注意使用量	Tech John	123456789	2024-02-20
54	53	2023-08-25	Cleaning	0	0.5	\N	Routine cleaning	Tech Anna	987654321	2024-02-25
55	54	2023-08-20	Repair	120	2	电磁屏蔽组件	EMI shielding replacement	Tech John	123456789	2024-02-20
56	55	2023-08-25	Repair	100	1.5	电磁屏蔽组件	EMI shielding replacement	Tech Anna	987654321	2024-02-25
135	63	2024-06-01	Cleaning	0	0.5	\N	Routine cleaning	Tech John	123456789	2025-06-01
\.


--
-- Data for Name: performance_tests; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance_tests (id, rice_cooker_id, test_date, test_type, initial_temperature, final_temperature, time_to_boil, energy_consumption, rice_quality_score, water_evaporation_rate, test_notes) FROM stdin;
1	1	2023-09-01	Boiling	25	100	15	0.8	9	10	Tested boiling performance
2	2	2023-09-05	Boiling	20	95	20	0.7	8	12	Tested boiling performance
3	3	2023-09-10	Boiling	22	100	18	0.9	9.5	11	Tested boiling performance
6	8	2023-08-01	Cooking	25	88	20	0.6	7.5	15	Undercooked
7	8	2023-08-05	Cooking	24	85	22	0.6	7	16	Undercooked
8	8	2023-08-10	Cooking	26	87	21	0.6	7.2	14	Undercooked
9	9	2023-08-02	Cooking	25	89	20	0.5	7.8	15	Soft Rice
10	9	2023-08-06	Cooking	24	86	22	0.5	7.1	16	Undercooked
11	9	2023-08-11	Cooking	26	84	23	0.5	6.9	17	Undercooked
16	20	2023-09-01	Boiling	25	100	25	0.4	7.5	14	Low efficiency
17	21	2023-09-02	Boiling	20	100	30	0.5	7.8	16	Low efficiency
18	22	2023-09-03	Boiling	22	100	28	0.45	7.2	13	Low efficiency
19	23	2023-08-10	Cooking	25	100	20	0.6	7.5	15	Soft Rice
20	23	2023-08-20	Cooking	26	100	21	0.6	7.2	16	Undercooked
21	23	2023-08-30	Cooking	24	100	19	0.6	7.8	14	Good Rice
22	24	2023-08-12	Cooking	25	100	22	0.7	8	16	Excellent
23	24	2023-08-22	Cooking	27	100	23	0.7	7.6	17	Slightly Undercooked
24	24	2023-09-01	Cooking	23	100	20	0.7	7.9	15	Very Good
25	25	2023-08-01	Cooking	25	100	20	0.6	7.5	15	Test 1
26	25	2023-08-05	Cooking	26	100	21	0.6	7.2	16	Test 2
27	25	2023-08-10	Cooking	24	100	19	0.6	7.8	14	Test 3
28	25	2023-08-15	Cooking	25	100	20	0.6	7.5	15	Test 4
29	25	2023-08-20	Cooking	26	100	21	0.6	7.2	16	Test 5
30	25	2023-08-25	Cooking	24	100	19	0.6	7.8	14	Test 6
31	26	2023-08-02	Cooking	25	100	22	0.7	8	16	Test 1
32	26	2023-08-06	Cooking	26	100	23	0.7	7.6	17	Test 2
33	26	2023-08-11	Cooking	24	100	20	0.7	7.9	15	Test 3
34	26	2023-08-16	Cooking	25	100	22	0.7	8	16	Test 4
35	26	2023-08-21	Cooking	26	100	23	0.7	7.6	17	Test 5
36	26	2023-08-26	Cooking	24	100	20	0.7	7.9	15	Test 6
37	27	2023-09-01	Boiling	25	100	20	0.5	7	15	Low efficiency
38	28	2023-09-02	Boiling	24	100	22	0.6	7.2	16	Low efficiency
39	29	2023-09-01	Boiling	25	95	25	0.5	7	15	Low efficiency
40	30	2023-09-02	Boiling	24	94	28	0.6	7.2	16	Low efficiency
41	31	2023-09-01	Boiling	25	90	30	0.5	6.5	15	Low Efficiency
42	32	2023-09-02	Boiling	24	88	35	0.6	6.8	16	Low Efficiency
43	33	2023-08-01	Boiling	25	100	20	0.6	7.5	15	Test 1
44	33	2023-08-15	Cooking	26	98	22	0.5	7.2	14	Test 2
45	34	2023-08-05	Boiling	24	100	21	0.7	7.8	16	Test 1
46	34	2023-08-20	Cooking	25	99	23	0.6	7.6	15	Test 2
47	35	2023-08-10	Boiling	26	100	22	0.8	8	17	Test 1
48	35	2023-08-25	Cooking	24	97	24	0.7	7.9	16	Test 2
49	36	2023-08-01	Boiling	25	100	20	0.6	7.5	15	Test 1
50	36	2023-08-15	Cooking	26	98	22	0.5	7.2	14	Test 2
51	37	2023-08-05	Boiling	24	100	21	0.7	7.8	16	Test 1
52	37	2023-08-20	Cooking	25	99	23	0.6	7.6	15	Test 2
53	38	2023-08-10	Boiling	26	100	22	0.8	8	17	Test 1
54	38	2023-08-25	Cooking	24	97	24	0.7	7.9	16	Test 2
55	39	2023-09-01	Cooking	25	100	20	0.6	7	15	Low ratio
56	40	2023-09-02	Cooking	26	100	21	0.6	6.5	16	High ratio
57	41	2023-09-01	Boiling	25	95	20	0.5	7	15	Low efficiency
58	42	2023-09-02	Boiling	24	94	21	0.6	7.2	16	Low efficiency
59	43	2023-09-01	Boiling	25	95	20	0.5	7	15	Low efficiency
60	44	2023-09-02	Boiling	24	94	21	0.6	7.2	16	Low efficiency
61	45	2023-09-01	Boiling	25	95	20	0.5	7	15	Low efficiency
62	46	2023-09-02	Boiling	24	94	21	0.6	7.2	16	Low efficiency
63	47	2023-09-01	Boiling	25	95	20	0.5	7	15	Low efficiency
64	48	2023-09-01	Boiling	25	95	20	0.5	7	15	Low efficiency
65	49	2023-09-02	Boiling	24	94	21	0.6	7.2	16	Low efficiency
66	54	2023-09-01	Boiling	25	100	12	0.6	8	15	Fast boil
67	55	2023-09-02	Boiling	24	100	14	0.5	7.5	14	Fast boil
68	56	2023-08-01	Cooking	25	100	20	0.6	6	15	Low quality
69	56	2023-08-05	Cooking	26	100	21	0.6	8	14	Good quality
70	56	2023-08-10	Cooking	24	100	19	0.6	5.5	16	Undercooked
71	56	2023-08-15	Cooking	25	100	20	0.6	8.5	15	Excellent
72	56	2023-08-20	Cooking	26	100	21	0.6	6	14	Inconsistent
73	57	2023-08-02	Cooking	25	100	22	0.7	7.8	16	Good
74	57	2023-08-06	Cooking	26	100	23	0.7	7.6	17	Slightly undercooked
75	57	2023-08-11	Cooking	24	100	20	0.7	7.9	15	Very good
76	57	2023-08-16	Cooking	25	100	22	0.7	7.7	16	Consistent
77	57	2023-08-21	Cooking	26	100	23	0.7	7.5	17	Slight variation
78	58	2023-08-01	Cooking	25	100	20	0.6	5	15	Poor quality
79	58	2023-08-05	Cooking	26	100	21	0.6	8.5	14	Excellent
80	58	2023-08-10	Cooking	24	100	19	0.6	6	16	Undercooked
81	58	2023-08-15	Cooking	25	100	20	0.6	9	15	Best ever
82	58	2023-08-20	Cooking	26	100	21	0.6	5.5	14	Inconsistent
83	59	2023-08-02	Cooking	25	100	22	0.7	7.8	16	Good
84	59	2023-08-06	Cooking	26	100	23	0.7	7.6	17	Slight undercooked
85	59	2023-08-11	Cooking	24	100	20	0.7	7.9	15	Very good
86	59	2023-08-16	Cooking	25	100	22	0.7	7.7	16	Consistent
87	59	2023-08-21	Cooking	26	100	23	0.7	7.5	17	Slight variation
\.


--
-- Data for Name: rice_cooker_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rice_cooker_info (id, model, brand, capacity, power_rating, voltage_rating, weight, material, color, warranty_period, production_date, price) FROM stdin;
1	RC-1001	BrandA	5	800	220	3.5	Non-stick	White	12	2022-01-15	299.99
2	RC-2002	BrandB	3.5	700	220	2.8	Ceramic	Black	24	2021-11-20	399.99
3	RC-3003	BrandC	6	900	220	4	Stainless Steel	Silver	18	2023-03-10	499.99
6	RC-High1	HighPowerBrand	6.5	5000	220	4.2	Stainless Steel	Black	36	2023-08-10	799.99
7	RC-High2	UltraCook	5	4500	220	3.9	Ceramic	Silver	24	2023-09-01	699.99
8	RC-Defect1	BadBrand	4	700	220	3	Aluminum	White	12	2022-01-01	299.99
9	RC-Defect2	LowQualityTech	5	650	220	3.2	Ceramic	Gray	12	2022-02-01	349.99
10	RC-LowPower1	EcoCook	4	910	220	2.8	Aluminum	White	12	2023-01-15	249.99
11	RC-LowPower2	GreenRice	4.5	905	220	2.9	Ceramic	Gray	12	2023-02-20	279.99
12	RC-LowPower3	SlowHeat	5	902	220	3	Stainless Steel	Black	12	2023-03-10	299.99
15	RC-Maint1	MaintBrandA	4	700	220	2.9	Aluminum	White	12	2021-06-01	299.99
16	RC-Maint2	MaintBrandB	5	650	220	3.1	Ceramic	Gray	24	2020-10-01	349.99
17	RC-Maint3	MaintBrandC	5.5	750	220	3.3	Stainless Steel	Black	18	2021-03-01	399.99
18	RC-Small1	MiniBrandA	3.5	600	220	2.7	Aluminum	White	12	2022-03-15	249.99
19	RC-Small2	MiniBrandB	3	550	220	2.5	Ceramic	Gray	18	2022-05-10	279.99
20	RC-Eta1	EtaBrandA	4	700	220	2.9	Aluminum	White	12	2022-06-01	299.99
21	RC-Eta2	EtaBrandB	5	650	220	3.1	Ceramic	Gray	18	2022-08-15	349.99
22	RC-Eta3	EtaBrandC	4.5	600	220	2.8	Stainless Steel	Black	24	2023-01-10	399.99
23	RC-Big1	BigBrandA	5.5	900	220	3.8	Stainless Steel	Black	24	2022-06-01	499.99
24	RC-Big2	BigBrandB	6	950	220	4	Ceramic	Silver	36	2022-08-15	599.99
25	RC-Benefit1	BenefitBrandA	5	750	220	3.5	Stainless Steel	Black	24	2022-06-01	499.99
26	RC-Benefit2	BenefitBrandB	5.5	800	220	3.8	Ceramic	Gray	36	2022-08-15	599.99
27	RC-Thermal1	ThermalBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-09-01	399.99
28	RC-Thermal2	ThermalBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-11-15	449.99
29	RC-Efficiency1	EfficiencyBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-09-01	399.99
30	RC-Efficiency2	EfficiencyBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-11-15	449.99
31	RC-LowEff1	LowEffBrandA	4.5	600	220	3	Ceramic	White	12	2022-01-01	399.99
32	RC-LowEff2	LowEffBrandB	5	550	220	3.2	Aluminum	Gray	18	2022-02-15	449.99
33	RC-Daily1	DailyBrandA	5	700	220	3.5	Stainless Steel	Black	24	2022-06-01	499.99
34	RC-Daily2	DailyBrandA	5.5	750	220	3.8	Ceramic	Gray	36	2022-08-15	599.99
35	RC-Daily3	DailyBrandB	6	800	220	4	Aluminum	White	18	2022-07-10	699.99
36	RC-DailyA1	BrandX	5	700	220	3.5	Stainless Steel	Black	24	2022-06-01	499.99
37	RC-DailyA2	BrandX	5.5	750	220	3.8	Ceramic	Gray	36	2022-08-15	599.99
38	RC-DailyB1	BrandY	6	800	220	4	Aluminum	White	18	2022-07-10	699.99
39	RC-Ratio1	RatioBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
40	RC-Ratio2	RatioBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
41	RC-Thermal1	ThermalBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
42	RC-Thermal2	ThermalBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
43	RC-Query1	QueryBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
44	RC-Query2	QueryBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
45	RC-JoinTest1	JoinBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
46	RC-JoinTest2	JoinBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
47	RC-JoinTest3	JoinBrandC	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
48	RC-FullTest1	FullBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
49	RC-FullTest2	FullBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
50	RC-Quantum1	QuantumBrandA	5	10000	220	10	Exotic Matter	Black	1000000	2023-01-01	10000000
51	RC-Quantum2	QuantumBrandB	5.5	12000	220	12	Dark Energy	Purple	1000000	2023-02-01	10000000
52	RC-Overload1	OverBrandA	4	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
53	RC-Overload2	OverBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
54	RC-Shield1	ShieldBrandA	5	1200	220	3.5	Stainless Steel	Black	24	2022-06-01	599.99
55	RC-Shield2	ShieldBrandB	5.5	800	220	3.8	Ceramic	Gray	18	2022-08-15	499.99
56	RC-CV1	CVBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
57	RC-CV2	CVBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
58	RC-CV1	CVBrandA	4.5	700	220	3.2	Ceramic	White	24	2022-06-01	399.99
59	RC-CV2	CVBrandB	5	650	220	3.5	Aluminum	Gray	18	2022-08-15	449.99
62	RC-CleanNow1	CleanBrandA	4.5	700	220	3.2	Ceramic	White	24	2023-01-01	399.99
63	RC-CleanNow2	CleanBrandB	5	650	220	3.5	Aluminum	Gray	18	2023-02-15	449.99
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (id, rice_cooker_id, start_time, end_time, duration, temperature_setting, actual_max_temperature, energy_consumption, rice_type, rice_quantity, water_quantity) FROM stdin;
1	1	2023-10-01 12:00:00	2023-10-01 12:45:00	45	100	98	0.6	White Rice	1	1.5
2	2	2023-10-02 18:00:00	2023-10-02 18:50:00	50	95	93	0.5	Brown Rice	0.8	1.2
3	3	2023-10-03 07:00:00	2023-10-03 07:40:00	40	100	97	0.7	White Rice	1.2	1.8
6	18	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	98	0.5	White Rice	1.6	2.4
7	18	2023-09-05 12:00:00	2023-09-05 12:45:00	45	100	97	0.6	Brown Rice	1.8	2.7
8	19	2023-09-02 07:30:00	2023-09-02 08:15:00	45	95	96	0.4	White Rice	1.5	2.3
9	19	2023-09-06 18:00:00	2023-09-06 18:40:00	40	100	99	0.5	Jasmine Rice	1.6	2.5
10	23	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	98	0.5	White Rice	0.4	0.6
11	24	2023-09-02 07:30:00	2023-09-02 08:15:00	45	100	99	0.6	Jasmine Rice	0.3	0.5
12	25	2023-08-01 08:00:00	2023-08-01 08:40:00	40	100	98	0.6	White Rice	0.4	0.6
13	25	2023-08-05 12:00:00	2023-08-05 12:45:00	45	100	97	0.6	Brown Rice	0.5	0.7
14	25	2023-08-10 07:30:00	2023-08-10 08:15:00	45	95	96	0.6	White Rice	0.4	0.6
15	25	2023-08-15 18:00:00	2023-08-15 18:40:00	40	100	99	0.6	Jasmine Rice	0.5	0.7
16	25	2023-08-20 09:00:00	2023-08-20 09:40:00	40	100	98	0.6	White Rice	0.4	0.6
17	25	2023-08-25 13:00:00	2023-08-25 13:45:00	45	100	97	0.6	Brown Rice	0.5	0.7
18	26	2023-08-02 08:00:00	2023-08-02 08:40:00	40	100	98	0.7	White Rice	0.4	0.6
19	26	2023-08-06 12:00:00	2023-08-06 12:45:00	45	100	97	0.7	Brown Rice	0.5	0.7
20	26	2023-08-11 07:30:00	2023-08-11 08:15:00	45	95	96	0.7	White Rice	0.4	0.6
21	26	2023-08-16 18:00:00	2023-08-16 18:40:00	40	100	99	0.7	Jasmine Rice	0.5	0.7
22	26	2023-08-21 09:00:00	2023-08-21 09:40:00	40	100	98	0.7	White Rice	0.4	0.6
23	26	2023-08-26 13:00:00	2023-08-26 13:45:00	45	100	97	0.7	Brown Rice	0.5	0.7
24	27	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	98	0.5	White Rice	1	1.5
25	28	2023-09-02 07:30:00	2023-09-02 08:15:00	45	95	99	0.6	Brown Rice	1.2	1.8
26	29	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	92	0.5	White Rice	1	1.5
27	30	2023-09-02 07:30:00	2023-09-02 08:15:00	45	100	90	0.6	Brown Rice	1.2	1.8
28	31	2023-09-01 08:00:00	2023-09-01 08:50:00	50	100	85	0.5	White Rice	1	1.5
29	32	2023-09-02 07:30:00	2023-09-02 08:30:00	60	100	82	0.6	Brown Rice	1.2	1.8
30	33	2023-08-01 08:00:00	2023-08-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
31	33	2023-08-30 12:00:00	2023-08-30 12:45:00	45	100	97	0.6	Brown Rice	1.2	1.8
32	34	2023-08-05 07:30:00	2023-08-05 08:15:00	45	95	96	0.7	White Rice	1.1	1.6
33	34	2023-09-05 18:00:00	2023-09-05 18:40:00	40	100	99	0.7	Jasmine Rice	1.3	1.9
34	35	2023-08-10 09:00:00	2023-08-10 09:40:00	40	100	98	0.8	White Rice	1.2	1.7
35	35	2023-09-10 13:00:00	2023-09-10 13:45:00	45	100	97	0.8	Brown Rice	1.4	2
36	36	2023-08-01 08:00:00	2023-08-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
37	36	2023-09-01 12:00:00	2023-09-01 12:45:00	45	100	97	0.6	Brown Rice	1.2	1.8
38	37	2023-06-01 07:30:00	2023-08-05 08:15:00	45	95	96	0.7	White Rice	1.1	1.6
39	37	2023-07-01 18:00:00	2023-09-05 18:40:00	40	100	99	0.7	Jasmine Rice	1.3	1.9
40	38	2023-07-12 09:00:00	2023-08-10 09:40:00	40	100	98	0.8	White Rice	1.2	1.7
41	38	2023-08-18 13:00:00	2023-09-10 13:45:00	45	100	97	0.8	Brown Rice	1.4	2
42	39	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	98	0.6	White Rice	1	1
43	40	2023-09-02 07:30:00	2023-09-02 08:15:00	45	95	96	0.7	Brown Rice	1	2
44	41	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	92	0.6	White Rice	1	1.5
45	42	2023-09-02 07:30:00	2023-09-02 08:15:00	45	100	90	0.7	Brown Rice	1.2	1.8
48	43	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	92	0.6	White Rice	1	1.5
49	44	2023-09-02 07:30:00	2023-09-02 08:15:00	45	100	90	0.7	Brown Rice	1.2	1.8
50	45	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	92	0.6	White Rice	1	1.5
51	46	2023-09-02 07:30:00	2023-09-02 08:15:00	45	100	90	0.7	Brown Rice	1.2	1.8
52	47	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	92	0.6	White Rice	1	1.5
53	48	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	92	0.6	White Rice	1	1.5
54	49	2023-09-02 07:30:00	2023-09-02 08:15:00	45	100	90	0.7	Brown Rice	1.2	1.8
55	50	2023-09-01 08:00:00	2023-09-01 08:30:00	30	1.4e+32	1.3e+32	100000	Cosmic Rice	1	1
56	51	2023-09-02 08:00:00	2023-09-02 08:30:00	30	1.5e+32	1.4e+32	120000	Primordial Rice	1.2	1.2
57	52	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	98	0.6	White Rice	5	6
58	53	2023-09-02 07:30:00	2023-09-02 08:15:00	45	95	96	0.7	Brown Rice	6.5	7
112	62	2023-06-20 08:00:00	2023-06-20 08:40:00	40	100	98	0.6	White Rice	1	1.5
113	62	2023-07-01 08:00:00	2023-07-01 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
114	62	2023-08-01 08:00:00	2023-08-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
115	62	2023-09-01 08:00:00	2023-09-01 08:40:00	40	100	98	0.6	Jasmine Rice	1	1.5
116	62	2023-10-01 08:00:00	2023-10-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
117	62	2023-11-01 08:00:00	2023-11-01 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
118	62	2023-12-01 08:00:00	2023-12-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
119	62	2024-01-01 08:00:00	2024-01-01 08:40:00	40	100	98	0.6	Jasmine Rice	1	1.5
120	62	2024-02-01 08:00:00	2024-02-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
121	62	2024-03-01 08:00:00	2024-03-01 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
122	62	2024-04-01 08:00:00	2024-04-01 08:40:00	40	100	98	0.6	White Rice	1	1.5
123	62	2024-05-01 08:00:00	2024-05-01 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
124	63	2023-06-25 08:00:00	2023-06-25 08:40:00	40	100	98	0.6	White Rice	1	1.5
125	63	2023-07-10 08:00:00	2023-07-10 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
126	63	2023-08-15 08:00:00	2023-08-15 08:40:00	40	100	98	0.6	White Rice	1	1.5
127	63	2023-09-20 08:00:00	2023-09-20 08:40:00	40	100	98	0.6	Jasmine Rice	1	1.5
128	63	2023-10-25 08:00:00	2023-10-25 08:40:00	40	100	98	0.6	White Rice	1	1.5
129	63	2023-11-30 08:00:00	2023-11-30 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
130	63	2024-01-05 08:00:00	2024-01-05 08:40:00	40	100	98	0.6	White Rice	1	1.5
131	63	2024-02-10 08:00:00	2024-02-10 08:40:00	40	100	98	0.6	Jasmine Rice	1	1.5
132	63	2024-03-15 08:00:00	2024-03-15 08:40:00	40	100	98	0.6	White Rice	1	1.5
133	63	2024-04-20 08:00:00	2024-04-20 08:40:00	40	100	98	0.6	Brown Rice	1	1.5
134	63	2024-05-25 08:00:00	2024-05-25 08:40:00	40	100	98	0.6	White Rice	1	1.5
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
-- Name: maintenance_records maintenance_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance_records
    ADD CONSTRAINT maintenance_records_pkey PRIMARY KEY (id);


--
-- Name: performance_tests performance_tests_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance_tests
    ADD CONSTRAINT performance_tests_pkey PRIMARY KEY (id);


--
-- Name: rice_cooker_info rice_cooker_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rice_cooker_info
    ADD CONSTRAINT rice_cooker_info_pkey PRIMARY KEY (id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

