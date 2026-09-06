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
-- Name: devices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.devices (
    deviceid integer NOT NULL,
    devicename character varying(255) NOT NULL,
    manufacturerid integer,
    model character varying(100),
    serialnumber character varying(100),
    purchasedate timestamp without time zone,
    warrantyexpirydate timestamp without time zone,
    locationid integer,
    status character varying(50),
    lastmaintenancedate timestamp without time zone
);


ALTER TABLE public.devices OWNER TO postgres;

--
-- Name: locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.locations (
    locationid integer NOT NULL,
    locationname character varying(255) NOT NULL,
    address character varying(255),
    city character varying(100),
    state character varying(100),
    country character varying(100),
    postalcode character varying(20),
    latitude numeric(9,6),
    longitude numeric(9,6),
    contactperson character varying(255)
);


ALTER TABLE public.locations OWNER TO postgres;

--
-- Name: maintenancerecords; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenancerecords (
    maintenanceid integer NOT NULL,
    deviceid integer,
    maintenancedate timestamp without time zone,
    maintenancetype character varying(100),
    maintenancedescription text,
    technicianname character varying(255),
    techniciancontact character varying(20),
    cost numeric(10,2),
    partsreplaced text,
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
-- Data for Name: devices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.devices (deviceid, devicename, manufacturerid, model, serialnumber, purchasedate, warrantyexpirydate, locationid, status, lastmaintenancedate) FROM stdin;
1	Air Conditioner 1	1	AC-1000	SN123456	2022-01-15 00:00:00	2025-12-15 00:00:00	1	Operational	2023-01-15 00:00:00
2	Generator 1	2	GEN-2000	SN654321	2021-05-20 00:00:00	2026-10-08 00:00:00	2	Maintenance	2023-05-20 00:00:00
3	Electric Scooter 1	3	ES-3000	SN987654	2023-03-10 00:00:00	2026-03-10 00:00:00	3	Operational	2023-09-10 00:00:00
4	空调	1	AC-2000	SN123456	2022-01-01 00:00:00	2027-06-30 00:00:00	1	运行中	2023-09-01 00:00:00
5	发电机	2	GEN-5000	SN654321	2021-05-15 00:00:00	2028-06-25 00:00:00	2	运行中	2023-08-15 00:00:00
\.


--
-- Data for Name: locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.locations (locationid, locationname, address, city, state, country, postalcode, latitude, longitude, contactperson) FROM stdin;
1	Main Office	123 Business Rd	Metropolis	New York	USA	10001	40.712776	-74.005974	Michael Brown
2	Warehouse 1	456 Storage St	Gotham	New Jersey	USA	07001	40.735657	-74.172363	Sarah Lee
3	Branch Office	789 Branch Ave	Star City	California	USA	90001	34.052235	-118.243683	Chris Green
4	办公室	北京市朝阳区XX路1号	北京	北京	中国	100000	39.904200	116.407400	王五
5	仓库	上海市浦东新区XX路2号	上海	上海	中国	200000	31.230400	121.473700	赵六
\.


--
-- Data for Name: maintenancerecords; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenancerecords (maintenanceid, deviceid, maintenancedate, maintenancetype, maintenancedescription, technicianname, techniciancontact, cost, partsreplaced, nextmaintenancedate) FROM stdin;
1	1	2023-01-15 00:00:00	Routine	Regular checkup and cleaning	Bob Builder	+1234567890	150.00	Air filter	2024-01-15 00:00:00
2	2	2023-05-20 00:00:00	Emergency	Replaced faulty wiring	Alice Engineer	+0987654321	300.00	Wiring set	2024-05-20 00:00:00
3	3	2023-09-10 00:00:00	Routine	Battery check and tire pressure adjustment	Charlie Mechanic	+1122334455	100.00	None	2024-09-10 00:00:00
4	1	2023-09-01 00:00:00	定期维护	清洁滤网和检查电路	张三	123-456-7890	500.00	滤网	2023-12-01 00:00:00
5	2	2023-08-15 00:00:00	紧急维修	更换损坏的发电机零件	李四	987-654-3210	2000.00	发电机零件	2023-11-15 00:00:00
6	1	2023-10-01 00:00:00	极端维护	每天10次维护，更换零件	王五	123-456-7890	1000.00	零件A	2023-10-02 00:00:00
7	1	2023-10-01 00:00:00	极端维护	每天10次维护，更换零件	王五	123-456-7890	1000.00	零件B	2023-10-02 00:00:00
8	1	2023-10-01 00:00:00	极端维护	每天10次维护，更换零件	王五	123-456-7890	1000.00	零件C	2023-10-02 00:00:00
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturerid, manufacturername, contactperson, contactemail, contactphone, address, city, country, website, supportemail) FROM stdin;
1	TechCorp	John Doe	john.doe@techcorp.com	+1234567890	123 Tech Street	Tech City	USA	www.techcorp.com	support@techcorp.com
2	GadgetWorld	Jane Smith	jane.smith@gadgetworld.com	+0987654321	456 Gadget Avenue	Gadget Town	Canada	www.gadgetworld.com	support@gadgetworld.com
3	ElectroWorks	Alice Johnson	alice.johnson@electroworks.com	+1122334455	789 Electro Lane	Electro City	UK	www.electroworks.com	support@electroworks.com
4	空调制造商A	张三	zhangsan@acmaker.com	123-456-7890	北京市朝阳区	北京	中国	www.acmaker.com	support@acmaker.com
5	发电机制造商B	李四	lisi@genmaker.com	987-654-3210	上海市浦东新区	上海	中国	www.genmaker.com	support@genmaker.com
\.


--
-- Name: devices devices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.devices
    ADD CONSTRAINT devices_pkey PRIMARY KEY (deviceid);


--
-- Name: locations locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_pkey PRIMARY KEY (locationid);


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

