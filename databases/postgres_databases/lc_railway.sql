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
-- Name: conventionaltrains; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conventionaltrains (
    train_id integer NOT NULL,
    train_name character varying(100) NOT NULL,
    track_gauge integer,
    weight numeric(10,2),
    passenger_capacity_open integer,
    passenger_capacity_closed integer,
    design_speed integer,
    floor_material character varying(100),
    door_width integer,
    door_height integer,
    safety_features text,
    description text,
    manufacturer character varying(100)
);


ALTER TABLE public.conventionaltrains OWNER TO postgres;

--
-- Name: dieselmultipleunits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dieselmultipleunits (
    train_id integer NOT NULL,
    train_name character varying(100) NOT NULL,
    formation character varying(50),
    max_speed integer,
    total_power integer,
    passenger_capacity integer,
    engine_type character varying(100),
    fuel_type text,
    fuel_efficiency numeric(5,2),
    emission_level text,
    description text,
    comments text
);


ALTER TABLE public.dieselmultipleunits OWNER TO postgres;

--
-- Name: doorsandcompartments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doorsandcompartments (
    compartment_id integer NOT NULL,
    train_id integer NOT NULL,
    door_width integer,
    door_height integer,
    floor_material character varying(100),
    floor_slip_resistance text,
    floor_water_resistance smallint,
    floor_fire_resistance smallint,
    window_material character varying(100),
    window_safety_level text,
    description text
);


ALTER TABLE public.doorsandcompartments OWNER TO postgres;

--
-- Name: highspeed_trains; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.highspeed_trains (
    train_id integer NOT NULL,
    train_name character varying(100) NOT NULL,
    max_speed integer,
    operating_speed integer,
    air_resistance numeric(5,2),
    head_length numeric(5,2),
    body_structure_material character varying(100),
    sealing_requirement character varying(20),
    pressure_wave_optimization smallint,
    blocking_ratio numeric(5,2),
    static_load_capacity numeric(10,2),
    dynamic_load_capacity numeric(10,2),
    description text
);


ALTER TABLE public.highspeed_trains OWNER TO postgres;

--
-- Name: technicalparameters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.technicalparameters (
    parameter_id integer NOT NULL,
    train_id integer NOT NULL,
    parameter_name character varying(100),
    parameter_value character varying(100),
    unit character varying(50),
    description text
);


ALTER TABLE public.technicalparameters OWNER TO postgres;

--
-- Name: tracksystems; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tracksystems (
    track_id integer NOT NULL,
    track_type character varying(20),
    track_gauge integer,
    anti_derailment_guard smallint,
    max_speed integer,
    tunnel_cross_section numeric(10,2),
    track_material character varying(100),
    maintenance_interval integer,
    description text
);


ALTER TABLE public.tracksystems OWNER TO postgres;

--
-- Name: urbanrail_trains; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.urbanrail_trains (
    train_id integer NOT NULL,
    train_name character varying(100) NOT NULL,
    max_speed integer,
    body_strength_rating text,
    window_material character varying(100),
    door_emergency_unlock smallint,
    brake_system_type text,
    redundancy_power_system smallint,
    sealing_pressure numeric(5,2),
    insulation_performance text,
    noise_reduction_level text,
    description text
);


ALTER TABLE public.urbanrail_trains OWNER TO postgres;

