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
    record_id integer NOT NULL,
    pump_id integer,
    maintenance_date date,
    maintenance_type character varying(100),
    description text,
    technician character varying(100),
    cost double precision
);


ALTER TABLE public.maintenance_records OWNER TO postgres;

--
-- Name: pump_specifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pump_specifications (
    spec_id integer NOT NULL,
    pump_id integer,
    flow_rate double precision,
    head double precision,
    power double precision,
    voltage double precision,
    current double precision,
    efficiency double precision
);


ALTER TABLE public.pump_specifications OWNER TO postgres;

--
-- Name: pumps; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pumps (
    pump_id integer NOT NULL,
    model_number character varying(50),
    manufacturer character varying(100),
    purchase_date date,
    warranty_period integer,
    location character varying(200),
    status text
);


ALTER TABLE public.pumps OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    ssage_id integer NOT NULL,
    pump_id integer,
    user_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    usage_hours double precision,
    notes text
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(50),
    password character varying(100),
    email character varying(100),
    phone character varying(20),
    role text
);


ALTER TABLE public.users OWNER TO postgres;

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

COPY public.maintenance_records (record_id, pump_id, maintenance_date, maintenance_type, description, technician, cost) FROM stdin;
1	34	2023-12-15	Emergency	High current issue	Tech A	500
2	35	2023-12-10	Routine	Regular check	Tech B	200
3	37	2024-01-15	紧急维修	处理高电流问题	张工	800
4	39	2024-05-05	紧急检修	异常电流处理	测试工程师	500
5	40	2024-06-05	紧急检修	高电流问题	张工	600
6	41	2024-06-18	紧急检修	高电流异常处理	张工程师	750
7	46	2023-01-05	预防性维护	例行检查和清洁	张三	500
8	46	2023-03-12	零件更换	更换密封件	李四	1200
9	46	2023-06-01	重大维修	更换整个泵体	高级技师	9
10	11	2023-02-01	常规检查	普通维护	技师A	10000
11	11	2023-03-01	重大维修	完全更换系统	专家团队	1
12	11	2023-02-10	零件更换	更换密封圈	李技术员	800
13	11	2023-03-05	清洁保养	系统清洁	王技术员	300
14	11	2023-04-20	检查调试	性能调试	张技术员	600
15	11	2023-05-15	零件更换	更换轴承	李技术员	1200
16	11	2023-06-10	例行检查	季度检查	王技术员	500
17	11	2023-07-05	紧急维修	电机维修	张技术员	1500
100	54	2023-01-01	更换零件	\N	\N	5000
101	54	2023-03-15	例行检查	\N	\N	1200
102	54	2023-02-10	紧急维修	\N	\N	3500
103	54	2023-01-15	更换零件	\N	\N	4500
10001	100	2023-02-02	常规检查	日常维护1	技师A	1
10002	100	2023-02-03	常规检查	日常维护2	技师B	1
10003	100	2023-02-04	常规检查	日常维护3	技师C	1
10004	100	2023-02-05	常规检查	日常维护4	技师D	1
10005	100	2023-02-06	常规检查	日常维护5	技师E	1
10006	100	2023-02-07	常规检查	日常维护6	技师F	1
10007	100	2023-02-08	常规检查	日常维护7	技师G	1
10008	100	2023-02-09	常规检查	日常维护8	技师H	1
10009	100	2023-02-10	常规检查	日常维护9	技师I	1
10010	100	2023-02-11	常规检查	日常维护10	技师@	1
10011	100	2023-02-12	常规检查	日常维护11	技师A	1
10012	100	2023-02-13	常规检查	日常维护12	技师B	1
10013	100	2023-02-14	常规检查	日常维护13	技师C	1
10014	100	2023-02-15	常规检查	日常维护14	技师D	1
10015	100	2023-02-16	常规检查	日常维护15	技师E	1
10016	100	2023-02-17	常规检查	日常维护16	技师F	1
10017	100	2023-02-18	常规检查	日常维护17	技师G	1
10018	100	2023-02-19	常规检查	日常维护18	技师H	1
10019	100	2023-02-20	常规检查	日常维护19	技师I	1
10020	100	2023-02-21	常规检查	日常维护20	技师@	1
10021	100	2023-02-22	常规检查	日常维护21	技师A	1
10022	100	2023-02-23	常规检查	日常维护22	技师B	1
10023	100	2023-02-24	常规检查	日常维护23	技师C	1
10024	100	2023-02-25	常规检查	日常维护24	技师D	1
10025	100	2023-02-26	常规检查	日常维护25	技师E	1
10026	100	2023-02-27	常规检查	日常维护26	技师F	1
10027	100	2023-02-28	常规检查	日常维护27	技师G	1
10028	100	2023-03-01	常规检查	日常维护28	技师H	1
10029	100	2023-03-02	常规检查	日常维护29	技师I	1
10030	100	2023-03-03	常规检查	日常维护30	技师@	1
10031	100	2023-03-04	常规检查	日常维护31	技师A	1
10032	100	2023-03-05	常规检查	日常维护32	技师B	1
10033	100	2023-03-06	常规检查	日常维护33	技师C	1
10034	100	2023-03-07	常规检查	日常维护34	技师D	1
10035	100	2023-03-08	常规检查	日常维护35	技师E	1
10036	100	2023-03-09	常规检查	日常维护36	技师F	1
10037	100	2023-03-10	常规检查	日常维护37	技师G	1
10038	100	2023-03-11	常规检查	日常维护38	技师H	1
10039	100	2023-03-12	常规检查	日常维护39	技师I	1
10040	100	2023-03-13	常规检查	日常维护40	技师@	1
10041	100	2023-03-14	常规检查	日常维护41	技师A	1
10042	100	2023-03-15	常规检查	日常维护42	技师B	1
10043	100	2023-03-16	常规检查	日常维护43	技师C	1
10044	100	2023-03-17	常规检查	日常维护44	技师D	1
10045	100	2023-03-18	常规检查	日常维护45	技师E	1
10046	100	2023-03-19	常规检查	日常维护46	技师F	1
10047	100	2023-03-20	常规检查	日常维护47	技师G	1
10048	100	2023-03-21	常规检查	日常维护48	技师H	1
10049	100	2023-03-22	常规检查	日常维护49	技师I	1
10050	100	2023-03-23	常规检查	日常维护50	技师@	1
10051	100	2023-03-24	常规检查	日常维护51	技师A	1
10052	100	2023-03-25	常规检查	日常维护52	技师B	1
10053	100	2023-03-26	常规检查	日常维护53	技师C	1
10054	100	2023-03-27	常规检查	日常维护54	技师D	1
10055	100	2023-03-28	常规检查	日常维护55	技师E	1
10056	100	2023-03-29	常规检查	日常维护56	技师F	1
10057	100	2023-03-30	常规检查	日常维护57	技师G	1
10058	100	2023-03-31	常规检查	日常维护58	技师H	1
10059	100	2023-04-01	常规检查	日常维护59	技师I	1
10060	100	2023-04-02	常规检查	日常维护60	技师@	1
10061	100	2023-04-03	常规检查	日常维护61	技师A	1
10062	100	2023-04-04	常规检查	日常维护62	技师B	1
10063	100	2023-04-05	常规检查	日常维护63	技师C	1
10064	100	2023-04-06	常规检查	日常维护64	技师D	1
10065	100	2023-04-07	常规检查	日常维护65	技师E	1
10066	100	2023-04-08	常规检查	日常维护66	技师F	1
10067	100	2023-04-09	常规检查	日常维护67	技师G	1
10068	100	2023-04-10	常规检查	日常维护68	技师H	1
10069	100	2023-04-11	常规检查	日常维护69	技师I	1
10070	100	2023-04-12	常规检查	日常维护70	技师@	1
10071	100	2023-04-13	常规检查	日常维护71	技师A	1
10072	100	2023-04-14	常规检查	日常维护72	技师B	1
10073	100	2023-04-15	常规检查	日常维护73	技师C	1
10074	100	2023-04-16	常规检查	日常维护74	技师D	1
10075	100	2023-04-17	常规检查	日常维护75	技师E	1
10076	100	2023-04-18	常规检查	日常维护76	技师F	1
10077	100	2023-04-19	常规检查	日常维护77	技师G	1
10078	100	2023-04-20	常规检查	日常维护78	技师H	1
10079	100	2023-04-21	常规检查	日常维护79	技师I	1
10080	100	2023-04-22	常规检查	日常维护80	技师@	1
10081	100	2023-04-23	常规检查	日常维护81	技师A	1
10082	100	2023-04-24	常规检查	日常维护82	技师B	1
10083	100	2023-04-25	常规检查	日常维护83	技师C	1
10084	100	2023-04-26	常规检查	日常维护84	技师D	1
10085	100	2023-04-27	常规检查	日常维护85	技师E	1
10086	100	2023-04-28	常规检查	日常维护86	技师F	1
10087	100	2023-04-29	常规检查	日常维护87	技师G	1
10088	100	2023-04-30	常规检查	日常维护88	技师H	1
10089	100	2023-05-01	常规检查	日常维护89	技师I	1
10090	100	2023-05-02	常规检查	日常维护90	技师@	1
10091	100	2023-05-03	常规检查	日常维护91	技师A	1
10092	100	2023-05-04	常规检查	日常维护92	技师B	1
10093	100	2023-05-05	常规检查	日常维护93	技师C	1
10094	100	2023-05-06	常规检查	日常维护94	技师D	1
10095	100	2023-05-07	常规检查	日常维护95	技师E	1
10096	100	2023-05-08	常规检查	日常维护96	技师F	1
10097	100	2023-05-09	常规检查	日常维护97	技师G	1
10098	100	2023-05-10	常规检查	日常维护98	技师H	1
10099	100	2023-05-11	常规检查	日常维护99	技师I	1
10100	100	2023-05-12	常规检查	日常维护100	技师@	1
10101	100	2023-05-15	重大事故	系统完全更换	专家团队	10003
\.


