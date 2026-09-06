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
-- Name: generators; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.generators (
    generatorid integer NOT NULL,
    generatorname character varying(255),
    generatortype character varying(255),
    ratedpower integer,
    status integer,
    manufacturedate timestamp without time zone,
    installationdate timestamp without time zone,
    manufacturerid integer,
    maxpower integer,
    continualtime integer,
    ratedvoltage integer,
    ratedrotationspeed integer,
    flux character varying(255)
);


ALTER TABLE public.generators OWNER TO postgres;

--
-- Name: generatorstationassociation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.generatorstationassociation (
    associationid integer NOT NULL,
    generatorid integer,
    stationid integer
);


ALTER TABLE public.generatorstationassociation OWNER TO postgres;

--
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturerid integer NOT NULL,
    manufacturername character varying(255),
    revenue integer,
    profit integer,
    address character varying(255),
    pricewater integer,
    priceturbo integer
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: operationrecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.operationrecords (
    recordid integer NOT NULL,
    generatorid integer,
    starttime timestamp without time zone,
    endtime timestamp without time zone,
    powergenerated character varying(255),
    operationstatus integer
);


ALTER TABLE public.operationrecords OWNER TO postgres;

--
-- Name: powerstations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.powerstations (
    stationid integer NOT NULL,
    stationname character varying(255),
    location character varying(255),
    totalcapacity character varying(255),
    status integer,
    flux integer
);


ALTER TABLE public.powerstations OWNER TO postgres;

--
-- Name: sensordata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensordata (
    dataid integer NOT NULL,
    sensorid integer,
    collectiontime timestamp without time zone,
    datavalue double precision
);


ALTER TABLE public.sensordata OWNER TO postgres;

--
-- Name: sensors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensors (
    sensorid integer NOT NULL,
    generatorid integer,
    sensortype character varying(255),
    sensorname character varying(255)
);


ALTER TABLE public.sensors OWNER TO postgres;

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
-- Data for Name: generators; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.generators (generatorid, generatorname, generatortype, ratedpower, status, manufacturedate, installationdate, manufacturerid, maxpower, continualtime, ratedvoltage, ratedrotationspeed, flux) FROM stdin;
1	\N	\N	1000	\N	\N	\N	\N	1000	100	\N	3000	500
2	\N	\N	500	\N	\N	\N	\N	\N	100	\N	\N	\N
3	\N	\N	1000	\N	\N	\N	\N	1000	\N	\N	3000	500
4	\N	\N	500	\N	\N	\N	\N	\N	\N	10	1500	50
5	\N	\N	\N	\N	\N	\N	\N	1000	200	\N	\N	\N
6	Generator_Maintenance	\N	\N	2	\N	\N	\N	\N	\N	\N	\N	\N
7	EnvironmentalImpactGen	\N	1000	\N	\N	\N	\N	\N	\N	\N	\N	\N
1001	发电机1	水轮机	150000	0	2006-01-01 00:00:00	2016-02-09 00:00:00	2001	180000	12	14400	900	24
1002	发电机2	涡轮机	150000	0	2004-02-01 17:28:26	2009-07-01 17:28:37	2001	180000	12	12400	900	24
1003	发电机3	水轮机	150000	0	2015-03-01 17:31:05	2019-03-09 17:31:16	2002	180000	12	14400	900	24
1004	发电机4	水轮机	150000	1	2015-02-09 17:32:27	2016-11-01 17:32:38	2002	180000	12	12400	900	24
1005	发电机5	涡轮机	150000	0	2018-02-09 19:21:53	2020-02-01 19:21:59	2001	180000	12	12400	800	24
1006	发电机5	涡轮机	150000	1	2017-03-02 19:22:05	2020-02-06 19:22:12	2002	180000	12	14400	800	24
1007	Generator A	Hydro	200	1	\N	\N	\N	220	100	400	1500	15
1008	Generator B	Hydro	300	1	\N	\N	\N	330	100	400	1500	20
1009	Generator C	Hydro	150	1	\N	\N	\N	165	100	400	1500	12
1010	Generator D	Hydro	250	1	\N	\N	\N	275	100	400	1500	18
1011	Generator E	Hydro	100	1	\N	\N	\N	110	100	400	1500	10
1012	Continuous Generator	Hydro	500	1	\N	\N	\N	\N	100	\N	\N	\N
1013	High Power Generator	Thermal	10000	1	\N	\N	\N	\N	\N	\N	\N	\N
1014	Current Test Generator	Hydro	500	\N	\N	\N	\N	\N	\N	10	\N	\N
1015	Maintenance Generator	Hydro	\N	2	\N	\N	\N	\N	\N	\N	\N	\N
1016	Power Calc Generator	Hydro	\N	\N	\N	\N	\N	1000	\N	\N	3000	1000
1017	Test Generator Name	Hydro	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
1018	Generator18	Turbine	1000	1	2023-01-01 00:00:00	2023-02-01 00:00:00	2001	1000	100	10	3000	1000
1019	Test Generator	Turbine	500	1	2023-01-01 00:00:00	2023-02-01 00:00:00	2001	600	100	10	3000	50
\.


