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
-- Name: automationrules; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.automationrules (
    ruleid integer NOT NULL,
    rulename character varying(255),
    ruledescription text,
    triggercondition text,
    action text,
    deviceid integer,
    userid integer,
    creationdate timestamp without time zone,
    lastmodifieddate timestamp without time zone,
    rulestatus text DEFAULT '启用'::text
);


ALTER TABLE public.automationrules OWNER TO postgres;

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
-- Name: devices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.devices (
    deviceid integer NOT NULL,
    devicename character varying(255) NOT NULL,
    devicetype character varying(100),
    manufacturerid integer,
    model character varying(100),
    powerrating numeric(10,2),
    voltagerating numeric(10,2),
    installationdate timestamp without time zone,
    status text DEFAULT '在线'::text,
    lastmaintenancedate timestamp without time zone,
    nextmaintenancedate timestamp without time zone
);


ALTER TABLE public.devices OWNER TO postgres;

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
    consumptionid integer NOT NULL,
    deviceid integer,
    "timestamp" timestamp without time zone,
    energyconsumed numeric(10,2),
    powerusage numeric(10,2),
    voltage numeric(10,2),
    current numeric(10,2),
    temperature numeric(5,2),
    humidity numeric(5,2),
    dataquality text DEFAULT '高'::text
);


ALTER TABLE public.energyconsumption OWNER TO postgres;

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
    maintenanceid integer NOT NULL,
    deviceid integer,
    maintenancedate timestamp without time zone,
    maintenancetype text,
    technicianname character varying(255),
    techniciancontact character varying(20),
    cost numeric(10,2),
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
    supportemail character varying(255)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: notifications; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notifications (
    notificationid integer NOT NULL,
    userid integer,
    deviceid integer,
    notificationtype text,
    notificationmessage text,
    "timestamp" timestamp without time zone,
    notificationstatus text DEFAULT '未读'::text,
    notificationpriority text DEFAULT '中'::text,
    notificationsource text,
    notificationdescription text
);


ALTER TABLE public.notifications OWNER TO postgres;

--
-- Name: sensordata; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensordata (
    dataid integer NOT NULL,
    sensorid integer,
    "timestamp" timestamp without time zone,
    datavalue numeric(10,2),
    datastatus text DEFAULT '正常'::text,
    dataunit character varying(50),
    datadescription text,
    datasource character varying(100),
    dataquality text DEFAULT '高'::text,
    environmentalconditions text
);


ALTER TABLE public.sensordata OWNER TO postgres;

--
-- Name: sensors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sensors (
    sensorid integer NOT NULL,
    deviceid integer,
    sensortype character varying(100),
    sensorname character varying(255),
    unit character varying(50),
    installationdate timestamp without time zone,
    status text DEFAULT '正常'::text,
    lastcalibrationdate timestamp without time zone,
    calibrationinterval integer,
    sensordescription text
);


ALTER TABLE public.sensors OWNER TO postgres;

--
-- Name: userpreferences; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.userpreferences (
    preferenceid integer NOT NULL,
    userid integer,
    deviceid integer,
    preferencename character varying(255),
    preferencevalue character varying(255),
    "timestamp" timestamp without time zone,
    preferencetype text,
    preferencedescription text,
    preferencesource character varying(100),
    preferencequality text DEFAULT '高'::text
);


ALTER TABLE public.userpreferences OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    userid integer NOT NULL,
    username character varying(255) NOT NULL,
    email character varying(255),
    phone character varying(20),
    address character varying(255),
    city character varying(100),
    country character varying(100),
    registrationdate timestamp without time zone,
    lastlogindate timestamp without time zone,
    userrole text DEFAULT '普通用户'::text
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Data for Name: automationrules; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.automationrules (ruleid, rulename, ruledescription, triggercondition, action, deviceid, userid, creationdate, lastmodifieddate, rulestatus) FROM stdin;
1	温度控制规则	当温度高于25°C时打开空调	温度 > 25°C	打开空调	3	1	2023-01-01 09:00:00	2023-10-01 10:00:00	启用
2	湿度控制规则	当湿度低于50%时打开加湿器	湿度 < 50%	打开加湿器	2	2	2023-02-01 10:00:00	2023-10-01 11:00:00	启用
3	灯光控制规则	当光线低于50lux时打开灯光	光线 < 50lux	打开灯光	1	3	2023-03-01 11:00:00	2023-10-01 12:00:00	禁用
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: devices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.devices (deviceid, devicename, devicetype, manufacturerid, model, powerrating, voltagerating, installationdate, status, lastmaintenancedate, nextmaintenancedate) FROM stdin;
1	Smart Bulb 1	照明	1	SB-1000	10.50	120.00	2023-01-15 10:00:00	在线	2023-06-15 14:00:00	2023-12-15 14:00:00
2	Smart Plug 1	插座	2	SP-2000	15.00	220.00	2023-02-20 11:00:00	在线	2023-07-20 15:00:00	2024-01-20 15:00:00
3	Smart Thermostat 1	温控	3	ST-3000	5.00	110.00	2023-03-10 12:00:00	故障	2023-08-10 16:00:00	2024-02-10 16:00:00
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: energyconsumption; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energyconsumption (consumptionid, deviceid, "timestamp", energyconsumed, powerusage, voltage, current, temperature, humidity, dataquality) FROM stdin;
1	1	2023-10-01 08:00:00	2.50	10.00	120.00	0.10	25.00	50.00	高
2	2	2023-10-01 09:00:00	3.00	15.00	220.00	0.20	26.00	55.00	中
3	3	2023-10-01 10:00:00	1.00	5.00	110.00	0.05	24.00	60.00	低
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: maintenancerecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenancerecords (maintenanceid, deviceid, maintenancedate, maintenancetype, technicianname, techniciancontact, cost, partsreplaced, maintenancedescription, nextmaintenancedate) FROM stdin;
1	1	2023-06-15 14:00:00	定期维护	Bob Builder	+1234567890	50.00	灯泡	更换灯泡	2023-12-15 14:00:00
2	2	2023-07-20 15:00:00	定期维护	Alice Engineer	+0987654321	100.00	插座	清洁插座	2024-01-20 15:00:00
3	3	2023-08-10 16:00:00	紧急维修	Charlie Mechanic	+1122334455	200.00	温控器	修复温控器	2024-02-10 16:00:00
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturerid, manufacturername, contactperson, contactemail, contactphone, address, city, country, website, supportemail) FROM stdin;
1	SmartHome Inc.	John Doe	john.doe@smarthome.com	+1234567890	123 Smart Street	Tech City	USA	www.smarthome.com	support@smarthome.com
2	GadgetWorks	Jane Smith	jane.smith@gadgetworks.com	+0987654321	456 Gadget Avenue	Gadget Town	Canada	www.gadgetworks.com	support@gadgetworks.com
3	ElectroTech	Alice Johnson	alice.johnson@electrotech.com	+1122334455	789 Electro Lane	Electro City	UK	www.electrotech.com	support@electrotech.com
\.


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notifications (notificationid, userid, deviceid, notificationtype, notificationmessage, "timestamp", notificationstatus, notificationpriority, notificationsource, notificationdescription) FROM stdin;
1	1	1	维护提醒	设备 Smart Bulb 1 需要维护	2023-10-01 08:00:00	未读	高	系统	定期维护提醒
2	2	2	异常警报	设备 Smart Plug 1 出现异常	2023-10-01 09:00:00	未读	中	设备	设备异常警报
3	3	3	维护提醒	设备 Smart Thermostat 1 需要维护	2023-10-01 10:00:00	未读	低	系统	定期维护提醒
\.


