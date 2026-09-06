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
-- Name: batteries; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.batteries (
    battery_id integer NOT NULL,
    bike_id integer,
    type character varying(50),
    voltage integer,
    capacity integer,
    distance integer
);


ALTER TABLE public.batteries OWNER TO postgres;

--
-- Name: bodydimensions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bodydimensions (
    dimension_id integer NOT NULL,
    bike_id integer,
    length integer,
    width integer,
    height integer,
    wheel_size integer
);


ALTER TABLE public.bodydimensions OWNER TO postgres;

--
-- Name: brakesystems; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.brakesystems (
    brake_id integer NOT NULL,
    bike_id integer,
    type character varying(50),
    front_brake character varying(50),
    rear_brake character varying(50)
);


ALTER TABLE public.brakesystems OWNER TO postgres;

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
-- Name: chargingrecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chargingrecords (
    record_id integer NOT NULL,
    user_id integer,
    bike_id integer,
    station_id integer,
    starttime timestamp without time zone,
    endtime timestamp without time zone,
    energy_used double precision,
    cost double precision
);


ALTER TABLE public.chargingrecords OWNER TO postgres;

--
-- Name: chargingstations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chargingstations (
    station_id integer NOT NULL,
    location character varying(255),
    available_slots integer
);


ALTER TABLE public.chargingstations OWNER TO postgres;

--
-- Name: electricbikes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.electricbikes (
    bike_id integer NOT NULL,
    model character varying(100),
    manufacturer character varying(100),
    price double precision,
    weight double precision
);


ALTER TABLE public.electricbikes OWNER TO postgres;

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
-- Name: maintenancerecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenancerecords (
    maintenance_id integer NOT NULL,
    bike_id integer,
    maintenance_date timestamp without time zone,
    cost double precision,
    description text,
    technician character varying(100)
);


ALTER TABLE public.maintenancerecords OWNER TO postgres;

--
-- Name: motors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.motors (
    motor_id integer NOT NULL,
    bike_id integer,
    power integer,
    type character varying(50)
);


ALTER TABLE public.motors OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50),
    createdat timestamp without time zone,
    phone character varying(15),
    address character varying(255)
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Data for Name: batteries; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.batteries (battery_id, bike_id, type, voltage, capacity, distance) FROM stdin;
1	1	锂电池	48	20	60
2	2	铅酸电池	48	12	36
3	3	锂电池	60	20	70
4	4	铅酸电池	48	12	36
5	5	锂电池	72	32	100
6	6	铅酸电池	48	12	36
7	7	锂电池	48	20	60
8	8	铅酸电池	48	12	36
9	9	锂电池	60	20	70
10	10	锂电池	72	32	100
11	11	铅酸电池	48	12	36
12	12	锂电池	48	20	60
14	14	锂电池	60	20	70
15	15	铅酸电池	48	12	36
16	20	Lithium-ion	48	20	60
17	17	Lithium-ion	36	15	40
1001	1	锂电池	48	60	120
2001	18	锂电池	72	100	150
2002	18	锂电池	72	95	140
2003	19	锂电池	48	120	180
2004	19	铅酸电池	72	110	130
3001	1001	实验型锂电池	1000	1000	\N
6001	5001	实验型超级电池	1000	1000	\N
6002	5002	锂电池	48	60	120
\.


--
-- Data for Name: bodydimensions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bodydimensions (dimension_id, bike_id, length, width, height, wheel_size) FROM stdin;
1	1	1700	650	1100	20
2	2	1650	630	1080	20
3	3	1750	670	1120	22
4	4	1600	620	1050	20
5	5	1800	700	1150	26
6	6	1620	630	1060	20
7	7	1680	640	1090	20
8	8	1660	635	1085	20
9	9	1720	660	1110	22
10	10	1820	710	1160	26
11	11	1630	625	1055	20
12	12	1690	645	1100	20
13	13	5000	2000	2500	30
14	14	1730	665	1125	22
15	15	2000	750	1100	16
17	17	1200	400	1100	12
501	101	1800	700	1200	14
502	101	1750	650	1100	12
503	102	1800	700	1200	16
504	102	1800	700	1200	14
\.