--
-- Data for Name: pump_specifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pump_specifications (spec_id, pump_id, flow_rate, head, power, voltage, current, efficiency) FROM stdin;
1	1	50	30	5	220	25	85
2	1	55	32	6	220	27	86
3	2	60	35	7	380	20	88
4	2	65	38	8	380	22	89
5	3	70	40	9	220	30	90
6	3	75	42	9	220	32	91
7	4	80	45	10	380	25	92
8	4	85	48	10	380	27	93
9	5	90	50	11	220	35	94
10	5	95	52	11	220	37	95
11	6	100	55	12	380	30	96
12	6	105	58	12	380	32	97
13	7	110	60	13	220	40	98
14	7	115	62	13	220	42	99
15	8	120	65	14	380	35	95
16	1	100	50	10	380	26	88
17	2	80	40	1	220	5	78
18	16	1000	1000	10000	380	15	85
19	17	1000	1000	5000	380	8	86
20	18	500	1000	10000	380	15	88
21	19	1000	500	10000	380	15	75
22	20	1000	1000	10000	380	15	27
23	16	500	80	500	1000000	10000	78
24	17	600	90	600	1000000	5000	82
25	18	700	100	700	500000	10000	85
26	19	800	110	800	1000000	10000	89
27	20	900	120	900	1000000	15000	91
28	21	150	60	15	220	30	82
29	22	1000000	10000	1000000	10000	100	\N
30	23	10000	1000	\N	10000	100	200
31	24	5000	800	500	6000	50	85
32	25	15000	1200	800	11000	120	180
33	24	200	80	\N	380	15	85
34	27	10000	1000	10000	10000	1000	\N
35	28	50	30	2	220	10	75
36	29	100	50	5	380	8	85
37	30	100	50	\N	380	10	80
38	31	100	50	15	380	30	80
39	32	100	50	15	380	10	80
40	33	100	50	15	380	30	80
41	34	100	50	15	380	30	80
42	35	100	50	15	380	10	80
43	36	100	50	15	380	30	80
44	37	100	50	15	380	10	80
45	37	100	50	15	380	50	80
46	38	100	50	15	380	10	80
47	39	100	50	15	380	10	80
48	39	100	50	15	380	30	80
49	40	100	50	16	380	10	85
50	40	100	50	16	380	30	85
51	41	80	45	12	380	8	78
52	41	85	48	13	380	9	80
53	41	100	50	15	380	35	82
54	42	80	40	10	220	50	88
55	42	90	45	15	380	30	85
56	42	1000	1000	\N	10000	100	200
57	43	10000	1000	1000	10000	100	27
58	44	5000	800	500	6000	50	85
60	46	80	40	4	380	8	82
61	11	100	50	5	380	10	85
62	47	150	60	7	440	12	88
63	12	200	30	15	380	40	85
64	13	1000	1000	1000	10000	100	85
66	14	10000	1000	1000	10000	1000	200
67	42	500	80	100	380	150	85
69	49	300	50	75	400	120	90
70	50	250	35	60	220	200	85
71	51	10000	1000	5000	10000	500	95
72	52	100	50	10	220	45	85
73	54	100	50	10	\N	\N	85
74	55	100	50	10	220	45	85
75	56	120	60	12	220	50	90
76	57	1000	1000	1000	1000	1000	100
77	58	100	50	10	\N	\N	80
78	59	150	60	15	\N	\N	85
1000	100	100	50	5	380	10	85
\.


