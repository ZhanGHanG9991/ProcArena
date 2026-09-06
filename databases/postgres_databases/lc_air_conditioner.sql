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
-- Name: air_conditioner_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.air_conditioner_info (
    ac_id integer NOT NULL,
    manufacturer character varying(100) NOT NULL,
    model character varying(100) NOT NULL,
    production_year integer,
    cooling_capacity_btu integer,
    heating_capacity_btu integer,
    energy_efficiency_ratio numeric(5,2),
    power_consumption_watts numeric(10,2),
    refrigerant_type character varying(50),
    noise_level_db numeric(5,2),
    weight_kg numeric(5,2),
    dimensions character varying(50),
    warranty_period_months integer
);


ALTER TABLE public.air_conditioner_info OWNER TO postgres;

--
-- Name: air_conditioner_info_views; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.air_conditioner_info_views AS
 SELECT air_conditioner_info.ac_id,
    air_conditioner_info.manufacturer,
    air_conditioner_info.model,
    air_conditioner_info.production_year,
    air_conditioner_info.cooling_capacity_btu,
    air_conditioner_info.heating_capacity_btu,
    air_conditioner_info.energy_efficiency_ratio,
    air_conditioner_info.power_consumption_watts,
    air_conditioner_info.refrigerant_type,
    air_conditioner_info.noise_level_db,
    air_conditioner_info.weight_kg,
    air_conditioner_info.dimensions,
    air_conditioner_info.warranty_period_months
   FROM public.air_conditioner_info;


ALTER TABLE public.air_conditioner_info_views OWNER TO postgres;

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
-- Name: energy_consumption; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_consumption (
    energy_id integer NOT NULL,
    ac_id integer,
    record_date character varying(255),
    energy_consumption_kwh numeric(10,2),
    power_consumption_watts numeric(10,2),
    temperature_setting_celsius numeric(5,2),
    mode character varying(50),
    fan_speed character varying(50),
    indoor_temperature_celsius numeric(5,2),
    outdoor_temperature_celsius numeric(5,2),
    humidity_percent numeric(5,2)
);


ALTER TABLE public.energy_consumption OWNER TO postgres;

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
-- Name: humidity_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.humidity_records (
    humidity_id integer NOT NULL,
    ac_id integer,
    record_date character varying(255),
    indoor_humidity_percent numeric(5,2),
    outdoor_humidity_percent numeric(5,2),
    temperature_setting_celsius numeric(5,2),
    mode character varying(50),
    fan_speed character varying(50),
    power_consumption_watts numeric(10,2)
);


ALTER TABLE public.humidity_records OWNER TO postgres;

--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    product_id integer NOT NULL,
    name character varying(255) NOT NULL,
    category character varying(255) NOT NULL,
    price numeric(10,2) NOT NULL
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: programming_questions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.programming_questions (
    id integer NOT NULL,
    question text NOT NULL,
    answer text NOT NULL
);


ALTER TABLE public.programming_questions OWNER TO postgres;

--
-- Name: refrigerant_properties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.refrigerant_properties (
    refrigerant_type character varying(50) NOT NULL,
    phase_change_heat_kj_per_kg double precision,
    refrigerant_flow_rate_kg_per_s double precision
);


ALTER TABLE public.refrigerant_properties OWNER TO postgres;

--
-- Name: temperature_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temperature_records (
    temperature_id integer NOT NULL,
    ac_id integer,
    record_date character varying(255),
    indoor_temperature_celsius numeric(5,2),
    outdoor_temperature_celsius numeric(5,2),
    temperature_setting_celsius numeric(5,2),
    mode character varying(50),
    fan_speed character varying(50),
    humidity_percent numeric(5,2),
    power_consumption_watts numeric(10,2)
);