--
-- Data for Name: generatorstationassociation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.generatorstationassociation (associationid, generatorid, stationid) FROM stdin;
101	1001	3001
102	1002	3001
103	1003	3001
104	1004	3001
105	1005	3001
106	1006	3001
107	1007	3001
108	1008	3001
109	1009	3001
110	1010	3001
111	1011	3001
107	1008	3003
108	1009	3003
109	1010	3003
110	1011	3003
111	1012	3003
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturerid, manufacturername, revenue, profit, address, pricewater, priceturbo) FROM stdin;
1	\N	\N	5000	\N	\N	200
2001	中国重工水电集团	135610	56410	中国北京	1100	1200
2002	中国葛洲坝集团	339011	15320	中国上海	1050	1150
\.


--
-- Data for Name: operationrecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.operationrecords (recordid, generatorid, starttime, endtime, powergenerated, operationstatus) FROM stdin;
60001	1001	2024-01-09 00:00:00	2024-01-10 00:00:00	2880000	1
60002	1002	2024-01-09 00:00:00	2024-01-10 00:00:00	2880000	1
60003	1003	2024-01-09 00:00:00	2024-01-10 00:00:00	2880000	1
60004	1004	2024-01-09 00:00:00	2024-01-10 00:00:00	2880000	1
60005	1005	2024-01-09 00:00:00	2024-01-10 00:00:00	2880000	1
60006	1006	2024-01-09 00:00:00	2024-01-10 00:00:00	2880000	1
60007	1001	2024-01-10 00:00:00	2024-01-11 00:00:00	2580000	1
60008	1002	2024-01-10 00:00:00	2024-01-11 00:00:00	2580000	1
60009	1003	2024-01-10 00:00:00	2024-01-11 00:00:00	2580000	1
60010	1004	2024-01-10 00:00:00	2024-01-11 00:00:00	2580000	1
60011	1005	2024-01-10 00:00:00	2024-01-11 00:00:00	2580000	1
60012	1006	2024-01-10 00:00:00	2024-01-11 00:00:00	2580000	1
\.


--
-- Data for Name: powerstations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.powerstations (stationid, stationname, location, totalcapacity, status, flux) FROM stdin;
3001	西江	西江	12	1	648
3002	东江	东江	12	2	520
3003	Test Station	Test Location	1000	1	100
\.


--
-- Data for Name: sensordata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensordata (dataid, sensorid, collectiontime, datavalue) FROM stdin;
1	101	2025-11-26 13:40:50	50
2	2	\N	150
3	3	\N	150
4	4	\N	50
5	5	\N	50
7	104	2025-11-26 13:42:47	50
9	9	\N	200
11	11	\N	1000000
12	12	\N	2000
50001	40001	2019-03-27 00:00:00	700
50002	40002	2019-03-27 00:00:00	700
50003	40003	2019-03-27 00:00:00	13
50004	40004	2019-03-27 00:00:00	1399
50005	40005	2019-03-27 00:00:00	1399
50006	40006	2019-03-27 00:00:00	0
50007	40007	2019-03-27 00:00:00	670
50008	40008	2019-03-27 00:00:00	670
50009	40009	2019-03-27 00:00:00	12
50010	40010	2019-03-27 00:00:00	1359
50011	40011	2019-03-27 00:00:00	1359
50012	40012	2019-03-27 00:00:00	0
50013	40013	2019-03-27 00:00:00	800
50014	40014	2019-03-27 00:00:00	801
50015	40015	2019-03-27 00:00:00	17
50016	40016	2019-03-27 00:00:00	1656
50017	40017	2019-03-27 00:00:00	1656
50018	40018	2019-03-27 00:00:00	0
50019	40019	2019-03-27 00:00:00	672
50020	40020	2019-03-27 00:00:00	672
50021	40021	2019-03-27 00:00:00	11
50022	40022	2019-03-27 00:00:00	1345
50023	40023	2019-03-27 00:00:00	1345
50024	40024	2019-03-27 00:00:00	0
50025	40025	2019-03-27 00:00:00	509
50026	40026	2019-03-27 00:00:00	509
50027	40027	2019-03-27 00:00:00	11
50028	40028	2019-03-27 00:00:00	903
50029	40029	2019-03-27 00:00:00	903
50030	40030	2019-03-27 00:00:00	0
50031	40031	2019-03-27 00:00:00	701
50032	40032	2019-03-27 00:00:00	702
50033	40033	2019-03-27 00:00:00	13
50034	40034	2019-03-27 00:00:00	1378
50035	40035	2019-03-27 00:00:00	1378
50036	40036	2019-03-27 00:00:00	0
50037	40001	2024-01-01 08:00:00	20
50038	40001	2024-01-01 10:00:00	80
50039	40002	2024-01-01 00:00:00	-273.15
50040	40002	2024-01-01 12:00:00	1000
50041	40037	2024-01-01 09:00:00	50
50042	40038	2024-01-01 14:00:00	200
50043	40039	2024-01-01 15:00:00	50
\.