--
-- Data for Name: conventionaltrains; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conventionaltrains (train_id, train_name, track_gauge, weight, passenger_capacity_open, passenger_capacity_closed, design_speed, floor_material, door_width, door_height, safety_features, description, manufacturer) FROM stdin;
1	YW25B	1435	47.00	66	44	140	Anti-Slip Flooring	1300	1800	Emergency Brake	硬卧客车	\N
2	YZ22	1435	45.00	120	80	120	Waterproof Flooring	1200	1800	Fire Extinguishers	硬座客车	\N
3	RW25G	1435	50.00	36	24	160	Fireproof Flooring	1300	1800	Smoke Detectors	软卧客车	\N
4	CA23	1435	48.00	50	30	140	Anti-Slip Flooring	1200	1800	Emergency Exits	餐车	\N
5	XL25T	1435	46.00	80	60	150	Waterproof Flooring	1300	1800	First Aid Kits	行李车	\N
9	Express_101	\N	80.00	1000	1500	\N	\N	\N	\N	\N	\N	\N
10	StableTrain_A	1435	80.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
11	StableTrain_B	1435	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
12	StableTrain_C	1520	80.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
13	StableTrain_D	1520	100.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
14	StabilityTest_Train	2500	200.00	\N	\N	\N	\N	\N	\N	\N	\N	\N
15	HighSpeed_Train	\N	\N	\N	\N	300	\N	\N	\N	\N	\N	\N
16	HeavyLoad_Train	\N	600.00	1200	1000	\N	\N	\N	\N	\N	\N	\N
17	HyperSpeed_Train	\N	1500.00	\N	\N	1500	Ordinary_Wood	\N	\N	\N	\N	\N
18	AeroTest_Train	\N	\N	\N	\N	\N	\N	1200	2200	\N	\N	\N
19	FlowOptimized_Train	\N	\N	\N	\N	\N	\N	1000	2000	\N	\N	\N
20	WideDoor_Train	\N	\N	\N	\N	\N	\N	3000	3000	\N	\N	\N
21	AirRes Test 100	1435	45.50	100	70	120	Anti-Slip Flooring	1200	1800	Emergency Brake	空气阻力测试模型100	\N
22	AirRes Test 200	1435	48.50	200	100	120	Waterproof Flooring	1300	1800	Fire Extinguishers	空气阻力测试模型200	\N
23	Capacity Sum Test	1435	48.00	100	150	120	Anti-Slip Flooring	1300	1800	Emergency Exits	总容量测试用硬座客车	\N
28	HyperSpeed_TestTrain	\N	80.00	\N	\N	1000	\N	\N	\N	\N	\N	\N
71	Conv Pioneer	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
72	Conv Explorer	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
73	Conv Voyager	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
74	Conv Settler	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
75	Conv Merchant	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
81	Conv Train A	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
82	Conv Train B	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
83	Conv Train C	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
84	Conv Train D	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
85	Conv Train E	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
99	ExtremeDoor_ConvTrain	\N	80.00	\N	\N	120	\N	\N	\N	\N	\N	\N
101	K-Series Standard 1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
102	T-Series Standard 2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
103	Z-Series Fast 1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
104	K-Series Standard 2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: dieselmultipleunits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dieselmultipleunits (train_id, train_name, formation, max_speed, total_power, passenger_capacity, engine_type, fuel_type, fuel_efficiency, emission_level, description, comments) FROM stdin;
1	庐山号	2M+2T	160	864	540	Diesel Engine	diesel	2.50	medium	中国内燃动车组	\N
2	新曙光号	2M+9T	180	2760	600	Diesel Engine	diesel	2.80	high	中国内燃动车组	\N
3	British Rail 125	2M+8T	200	3000	550	Diesel Engine	diesel	3.00	medium	英国内燃动车组	\N
4	Talgo XXI	2M+6T	220	2500	500	Diesel Engine	diesel	2.70	low	西班牙内燃动车组	\N
5	Siemens Desiro	2M+4T	160	2000	480	Diesel Engine	diesel	2.60	medium	德国内燃动车组	\N
21	DMU_Express	\N	160	3000	\N	\N	\N	\N	\N	\N	\N
22	DMU_CapacityTest	18k-22	\N	\N	500	\N	\N	\N	\N	\N	\N
23	DMU_ExtremeFormation	30k-60	\N	\N	8000	\N	\N	\N	\N	\N	\N
24	DMU_HeavyLoad	\N	\N	\N	800	\N	\N	\N	\N	\N	\N
25	DMU_FuelEfficiencyTest	\N	\N	5000	\N	\N	diesel	2.50	\N	\N	\N
26	DMU_ExtremeCapacity	50k-100	\N	\N	5000	\N	\N	\N	\N	\N	\N
27	DMU_ExtremeFuelConsumption	\N	\N	5000	\N	\N	\N	999.99	\N	\N	\N
71	DMU Alpha	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
72	DMU Beta	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
73	DMU Gamma	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
74	DMU Delta	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
75	DMU Epsilon	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
81	DMU Train A	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
82	DMU Train B	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
83	DMU Train C	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
84	DMU Train D	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
85	DMU Train E	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
99	ExtremeDoor_DMU	\N	\N	1000	\N	\N	\N	1.50	\N	\N	\N
101	DMU Express 1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
102	DMU Regional 1	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
103	DMU Express 2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
104	DMU Regional 2	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: doorsandcompartments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doorsandcompartments (compartment_id, train_id, door_width, door_height, floor_material, floor_slip_resistance, floor_water_resistance, floor_fire_resistance, window_material, window_safety_level, description) FROM stdin;
1	1	1300	1800	Anti-Slip Flooring	high	1	1	Laminated Glass	high	高速列车客室
2	2	1200	1800	Waterproof Flooring	medium	1	0	Tempered Glass	medium	地铁列车客室
3	3	1300	1800	Fireproof Flooring	high	0	1	Safety Glass	high	内燃动车组客室
4	4	1200	1800	Anti-Slip Flooring	medium	1	1	Laminated Glass	medium	普速列车客室
5	5	1300	1800	Waterproof Flooring	high	1	0	Tempered Glass	high	单轨列车客室
30	99	10000	2200	\N	\N	\N	\N	\N	\N	\N
31	101	\N	\N	rubber	high	\N	\N	\N	\N	\N
32	101	\N	\N	rubber	medium	\N	\N	\N	\N	\N
33	102	\N	\N	rubber	low	\N	\N	\N	\N	\N
34	102	\N	\N	rubber	high	\N	\N	\N	\N	\N
35	103	\N	\N	rubber	medium	\N	\N	\N	\N	\N
36	103	\N	\N	rubber	high	\N	\N	\N	\N	\N
37	104	\N	\N	wood	medium	\N	\N	\N	\N	\N
38	104	\N	\N	metal	low	\N	\N	\N	\N	\N
101	71	10000	10000	\N	\N	\N	\N	\N	\N	\N
102	72	10000	10000	\N	\N	\N	\N	\N	\N	\N
103	73	10000	10000	\N	\N	\N	\N	\N	\N	\N
104	74	10000	10000	\N	\N	\N	\N	\N	\N	\N
105	75	10000	10000	\N	\N	\N	\N	\N	\N	\N
106	71	9000	9000	\N	\N	\N	\N	\N	\N	\N
107	72	8000	8000	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: highspeed_trains; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.highspeed_trains (train_id, train_name, max_speed, operating_speed, air_resistance, head_length, body_structure_material, sealing_requirement, pressure_wave_optimization, blocking_ratio, static_load_capacity, dynamic_load_capacity, description) FROM stdin;
1	CRH380A	380	350	75.50	12.00	Aluminum Alloy	high	1	0.25	500.00	450.00	中国高速铁路的代表车型
2	Shinkansen E5	320	300	70.00	15.00	Steel	high	1	0.30	550.00	500.00	日本新干线高速列车
3	TGV Duplex	320	300	72.00	13.50	Aluminum Alloy	medium	1	0.28	520.00	480.00	法国双层高速列车
4	ICE 3	330	300	73.50	14.00	Steel	high	1	0.27	530.00	490.00	德国城际快车
5	AGV Italo	360	320	74.00	12.50	Aluminum Alloy	high	1	0.26	510.00	470.00	意大利高速列车
41	CRH Harmony 1	\N	\N	\N	\N	\N	\N	\N	0.25	\N	\N	\N
42	Fuxing Hao 2	\N	\N	\N	\N	\N	\N	\N	0.30	\N	\N	\N
43	CRH Harmony 3	\N	\N	\N	\N	\N	\N	\N	0.20	\N	\N	\N
44	Fuxing Hao 4	\N	\N	\N	\N	\N	\N	\N	0.35	\N	\N	\N
45	CRH Harmony 5	\N	\N	\N	\N	\N	\N	\N	0.28	\N	\N	\N
46	HighSpeedTrainA	\N	\N	200.00	\N	\N	\N	\N	\N	\N	\N	\N
47	HighSpeedTrainB	\N	\N	180.00	\N	\N	\N	\N	\N	\N	\N	\N
48	HighSpeedTrainC	\N	\N	170.00	\N	\N	\N	\N	\N	\N	\N	\N
49	HighSpeedTrainD	\N	\N	160.00	\N	\N	\N	\N	\N	\N	\N	\N
50	HighSpeedTrainE	\N	\N	150.00	\N	\N	\N	\N	\N	\N	\N	\N
51	Fuxing Hao 1	\N	\N	100.00	\N	\N	ultra_high	\N	\N	\N	\N	\N
52	CRH Harmony 2	\N	\N	120.00	\N	\N	ultra_high	\N	\N	\N	\N	\N
53	Fuxing Hao 3	\N	\N	150.00	\N	\N	ultra_high	\N	\N	\N	\N	\N
54	CRH Harmony 4	\N	\N	180.00	\N	\N	ultra_high	\N	\N	\N	\N	\N
55	Fuxing Hao 5	\N	\N	200.00	\N	\N	ultra_high	\N	\N	\N	\N	\N
56	CRH Harmony 6	\N	\N	90.00	\N	\N	medium	\N	\N	\N	\N	\N
57	Fuxing Hao 7	\N	\N	250.00	\N	\N	ultra_high	\N	\N	\N	\N	\N
61	CRH Phoenix	\N	\N	100.00	\N	\N	\N	5	\N	\N	\N	\N
62	Fuxing Dragon	\N	\N	120.00	\N	\N	\N	5	\N	\N	\N	\N
63	CRH Comet	\N	\N	150.00	\N	\N	\N	5	\N	\N	\N	\N
64	Fuxing Eagle	\N	\N	180.00	\N	\N	\N	5	\N	\N	\N	\N
65	CRH Swift	\N	\N	200.00	\N	\N	\N	5	\N	\N	\N	\N
66	Fuxing Titan	\N	\N	250.00	\N	\N	\N	5	\N	\N	\N	\N
67	CRH Legacy	\N	\N	110.00	\N	\N	\N	3	\N	\N	\N	\N
71	CRH Falcon	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
72	CRH Vulture	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
73	CRH Hawk	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
74	CRH Eagle	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
75	CRH Sparrow	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
81	Speedster 1	\N	\N	\N	\N	\N	\N	\N	\N	50.00	\N	\N
82	Speedster 2	\N	\N	\N	\N	\N	\N	\N	\N	75.00	\N	\N
83	Speedster 3	\N	\N	\N	\N	\N	\N	\N	\N	100.00	\N	\N
84	Speedster 4	\N	\N	\N	\N	\N	\N	\N	\N	125.00	\N	\N
85	Speedster 5	\N	\N	\N	\N	\N	\N	\N	\N	150.00	\N	\N
99	ExtremeDoor_HSTrain	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
101	CRH Harmony 1	350	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
102	CRH Harmony 2	300	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
103	Fuxing Hao 1	350	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
104	Fuxing Hao 2	400	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: technicalparameters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.technicalparameters (parameter_id, train_id, parameter_name, parameter_value, unit, description) FROM stdin;
1	1	Air Resistance	75.50	%	空气阻力占比
2	2	Sealing Pressure	40.00	Pa	客室静态正压
3	3	Fuel Efficiency	2.50	L/km	燃油效率
4	4	Design Speed	140	km/h	构造速度
5	5	Track Gauge	1435	mm	轨距
26	1	Window_Strength	80	N	Strength of Safety Glass
27	2	Window_Strength	70	N	Strength of Tempered Glass
28	3	Window_Strength	85	N	Strength of Laminated Glass
29	4	Window_Strength	80	N	Strength of Safety Glass
30	5	Window_Strength	70	N	Strength of Tempered Glass
31	81	Traction power	\N	\N	\N
32	82	Traction power	\N	\N	\N
33	83	Traction power	\N	\N	\N
34	84	Traction power	\N	\N	\N
35	85	Traction power	\N	\N	\N
36	81	Weight	\N	\N	\N
37	82	Weight	\N	\N	\N
\.


