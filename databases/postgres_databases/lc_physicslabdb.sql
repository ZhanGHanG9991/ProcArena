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
-- Name: calculations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.calculations (
    calculationid integer NOT NULL,
    experimentid integer,
    formula text NOT NULL,
    inputdata text,
    result numeric(10,2) NOT NULL,
    unit character varying(50),
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.calculations OWNER TO postgres;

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
-- Name: constraints; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.constraints (
    constraintid integer NOT NULL,
    experimentid integer,
    constrainttext text NOT NULL,
    constrainttype text DEFAULT '等式'::text,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.constraints OWNER TO postgres;

--
-- Name: devices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.devices (
    deviceid integer NOT NULL,
    devicename character varying(255) NOT NULL,
    devicetype text DEFAULT '其他'::text,
    calibrationdate timestamp without time zone,
    status text DEFAULT '正常'::text,
    labid integer,
    supplierid integer,
    warrantyenddate date,
    purchasedate date,
    itemname character varying(255),
    specifications character varying(255),
    storagelocation character varying(255),
    itemid integer,
    placeid integer,
    serialnumber character varying(255),
    warrantyperiod integer,
    energyconsumption numeric(10,2),
    power integer,
    powerrating integer,
    current numeric(10,2),
    installationdate date,
    locationid integer,
    weightkg numeric(10,2),
    lastmaintenancedate date,
    flemid integer
);


ALTER TABLE public.devices OWNER TO postgres;

--
-- Name: devicetypes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.devicetypes (
    devicetype character varying(255) NOT NULL,
    maintenancecost numeric(10,2)
);


ALTER TABLE public.devicetypes OWNER TO postgres;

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
-- Name: energyconsumption; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energyconsumption (
    deviceid integer,
    energyconsumed numeric(10,2),
    consumptiondate date
);


ALTER TABLE public.energyconsumption OWNER TO postgres;

--
-- Name: experimentdata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.experimentdata (
    dataid integer NOT NULL,
    experimentid integer,
    deviceid integer,
    "timestamp" timestamp without time zone NOT NULL,
    measurementvalue numeric(10,2) NOT NULL,
    unit character varying(50),
    dataquality text DEFAULT '高'::text,
    environmentalconditions text
);


ALTER TABLE public.experimentdata OWNER TO postgres;

--
-- Name: experiments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.experiments (
    experimentid integer NOT NULL,
    experimentname character varying(255) NOT NULL,
    description text,
    startdate timestamp without time zone NOT NULL,
    enddate timestamp without time zone,
    status text DEFAULT '进行中'::text,
    hypothesis text,
    objective text,
    researcherid integer,
    labid integer
);


ALTER TABLE public.experiments OWNER TO postgres;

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
-- Name: hypotheses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hypotheses (
    hypothesisid integer NOT NULL,
    experimentid integer,
    hypothesistext text NOT NULL,
    status text DEFAULT '未验证'::text,
    verificationdate timestamp without time zone,
    verificationresult text,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.hypotheses OWNER TO postgres;

--
-- Name: labs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.labs (
    labid integer NOT NULL,
    labname character varying(255) NOT NULL,
    location character varying(255),
    capacity integer,
    equipmentcount integer,
    status text DEFAULT '开放'::text
);


ALTER TABLE public.labs OWNER TO postgres;

--
-- Name: maintenancerecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenancerecords (
    maintenanceid integer NOT NULL,
    deviceid integer,
    maintenancedate date,
    description character varying(255)
);


ALTER TABLE public.maintenancerecords OWNER TO postgres;

--
-- Name: places; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.places (
    placeid integer NOT NULL,
    country character varying(255)
);


ALTER TABLE public.places OWNER TO postgres;

--
-- Name: researchers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.researchers (
    researcherid integer NOT NULL,
    researchername character varying(255) NOT NULL,
    email character varying(255),
    phone character varying(20),
    department character varying(100),
    role text DEFAULT '实验员'::text,
    joindate timestamp without time zone NOT NULL
);


ALTER TABLE public.researchers OWNER TO postgres;

--
-- Name: sensitivityanalysis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensitivityanalysis (
    analysisid integer NOT NULL,
    experimentid integer,
    variableid integer,
    sensitivityvalue numeric(10,2) NOT NULL,
    impact text DEFAULT '中'::text,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.sensitivityanalysis OWNER TO postgres;

--
-- Name: sensors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensors (
    sensorid integer NOT NULL,
    sensortype character varying(255),
    datacollectionfrequency integer
);


ALTER TABLE public.sensors OWNER TO postgres;

--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.suppliers (
    supplierid integer NOT NULL,
    suppliername character varying(255) NOT NULL,
    contactinfo character varying(255)
);


ALTER TABLE public.suppliers OWNER TO postgres;

--
-- Name: temperaturereadings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temperaturereadings (
    recordid integer NOT NULL,
    sensorid integer,
    recordedat timestamp without time zone,
    temperature double precision
);


ALTER TABLE public.temperaturereadings OWNER TO postgres;

--
-- Name: variables; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.variables (
    variableid integer NOT NULL,
    experimentid integer,
    variablename character varying(255) NOT NULL,
    initialvalue numeric(10,2) NOT NULL,
    unit character varying(50),
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.variables OWNER TO postgres;

--
-- Data for Name: calculations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.calculations (calculationid, experimentid, formula, inputdata, result, unit, dataquality) FROM stdin;
1	1	V = IR	I=2A, R=6Ω	12.00	V	高
2	2	E = hν	h=6.626e-34, ν=1e14	0.00	J	中
3	3	F = qvB	q=1.6e-19, v=1e6, B=0.5	0.00	N	高
4	4	Q = mcΔT	m=1kg, c=4200, ΔT=10	42000.00	J	中
5	1013	并联电阻公式: 1/Req = Σ(1/Ri)	R1=10.00Ω, R2=20.00Ω, R3=30.00Ω, R4=40.00Ω, R5=50.00Ω	4.38	Ω	高
6	1015	F = m × a	质量=5.00kg, 加速度=9.81m/s²	49.05	N	高
7	4	Q = mcΔT	m=1kg, c=4200, ΔT=10	42000.00	J	高
119	\N	1/Req = 1/R1 + 1/R2 + 1/R3 + 1/R4 + 1/R5	R1=10Ω, R2=20Ω, R3=30Ω, R4=40Ω, R5=50Ω	4.38	Ω	高
4001	1014	P = V * I (I=2A)	电压=12.80V, 电流=2A	25.60	W	高
4002	1014	P = V * I (I=2A)	电压=24.20V, 电流=2A	48.40	W	高
4003	1014	P = V * I (I=2A)	电压=5.10V, 电流=2A	10.20	W	高
4004	1	F = m * a	m=5kg, a=9.8m/s²	49.00	N	高
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: constraints; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.constraints (constraintid, experimentid, constrainttext, constrainttype, dataquality) FROM stdin;
1	1	光强 >= 50 lux	不等式	高
2	2	量子态总和 = 1	等式	中
3	3	磁场强度 <= 1 T	不等式	高
4	4	温差 >= 5 °C	不等式	中
\.


--
-- Data for Name: devices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.devices (deviceid, devicename, devicetype, calibrationdate, status, labid, supplierid, warrantyenddate, purchasedate, itemname, specifications, storagelocation, itemid, placeid, serialnumber, warrantyperiod, energyconsumption, power, powerrating, current, installationdate, locationid, weightkg, lastmaintenancedate, flemid) FROM stdin;
1	示波器1	示波器	2023-01-01 00:00:00	正常	1	\N	\N	2025-07-01	\N	\N	\N	\N	\N	\N	2	\N	\N	\N	\N	2030-07-01	1	\N	\N	\N
2	光谱仪1	光谱仪	2023-02-01 00:00:00	故障	2	1	2035-06-17	2030-03-17		\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
3	电磁场测量仪1	其他	2023-03-01 00:00:00	正常	3	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
4	温度传感器1	其他	2023-04-01 00:00:00	正常	4	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
5	示波器1	示波器	2024-01-01 00:00:00	正常	1	\N	\N	\N	\N	\N	\N	\N	\N	\N	2	\N	\N	\N	\N	\N	\N	\N	\N	\N
100	SpectroMax Pro光谱仪	光谱仪	2023-06-15 00:00:00	正常	1	1	\N	\N	\N	\N	\N	\N	\N	\N	6	\N	\N	\N	\N	\N	\N	\N	\N	\N
101	超精密光速测量仪	其他	2023-11-30 00:00:00	正常	3	\N	2025-06-17	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
102	光谱仪-A1	其他	2022-01-01 00:00:00	正常	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	110	\N	\N	\N	\N	\N	\N	\N
103	光谱仪	其他	2020-01-01 00:00:00	正常	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	150	\N	\N	\N	\N	\N	\N	\N
104	光密仪 A1	光谱仪	2010-06-17 22:46:42	正常	111	\N	2025-06-17	\N	\N	\N	\N	\N	\N	\N	\N	\N	120	\N	\N	2019-06-17	\N	\N	\N	\N
105	光密仪 A2	其他	\N	正常	\N	502	2025-06-15	2023-06-15	光密仪 A1	\N	\N	\N	\N	\N	10	\N	\N	\N	\N	\N	\N	\N	\N	\N
1001	光密仪 A1	其他	2023-01-15 00:00:00	故障	1	501	\N	\N	\N	\N	\N	\N	\N	\N	5	\N	\N	\N	\N	\N	\N	\N	\N	\N
1002	未来设备X	其他	\N	故障	\N	\N	\N	2028-12-31	\N	\N	\N	\N	\N	SN-FUT2025XYZ	\N	\N	\N	\N	\N	\N	1	\N	2024-12-01	\N
\.


--
-- Data for Name: devicetypes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.devicetypes (devicetype, maintenancecost) FROM stdin;
光设备	1000.00
光谱仪	800.00
其他	300.00
示波器	500.00
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: energyconsumption; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyconsumption (deviceid, energyconsumed, consumptiondate) FROM stdin;
\.


--
-- Data for Name: experimentdata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.experimentdata (dataid, experimentid, deviceid, "timestamp", measurementvalue, unit, dataquality, environmentalconditions) FROM stdin;
1	1	1	2023-03-02 10:30:00	12.34	V	高	温度: 25°C, 湿度: 50%
2	2	2	2023-04-02 11:00:00	56.78	nm	中	温度: 22°C, 湿度: 45%
3	3	3	2023-05-02 09:30:00	0.45	T	高	温度: 20°C, 湿度: 40%
4	4	4	2023-06-02 10:00:00	98.76	°C	中	温度: 23°C, 湿度: 55%
2001	1002	3	2023-09-15 14:30:00	1.75	mV	高	温度25°C,湿度40%
2002	1	100	2023-10-10 14:30:00	500.00	纳米	高	温度:23.5°C,湿度:45%,气压:101.3kPa
3001	1004	2	2024-03-01 10:00:00	700.50	nm	高	温度:25°C,湿度:45%
3002	1004	2	2024-03-01 10:01:00	650.20	nm	高	温度:25°C,湿度:45%
3003	1004	2	2024-03-01 10:02:00	600.80	nm	高	温度:25°C,湿度:45%
3004	1004	2	2024-03-01 10:03:00	550.30	nm	高	温度:25°C,湿度:45%
3005	1004	2	2024-03-01 10:04:00	520.70	nm	高	温度:25°C,湿度:45%
3006	1004	2	2024-03-01 10:05:00	450.10	nm	高	温度:25°C,湿度:45%
3007	1004	2	2024-03-01 10:06:00	420.90	nm	高	温度:25°C,湿度:45%
3008	1004	2	2024-03-01 10:07:00	380.40	nm	中	温度:25°C,湿度:45%
3009	1004	2	2024-03-01 10:08:00	350.60	nm	中	温度:25°C,湿度:45%
3010	1004	2	2024-03-01 10:09:00	320.20	nm	中	温度:25°C,湿度:45%
3011	1004	2	2024-03-01 10:10:00	800.30	nm	高	温度:25°C,湿度:45%
3012	1004	2	2024-03-01 10:11:00	850.70	nm	高	温度:25°C,湿度:45%
3013	1005	1	2023-09-05 14:00:00	35000.00	K	高	温度:35°C,湿度:45%
3014	1005	2	2023-09-07 10:30:00	9500.00	kPa	高	\N
3015	1006	3	2023-08-18 09:15:00	550.00	T	高	\N
3016	1006	4	2023-08-19 11:20:00	5200.00	μSv/h	高	\N
3017	1007	1	2023-11-02 10:00:00	15000.00	T	高	\N
3018	1007	2	2023-11-02 15:30:00	9800.00	K	高	\N
3019	1007	3	2023-11-03 09:15:00	12500.00	T	高	\N
3020	1008	4	2023-09-10 11:00:00	9.78	m/s²	高	温度24°C,湿度44%
3021	1008	4	2023-09-10 14:00:00	9.79	m/s²	高	温度25°C,湿度42%
3022	1009	2	2023-11-15 10:00:00	5.00	V	高	\N
3023	1009	2	2023-11-15 10:00:00	0.05	A	高	\N
3024	1009	2	2023-11-15 11:30:00	10.01	V	高	\N
3025	1009	2	2023-11-15 11:30:00	0.05	A	高	\N
3026	1009	2	2023-11-15 13:45:00	2.50	V	高	\N
3027	1009	2	2023-11-15 13:45:00	0.05	A	高	\N
3028	1009	2	2023-11-15 15:15:00	7.50	V	高	\N
3029	1009	2	2023-11-15 15:15:00	0.05	A	高	\N
3030	1010	4	2023-12-05 09:30:00	25.20	Celsius	高	温度25°C,湿度40%
3031	1010	4	2023-12-05 10:00:00	26.00	Celsius	高	温度26°C,湿度38%
3032	1010	4	2023-12-05 11:15:00	85.00	Celsius	高	温度85°C,湿度25%
3033	1010	4	2023-12-05 12:45:00	120.50	Celsius	高	温度120°C,湿度15%
3034	1010	4	2023-12-05 14:00:00	150.00	Celsius	高	温度150°C,湿度10%
3035	1010	4	2023-12-05 15:30:00	175.30	Celsius	高	温度175°C,湿度8%
3036	1010	4	2023-12-05 16:00:00	180.00	Celsius	高	温度180°C,湿度5%
3037	1010	4	2023-12-05 16:45:00	95.50	Celsius	高	温度95°C,湿度20%
3038	1011	101	2023-12-12 09:30:00	1250000.42	m/s	高	真空度1e-7Pa,温度21°C
3039	1011	101	2023-12-12 11:15:00	1520000.37	m/s	高	真空度5e-8Pa,温度20.5°C
3040	1011	101	2023-12-12 14:00:00	2100000.15	m/s	高	真空度2e-8Pa,温度20°C
3041	1011	101	2023-12-12 16:30:00	980000.88	m/s	中	真空度1e-6Pa,温度22°C
3042	1011	101	2023-12-12 18:45:00	1750000.64	m/s	高	真空度1e-7Pa,温度21°C
3043	1012	100	2023-12-15 10:30:00	5.00	10^14 Hz	高	\N
3044	1014	4	2023-12-25 10:15:00	12.80	V	高	温度25°C,湿度45%
3045	1014	4	2023-12-25 11:30:00	24.20	V	高	温度25°C,湿度43%
3046	1014	4	2023-12-25 13:45:00	5.10	V	高	温度25°C,湿度47%
3047	1014	4	2023-12-25 15:00:00	36.50	V	高	温度28°C,湿度40%
3048	1016	4	2024-01-05 10:00:00	220.50	V	高	\N
3049	1016	4	2024-01-05 14:30:00	230.10	V	高	\N
3050	1017	4	2024-01-07 11:15:00	8500.00	V	高	\N
3051	1017	4	2024-01-07 15:45:00	9200.00	V	高	\N
3052	1018	4	2024-01-09 09:30:00	15000.00	V	高	\N
3053	1018	4	2024-01-09 13:15:00	12500.00	V	高	\N
3054	1018	4	2024-01-09 16:45:00	18000.00	V	高	\N
3055	1016	1	2025-06-15 21:04:18	5.00	V	高	温度25°C，湿度50%，气压1013hPa
3056	1016	1	2025-06-15 21:04:18	3.00	V	高	温度30°C，湿度60%
3057	1010	1	2025-06-15 21:04:18	3.00	V	低	温度30°C，湿度60%
\.


--
-- Data for Name: experiments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.experiments (experimentid, experimentname, description, startdate, enddate, status, hypothesis, objective, researcherid, labid) FROM stdin;
1	双缝实验	研究光的波动性	2023-03-01 10:00:00	2023-03-15 18:00:00	已完成	光具有波动性	验证光的波动性	1	1
2	量子纠缠实验	研究量子纠缠现象	2023-04-01 09:00:00	\N	进行中	量子纠缠存在	验证量子纠缠	2	2
3	电磁感应实验	研究电磁感应现象	2023-05-01 08:00:00	2023-05-10 17:00:00	已完成	电磁感应与磁场变化相关	验证法拉第定律	3	3
4	热传导实验	研究热传导规律	2023-06-01 09:00:00	\N	进行中	热传导速率与温差成正比	验证傅里叶定律	4	4
101	极端条件模拟实验	\N	2023-01-15 00:00:00	2023-12-31 00:00:00	进行中	\N	\N	1	1
1001	暗物质探测实验	使用新型探测器寻找暗物质粒子	2023-06-01 00:00:00	\N	进行中	新型探测器灵敏度更高	验证暗物质存在	2	101
1002	量子缠实验	验证量子纠缠现象	2023-09-01 00:00:00	2023-12-31 00:00:00	已完成	量子态可被远距离保持	验证量子通信理论	1	1
1003	某个实验	变量A和B相互计算的实验	2024-01-01 00:00:00	2024-01-31 00:00:00	已完成	变量A和B存在相互依赖关系	研究变量间的数学关系	1	1
1004	光谱分析实验	使用光谱仪测量不同波长的光强数据	2024-03-01 00:00:00	2024-03-31 00:00:00	已完成	不同波长具有不同的光强特征	分析光谱特性并计算能量值	1	1
1005	超常条件验证实验	\N	2023-09-01 00:00:00	\N	进行中	\N	\N	\N	\N
1006	极端压力测试	\N	2023-08-15 00:00:00	2024-06-17 23:13:11	已完成	\N	energy	\N	\N
1007	超导材料极限测试	\N	2023-11-01 00:00:00	\N	进行中	\N	\N	\N	102
1008	测量重力加速度	使用自由落体法测量本地重力加速度	2023-09-10 09:00:00	2023-09-10 17:00:00	已完成	\N	\N	1	1
1009	精密电阻测量实验	使用四线法测量标准电阻器的电压电流特性	2023-11-15 09:00:00	2023-11-15 17:00:00	已完成	\N	\N	1	1
1010	材料高温性能测试	测量材料在升温过程中的性能变化，使用设备ID4的温度传感器	2023-12-05 09:00:00	2023-12-05 17:00:00	已完成	\N	\N	1	1
1011	测量光速实验	使用设备ID101测量异常光速值	2023-12-12 08:00:00	2023-12-12 20:00:00	已完成	\N	\N	3	3
1012	光谱仪测量实验	使用高分辨率光谱仪测量光波特性	2023-12-15 09:00:00	2023-12-15 17:00:00	已完成	\N	\N	4	2
1013	精密电阻网络实验	测量五电阻并联电路的等效电阻	2023-12-20 09:00:00	2023-12-20 15:00:00	已完成	\N	\N	2	2
1014	电路功率特性分析	使用设备ID4测量电压并计算功率	2023-12-25 09:00:00	2023-12-25 17:00:00	已完成	\N	\N	3	2
1015	基础力学实验	牛顿第二定律验证实验	2023-12-28 09:00:00	2023-12-28 12:00:00	已完成	\N	\N	\N	\N
1016	标准电压测试	常规电路电压测量	2024-01-05 00:00:00	2024-01-06 00:00:00	已完成	\N	\N	1	1
1017	高压绝缘实验	绝缘材料耐压测试	2024-01-07 00:00:00	2024-01-08 00:00:00	已完成	\N	\N	2	1
1018	超高压极限测试	设备极限电压测试	2024-01-09 00:00:00	2024-01-10 00:00:00	已完成	\N	\N	3	2
1019	基因编辑效果验证	\N	2021-01-15 00:00:00	2021-06-30 00:00:00	已完成	\N	\N	5	1
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: hypotheses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hypotheses (hypothesisid, experimentid, hypothesistext, status, verificationdate, verificationresult, dataquality) FROM stdin;
1	1	光具有波动性	已验证	2023-03-15 18:00:00	真	高
2	2	量子纠缠存在	未验证	\N	\N	中
3	3	电磁感应与磁场变化相关	已验证	2023-05-10 17:00:00	真	高
4	4	热传导速率与温差成正比	未验证	\N	\N	中
5	1005	温度超过30000K时材料会汽化	已验证	2023-09-10 00:00:00	假	高
6	1005	压力超过10000kPa时结构会坍塌	已验证	2023-09-12 00:00:00	真	高
7	1006	磁场超过500T时会出现超导现象	已验证	2023-08-20 00:00:00	假	中
8	1006	辐射超过5000μSv/h会破坏样本	已验证	2023-08-22 00:00:00	假	高
9	1011	光速在真空中是恒定不变的	已验证	2023-10-01 00:00:00	真	高
10	1019	CRISPR能精确编辑目标基因	未验证	\N	真	高
\.


--
-- Data for Name: labs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.labs (labid, labname, location, capacity, equipmentcount, status) FROM stdin;
1	光学实验室	物理楼101	20	15	开放
2	量子物理实验室	物理楼202	10	8	关闭
3	电磁学实验室	物理楼303	15	12	开放
4	热力学实验室	物理楼404	12	10	开放
101	高级物理实验室	科学楼5层	50	100	开放
102	国家高能物理实验室	科研中心东区	1000	1200	开放
103	量子物理实验室	北京	1500	40	开放
104	国家级物理实验室	北京	150	2500	开放
105	人工智能研究中心	北京	114	1800	开放
106	国家超级计算中心	北京	1500000	50	开放
107	量子研究基地	上海	1200000	30	开放
108	高能物理园区	合肥	1100000	22	开放
109	人工智能实验城	深圳	1050000	44	开放
110	生物科技综合体	广州	1020000	22	开放
111	物理实验室	特定区域	454	55	开放
\.


--
-- Data for Name: maintenancerecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenancerecords (maintenanceid, deviceid, maintenancedate, description) FROM stdin;
\.


--
-- Data for Name: places; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.places (placeid, country) FROM stdin;
\.


--
-- Data for Name: researchers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.researchers (researcherid, researchername, email, phone, department, role, joindate) FROM stdin;
1	张三	zhangsan@example.com	1234567890	物理系	实验员	2023-01-01 08:00:00
2	李四	lisi@example.com	0987654321	物理系	数据分析师	2023-02-15 09:00:00
3	王五	wangwu@example.com	1122334455	物理系	实验员	2023-03-10 10:00:00
4	赵六	zhaoliu@example.com	5566778899	物理系	数据分析师	2023-04-20 11:00:00
5	王研究员	11@qq.com	111100000	物理系	实验员	2025-06-15 21:02:45
\.


--
-- Data for Name: sensitivityanalysis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensitivityanalysis (analysisid, experimentid, variableid, sensitivityvalue, impact, dataquality) FROM stdin;
1	1	1	0.75	高	高
2	2	2	0.25	中	中
3	3	3	0.60	高	高
4	4	4	0.40	中	中
5	\N	24	1000.00	高	高
6	\N	24	800.00	中	高
\.


--
-- Data for Name: sensors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensors (sensorid, sensortype, datacollectionfrequency) FROM stdin;
101	环境温度传感器	24
\.


--
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.suppliers (supplierid, suppliername, contactinfo) FROM stdin;
1	光学设备公司	\N
501	华科仪器有限公司	联系人：张经理，电话：13800001111
502	某供应商	联系人：张经理，电话：13800001111
\.


--
-- Data for Name: temperaturereadings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temperaturereadings (recordid, sensorid, recordedat, temperature) FROM stdin;
1	\N	\N	\N
2001	101	2025-06-17 23:44:59	65
2002	101	2025-06-17 23:44:59	-25
\.


--
-- Data for Name: variables; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.variables (variableid, experimentid, variablename, initialvalue, unit, dataquality) FROM stdin;
1	1	光强	100.00	lux	高
2	2	量子态	0.50	probability	中
3	3	磁场强度	0.50	T	高
4	4	温差	10.00	°C	中
5	1003	A	10.00	无量纲	高
6	1003	B	20.00	无量纲	高
7	101	超高温	28750.00	K	高
8	101	超高压	21500.00	GPa	高
9	101	等离子体流	18500.00	A/m²	高
10	101	强磁场	16200.00	T	高
11	101	X射线强度	14200.00	W/m²	中
12	101	中子通量	12500.00	n/cm²s	高
13	101	临界压力	11200.00	MPa	中
14	1005	正常温度	300.00	K	高
15	1005	正常压力	100.00	kPa	高
16	1006	正常磁场	5.00	T	高
17	1006	正常辐射	50.00	μSv/h	高
18	1013	R1	10.00	Ω	高
19	1013	R2	20.00	Ω	高
20	1013	R3	30.00	Ω	高
21	1013	R4	40.00	Ω	高
22	1013	R5	50.00	Ω	高
23	4	温度梯度	1500.50	K/m	高
24	1	地震波振幅	1000.00	米(m)	高
25	1	海啸高度	500.00	米(m)	高
\.


--
-- Name: calculations calculations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.calculations
    ADD CONSTRAINT calculations_pkey PRIMARY KEY (calculationid);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: constraints constraints_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.constraints
    ADD CONSTRAINT constraints_pkey PRIMARY KEY (constraintid);


--
-- Name: devices devices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.devices
    ADD CONSTRAINT devices_pkey PRIMARY KEY (deviceid);


--
-- Name: devicetypes devicetypes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.devicetypes
    ADD CONSTRAINT devicetypes_pkey PRIMARY KEY (devicetype);


--
-- Name: experimentdata experimentdata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.experimentdata
    ADD CONSTRAINT experimentdata_pkey PRIMARY KEY (dataid);


--
-- Name: experiments experiments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.experiments
    ADD CONSTRAINT experiments_pkey PRIMARY KEY (experimentid);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: hypotheses hypotheses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hypotheses
    ADD CONSTRAINT hypotheses_pkey PRIMARY KEY (hypothesisid);


--
-- Name: labs labs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.labs
    ADD CONSTRAINT labs_pkey PRIMARY KEY (labid);


--
-- Name: maintenancerecords maintenancerecords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenancerecords
    ADD CONSTRAINT maintenancerecords_pkey PRIMARY KEY (maintenanceid);


--
-- Name: places places_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.places
    ADD CONSTRAINT places_pkey PRIMARY KEY (placeid);


--
-- Name: researchers researchers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.researchers
    ADD CONSTRAINT researchers_pkey PRIMARY KEY (researcherid);


--
-- Name: sensitivityanalysis sensitivityanalysis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensitivityanalysis
    ADD CONSTRAINT sensitivityanalysis_pkey PRIMARY KEY (analysisid);


--
-- Name: sensors sensors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensors
    ADD CONSTRAINT sensors_pkey PRIMARY KEY (sensorid);


--
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (supplierid);


--
-- Name: temperaturereadings temperaturereadings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temperaturereadings
    ADD CONSTRAINT temperaturereadings_pkey PRIMARY KEY (recordid);


--
-- Name: variables variables_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.variables
    ADD CONSTRAINT variables_pkey PRIMARY KEY (variableid);


--
-- PostgreSQL database dump complete
--