--
-- Data for Name: sensors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensors (sensorid, generatorid, sensortype, sensorname) FROM stdin;
1	\N	TemperatureSensor	\N
2	\N	TemperatureSensor	\N
3	\N	TemperatureSensor	\N
4	\N	PressureSensor	\N
5	\N	PressureSensor	\N
9	\N	VibrationSensor	\N
11	\N	FlowSensor	\N
12	\N	TemperatureSensor	\N
101	\N	PressureSensor	\N
102	\N	PressureSensor	\N
103	\N	VibrationSensor	\N
104	\N	PressureSensor	\N
106	\N	VibrationSensor	\N
107	\N	PressureSensor	\N
109	\N	VibrationSensor	\N
40001	1001	温度传感器	温度传感器1
40002	1001	温度传感器	温度传感器2
40003	1001	流量传感器	流量传感器1
40004	1001	振动传感器	振动传感器1
40005	1001	振动传感器	振动传感器2
40006	1001	压力传感器	压力传感器1
40007	1002	温度传感器	温度传感器1
40008	1002	温度传感器	温度传感器2
40009	1002	流量传感器	流量传感器1
40010	1002	振动传感器	振动传感器1
40011	1002	振动传感器	振动传感器2
40012	1002	压力传感器	压力传感器1
40013	1003	温度传感器	温度传感器1
40014	1003	温度传感器	温度传感器2
40015	1003	流量传感器	流量传感器1
40016	1003	振动传感器	振动传感器1
40017	1003	振动传感器	振动传感器2
40018	1003	压力传感器	压力传感器1
40019	1004	温度传感器	温度传感器1
40020	1004	温度传感器	温度传感器2
40021	1004	流量传感器	流量传感器1
40022	1004	振动传感器	振动传感器1
40023	1004	振动传感器	振动传感器2
40024	1004	压力传感器	压力传感器1
40025	1005	温度传感器	温度传感器1
40026	1005	温度传感器	温度传感器2
40027	1005	流量传感器	流量传感器1
40028	1005	振动传感器	振动传感器1
40029	1005	振动传感器	振动传感器2
40030	1005	压力传感器	压力传感器1
40031	1006	温度传感器	温度传感器1
40032	1006	温度传感器	温度传感器2
40033	1006	流量传感器	流量传感器1
40034	1006	振动传感器	振动传感器1
40035	1006	振动传感器	振动传感器2
40036	1006	压力传感器	压力传感器1
40037	1001	Flow Sensor	Flow Sensor Test
40038	1017	Temperature Sensor	Temp Sensor Test
40039	1001	Pressure Sensor	Pressure Sensor Test
40040	1019	Temperature Sensor	Temperature Sensor1
40041	1001	Pressure Sensor	Pressure Sensor2
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: generators generators_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.generators
    ADD CONSTRAINT generators_pkey PRIMARY KEY (generatorid);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturerid);


--
-- Name: operationrecords operationrecords_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.operationrecords
    ADD CONSTRAINT operationrecords_pkey PRIMARY KEY (recordid);


--
-- Name: powerstations powerstations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.powerstations
    ADD CONSTRAINT powerstations_pkey PRIMARY KEY (stationid);


--
-- Name: sensordata sensordata_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensordata
    ADD CONSTRAINT sensordata_pkey PRIMARY KEY (dataid);


--
-- Name: sensors sensors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sensors
    ADD CONSTRAINT sensors_pkey PRIMARY KEY (sensorid);


--
-- PostgreSQL database dump complete
--

