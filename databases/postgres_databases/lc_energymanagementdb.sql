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
-- Name: energyconsumption; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energyconsumption (
    consumptionid integer NOT NULL,
    deviceid integer,
    "timestamp" timestamp without time zone NOT NULL,
    energyconsumed numeric(10,2) NOT NULL,
    powerusage numeric(10,2) NOT NULL,
    voltage numeric(10,2),
    current numeric(10,2),
    temperature numeric(5,2),
    humidity numeric(5,2),
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.energyconsumption OWNER TO postgres;

--
-- Name: deviceconsumption; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.deviceconsumption AS
 SELECT ec.deviceid AS "特定设备的id",
    sum(ec.energyconsumed) AS totalenergyconsumed,
    avg(ec.powerusage) AS avgpowerusage,
    avg(ec.voltage) AS avgvoltage,
    avg(ec.current) AS avgcurrent
   FROM public.energyconsumption ec
  WHERE ((ec."timestamp" >= '2023-01-01 00:00:00'::timestamp without time zone) AND (ec."timestamp" <= '2023-12-31 23:59:59'::timestamp without time zone))
  GROUP BY ec.deviceid;


ALTER TABLE public.deviceconsumption OWNER TO postgres;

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
-- Name: energyaudits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energyaudits (
    auditid integer NOT NULL,
    deviceid integer,
    auditdate timestamp without time zone NOT NULL,
    auditorname character varying(255),
    auditresult text NOT NULL,
    recommendations text,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.energyaudits OWNER TO postgres;

--
-- Name: energydevices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energydevices (
    deviceid integer NOT NULL,
    devicename character varying(255) NOT NULL,
    devicetype text NOT NULL,
    powerrating numeric(10,2) NOT NULL,
    efficiency numeric(5,2) NOT NULL,
    installationdate timestamp without time zone NOT NULL,
    status text DEFAULT '运行中'::text,
    location character varying(255),
    manufacturerid integer,
    lastmaintenancedate timestamp without time zone,
    nextmaintenancedate timestamp without time zone,
    humidity double precision,
    voltage numeric(10,2),
    current numeric(10,2)
);


ALTER TABLE public.energydevices OWNER TO postgres;

--
-- Name: energyefficiency; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energyefficiency (
    efficiencyid integer NOT NULL,
    deviceid integer,
    "timestamp" timestamp without time zone NOT NULL,
    efficiency numeric(5,2) NOT NULL,
    energysaved numeric(10,2) NOT NULL,
    costsavings numeric(10,2) NOT NULL,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.energyefficiency OWNER TO postgres;

--
-- Name: energyforecasts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energyforecasts (
    forecastid integer NOT NULL,
    deviceid integer,
    "timestamp" timestamp without time zone NOT NULL,
    forecasttype text NOT NULL,
    forecastvalue numeric(10,2) NOT NULL,
    confidencelevel numeric(5,2) NOT NULL,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.energyforecasts OWNER TO postgres;

--
-- Name: energypolicies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energypolicies (
    policyid integer NOT NULL,
    policyname character varying(255) NOT NULL,
    description text,
    effectivedate timestamp without time zone NOT NULL,
    expirydate timestamp without time zone,
    targetefficiency numeric(5,2) NOT NULL,
    targetcarbonfootprint numeric(10,2) NOT NULL,
    status text DEFAULT '启用'::text
);


ALTER TABLE public.energypolicies OWNER TO postgres;

--
-- Name: environmentalimpact; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.environmentalimpact (
    impactid integer NOT NULL,
    deviceid integer,
    "timestamp" timestamp without time zone NOT NULL,
    carbonfootprint numeric(10,2) NOT NULL,
    energysource text NOT NULL,
    pollutionlevel numeric(10,2),
    waterusage numeric(10,2),
    landusage numeric(10,2),
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.environmentalimpact OWNER TO postgres;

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
    deviceid integer,
    hypothesistext text NOT NULL,
    status text DEFAULT '未验证'::text,
    verificationdate timestamp without time zone,
    verificationresult text,
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.hypotheses OWNER TO postgres;

--
-- Name: maintenancerecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenancerecords (
    maintenanceid integer NOT NULL,
    deviceid integer,
    maintenancedate timestamp without time zone NOT NULL,
    maintenancetype text NOT NULL,
    technicianname character varying(255),
    techniciancontact character varying(20),
    cost numeric(10,2) NOT NULL,
    partsreplaced text,
    maintenancedescription text,
    nextmaintenancedate timestamp without time zone
);


ALTER TABLE public.maintenancerecords OWNER TO postgres;

--
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturerid integer NOT NULL,
    manufacturername character varying(255) NOT NULL,
    contactperson character varying(255),
    contactemail character varying(255),
    contactphone character varying(20),
    address character varying(255),
    city character varying(100),
    country character varying(100),
    website character varying(255),
    revenue numeric(15,2),
    profit numeric(15,2)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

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
-- Data for Name: energyaudits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyaudits (auditid, deviceid, auditdate, auditorname, auditresult, recommendations, dataquality) FROM stdin;
1	1	2023-10-01 08:00:00	David Auditor	合规	继续保持高效运行	高
2	2	2023-10-01 09:00:00	Eva Inspector	合规	定期检查叶片	中
3	3	2023-10-01 10:00:00	Frank Analyst	不合规	减少碳排放	低
\.


--
-- Data for Name: energyconsumption; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyconsumption (consumptionid, deviceid, "timestamp", energyconsumed, powerusage, voltage, current, temperature, humidity, dataquality) FROM stdin;
1	1	2023-10-01 08:00:00	50.00	100.00	220.00	0.50	25.00	50.00	高
2	2	2023-10-01 09:00:00	200.00	500.00	380.00	1.30	20.00	60.00	中
3	3	2023-10-01 10:00:00	500.00	1000.00	400.00	2.50	30.00	40.00	低
4	1	2023-10-28 08:00:00	6000.00	600.00	220.00	0.50	60.00	10.00	高
2001	1001	2024-01-10 08:00:00	15.50	300.00	220.00	1.50	25.00	60.00	高
2002	1001	2025-02-15 09:00:00	12.30	300.00	220.00	1.50	26.00	55.00	高
2003	1001	2025-03-20 10:00:00	10.20	300.00	220.00	1.50	27.00	50.00	高
2004	1	2023-03-15 08:00:00	100.00	200.00	220.00	0.90	25.00	50.00	高
2005	1	2023-06-20 09:00:00	150.00	250.00	220.00	1.00	26.00	55.00	高
2006	2	2023-05-10 10:00:00	300.00	400.00	380.00	1.20	24.00	60.00	中
2007	2	2023-09-12 11:00:00	350.00	450.00	380.00	1.30	23.00	58.00	中
2008	3	2023-02-05 07:00:00	500.00	600.00	400.00	2.00	30.00	40.00	低
2009	3	2023-11-25 13:00:00	550.00	650.00	400.00	2.10	29.00	42.00	低
2010	1001	2023-07-18 14:00:00	200.00	300.00	220.00	1.50	28.00	50.00	高
2011	1001	2023-12-05 15:00:00	220.00	320.00	220.00	1.60	27.00	52.00	高
2012	1	2023-05-01 08:00:00	120.00	220.00	220.00	1.00	25.00	50.00	高
2013	1	2023-08-01 09:00:00	130.00	230.00	220.00	1.10	26.00	52.00	高
2014	2	2023-06-15 10:00:00	300.00	400.00	380.00	1.20	24.00	55.00	中
2015	2	2023-09-10 11:00:00	320.00	420.00	380.00	1.30	23.00	53.00	中
2016	3	2023-04-20 12:00:00	500.00	600.00	400.00	2.00	30.00	40.00	低
2017	3	2023-12-10 13:00:00	520.00	620.00	400.00	2.10	29.00	42.00	低
2018	1	2023-05-15 10:00:00	100.00	500.00	220.00	2.27	25.00	50.00	高
2019	11	2023-06-01 08:00:00	100.00	500.00	220.00	2.50	25.00	50.00	高
2020	11	2023-06-01 10:00:00	200.00	600.00	220.00	2.70	26.00	55.00	高
2021	2	2025-03-01 10:00:00	500.00	600.00	380.00	1.30	22.00	55.00	高
2022	2	2025-05-01 11:00:00	300.00	550.00	380.00	1.20	23.00	60.00	高
2023	200	2025-05-01 10:00:00	300.00	500.00	220.00	2.50	25.00	50.00	高
2024	201	2025-05-01 11:00:00	500.00	600.00	220.00	2.70	26.00	55.00	高
2025	201	2025-05-02 11:00:00	400.00	600.00	220.00	2.70	26.00	55.00	高
2026	1	2025-03-01 10:00:00	100.00	500.00	220.00	2.50	25.00	50.00	高
2027	1	2025-05-01 11:00:00	200.00	600.00	220.00	2.70	26.00	55.00	高
2028	1	2025-03-01 10:00:00	100.00	500.00	220.00	2.50	25.00	50.00	高
2029	1	2025-05-01 11:00:00	200.00	600.00	220.00	2.70	26.00	55.00	高
2030	123	2023-06-01 10:00:00	300.00	500.00	220.00	2.50	25.00	50.00	高
2031	123	2023-08-01 11:00:00	400.00	600.00	220.00	2.70	26.00	55.00	高
2032	123	2023-06-01 10:00:00	300.00	500.00	220.00	2.50	25.00	50.00	高
2033	123	2023-08-01 11:00:00	400.00	600.00	220.00	2.70	26.00	55.00	高
2034	1	2023-01-05 08:00:00	50.00	100.00	220.00	0.50	20.00	40.00	高
2035	1	2023-01-25 18:00:00	100.00	150.00	220.00	0.60	22.00	45.00	高
2036	10	2022-06-01 10:00:00	100.00	300.00	380.00	1.30	25.00	50.00	高
2037	10	2022-12-15 14:00:00	150.00	400.00	380.00	1.50	26.00	55.00	高
2038	401	2025-06-25 10:00:00	5000.00	15000.00	400.00	40.00	30.00	60.00	高
\.


--
-- Data for Name: energydevices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energydevices (deviceid, devicename, devicetype, powerrating, efficiency, installationdate, status, location, manufacturerid, lastmaintenancedate, nextmaintenancedate, humidity, voltage, current) FROM stdin;
1	Solar Panel 1	太阳能	100.00	95.00	2023-01-15 10:00:00	运行中	Sun City, USA	1	2023-06-15 14:00:00	2023-12-15 14:00:00	\N	\N	\N
2	Wind Turbine 1	风能	500.00	90.00	2023-02-20 11:00:00	运行中	Wind Town, Canada	2	2023-07-20 15:00:00	2024-01-20 15:00:00	\N	\N	\N
3	Gas Generator 1	化石燃料	1000.00	85.00	2023-03-10 12:00:00	维修中	Energy City, UK	3	2023-08-10 16:00:00	2024-02-10 16:00:00	10	100.00	20.00
6	TestDevice6	风能	1000.00	85.00	2025-01-01 00:00:00	运行中	测试地点	1	\N	\N	\N	\N	\N
10	TestWindTurbine	风能	500.00	90.00	2021-12-01 00:00:00	运行中	测试地点	1	\N	\N	\N	\N	\N
11	ExtremeDeviceX	化石燃料	1000.00	80.00	2023-01-01 00:00:00	运行中	Test Location	1	\N	\N	\N	\N	\N
20	太阳能板	太阳能	500.00	90.00	2022-01-01 00:00:00	运行中	示例位置	1	\N	\N	\N	\N	\N
30	1	风能	1000.00	85.00	2022-01-01 00:00:00	运行中	测试场	1	\N	\N	\N	\N	\N
100	TestDeviceLow	太阳能	100.00	80.00	2024-01-01 00:00:00	运行中	Test Location	10	\N	\N	\N	\N	\N
101	TestDeviceHigh	太阳能	100.00	95.00	2024-01-01 00:00:00	运行中	Test Location	10	\N	\N	\N	\N	\N
123	TestDevice123	风能	1000000.00	85.00	2023-01-01 00:00:00	运行中	Test Site	1	\N	\N	\N	\N	\N
200	某制造商设备A	风能	500.00	90.00	2024-01-01 00:00:00	运行中	示例地点	20	\N	\N	\N	\N	\N
201	某制造商设备B	风能	600.00	85.00	2024-01-01 00:00:00	运行中	示例地点	20	\N	\N	\N	\N	\N
300	某制造商设备X	风能	500.00	88.00	2024-01-01 00:00:00	运行中	测试地点	30	\N	\N	\N	\N	\N
301	某制造商设备Y	风能	600.00	85.00	2024-01-01 00:00:00	运行中	测试地点	30	\N	\N	\N	\N	\N
401	FutureDeviceA	风能	2000.00	92.00	2024-05-01 00:00:00	运行中	测试基地A	888	\N	\N	\N	\N	\N
402	FutureDeviceB	太阳能	1800.00	90.00	2024-06-01 00:00:00	运行中	测试基地B	888	\N	\N	\N	\N	\N
403	FutureDeviceC	风能	2200.00	93.00	2024-07-01 00:00:00	运行中	测试基地C	888	\N	\N	\N	\N	\N
1001	Solar Panel A	太阳能	300.00	0.92	2022-01-15 00:00:00	运行中	屋顶A区	3	\N	\N	\N	\N	\N
12345	TestExtremeDevice	化石燃料	1000000.00	50.00	2023-01-01 00:00:00	运行中	Test Location	1	\N	\N	\N	\N	\N
\.


--
-- Data for Name: energyefficiency; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyefficiency (efficiencyid, deviceid, "timestamp", efficiency, energysaved, costsavings, dataquality) FROM stdin;
1	1	2023-10-01 08:00:00	95.00	5.00	50.00	高
2	2	2023-10-01 09:00:00	90.00	50.00	500.00	中
3	3	2023-10-01 10:00:00	85.00	150.00	1500.00	低
11	1	2025-01-10 08:00:00	95.00	60.00	600.00	高
12	2	2025-03-15 09:00:00	90.00	50.00	500.00	中
13	3	2025-05-20 10:00:00	85.00	75.00	750.00	低
14	123	2025-06-01 10:00:00	90.00	100.00	1000.00	高
\.


--
-- Data for Name: energyforecasts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyforecasts (forecastid, deviceid, "timestamp", forecasttype, forecastvalue, confidencelevel, dataquality) FROM stdin;
1	1	2023-10-01 08:00:00	能耗预测	55.00	95.00	高
2	2	2023-10-01 09:00:00	发电量预测	550.00	90.00	中
3	3	2023-10-01 10:00:00	能耗预测	600.00	85.00	低
4	2	2023-10-01 08:00:00	能耗预测	56.00	99.00	高
\.


--
-- Data for Name: energypolicies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energypolicies (policyid, policyname, description, effectivedate, expirydate, targetefficiency, targetcarbonfootprint, status) FROM stdin;
1	绿色能源政策	提高可再生能源使用比例	2023-01-01 00:00:00	2025-12-31 23:59:59	95.00	0.00	启用
2	碳排放限制政策	限制化石燃料的碳排放	2023-01-01 00:00:00	2025-12-31 23:59:59	85.00	100.00	启用
\.


--
-- Data for Name: environmentalimpact; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.environmentalimpact (impactid, deviceid, "timestamp", carbonfootprint, energysource, pollutionlevel, waterusage, landusage, dataquality) FROM stdin;
1	1	2023-10-01 08:00:00	0.00	太阳能	0.00	0.00	10.00	高
2	2	2023-10-01 09:00:00	0.00	风能	0.00	0.00	50.00	中
3	3	2023-10-01 10:00:00	200.00	化石燃料	50.00	10.00	100.00	低
4	1	2023-10-01 08:00:00	10000.00	太阳能	60.00	0.00	10.00	高
5	123	2023-06-01 10:00:00	8500000.00	风能	50.00	1000.00	500.00	高
6	123	2023-08-01 12:00:00	9000000.00	风能	55.00	1100.00	550.00	高
7	123	2023-06-01 10:00:00	0.85	风能	10.00	5.00	2.00	高
8	123	2025-06-01 10:00:00	0.85	风能	10.00	5.00	2.00	高
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: hypotheses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hypotheses (hypothesisid, deviceid, hypothesistext, status, verificationdate, verificationresult, dataquality) FROM stdin;
1	1	提高太阳能板效率可减少碳排放	已验证	2023-10-05 12:00:00	真	高
2	2	增加风力发电机的叶片数量可提高发电量	未验证	\N	\N	中
3	3	使用更高效的化石燃料发电机可降低碳排放	已验证	2023-10-10 14:00:00	假	低
4	\N	假设风力发电机的叶片半径增加到1000米，风速为50米/秒，输出功率将极大增加。然而，这种极端情况可能导致叶片材料无法承受巨大的风压，发电机过热，甚至结构崩溃。	未验证	\N	\N	高
\.


--
-- Data for Name: maintenancerecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenancerecords (maintenanceid, deviceid, maintenancedate, maintenancetype, technicianname, techniciancontact, cost, partsreplaced, maintenancedescription, nextmaintenancedate) FROM stdin;
1	1	2023-06-15 14:00:00	定期维护	Bob Builder	+1234567890	499.00	太阳能板	清洁太阳能板	2023-12-15 14:00:00
2	2	2023-07-20 15:00:00	定期维护	Alice Engineer	+0987654321	1000.00	叶片	检查叶片	2024-01-20 15:00:00
3	3	2023-08-10 16:00:00	紧急维修	Charlie Mechanic	+1122334455	2000.00	发电机	修复发电机	2024-02-10 16:00:00
4	3	2023-08-10 16:00:00	紧急维修	Charlie Mechanic	+1122334489	10000.00	发电机	修复发电机	2024-02-10 16:00:00
5	3	2019-08-10 16:00:00	紧急维修	Charlie Mechanic	+1122334489	10000.00	发电机	修复发电机	2019-01-10 16:00:00
7	300	2025-05-01 10:00:00	定期维护	技师A	+1111111111	500.00	部件A	检查与维护	2025-11-01 10:00:00
8	301	2025-05-02 11:00:00	定期维护	技师B	+2222222222	1500.00	部件B	检查与维护	2025-11-02 11:00:00
9	401	2025-06-20 09:00:00	定期维护	Alice Tech	+1234567890	2000.00	高压部件	更换高压部件	2025-12-20 09:00:00
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturerid, manufacturername, contactperson, contactemail, contactphone, address, city, country, website, revenue, profit) FROM stdin;
1	SolarTech	John Doe	john.doe@solartech.com	+1234567890	123 Solar Street	Sun City	USA	www.solartech.com	5000000.00	1000000.00
2	WindPower Inc.	Jane Smith	jane.smith@windpower.com	+0987654321	456 Wind Avenue	Wind Town	Canada	www.windpower.com	3000000.00	600000.00
3	FossilEnergy	Alice Johnson	alice.johnson@fossilenergy.com	+1122334455	789 Fossil Lane	Energy City	UK	www.fossilenergy.com	8000000.00	2000000.00
4	制造商E	Test Person	test@e.com	+000000000	No Address	No City	No Country	www.e.com	5000000.00	500000.00
10	某制造商名称	\N	\N	\N	\N	\N	\N	\N	1000000.00	100000.00
20	某制造商名称	\N	\N	\N	\N	\N	\N	\N	5000000.00	1000000.00
30	某制造商名称	\N	\N	\N	\N	\N	\N	\N	8000000.00	2000000.00
50	EcoPower	\N	\N	\N	\N	\N	\N	\N	10000000.00	2000000.00
888	FutureEnergy	\N	\N	\N	\N	\N	\N	\N	50000000.00	10000000.00
999	EcoPower	\N	\N	\N	\N	\N	\N	\N	10000000.00	2000000.00
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: energyaudits energyaudits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energyaudits
    ADD CONSTRAINT energyaudits_pkey PRIMARY KEY (auditid);


--
-- Name: energyconsumption energyconsumption_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energyconsumption
    ADD CONSTRAINT energyconsumption_pkey PRIMARY KEY (consumptionid);


--
-- Name: energydevices energydevices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energydevices
    ADD CONSTRAINT energydevices_pkey PRIMARY KEY (deviceid);


--
-- Name: energyefficiency energyefficiency_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energyefficiency
    ADD CONSTRAINT energyefficiency_pkey PRIMARY KEY (efficiencyid);


--
-- Name: energyforecasts energyforecasts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energyforecasts
    ADD CONSTRAINT energyforecasts_pkey PRIMARY KEY (forecastid);


--
-- Name: energypolicies energypolicies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energypolicies
    ADD CONSTRAINT energypolicies_pkey PRIMARY KEY (policyid);


--
-- Name: environmentalimpact environmentalimpact_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.environmentalimpact
    ADD CONSTRAINT environmentalimpact_pkey PRIMARY KEY (impactid);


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
-- Name: maintenancerecords maintenancerecords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenancerecords
    ADD CONSTRAINT maintenancerecords_pkey PRIMARY KEY (maintenanceid);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturerid);


--
-- PostgreSQL database dump complete
--