--
-- Data for Name: pumps; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pumps (pump_id, model_number, manufacturer, purchase_date, warranty_period, location, status) FROM stdin;
1	P-1001	上海水泵厂	2023-01-15	12	工厂A	active
2	P-1002	北京水泵厂	2023-02-20	24	工厂B	inactive
3	P-1003	广州水泵厂	2023-03-10	18	工厂C	under_maintenance
4	P-1004	深圳水泵厂	2023-04-05	12	工厂D	active
5	P-1005	杭州水泵厂	2023-05-12	24	工厂E	active
6	P-1006	南京水泵厂	2023-06-18	18	工厂F	inactive
7	P-1007	武汉水泵厂	2023-07-22	12	工厂G	under_maintenance
8	P-1008	成都水泵厂	2023-08-30	24	工厂H	active
9	P-1009	重庆水泵厂	2023-09-05	18	工厂I	active
10	P-1010	苏州水泵厂	2023-10-10	12	工厂J	inactive
11	P-11-Test	Test Pumps	2023-01-01	12	Test Location	active
12	P-1012	西安水泵厂	2023-12-20	18	工厂L	active
13	P-1013	青岛水泵厂	2024-01-25	12	工厂M	active
14	P-1014	大连水泵厂	2024-02-28	24	工厂N	inactive
15	P-1015	厦门水泵厂	2024-03-05	18	工厂O	under_maintenance
16	P-1000	PumpCo	2022-01-01	24	Main Plant	active
17	P-2000	WaterTech	2022-01-01	24	Secondary Plant	active
18	P-3000	FlowMaster	2022-01-01	12	Warehouse	active
19	P-4000	PumpCo	2021-12-15	24	Main Plant	inactive
20	P-5000	AquaSystems	2022-01-01	24	Boiler Room	under_maintenance
21	P-2100	HydroTech	2023-05-10	24	Cooling System	active
22	P-2200	WarrantyMaster	2023-01-15	24	Maintenance Depot	active
23	P-2300	PumpMaster	2022-01-01	12	Plant A	active
24	P-2400	HydroTech	2022-06-15	24	Plant B	active
25	P-2500	FlowKing	2023-01-01	6	Plant C	inactive
27	P-10000	MegaPump	2023-08-01	36	Main Power Plant	active
28	P-220V	VoltMaster	2023-09-01	12	Electrical Room	active
29	P-100-50	EfficientFlow	2023-10-01	12	Cooling System	active
30	P-100-50-80	PrecisionPump	2023-11-01	12	Water Treatment	active
31	P-31-HighCurrent	CurrentTech	2023-12-01	12	Plant A	active
32	P-32-Normal	StandardPump	2023-12-01	12	Plant B	active
33	P-33-Inactive	OldTech	2023-12-01	12	Plant C	inactive
34	P-34-HighCurrent	CurrentTech	2023-12-01	12	Plant A	active
35	P-35-Normal	StandardPump	2023-12-01	12	Plant B	active
36	P-36-Inactive	OldTech	2023-12-01	12	Plant C	inactive
37	P-37-HighCurrent	CurrentTech	2024-01-01	12	Plant A	active
38	P-38-Normal	StandardPump	2024-01-01	12	Plant B	active
39	P-42-Test	TestTech	2024-05-01	12	Test Plant	active
40	P-40-Efficient	EcoPump	2024-06-01	24	Main Plant	active
41	P-41-CurrentAlert	VoltMaster	2024-06-15	12	North Plant	active
42	P-42-TestUnit	ElecTech	2024-06-25	12	Test Lab	active
43	P-43-WarrantyDemo	DuraPump	2020-01-01	24	Main Facility	active
44	P-44-Comparison	QuickFlow	2020-01-15	12	Auxiliary Site	active
45	P-45-HighMaintenance	ABC Pumps	2023-01-01	24	Building A	active
46	P-11-Standard	XYZ Pumps	2022-06-15	36	Building B	active
47	P-47-Test	Test Pumps	2023-01-01	12	Test Location	active
49	PMP-MONTHLY-1	EnergySave Inc.	2025-06-03	24	\N	active
50	PMP-220V-50	PowerFlow Tech	\N	\N	\N	active
51	PMP-HIGH-1	MegaFlow Systems	\N	\N	\N	active
52	PMP-SM-100	EcoPump Solutions	\N	\N	\N	active
53	PMP-WARR-36	WarrantyPlus Inc.	2020-01-01	36	\N	active
54	PMP-MAINT-54	MaintainPro	\N	\N	\N	active
55	PMP-ENERGY-1	EcoPower Systems	\N	\N	\N	active
56	PMP-DAILY-8H	DayLong Pumps	\N	\N	\N	active
57	PMP-MAX-1000	IndustrialPower	\N	\N	\N	active
58	PMP-OUTPUT-100	HydroDynamic	\N	\N	\N	active
59	PMP-ANNUAL-15KW	YearRound Pumps	\N	\N	\N	active
65	PMP-2021-005	WarrantyMaster	2021-01-01	24	Building E	active
100	P-100-Test	Test Pumps	2023-01-01	12	Test Location	active
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (ssage_id, pump_id, user_id, start_time, end_time, usage_hours, notes) FROM stdin;
1	1	2	2023-01-01 08:00:00	2023-01-01 12:00:00	4	正常使用
2	1	3	2023-01-02 09:00:00	2023-01-02 13:00:00	4	例行检查
3	2	4	2023-01-03 10:00:00	2023-01-03 14:00:00	4	测试运行
4	2	5	2023-01-04 11:00:00	2023-01-04 15:00:00	4	正常使用
5	3	6	2023-01-05 12:00:00	2023-01-05 16:00:00	4	例行检查
6	3	7	2023-01-06 13:00:00	2023-01-06 17:00:00	4	测试运行
7	4	8	2023-01-07 14:00:00	2023-01-07 18:00:00	4	正常使用
8	4	9	2023-01-08 15:00:00	2023-01-08 19:00:00	4	例行检查
9	5	10	2023-01-09 16:00:00	2023-01-09 20:00:00	4	测试运行
10	5	11	2023-01-10 17:00:00	2023-01-10 21:00:00	4	正常使用
11	6	12	2023-01-11 18:00:00	2023-01-11 22:00:00	4	例行检查
12	6	13	2023-01-12 19:00:00	2023-01-12 23:00:00	4	测试运行
13	7	14	2023-01-13 20:00:00	2023-01-14 00:00:00	4	正常使用
14	7	15	2023-01-14 21:00:00	2023-01-15 01:00:00	4	例行检查
15	8	2	2023-01-15 22:00:00	2023-01-16 02:00:00	4	测试运行
16	21	5	2023-06-01 08:00:00	2023-06-01 16:00:00	8	Regular operation
17	23	5	2022-01-01 08:00:00	2022-12-31 20:00:00	8760	1年使用
18	24	5	2022-06-15 08:00:00	2023-06-15 20:00:00	8760	1年使用
19	24	2	2023-06-16 08:00:00	2023-12-31 20:00:00	2000	额外使用
20	25	1	2023-01-01 08:00:00	2023-06-30 20:00:00	4000	半年使用
24	34	1	2024-01-01 08:00:00	2024-01-01 16:00:00	8	High current operation
25	35	1	2024-01-01 08:00:00	2024-01-01 16:00:00	8	Normal operation
26	34	1	2024-01-02 08:00:00	2024-01-02 16:00:00	8	Follow-up check
27	37	1	2024-02-01 08:00:00	2024-02-01 16:00:00	8	高电流运行记录
28	39	1	2024-05-10 08:00:00	2024-05-10 16:00:00	8	异常电流运行
29	40	1	2024-06-10 08:00:00	2024-06-10 16:00:00	8	高电流运行
30	41	1	2024-06-20 08:00:00	2024-06-20 18:00:00	10	高电流报警运行
31	46	\N	2023-01-01 08:00:00	2023-01-01 18:00:00	10	日常运行
32	46	\N	2023-01-02 08:00:00	2023-01-02 17:30:00	9.5	日常运行
33	49	1	2023-10-01 08:00:00	2023-10-01 18:00:00	10	月度能耗计算
100	11	\N	2023-01-01 08:00:00	2023-01-01 18:00:00	10	Test usage
101	47	\N	2023-01-01 08:00:00	2023-01-01 18:00:00	10	Test usage
200	55	1	\N	\N	1	\N
1000	100	\N	2023-01-01 08:00:00	2023-01-01 18:00:00	10	Test usage
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (user_id, username, password, email, phone, role) FROM stdin;
1	管理员1	admin123	admin1@example.com	12345678901	admin
2	操作员1	operator123	operator1@example.com	12345678902	operator
3	查看员1	viewer123	viewer1@example.com	12345678903	viewer
4	用户1	user123	user1@example.com	12345678904	operator
5	用户2	user123	user2@example.com	12345678905	operator
6	用户3	user123	user3@example.com	12345678906	operator
7	用户4	user123	user4@example.com	12345678907	operator
8	用户5	user123	user5@example.com	12345678908	operator
9	用户6	user123	user6@example.com	12345678909	operator
10	用户7	user123	user7@example.com	12345678910	operator
11	用户8	user123	user8@example.com	12345678911	operator
12	用户9	user123	user9@example.com	12345678912	operator
13	用户10	user123	user10@example.com	12345678913	operator
14	用户11	user123	user11@example.com	12345678914	operator
15	用户12	user123	user12@example.com	12345678915	operator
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
    ADD CONSTRAINT maintenance_records_pkey PRIMARY KEY (record_id);


--
-- Name: pump_specifications pump_specifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pump_specifications
    ADD CONSTRAINT pump_specifications_pkey PRIMARY KEY (spec_id);


--
-- Name: pumps pumps_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pumps
    ADD CONSTRAINT pumps_pkey PRIMARY KEY (pump_id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (ssage_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