--
-- Data for Name: tracksystems; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tracksystems (track_id, track_type, track_gauge, anti_derailment_guard, max_speed, tunnel_cross_section, track_material, maintenance_interval, description) FROM stdin;
20	high_speed	1435	1	350	70.00	Concrete Sleepers	180	高速铁路轨道系统
21	urban_rail	1435	1	100	50.00	Steel Rails	90	城市轨道交通轨道系统
22	conventional	1435	1	160	60.00	Wooden Sleepers	120	普速铁路轨道系统
23	monorail	1000	0	80	40.00	Concrete Beams	60	单轨铁路轨道系统
24	tram	1435	0	50	30.00	Steel Rails	30	有轨电车轨道系统
41	\N	\N	\N	\N	60.00	\N	\N	\N
42	\N	\N	\N	\N	55.00	\N	\N	\N
43	\N	\N	\N	\N	70.00	\N	\N	\N
44	\N	\N	\N	\N	50.00	\N	\N	\N
45	\N	\N	\N	\N	65.00	\N	\N	\N
91	HighSpeed	\N	\N	350	\N	\N	\N	\N
92	Hyperloop	\N	\N	10000	\N	\N	\N	\N
93	Conventional	\N	\N	160	\N	\N	\N	\N
94	UrbanRail	\N	\N	120	\N	\N	\N	\N
101	\N	\N	\N	\N	\N	Railway rail	20	\N
102	\N	\N	\N	\N	\N	Concrete rail	15	\N
103	\N	\N	\N	\N	\N	Railway rail	60	\N
104	\N	\N	\N	\N	\N	Wooden sleepers	10	\N
105	\N	\N	\N	\N	\N	Concrete rail	30	\N
111	Test Track	\N	\N	\N	\N	\N	0	\N
112	HighSpeed	\N	\N	\N	\N	\N	30	\N
113	Conventional	\N	\N	\N	\N	\N	60	\N
114	UrbanRail	\N	\N	\N	\N	\N	45	\N
\.