--
-- Data for Name: sensordata; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensordata (dataid, sensorid, "timestamp", datavalue, datastatus, dataunit, datadescription, datasource, dataquality, environmentalconditions) FROM stdin;
1	1	2023-10-01 08:00:00	25.00	正常	摄氏度	环境温度	传感器1	高	温度: 25°C, 湿度: 50%
2	2	2023-10-01 09:00:00	55.00	正常	百分比	环境湿度	传感器2	中	温度: 26°C, 湿度: 55%
3	3	2023-10-01 10:00:00	60.00	异常	Hz	设备震动	传感器3	低	温度: 24°C, 湿度: 60%
\.


--
-- Data for Name: sensors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sensors (sensorid, deviceid, sensortype, sensorname, unit, installationdate, status, lastcalibrationdate, calibrationinterval, sensordescription) FROM stdin;
1	1	温度传感器	Temp Sensor 1	摄氏度	2023-01-15 10:00:00	正常	2023-06-15 14:00:00	180	监测环境温度
2	2	湿度传感器	Humidity Sensor 1	百分比	2023-02-20 11:00:00	正常	2023-07-20 15:00:00	180	监测环境湿度
3	3	震动传感器	Vibration Sensor 1	Hz	2023-03-10 12:00:00	故障	2023-08-10 16:00:00	180	监测设备震动
\.


--
-- Data for Name: userpreferences; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.userpreferences (preferenceid, userid, deviceid, preferencename, preferencevalue, "timestamp", preferencetype, preferencedescription, preferencesource, preferencequality) FROM stdin;
1	1	1	灯光亮度	80%	2023-10-01 08:00:00	手动设置	用户设置的灯光亮度	用户输入	高
2	2	2	插座开关	开启	2023-10-01 09:00:00	自动学习	系统自动学习的偏好	系统推荐	中
3	3	3	温度设置	22°C	2023-10-01 10:00:00	手动设置	用户设置的温度	用户输入	低
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (userid, username, email, phone, address, city, country, registrationdate, lastlogindate, userrole) FROM stdin;
1	Alice	alice@example.com	+1111111111	123 Home Street	Home City	USA	2023-01-01 09:00:00	2023-10-01 10:00:00	管理员
2	Bob	bob@example.com	+2222222222	456 Work Avenue	Work Town	Canada	2023-02-01 10:00:00	2023-10-01 11:00:00	普通用户
3	Charlie	charlie@example.com	+3333333333	789 Office Lane	Office City	UK	2023-03-01 11:00:00	2023-10-01 12:00:00	普通用户
\.


--
-- Name: automationrules automationrules_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.automationrules
    ADD CONSTRAINT automationrules_pkey PRIMARY KEY (ruleid);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: devices devices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.devices
    ADD CONSTRAINT devices_pkey PRIMARY KEY (deviceid);


--
-- Name: energyconsumption energyconsumption_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.energyconsumption
    ADD CONSTRAINT energyconsumption_pkey PRIMARY KEY (consumptionid);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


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
-- Name: notifications notifications_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notifications
    ADD CONSTRAINT notifications_pkey PRIMARY KEY (notificationid);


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
-- Name: userpreferences userpreferences_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.userpreferences
    ADD CONSTRAINT userpreferences_pkey PRIMARY KEY (preferenceid);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (userid);


--
-- PostgreSQL database dump complete
--