--
-- Data for Name: brakesystems; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.brakesystems (brake_id, bike_id, type, front_brake, rear_brake) FROM stdin;
1	1	碟刹	碟刹	鼓刹
2	2	鼓刹	鼓刹	鼓刹
3	3	碟刹	碟刹	碟刹
4	4	鼓刹	鼓刹	鼓刹
5	5	碟刹	碟刹	碟刹
6	6	鼓刹	鼓刹	鼓刹
7	7	碟刹	碟刹	鼓刹
8	8	鼓刹	鼓刹	鼓刹
9	9	碟刹	碟刹	碟刹
10	10	碟刹	碟刹	碟刹
11	11	鼓刹	鼓刹	鼓刹
12	12	碟刹	碟刹	鼓刹
13	13	碟刹	碟刹	鼓刹
14	14	碟刹	碟刹	碟刹
15	15	鼓刹	鼓刹	鼓刹
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: chargingrecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chargingrecords (record_id, user_id, bike_id, station_id, starttime, endtime, energy_used, cost) FROM stdin;
1	1	1	1	2023-10-01 10:00:00	2023-10-01 12:00:00	2	5
2	2	2	2	2023-10-02 11:00:00	2023-10-02 13:00:00	3	6
3	3	3	3	2023-10-03 12:00:00	2023-10-03 14:00:00	2.8	5.6
4	4	4	4	2023-10-04 13:00:00	2023-10-04 15:00:00	3.2	6.4
5	5	5	5	2023-10-05 14:00:00	2023-10-05 16:00:00	2.7	5.4
6	6	6	6	2023-10-06 15:00:00	2023-10-06 17:00:00	3.1	6.2
7	7	7	7	2023-10-07 16:00:00	2023-10-07 18:00:00	2.9	5.8
8	8	8	8	2023-10-08 17:00:00	2023-10-08 19:00:00	3.3	6.6
9	9	9	9	2023-10-09 18:00:00	2023-10-09 20:00:00	2.6	5.2
10	10	10	10	2023-10-10 19:00:00	2023-10-10 21:00:00	3.4	6.8
11	11	11	11	2023-10-11 20:00:00	2023-10-11 22:00:00	2.8	5.6
12	12	12	12	2023-10-12 21:00:00	2023-10-12 23:00:00	3	6
14	14	14	14	2023-10-14 23:00:00	2023-10-15 01:00:00	3.1	6.2
15	15	15	15	2023-10-15 09:00:00	2023-10-15 11:00:00	2.7	5.4
16	10	10	10	2024-08-01 08:00:00	2024-08-01 09:30:00	5	10
\.


--
-- Data for Name: chargingstations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chargingstations (station_id, location, available_slots) FROM stdin;
1	北京市朝阳区国贸大厦	10
2	上海市浦东新区陆家嘴	8
3	广州市天河区珠江新城	12
4	深圳市南山区科技园	15
5	杭州市西湖区文三路	6
6	南京市鼓楼区新街口	9
7	武汉市江汉区江汉路	7
8	成都市武侯区天府广场	10
9	重庆市渝中区解放碑	8
10	西安市雁塔区大雁塔	11
11	长沙市岳麓区岳麓山	5
12	苏州市工业园区金鸡湖	14
13	天津市和平区五大道	7
14	青岛市市南区五四广场	9
15	厦门市思明区鼓浪屿	6
\.


--
-- Data for Name: electricbikes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.electricbikes (bike_id, model, manufacturer, price, weight) FROM stdin;
1	小牛NQi	小牛电动	3999	50
2	雅迪DE2	雅迪科技	3499	58
3	九号C80	九号公司	4599	52
4	爱玛极客X100	爱玛科技	2999	60
5	新日MIKU Super	新日股份	4999	50
6	台铃小金刚	台铃集团	2799	62
7	绿源小龟王	绿源集团	3299	57
8	立马闪电	立马车业	3699	59
9	小鸟D51	小鸟电动车	2899	61
10	速珂TS	速珂智能	5999	48
11	小刀N5	小刀电动车	2599	63
12	新蕾TDT	新蕾车业	3199	56
13	雅迪T60	雅迪科技	4699	50
14	欧派极光	欧派电动车	2799	60.5
15	宝岛战神	宝岛车业	2999	59.5
17	EcoRider X1	GreenTech	2500	25
18	Urban Z300	GreenMotion	4200	28
19	Mountain Ultra	TrailMaster	7200	35.2
20	EcoRider X1	GreenTech	2500	30
101	Urban Commuter Pro	EcoRide	3800	28.5
102	Cargo Master	LoadRider	4200	35
1001	Hyper Performance X	FutureRide	15000	45.5
5001	Experimental Heavy-Duty	FutureTech	25000	1000
5002	Standard Commuter	EcoRide	3500	28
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
-- Data for Name: maintenancerecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenancerecords (maintenance_id, bike_id, maintenance_date, cost, description, technician) FROM stdin;
1	1	2023-10-01 00:00:00	300	更换电池	张师傅
2	2	2023-10-02 00:00:00	150	更换轮胎	李师傅
3	3	2023-10-03 00:00:00	200	检查电机	王师傅
4	4	2023-10-04 00:00:00	100	更换刹车片	赵师傅
5	5	2023-10-05 00:00:00	250	更换控制器	孙师傅
6	6	2023-10-06 00:00:00	50	更换车灯	周师傅
7	7	2023-10-07 00:00:00	300	更换电池	吴师傅
8	8	2023-10-08 00:00:00	150	更换轮胎	郑师傅
9	9	2023-10-09 00:00:00	200	检查电机	王师傅
10	10	2023-10-10 00:00:00	100	更换刹车片	李师傅
11	11	2023-10-11 00:00:00	250	更换控制器	张师傅
12	12	2023-10-12 00:00:00	50	更换车灯	赵师傅
13	13	2023-10-14 00:00:00	150	更换轮胎	周师傅
14	14	2023-10-15 00:00:00	200	检查电机	吴师傅
\.