ALTER TABLE public.temperature_records OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    usage_id integer NOT NULL,
    ac_id integer,
    usage_date character varying(255),
    usage_duration_hours numeric(5,2),
    temperature_setting_celsius numeric(5,2),
    fan_speed character varying(50),
    mode character varying(50),
    power_consumption_watts numeric(10,2),
    indoor_temperature_celsius numeric(5,2),
    outdoor_temperature_celsius numeric(5,2),
    humidity_percent numeric(5,2)
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Data for Name: air_conditioner_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.air_conditioner_info (ac_id, manufacturer, model, production_year, cooling_capacity_btu, heating_capacity_btu, energy_efficiency_ratio, power_consumption_watts, refrigerant_type, noise_level_db, weight_kg, dimensions, warranty_period_months) FROM stdin;
1	Daikin	FTXS35LVMA	2022	12000	13000	3.50	1100.00	R410A	19.00	32.50	800x300x200	60
2	Mitsubishi	MSZ-FH09NA	2021	9000	10000	4.00	900.00	R32	20.00	28.00	780x290x210	72
3	LG	LP1419IVSM	2023	14000	15000	3.80	1200.00	R410A	21.00	34.00	820x310x220	60
4	Samsung	AR12TXHQAWKN	2022	11000	12000	3.70	1000.00	R32	18.50	30.00	790x295x205	60
5	Panasonic	CS-XE9PKEW	2023	10000	11000	4.20	950.00	R410A	20.50	29.50	800x300x200	72
6	GenericBrand	AC-1234	2024	15000	16000	3.80	1200.00	R32	19.50	30.00	800x300x200	60
7	FrostTech	FT-2000	2022	10000	12000	3.20	950.00	R410A	24.00	30.00	750x280x190	18
111	TestBrand	AC-Dehumid1	\N	18000	\N	\N	850.00	\N	\N	\N	\N	\N
112	TestBrand	AC-AirSupply1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
113	TestBrand	AC-ExtremeDehumid1	\N	18000	\N	\N	6000.00	\N	\N	\N	\N	\N
114	TestBrand	AC-Usage1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
115	TestBrand	AC-Heating1	\N	18000	\N	\N	900.00	\N	\N	\N	\N	\N
116	TestBrand	AC-Blow1	\N	18000	\N	\N	900.00	\N	\N	\N	\N	\N
117	TestBrand	AC-ExtremeHeat	\N	25000	\N	\N	12000.00	\N	\N	\N	\N	\N
221	TestBrand	AC-LowTemp1	\N	18000	\N	\N	800.00	\N	\N	55.00	\N	\N
222	ExtremeBrand	AC-Extreme1	\N	1000000	\N	100.00	10000.00	\N	\N	\N	\N	\N
223	ThermoBrand	SpecificModel	\N	20000	\N	\N	800.00	\N	\N	\N	\N	\N
225	TestBrand	AC-Extreme	\N	18000	\N	\N	1000.00	\N	\N	\N	\N	\N
226	TestBrand	Model-X	\N	20000	\N	\N	900.00	\N	\N	\N	\N	\N
227	HeatMaster	AC-Extreme1	\N	25000	\N	\N	950.00	\N	\N	\N	\N	\N
228	TestBrand	AC-R410A-18000	\N	18000	\N	\N	2000.00	R-410A	\N	\N	\N	\N
331	TestBrand	AC-Heat1800	\N	\N	\N	\N	1800.00	\N	\N	\N	\N	\N
332	TestBrand	AC-Heat1800	\N	\N	\N	\N	1800.00	\N	\N	\N	\N	\N
334	TestBrand	AC-Heat1800	\N	\N	\N	\N	1800.00	\N	\N	\N	\N	\N
336	TestBrand	AC-Quiet50	\N	\N	\N	\N	\N	\N	50.00	30.00	80x20x50	\N
338	TestBrand	AC-Extreme	\N	1000000	\N	\N	1000000.00	\N	\N	\N	\N	\N
1001	BrandX	Model-A	\N	22000	\N	\N	950.00	R410A	\N	\N	\N	\N
1002	BrandY	Model-B	\N	25000	\N	\N	900.00	R32	\N	\N	\N	\N
1003	BrandZ	Model-C	\N	23000	\N	\N	970.00	R410A	\N	\N	\N	\N
1004	BrandX	Model-D	\N	26000	\N	\N	920.00	R32	\N	\N	\N	\N
1005	BrandY	Model-E	\N	24000	\N	\N	980.00	R32	\N	\N	\N	\N
2001	TestBrand	Dehumidifier1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
2002	TestBrand	Dehumidifier2	\N	20000	\N	\N	850.00	\N	\N	\N	\N	\N
2003	TestBrand	Dehumidifier3	\N	22000	\N	\N	900.00	\N	\N	\N	\N	\N
2222	CoolMaster	CM-5678	2023	12000	13000	4.00	1100.00	R410A	23.00	32.00	820x310x210	24
3001	TestBrand	Dehumidifier1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
3002	TestBrand	Dehumidifier2	\N	20000	\N	\N	850.00	\N	\N	\N	\N	\N
3003	TestBrand	Dehumidifier3	\N	22000	\N	\N	900.00	\N	\N	\N	\N	\N
4001	TestBrand	AC1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
4002	TestBrand	AC2	\N	20000	\N	\N	850.00	\N	\N	\N	\N	\N
4003	TestBrand	AC3	\N	22000	\N	\N	900.00	\N	\N	\N	\N	\N
5001	TestBrand	AC-Humidity1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
5002	TestBrand	AC-Humidity2	\N	20000	\N	\N	850.00	\N	\N	\N	\N	\N
5003	TestBrand	AC-Humidity3	\N	22000	\N	\N	900.00	\N	\N	\N	\N	\N
5678	TestBrand	TB-AC30000	2025	25000	20000	4.00	900.00	R32	25.00	35.00	850x350x250	60
5679	ACME	Model-X	2023	12000	13000	3.50	1100.00	R410A	22.00	33.00	800x300x200	24
5680	ACME	AC-5680	2023	12000	13000	3.50	1100.00	R410A	22.00	33.00	800x300x200	24
5681	Hitachi	RAS-EK24K	2023	12000	13000	4.00	1100.00	R32	21.00	33.00	800x300x200	60
6001	TestBrand	AC-Extreme1	\N	18000	\N	\N	800.00	\N	\N	\N	\N	\N
6002	TestBrand	AC-Extreme2	\N	20000	\N	\N	850.00	\N	\N	\N	\N	\N
6003	TestBrand	AC-Extreme3	\N	22000	\N	\N	900.00	\N	\N	\N	\N	\N
7001	TestBrand	AC-Model1	\N	18000	\N	\N	800.00	\N	\N	55.00	\N	\N
7002	TestBrand	AC-Model2	\N	20000	\N	\N	950.00	\N	\N	60.00	\N	\N
7003	AnotherBrand	AC-Model3	\N	22000	\N	\N	900.00	\N	\N	52.00	\N	\N
7004	Unknown	AC-Model4	\N	21000	\N	\N	850.00	\N	\N	58.00	\N	\N
7005	TestBrand	AC-Model5	\N	19000	\N	\N	980.00	\N	\N	49.00	\N	\N
8001	TestBrand	AC-Dehumid	\N	20000	\N	\N	850.00	\N	\N	\N	\N	\N
9001	TestBrand	AC-SupplyAir1	\N	15000	\N	\N	500.00	\N	\N	\N	\N	\N
9002	TestBrand	ExtremeAC1	2025	25000	18000	4.50	950.00	R32	22.00	35.00	850x320x220	60
9003	TestBrand	ExtremeAC2	2025	30000	20000	4.20	900.00	R410A	24.00	38.00	900x330x230	60
9004	TestBrand	ExtremeAC3	2025	28000	19000	4.30	1000.00	R32	23.00	36.00	870x325x225	60
9008	TestBrand	AC-CoolHumid	\N	20000	\N	\N	900.00	\N	\N	\N	\N	\N
9101	TestBrand	AC-SupplyAir2	\N	16000	\N	\N	500.00	\N	\N	\N	\N	\N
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
-- Data for Name: energy_consumption; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_consumption (energy_id, ac_id, record_date, energy_consumption_kwh, power_consumption_watts, temperature_setting_celsius, mode, fan_speed, indoor_temperature_celsius, outdoor_temperature_celsius, humidity_percent) FROM stdin;
1	1	2023-10-01	5.50	1100.00	22.00	Cooling	High	25.00	35.00	60.00
2	2	2023-10-02	8.00	900.00	24.00	Heating	Medium	20.00	10.00	50.00
3	3	2023-10-03	6.00	1200.00	26.00	Cooling	Low	28.00	38.00	65.00
4	4	2023-10-04	7.50	1000.00	23.00	Dehumidify	High	26.00	36.00	70.00
5	5	2023-10-05	4.00	950.00	25.00	Fan	Medium	27.00	37.00	55.00
32	5681	2025-11-26	\N	1100.00	24.00	Cooling	High	32.00	44.00	60.00
33	5678	2025-11-26	2.86	1100.00	24.00	Cooling	High	32.00	44.00	60.00
34	5678	2025-11-26	2.86	1100.00	24.00	Cooling	High	32.00	44.00	60.00
35	5678	2025-11-26	3.50	1200.00	20.00	Heating	High	-10.00	-15.00	50.00
36	5678	2025-11-26	2.86	1200.00	25.00	Cooling	High	32.00	40.00	60.00
37	5678	2025-11-26	3.50	1200.00	20.00	Heating	High	-10.00	-15.00	50.00
38	3001	2025-11-26	1.20	\N	\N	dehumidification	High	\N	\N	\N
39	3002	2025-11-26	1.50	\N	\N	dehumidification	Medium	\N	\N	\N
40	3003	2025-11-26	2.00	\N	\N	dehumidification	Low	\N	\N	\N
41	4001	2025-11-26	1.20	\N	\N	cooling	High	\N	\N	\N
42	4002	2025-11-26	1.50	\N	\N	cooling	Medium	\N	\N	\N
43	4003	2025-11-26	2.00	\N	\N	cooling	Low	\N	\N	\N
44	5001	2025-11-26	1.50	\N	\N	cooling	High	\N	\N	\N
45	5002	2025-11-26	1.80	\N	\N	cooling	Medium	\N	\N	\N
46	5003	2025-11-26	2.00	\N	\N	cooling	Low	\N	\N	\N
47	8001	2025-11-26	0.80	\N	\N	dehumidification	High	\N	\N	75.00
49	9001	2025-11-26	0.00	0.00	\N	supply_air	10	\N	\N	\N
50	9101	2025-11-26	0.00	0.00	\N	supply_air	10	\N	\N	\N
51	8001	2025-11-26	1.00	750.00	22.00	air_supply	High	28.00	20.00	\N
52	9001	2025-11-26	5.00	15000.00	-5.00	extreme_cooling	High	-15.00	-40.00	\N
53	9008	2025-11-26	2.00	850.00	\N	cooling	High	\N	\N	75.00
54	111	2025-11-26	1.80	900.00	28.00	dehumidification	Medium	\N	\N	65.00
55	8001	2025-11-26	\N	900.00	28.00	dehumidification	Medium	25.00	30.00	65.00
56	9001	2025-11-26	2.50	900.00	25.00	dehumidification	Medium	\N	\N	65.00
57	9001	2025-11-26	2.00	800.00	25.00	dehumidification	Medium	\N	\N	65.00
58	9002	2025-11-26	2.50	900.00	28.00	dehumidification	Medium	\N	\N	70.00
59	112	2025-11-26	1.20	\N	\N	air_supply	Low	\N	\N	70.00
60	113	2025-11-26	3.00	5500.00	\N	extreme_dehumidification	High	\N	\N	5.00
61	114	2025-11-26	6.00	750.00	\N	cooling	High	\N	15.00	\N
62	115	2025-11-26	5.00	950.00	\N	heating	Medium	22.00	\N	\N
63	116	2025-11-26	\N	850.00	\N	blow	\N	\N	30.00	\N
64	117	2025-11-26	\N	12000.00	\N	extreme_heating	\N	\N	45.00	\N
65	226	2025-11-26	\N	900.00	24.00	cooling	\N	30.00	\N	50.00
66	226	2025-11-26	\N	900.00	28.00	heating	\N	20.00	\N	40.00
67	226	2025-11-26	\N	900.00	26.00	dehumidification	\N	25.00	\N	70.00
68	226	2025-11-26	\N	900.00	25.00	fan	\N	24.00	\N	50.00
69	227	2025-11-26	5.50	950.00	24.00	cooling	\N	35.00	40.00	85.00
70	227	2025-11-26	3.50	950.00	25.00	air_supply	\N	28.00	40.00	85.00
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
-- Data for Name: humidity_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.humidity_records (humidity_id, ac_id, record_date, indoor_humidity_percent, outdoor_humidity_percent, temperature_setting_celsius, mode, fan_speed, power_consumption_watts) FROM stdin;
1	1	2023-10-01	60.00	70.00	22.00	Cooling	High	1100.00
2	2	2023-10-02	50.00	60.00	24.00	Heating	Medium	900.00
3	3	2023-10-03	65.00	75.00	26.00	Cooling	Low	1200.00
4	4	2023-10-04	70.00	80.00	23.00	Dehumidify	High	1000.00
5	5	2023-10-05	55.00	65.00	25.00	Fan	Medium	950.00
11	5678	2025-11-26	60.00	70.00	24.00	Cooling	High	1100.00
12	5678	2025-11-26	60.00	70.00	25.00	Cooling	High	1200.00
13	5678	2025-11-26	50.00	55.00	20.00	Heating	High	1200.00
14	5678	2025-11-26	60.00	70.00	25.00	Cooling	High	1200.00
15	5678	2025-11-26	40.00	70.00	25.00	Cooling	High	1200.00
16	5678	2025-11-26	60.00	70.00	25.00	Cooling	High	1200.00
17	5678	2025-11-27	40.00	70.00	25.00	Cooling	High	1200.00
18	5678	2025-11-26	35.00	50.00	24.00	Cooling	Medium	1000.00
19	5678	2025-11-27	37.00	52.00	25.00	Heating	High	1200.00
20	5678	2025-11-28	33.00	48.00	23.00	Fan	Low	950.00
21	5678	2025-11-29	36.00	51.00	24.50	Cooling	High	1050.00
22	5678	2025-11-30	34.00	49.00	24.00	Heating	Medium	1100.00
23	5678	2025-11-26	0.00	100.00	24.00	Cooling	High	1500.00
24	3001	2025-11-26	25.00	70.00	\N	dehumidification	\N	\N
25	3002	2025-11-26	50.00	75.00	\N	dehumidification	\N	\N
26	3003	2025-11-26	80.00	85.00	\N	dehumidification	\N	\N
27	4001	2025-11-26	25.00	70.00	\N	cooling	\N	\N
28	4002	2025-11-26	50.00	75.00	\N	cooling	\N	\N
29	4003	2025-11-26	80.00	85.00	\N	cooling	\N	\N
30	5001	2025-11-26	200.00	100.00	\N	cooling	\N	\N
31	5002	2025-11-26	200.00	105.00	\N	cooling	\N	\N
32	5003	2025-11-26	200.00	110.00	\N	cooling	\N	\N
33	6001	2025-11-26	25.00	70.00	\N	cooling	\N	\N
34	6002	2025-11-26	50.00	75.00	\N	cooling	\N	\N
35	6003	2025-11-26	80.00	85.00	\N	cooling	\N	\N
36	8001	2025-11-26	75.00	70.00	\N	dehumidification	\N	\N
37	9008	2025-11-26	75.00	25.00	\N	cooling	\N	\N
38	111	2025-11-26	65.00	50.00	\N	dehumidification	\N	\N
39	8001	2025-11-26	65.00	25.00	\N	dehumidification	\N	\N
40	112	2025-11-26	70.00	30.00	\N	air_supply	\N	\N
41	113	2025-11-26	5.00	85.00	\N	extreme_dehumidification	\N	\N
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (product_id, name, category, price) FROM stdin;
\.