--
-- Data for Name: urbanrail_trains; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.urbanrail_trains (train_id, train_name, max_speed, body_strength_rating, window_material, door_emergency_unlock, brake_system_type, redundancy_power_system, sealing_pressure, insulation_performance, noise_reduction_level, description) FROM stdin;
1	Metro A	80	high	Safety Glass	1	combined	1	40.00	high	high	城市地铁列车
2	Subway B	90	medium	Tempered Glass	1	electric	1	35.00	medium	medium	地下铁列车
3	Light Rail C	70	high	Laminated Glass	1	friction	0	30.00	high	high	轻轨列车
4	Monorail D	60	medium	Safety Glass	1	combined	1	45.00	medium	medium	单轨列车
5	Tram E	50	low	Tempered Glass	1	electric	0	25.00	low	low	有轨电车
12	Metro F	85	high	Tempered Glass	1	combined	1	42.00	high	high	High-strength body with tempered glass
13	Metro G	88	high	Composite Material	1	electric	1	43.00	high	medium	High-strength body with composite material
14	Ultra Strength X	95	high	100000 MPa	1	combined	1	50.00	high	high	Train equipped with ultra-high-strength 100000 MPa window material
15	Emergency Test 1	75	medium	Tempered Glass	1	electric	1	32.00	medium	medium	Train with emergency door unlock and electric brake system
16	Emergency Test 2	78	medium	Safety Glass	1	combined	1	34.00	medium	high	Train with emergency door unlock and combined brake system
17	HyperSpeed X	10000	high	Safety Glass	1	combined	1	60.00	high	high	Urban rail train with extreme 10000 km/h maximum speed for deceleration calculation
18	PressureSound A	85	high	Laminated Glass	1	electric	1	55.00	high	high	High static positive pressure compartment with high noise reduction
19	PressureSound B	82	medium	Safety Glass	1	combined	1	52.00	medium	high	High static positive pressure compartment with strong sound insulation
71	Urban Red	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
72	Urban Blue	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
73	Urban Green	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
74	Urban Yellow	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
75	Urban Purple	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
81	Urban Train A	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
82	Urban Train B	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
83	Urban Train C	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
84	Urban Train D	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
85	Urban Train E	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
99	ExtremeDoor_UrbanTrain	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
101	Urban Train A	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
102	Urban Train B	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
103	Urban Train C	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
104	Urban Train D	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Name: conventionaltrains conventionaltrains_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conventionaltrains
    ADD CONSTRAINT conventionaltrains_pkey PRIMARY KEY (train_id);


--
-- Name: dieselmultipleunits dieselmultipleunits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dieselmultipleunits
    ADD CONSTRAINT dieselmultipleunits_pkey PRIMARY KEY (train_id);


--
-- Name: doorsandcompartments doorsandcompartments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doorsandcompartments
    ADD CONSTRAINT doorsandcompartments_pkey PRIMARY KEY (compartment_id);


--
-- Name: highspeed_trains highspeed_trains_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.highspeed_trains
    ADD CONSTRAINT highspeed_trains_pkey PRIMARY KEY (train_id);


--
-- Name: technicalparameters technicalparameters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.technicalparameters
    ADD CONSTRAINT technicalparameters_pkey PRIMARY KEY (parameter_id);


--
-- Name: tracksystems tracksystems_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tracksystems
    ADD CONSTRAINT tracksystems_pkey PRIMARY KEY (track_id);


--
-- Name: urbanrail_trains urbanrail_trains_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.urbanrail_trains
    ADD CONSTRAINT urbanrail_trains_pkey PRIMARY KEY (train_id);


--
-- PostgreSQL database dump complete
--