--
-- Data for Name: motors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.motors (motor_id, bike_id, power, type) FROM stdin;
1	1	400	无刷电机
2	2	350	有刷电机
3	3	500	无刷电机
4	4	350	有刷电机
5	5	800	无刷电机
6	6	350	有刷电机
7	7	400	无刷电机
8	8	350	有刷电机
9	9	500	无刷电机
10	10	800	无刷电机
11	11	350	有刷电机
12	12	400	无刷电机
14	14	500	无刷电机
15	15	350	有刷电机
16	20	500	Brushless
17	17	250	Brushless
4001	1001	10000	实验型无刷电机
7001	5001	10000	实验型高功率电机
7002	5002	500	标准无刷电机
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, createdat, phone, address) FROM stdin;
1	张三	2023-10-01 10:00:00	13800138001	北京市朝阳区
2	李四	2023-10-02 11:00:00	13800138002	上海市浦东新区
3	王五	2023-10-03 12:00:00	13800138003	广州市天河区
4	赵六	2023-10-04 13:00:00	13800138004	深圳市南山区
5	孙七	2023-10-05 14:00:00	13800138005	杭州市西湖区
6	周八	2023-10-06 15:00:00	13800138006	南京市鼓楼区
7	吴九	2023-10-07 16:00:00	13800138007	武汉市江汉区
8	郑十	2023-10-08 17:00:00	13800138008	成都市武侯区
9	王十一	2023-10-09 18:00:00	13800138009	重庆市渝中区
10	李十二	2023-10-10 19:00:00	13800138010	西安市雁塔区
11	张十三	2023-10-11 20:00:00	13800138011	长沙市岳麓区
12	刘十四	2023-10-12 21:00:00	13800138012	苏州市工业园区
13	陈十五	2023-10-13 22:00:00	13800138013	天津市和平区
14	杨十六	2023-10-14 23:00:00	13800138014	青岛市市南区
15	黄十七	2023-10-15 09:00:00	13800138015	厦门市思明区
\.


--
-- Name: batteries batteries_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.batteries
    ADD CONSTRAINT batteries_pkey PRIMARY KEY (battery_id);


--
-- Name: bodydimensions bodydimensions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bodydimensions
    ADD CONSTRAINT bodydimensions_pkey PRIMARY KEY (dimension_id);


--
-- Name: brakesystems brakesystems_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.brakesystems
    ADD CONSTRAINT brakesystems_pkey PRIMARY KEY (brake_id);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: chargingrecords chargingrecords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chargingrecords
    ADD CONSTRAINT chargingrecords_pkey PRIMARY KEY (record_id);


--
-- Name: chargingstations chargingstations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chargingstations
    ADD CONSTRAINT chargingstations_pkey PRIMARY KEY (station_id);


--
-- Name: electricbikes electricbikes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.electricbikes
    ADD CONSTRAINT electricbikes_pkey PRIMARY KEY (bike_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: maintenancerecords maintenancerecords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenancerecords
    ADD CONSTRAINT maintenancerecords_pkey PRIMARY KEY (maintenance_id);


--
-- Name: motors motors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.motors
    ADD CONSTRAINT motors_pkey PRIMARY KEY (motor_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