--
-- Data for Name: programming_questions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.programming_questions (id, question, answer) FROM stdin;
\.


--
-- Data for Name: refrigerant_properties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.refrigerant_properties (refrigerant_type, phase_change_heat_kj_per_kg, refrigerant_flow_rate_kg_per_s) FROM stdin;
\.


--
-- Data for Name: temperature_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temperature_records (temperature_id, ac_id, record_date, indoor_temperature_celsius, outdoor_temperature_celsius, temperature_setting_celsius, mode, fan_speed, humidity_percent, power_consumption_watts) FROM stdin;
1	1	2023-10-01	25.00	35.00	22.00	Cooling	High	60.00	1100.00
2	2	2023-10-02	20.00	10.00	24.00	Heating	Medium	50.00	900.00
3	3	2023-10-03	28.00	38.00	26.00	Cooling	Low	65.00	1200.00
4	4	2023-10-04	26.00	36.00	23.00	Dehumidify	High	70.00	1000.00
5	5	2023-10-05	27.00	37.00	25.00	Fan	Medium	55.00	950.00
11	5678	2025-11-26	35.00	40.00	25.00	Cooling	High	60.00	1500.00
12	5678	2025-11-26	35.00	40.00	25.00	Cooling	High	60.00	1500.00
13	5678	2025-11-26	25.00	35.00	25.00	Cooling	High	60.00	1200.00
14	5678	2025-11-27	25.00	35.00	25.00	Cooling	High	40.00	1200.00
15	5678	2025-11-26	18.00	30.00	22.00	Heating	High	50.00	1200.00
16	5678	2025-11-27	19.50	32.00	23.00	Fan	Medium	55.00	1100.00
17	5678	2025-11-28	17.00	28.00	21.00	Heating	Low	48.00	1150.00
18	5678	2025-11-29	20.00	31.00	24.00	Fan	Medium	52.00	1000.00
19	5678	2025-11-30	16.50	29.00	22.50	Heating	High	50.00	1250.00
20	5678	2025-11-26	40.00	-30.00	24.00	Heating	High	50.00	1500.00
21	6001	2025-11-26	25.00	60.00	\N	\N	\N	\N	\N
22	6002	2025-11-26	28.00	60.00	\N	\N	\N	\N	\N
23	6003	2025-11-26	30.00	60.00	\N	\N	\N	\N	\N
24	221	2025-11-26	5.00	15.00	\N	\N	\N	20.00	\N
25	222	2025-11-26	50.00	-50.00	\N	\N	\N	50.00	\N
26	225	2025-11-26	100.00	-50.00	\N	cooling	\N	\N	\N
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (usage_id, ac_id, usage_date, usage_duration_hours, temperature_setting_celsius, fan_speed, mode, power_consumption_watts, indoor_temperature_celsius, outdoor_temperature_celsius, humidity_percent) FROM stdin;
1	1	2023-10-01	5.50	22.00	High	Cooling	1100.00	25.00	35.00	60.00
2	2	2023-10-02	8.00	24.00	Medium	Heating	900.00	20.00	10.00	50.00
3	3	2023-10-03	6.00	26.00	Low	Cooling	1200.00	28.00	38.00	65.00
4	4	2023-10-04	7.50	23.00	High	Dehumidify	1000.00	26.00	36.00	70.00
5	5	2023-10-05	4.00	25.00	Medium	Fan	950.00	27.00	37.00	55.00
6	6	2025-01-01	3.00	25.00	Medium	cooling	1200.00	30.00	35.00	55.00
7	5678	2025-11-26	2.00	20.00	High	Heating	1500.00	10.00	0.00	50.00
8	5678	2025-11-26	3.00	24.00	Medium	Cooling	1000.00	26.00	35.00	45.00
9	5678	2025-11-27	2.50	25.00	High	Heating	1200.00	20.00	10.00	50.00
10	5678	2025-11-28	4.00	23.00	Low	Cooling	950.00	27.00	36.00	42.00
11	5678	2025-11-29	1.50	22.00	Medium	Heating	1100.00	19.00	12.00	48.00
12	5678	2025-11-30	3.50	24.50	High	Cooling	1050.00	25.00	34.00	40.00
13	5678	2025-11-26	5.00	24.00	High	Heating	1500.00	40.00	-30.00	50.00
14	5678	2025-11-26	5.00	24.00	High	Cooling	1500.00	25.00	35.00	0.00
15	5678	2025-11-26	10.00	24.00	High	Heating	1500.00	20.00	-5.00	50.00
16	5678	2025-11-27	8.50	25.00	Medium	Fan	1200.00	22.00	0.00	55.00
17	5678	2025-11-28	9.00	23.00	High	Heating	1500.00	21.00	-3.00	52.00
18	5678	2025-11-29	7.50	24.50	Medium	Fan	1200.00	23.00	2.00	54.00
19	5678	2025-11-30	11.00	24.00	High	Heating	1500.00	20.00	-2.00	51.00
20	5678	2025-11-26	8.00	22.00	High	Cooling	1200.00	10.00	60.00	50.00
21	5678	2025-11-27	9.50	23.00	Medium	Cooling	1100.00	10.00	60.00	55.00
22	5678	2025-11-28	7.00	21.50	High	Cooling	1250.00	10.00	60.00	52.00
23	5678	2025-11-29	8.50	22.50	Medium	Cooling	1150.00	10.00	60.00	54.00
24	5678	2025-11-30	10.00	22.00	High	Cooling	1300.00	10.00	60.00	51.00
9002	9002	2025-11-26	10.00	22.00	High	Cooling	950.00	10.00	60.00	50.00
9003	9003	2025-11-26	8.00	22.00	Medium	Cooling	900.00	10.00	60.00	55.00
9004	9004	2025-11-26	12.00	22.00	Low	Cooling	1000.00	10.00	60.00	45.00
9005	6001	2025-11-26	5.00	\N	High	cooling	\N	\N	\N	\N
9006	6002	2025-11-26	4.00	\N	Medium	cooling	\N	\N	\N	\N
9007	6003	2025-11-26	6.00	\N	Low	cooling	\N	\N	\N	\N
9008	114	2025-11-26	6.00	\N	\N	cooling	\N	\N	\N	\N
9009	115	2025-11-26	4.00	\N	\N	heating	\N	\N	\N	\N
9010	116	2025-11-26	0.50	\N	High	blow	\N	\N	\N	\N
9011	117	2025-11-26	25.00	\N	High	extreme_heating	12000.00	\N	\N	\N
9012	221	2025-11-26	2.00	\N	Medium	cooling	750.00	\N	\N	\N
9013	8001	2025-11-26	1.00	\N	Medium	heating	800.00	\N	\N	\N
9014	8001	2025-11-26	3.00	\N	Medium	dehumidification	700.00	\N	\N	\N
9015	8001	2025-11-26	1.50	\N	Medium	fan	100.00	\N	\N	\N
9016	223	2025-11-26	5.00	30.00	Medium	cooling	950.00	\N	\N	\N
9017	223	2025-11-26	2.50	8.00	Medium	cooling	500.00	5.00	\N	20.00
9019	334	2025-11-26	8.00	22.00	\N	heating	\N	\N	-5.00	\N
\.


--
-- Name: air_conditioner_info air_conditioner_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.air_conditioner_info
    ADD CONSTRAINT air_conditioner_info_pkey PRIMARY KEY (ac_id);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: energy_consumption energy_consumption_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energy_consumption
    ADD CONSTRAINT energy_consumption_pkey PRIMARY KEY (energy_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: humidity_records humidity_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.humidity_records
    ADD CONSTRAINT humidity_records_pkey PRIMARY KEY (humidity_id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- Name: programming_questions programming_questions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.programming_questions
    ADD CONSTRAINT programming_questions_pkey PRIMARY KEY (id);


--
-- Name: refrigerant_properties refrigerant_properties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.refrigerant_properties
    ADD CONSTRAINT refrigerant_properties_pkey PRIMARY KEY (refrigerant_type);


--
-- Name: temperature_records temperature_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temperature_records
    ADD CONSTRAINT temperature_records_pkey PRIMARY KEY (temperature_id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (usage_id);


--
-- PostgreSQL database dump complete
--

