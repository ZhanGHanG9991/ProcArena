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
-- Name: datacollectionnotificationrecord; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.datacollectionnotificationrecord (
    id integer NOT NULL,
    triggerid integer,
    notificationtime character varying(20),
    recipienttype character varying(100),
    recipientcount integer,
    notificationmethod character varying(100),
    notificationcontent text,
    isacknowledged smallint,
    acknowledgedtime character varying(20),
    notificationstatus character varying(50)
);


ALTER TABLE public.datacollectionnotificationrecord OWNER TO postgres;

--
-- Name: datacollectionrecord; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.datacollectionrecord (
    id integer NOT NULL,
    collectorid integer,
    collectiontime character varying(20),
    datatype character varying(100),
    datavalue numeric(15,2),
    dataunit character varying(50),
    minvalue numeric(15,2),
    maxvalues numeric(15,2),
    averagevalue numeric(15,2),
    dataaccuracy numeric(5,2),
    notes text
);


ALTER TABLE public.datacollectionrecord OWNER TO postgres;

--
-- Name: datacollectionrule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.datacollectionrule (
    id integer NOT NULL,
    rulename character varying(100),
    datatype character varying(100),
    thresholdvalue numeric(15,2),
    thresholdunit character varying(50),
    conditionoperator character varying(10),
    collectionfrequency character varying(50),
    actiontype character varying(100),
    ruledescription text,
    isactive smallint
);


ALTER TABLE public.datacollectionrule OWNER TO postgres;

--
-- Name: datacollector; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.datacollector (
    id integer NOT NULL,
    collectormodel character varying(100),
    installationlocation character varying(255),
    manufacturedate character varying(20),
    installationdate character varying(20),
    manufacturer character varying(100),
    status character varying(50),
    latitude numeric(10,6),
    longitude numeric(10,6),
    elevationmeters numeric(10,2),
    notes text
);


ALTER TABLE public.datacollector OWNER TO postgres;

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
-- Data for Name: datacollectionnotificationrecord; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.datacollectionnotificationrecord (id, triggerid, notificationtime, recipienttype, recipientcount, notificationmethod, notificationcontent, isacknowledged, acknowledgedtime, notificationstatus) FROM stdin;
1	1	2023-10-01 14:30:00	Public	100000	SMS	Heavy rainfall warning: Rainfall exceeds 50 mm. Stay safe.	1	2023-10-01 14:35:00	Success
2	2	2023-09-25 08:15:00	Government	500	Email	Flood alert: Water levels rising rapidly in the region.	1	2023-09-25 08:20:00	Success
3	3	2023-08-15 12:45:00	Public	20000	Broadcast	Storm warning: High winds and heavy rain expected.	1	2023-08-15 12:50:00	Success
4	4	2023-07-10 16:20:00	Enterprise	1000	Email	Data collection complete: Rainfall data for June available.	0	\N	Pending
5	5	2023-06-05 09:00:00	Public	50000	SMS	Drought alert: Rainfall below 5 mm for the past month.	1	2023-06-05 09:05:00	Success
6	6	2023-05-20 11:10:00	Government	300	Email	Data collection alert: Sensor malfunction detected.	1	2023-05-20 11:15:00	Success
7	7	2023-04-15 18:30:00	Public	15000	Broadcast	Heavy rainfall warning: Rainfall exceeds 100 mm. Evacuate if necessary.	1	2023-04-15 18:35:00	Success
26	1	2024-01-30 15:00:00	Public	10000	Broadcast	Temperature data exceeds threshold of 30°C	1	2024-01-30 15:05:00	Success
27	2	2024-01-30 16:00:00	Government	1000	SMS	Humidity data exceeds threshold of 80%	1	2024-01-30 16:05:00	Success
28	3	2024-01-30 17:00:00	Enterprise	500	Email	Pressure data exceeds threshold of 110 kPa	1	2024-01-30 17:05:00	Success
29	4	2024-01-30 18:00:00	Public	100000000	Broadcast	Temperature data exceeds threshold of 1000°C	1	2024-01-30 18:05:00	Success
30	5	2024-01-30 19:00:00	Public	1000	SMS	Temperature data exceeds threshold of 30°C	1	2024-01-30 19:05:00	Success
31	6	2024-01-30 20:00:00	Public	10000	SMS	Weather alert notification	1	2024-01-30 20:05:00	Success
32	7	2024-01-30 21:00:00	Agricultural Producers	500	SMS	Humidity data exceeds threshold of 80%	1	2024-01-30 21:05:00	Success
33	8	2024-01-30 22:00:00	Public	1000000000	Broadcast	Temperature data exceeds threshold of 1000°C	1	2024-01-30 22:05:00	Success
34	9	2024-01-30 23:00:00	Public	500000	Broadcast	Temperature data exceeds threshold of 30°C	1	2024-01-30 23:05:00	Success
45	\N	\N	Warehouse Manager	1000	SMS	Temperature data exceeds threshold 30°C	\N	2023-10-01 12:00:00	Success
46	\N	\N	Warehouse Manager	1000	SMS	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Failed
47	\N	\N	Warehouse Manager	500	Email	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Success
48	\N	\N	Chemical Plant Operator	1000000	Broadcast	Temperature data exceeds threshold 1000°C	\N	2023-10-01 12:00:00	Failed
49	\N	\N	Warehouse Manager	100000	Broadcast	Temperature data exceeds threshold 1000°C	\N	2023-10-01 12:00:00	Success
50	\N	\N	Warehouse Manager	1000	SMS	Temperature data exceeds threshold 30°C	\N	2023-10-01 12:00:00	Success
51	\N	\N	Warehouse Manager	800	Email	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Success
52	\N	\N	Chemical Plant Operator	150000	Broadcast	Temperature data exceeds threshold 1000°C	\N	2023-10-01 12:00:00	Failed
53	\N	\N	Chemical Plant Operator	1200	SMS	Pressure data exceeds threshold 110 kPa	\N	2023-10-01 12:00:00	Success
54	\N	\N	Warehouse Manager	600	Email	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Success
55	\N	\N	\N	1000000000	\N	Temperature data exceeds threshold 1000°C	\N	9999-12-31 23:59:59	\N
56	\N	9999-12-31 23:59:59	\N	1000000000	\N	Temperature data exceeds threshold 1000°C	\N	\N	\N
57	\N	2023-10-01 12:00:00	\N	1000	\N	Temperature data exceeds threshold 30°C	\N	\N	\N
58	1	2023-10-01 12:00:00	\N	1000	\N	Temperature data exceeds threshold 30°C	\N	\N	\N
59	\N	2023-10-01 12:00:00	\N	1000	\N	Humidity data exceeds threshold 80%	\N	\N	\N
60	\N	2023-10-01 12:00:00	\N	\N	\N	Pressure data exceeds threshold 110kPa	\N	\N	\N
61	\N	\N	Warehouse Manager	1000	SMS	Temperature data exceeds threshold 30°C	\N	2023-10-01 12:00:00	Success
62	\N	\N	Warehouse Manager	1000	SMS	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Failed
63	\N	\N	Warehouse Manager	500	Email	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Success
64	\N	\N	Chemical Plant Operator	1000000	Broadcast	Temperature data exceeds threshold 1000°C	\N	2023-10-01 12:00:00	Failed
65	\N	\N	Warehouse Manager	100000	Broadcast	Temperature data exceeds threshold 1000°C	\N	2023-10-01 12:00:00	Success
66	\N	\N	Warehouse Manager	1000	SMS	Temperature data exceeds threshold 30°C	\N	2023-10-01 12:00:00	Success
67	\N	\N	Warehouse Manager	800	Email	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Success
68	\N	\N	Chemical Plant Operator	150000	Broadcast	Temperature data exceeds threshold 1000°C	\N	2023-10-01 12:00:00	Failed
69	\N	\N	Chemical Plant Operator	1200	SMS	Pressure data exceeds threshold 110 kPa	\N	2023-10-01 12:00:00	Success
70	\N	\N	Warehouse Manager	600	Email	Humidity data exceeds threshold 80%	\N	2023-10-01 12:00:00	Success
71	\N	\N	\N	1000000000	\N	Temperature data exceeds threshold 1000°C	\N	9999-12-31 23:59:59	\N
72	\N	9999-12-31 23:59:59	\N	1000000000	\N	Temperature data exceeds threshold 1000°C	\N	\N	\N
73	\N	2023-10-01 12:00:00	\N	1000	\N	Temperature data exceeds threshold 30°C	\N	\N	\N
74	1	2023-10-01 12:00:00	\N	1000	\N	Temperature data exceeds threshold 30°C	\N	\N	\N
75	\N	2023-10-01 12:00:00	\N	1000	\N	Humidity data exceeds threshold 80%	\N	\N	\N
76	\N	2023-10-01 12:00:00	\N	\N	\N	Pressure data exceeds threshold 110kPa	\N	\N	\N
\.


--
-- Data for Name: datacollectionrecord; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.datacollectionrecord (id, collectorid, collectiontime, datatype, datavalue, dataunit, minvalue, maxvalues, averagevalue, dataaccuracy, notes) FROM stdin;
1	1	2023-10-01 14:30:00	Temperature	25.50	Celsius	24.00	26.00	25.20	98.50	Normal temperature range observed.
2	2	2023-09-25 08:15:00	Humidity	65.00	Percent	60.00	70.00	65.50	97.00	Humidity within acceptable limits.
3	3	2023-08-15 12:45:00	Pressure	1013.25	hPa	1012.00	1015.00	1013.50	99.00	Stable atmospheric pressure.
4	4	2023-07-10 16:20:00	Rainfall	12.30	mm	10.00	15.00	12.50	95.00	Moderate rainfall recorded.
5	5	2023-06-05 09:00:00	Wind Speed	5.50	m/s	4.00	7.00	5.20	96.50	Light wind conditions.
6	6	2023-05-20 11:10:00	Temperature	30.00	Celsius	28.00	32.00	30.50	97.50	High temperature observed.
7	7	2023-04-15 18:30:00	Humidity	80.00	Percent	75.00	85.00	80.50	98.00	High humidity levels recorded.
14	12	2024-01-30 12:00:00	Pressure	500.00	hPa	490.00	510.00	500.50	98.00	High altitude pressure measurement
15	13	2024-01-30 12:00:00	Pressure	500.00	hPa	490.00	510.00	500.50	98.00	High altitude pressure measurement
16	15	2024-01-30 10:00:00	Data Volume	1.00	KB	0.80	1.20	1.00	99.50	Sample data collection
17	16	2024-01-29 18:00:00	Temperature	-10.00	Celsius	-12.00	-8.00	-10.50	97.00	Last recorded temperature before shutdown
18	20	2024-01-30 14:00:00	Temperature	-20.00	Celsius	-25.00	-15.00	-20.50	98.00	Extreme low temperature recording
19	24	2024-01-30 12:00:00	Temperature	15.00	Celsius	14.00	16.00	15.20	98.50	Noon temperature recording
20	28	2024-01-30 12:00:00	Pressure	500.00	hPa	490.00	510.00	500.50	98.00	High altitude pressure measurement
21	32	2024-01-30 15:00:00	Temperature	25.00	Celsius	24.00	26.00	25.20	98.50	Standard temperature recording
22	33	2024-01-30 16:00:00	Temperature	30.00	Celsius	29.00	31.00	30.20	98.00	Warm temperature recording
23	34	2024-01-30 08:00:00	Temperature	-10.00	Celsius	-12.00	-8.00	-10.50	97.00	Freezing temperature recording
24	35	2024-01-30 10:00:00	Temperature	1000.00	Celsius	950.00	1050.00	1000.50	95.00	Extreme high temperature recording
25	36	2024-01-30 14:00:00	Humidity	80.00	Percent	75.00	85.00	80.50	98.00	High humidity recording
26	36	2024-01-30 14:00:00	Temperature	25.00	Celsius	24.00	26.00	25.20	98.50	Ambient temperature recording
27	37	2024-01-30 16:00:00	Humidity	60.00	Percent	58.00	62.00	60.50	98.50	Moderate humidity recording
28	38	2024-01-30 18:00:00	Humidity	95.00	Percent	92.00	98.00	95.50	97.50	Very high humidity recording
29	39	2024-01-30 20:00:00	Humidity	200.00	Percent	180.00	220.00	200.50	90.00	Abnormally high humidity reading - sensor verification needed
30	40	2024-01-30 12:00:00	Pressure	1013.00	hPa	1012.00	1014.00	1013.20	99.00	Standard atmospheric pressure recording
31	41	2024-01-30 10:00:00	Pressure	500.00	hPa	495.00	505.00	500.50	98.00	Low pressure recording at high altitude
32	42	2024-01-30 14:00:00	Pressure	2000.00	hPa	1950.00	2050.00	2000.50	97.00	High pressure recording in deep sea environment
33	43	2024-01-30 16:00:00	Pressure	100000.00	hPa	95000.00	105000.00	100000.50	95.00	Extreme high pressure recording in industrial environment
34	44	2024-01-30 18:00:00	Temperature	-273.15	Celsius	-273.15	-273.15	-273.15	99.90	Absolute zero temperature recording in laboratory conditions
35	45	2024-01-30 20:00:00	Humidity	0.00	Percent	0.00	0.00	0.00	99.00	Absolute zero humidity recording in controlled environment
36	46	2024-01-30 22:00:00	Pressure	0.00	hPa	0.00	0.00	0.00	99.90	Absolute vacuum pressure recording in space environment
37	47	2024-01-30 23:00:00	Temperature	-1000.00	Celsius	-1000.00	-1000.00	-1000.00	95.00	Extreme low temperature recording in laboratory conditions
38	48	2024-01-30 15:00:00	Temperature	1000.00	Celsius	950.00	1050.00	1000.50	96.00	Extreme high temperature recording in industrial environment
39	49	2024-01-30 18:00:00	Humidity	100.00	Percent	98.00	100.00	99.50	98.50	Maximum humidity recording at saturation point
40	50	2024-01-30 12:00:00	Pressure	1013.00	hPa	1012.00	1014.00	1013.20	99.00	Standard sea level pressure recording
41	51	2024-01-30 14:00:00	Temperature	1000000.00	Celsius	900000.00	1100000.00	1000000.50	90.00	Extreme high temperature recording in plasma environment
42	52	2024-01-30 12:00:00	Temperature	15.00	Celsius	14.00	16.00	15.20	98.50	Average temperature at 3000m
43	53	2024-01-30 12:00:00	Temperature	16.00	Celsius	15.00	17.00	16.20	98.50	Average temperature at 2900m
44	54	2024-01-30 00:00:00	Temperature	20.00	Celsius	18.00	22.00	20.00	98.00	Temperature recording with 2°C standard deviation
45	54	2024-01-30 01:00:00	Temperature	19.50	Celsius	17.50	21.50	19.50	98.00	Temperature recording
46	54	2024-01-30 02:00:00	Temperature	20.50	Celsius	18.50	22.50	20.50	98.00	Temperature recording
47	54	2024-01-30 03:00:00	Temperature	21.00	Celsius	19.00	23.00	21.00	98.00	Temperature recording
48	55	2024-01-30 14:00:00	Temperature	25.00	Celsius	24.00	26.00	25.20	98.50	City center temperature recording
49	56	2024-01-30 14:00:00	Temperature	20.00	Celsius	19.00	21.00	20.20	98.50	Suburban temperature recording
50	57	2024-01-30 10:00:00	Temperature	1000.00	Celsius	950.00	1050.00	1000.50	96.00	High temperature recording in industrial environment
51	57	2024-01-30 11:00:00	Temperature	1200.00	Celsius	1150.00	1250.00	1200.50	96.00	High temperature recording
52	57	2024-01-30 12:00:00	Temperature	1400.00	Celsius	1350.00	1450.00	1400.50	96.00	High temperature recording
53	58	2024-01-30 12:00:00	Temperature	25.00	Celsius	24.00	26.00	25.00	95.00	Temperature recording with 95% accuracy
54	58	2024-01-30 13:00:00	Temperature	24.80	Celsius	23.80	25.80	24.80	95.00	Temperature recording
55	58	2024-01-30 14:00:00	Temperature	25.20	Celsius	24.20	26.20	25.20	95.00	Temperature recording
56	58	2024-01-30 15:00:00	Temperature	25.10	Celsius	24.10	26.10	25.10	95.00	Temperature recording
57	59	2024-01-30 00:00:00	Humidity	60.00	Percent	59.00	61.00	60.00	98.00	Humidity recording with 98% accuracy
58	59	2024-01-30 01:00:00	Humidity	59.80	Percent	58.80	60.80	59.80	98.00	Humidity recording
59	59	2024-01-30 02:00:00	Humidity	60.20	Percent	59.20	61.20	60.20	98.00	Humidity recording
60	59	2024-01-30 03:00:00	Humidity	60.10	Percent	59.10	61.10	60.10	98.00	Humidity recording
61	60	2024-01-30 12:00:00	Pressure	101.30	kPa	101.20	101.40	101.30	99.00	High accuracy pressure recording at sea level
62	61	2024-01-30 14:00:00	Humidity	80.00	Percent	75.00	85.00	80.00	200.00	Humidity recording with abnormal 200% accuracy
63	62	2024-01-30 10:00:00	Temperature	95.00	Celsius	90.00	100.00	95.00	98.00	Temperature recording for probability calculation
64	62	2024-01-30 11:00:00	Temperature	98.00	Celsius	93.00	103.00	98.00	98.00	Temperature recording
65	62	2024-01-30 12:00:00	Temperature	102.00	Celsius	97.00	107.00	102.00	98.00	Temperature recording
66	62	2024-01-30 13:00:00	Temperature	97.00	Celsius	92.00	102.00	97.00	98.00	Temperature recording
67	63	2024-01-30 08:00:00	Humidity	75.00	Percent	72.00	78.00	75.00	98.00	Humidity recording for threshold analysis
68	63	2024-01-30 09:00:00	Humidity	78.00	Percent	75.00	81.00	78.00	98.00	Humidity recording
69	63	2024-01-30 10:00:00	Humidity	82.00	Percent	79.00	85.00	82.00	98.00	Humidity recording
70	63	2024-01-30 11:00:00	Humidity	79.00	Percent	76.00	82.00	79.00	98.00	Humidity recording
71	64	2024-01-30 12:00:00	Pressure	105.00	kPa	103.00	107.00	105.00	98.00	Pressure recording near threshold at 500m altitude
72	65	2024-01-30 14:00:00	Temperature	25.00	Celsius	23.00	27.00	25.00	98.00	Temperature recording for probability calculation
73	65	2024-01-30 15:00:00	Temperature	27.00	Celsius	25.00	29.00	27.00	98.00	Temperature recording
74	65	2024-01-30 16:00:00	Temperature	32.00	Celsius	30.00	34.00	32.00	98.00	Temperature recording
75	65	2024-01-30 17:00:00	Temperature	28.00	Celsius	26.00	30.00	28.00	98.00	Temperature recording
76	66	2024-01-30 10:00:00	Humidity	65.00	Percent	62.00	68.00	65.00	98.00	Humidity recording for threshold analysis
77	66	2024-01-30 11:00:00	Humidity	62.00	Percent	59.00	65.00	62.00	98.00	Humidity recording
78	66	2024-01-30 12:00:00	Humidity	58.00	Percent	55.00	61.00	58.00	98.00	Humidity recording
79	66	2024-01-30 13:00:00	Humidity	63.00	Percent	60.00	66.00	63.00	98.00	Humidity recording
80	67	2024-01-30 12:00:00	Pressure	101.30	kPa	100.80	101.80	101.30	99.00	Standard atmospheric pressure recording at sea level
81	68	2024-01-30 10:00:00	Temperature	25.00	Celsius	23.00	27.00	25.00	98.00	High frequency temperature recording
82	68	2024-01-30 10:00:01	Temperature	24.80	Celsius	22.80	26.80	24.80	98.00	High frequency temperature recording
83	68	2024-01-30 10:00:02	Temperature	25.20	Celsius	23.20	27.20	25.20	98.00	High frequency temperature recording
84	69	2024-01-30 14:00:00	Temperature	30.00	Celsius	28.00	32.00	30.00	98.00	Temperature recording for notification analysis
85	69	2024-01-30 15:00:00	Temperature	32.00	Celsius	30.00	34.00	32.00	98.00	Temperature recording
86	69	2024-01-30 16:00:00	Temperature	31.00	Celsius	29.00	33.00	31.00	98.00	Temperature recording
87	70	2024-01-30 10:00:00	Humidity	70.00	Percent	67.00	73.00	70.00	98.00	Humidity recording for process analysis
88	70	2024-01-30 11:00:00	Humidity	73.00	Percent	70.00	76.00	73.00	98.00	Humidity recording
89	70	2024-01-30 12:00:00	Humidity	78.00	Percent	75.00	81.00	78.00	98.00	Humidity recording
90	70	2024-01-30 13:00:00	Humidity	72.00	Percent	69.00	75.00	72.00	98.00	Humidity recording
91	71	2024-01-30 12:00:00	Pressure	101.30	kPa	100.80	101.80	101.30	99.00	Standard atmospheric pressure recording at sea level
92	\N	2023-10-01 11:55:00	\N	\N	\N	\N	\N	\N	\N	\N
93	\N	2023-10-01 11:55:00	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: datacollectionrule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.datacollectionrule (id, rulename, datatype, thresholdvalue, thresholdunit, conditionoperator, collectionfrequency, actiontype, ruledescription, isactive) FROM stdin;
1	High Temperature Alert	Temperature	35.00	Celsius	>	Every 10 minutes	Notify Operators	Triggered when temperature exceeds 35°C. Indicates potential overheating.	1
2	Low Humidity Alert	Humidity	30.00	Percent	<	Every 30 minutes	Activate Humidifiers	Triggered when humidity drops below 30%. Indicates dry conditions.	1
3	High Pressure Alert	Pressure	1015.00	hPa	>	Every hour	Notify Maintenance	Triggered when atmospheric pressure exceeds 1015 hPa. Indicates potential weather changes.	1
4	Low Rainfall Alert	Rainfall	5.00	mm	<	Every 6 hours	Monitor Drought	Triggered when rainfall drops below 5 mm. Indicates potential drought conditions.	1
5	High Wind Speed Alert	Wind Speed	15.00	m/s	>	Every 15 minutes	Issue Storm Warning	Triggered when wind speed exceeds 15 m/s. Indicates storm conditions.	1
6	Low Temperature Alert	Temperature	0.00	Celsius	<	Every 10 minutes	Activate Heating	Triggered when temperature drops below 0°C. Indicates freezing conditions.	1
7	High Humidity Alert	Humidity	80.00	Percent	>	Every 30 minutes	Notify Operators	Triggered when humidity exceeds 80%. Indicates potential condensation issues.	1
8	High Temperature Alert	Temperature	100.00	Celsius	>	Every 10 minutes	Notify Operators	Triggered when temperature exceeds 100°C	1
9	High Humidity Alert	Humidity	80.00	Percent	>	Every 30 minutes	Notify Operators	Triggered when humidity exceeds 80%	1
10	High Pressure Alert	Pressure	110.00	kPa	>	Every hour	Notify Maintenance	Triggered when pressure exceeds 110 kPa	1
11	Temperature Threshold Alert	Temperature	30.00	Celsius	>	Every 15 minutes	Notify Operators	Triggered when temperature exceeds 30°C	1
12	Low Humidity Alert	Humidity	60.00	Percent	<	Every 30 minutes	Activate Humidifiers	Triggered when humidity drops below 60%	1
13	Standard Pressure Alert	Pressure	101.30	kPa	=	Every hour	Notify Operators	Triggered when pressure equals standard atmospheric pressure	1
14	High Frequency Temperature	Temperature	25.00	Celsius	>	Every second	Monitor Performance	Continuous high frequency temperature monitoring	1
15	Temperature Notification	Temperature	35.00	Celsius	>	Every 10 minutes	Notification	Send notification when temperature exceeds 35°C	1
16	Humidity Process	Humidity	75.00	Percent	>	Every 30 minutes	Process	Process data when humidity exceeds 75%	1
17	Pressure Notification	Pressure	101.30	kPa	!=	Every hour	Notification	Send notification when pressure deviates from standard	1
\.


--
-- Data for Name: datacollector; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.datacollector (id, collectormodel, installationlocation, manufacturedate, installationdate, manufacturer, status, latitude, longitude, elevationmeters, notes) FROM stdin;
1	DC-100	Mountainside, Sichuan	2022-03-15	2022-04-10	DataTech	Running	30.658601	104.064762	1200.50	Monitoring environmental data in mountainous region.
2	DC-200	Urban Area, Beijing	2021-05-20	2021-06-05	HydroSense	Maintenance	39.904202	116.407394	50.00	Currently under maintenance for sensor calibration.
3	DC-150	Coastal Area, Shanghai	2023-01-10	2023-02-01	DataTech	Running	31.230416	121.473701	10.00	Monitoring environmental data in coastal region.
4	DC-300	Plateau, Tibet	2020-08-12	2020-09-01	HydroSense	Stopped	29.654084	91.110221	4500.00	Station temporarily stopped due to extreme weather conditions.
5	DC-250	Forest Area, Yunnan	2022-07-18	2022-08-05	DataTech	Running	25.045806	102.709999	1800.00	Monitoring environmental data in forested region.
6	DC-400	Desert Area, Xinjiang	2023-05-22	2023-06-10	HydroSense	Running	41.112900	85.240104	800.00	Monitoring environmental data in desert region.
7	DC-350	Rural Area, Henan	2021-04-30	2021-05-15	DataTech	Running	34.747847	113.624931	200.00	Monitoring environmental data in rural region.
12	DC-5000	High Altitude Station	2023-01-15	2023-02-01	DataTech	Running	28.000000	86.000000	5000.00	Monitoring environmental data at high altitude
13	DC-5000	High Altitude Station	2023-01-15	2023-02-01	DataTech	Running	28.000000	86.000000	5000.00	Monitoring environmental data at high altitude
14	DC-300	Factory A	2022-05-20	2022-06-10	DataTech	Under Maintenance	40.712800	-74.006000	50.00	Sensor calibration required due to harsh factory environment
15	High Frequency Collector	Data Center	2023-03-15	2023-04-01	DataTech	Running	34.052200	-118.243700	100.00	High frequency data collection device
16	DC-3000	Mountain Station	2022-08-10	2022-09-05	DataTech	Shutdown	35.000000	102.000000	3000.00	Collector shutdown due to extreme weather conditions
17	DC-100	Urban Monitoring Station	2023-02-20	2023-03-10	DataTech	Running	40.758900	-73.985100	50.00	Continuous data collection operation
18	DC-400	Chemical Plant	2022-11-15	2022-12-01	DataTech	Under Maintenance	41.878100	-87.629800	200.00	Corrosion protection maintenance required due to chemical exposure
19	DC-500	High Frequency Station	2023-04-10	2023-05-01	DataTech	Running	34.052200	-118.243700	150.00	High frequency data collection for research purposes
20	DC-600	Arctic Station	2022-12-05	2023-01-15	DataTech	Running	60.000000	30.000000	100.00	Monitoring station in high latitude region
21	DC-450	Mid Latitude Station	2023-03-20	2023-04-05	DataTech	Running	45.000000	90.000000	300.00	Moderate frequency data collection
22	DC-300	Subtropical Station	2023-01-10	2023-02-01	DataTech	Running	30.000000	120.000000	200.00	Operating in subtropical climate conditions
23	DC-900	North Pole Station	2022-06-15	2022-07-01	DataTech	Running	90.000000	0.000000	10.00	Arctic research data collection
24	DC-000	Greenwich Station	2023-02-15	2023-03-01	DataTech	Running	51.477900	0.000000	50.00	Prime meridian monitoring station
25	DC-120	Eastern Station	2023-04-05	2023-04-20	DataTech	Running	30.000000	120.000000	100.00	Data collection at 120 degrees longitude
26	DC-W90	Western Station	2023-05-10	2023-05-25	DataTech	Running	40.000000	-90.000000	250.00	Data collection at -90 degrees longitude
27	DC-180	Date Line Station	2023-06-15	2023-07-01	DataTech	Running	0.000000	180.000000	5.00	Data collection at International Date Line
28	DC-5000	High Altitude Station	2023-01-15	2023-02-01	DataTech	Running	28.000000	86.000000	5000.00	Monitoring environmental data at high altitude
29	DC-3000	Mountain Station	2023-03-10	2023-03-25	DataTech	Running	35.000000	102.000000	3000.00	Data collection at 3000 meters elevation
30	DC-1000	Highland Station	2023-04-15	2023-05-01	DataTech	Running	25.000000	105.000000	1000.00	Operating at moderate high altitude conditions
31	DC-8848	Everest Summit Station	2023-07-20	2023-08-05	DataTech	Running	27.988100	86.925000	8848.00	Extreme altitude data collection at Mount Everest summit
32	DC-TEMP	Temperature Station	2023-08-10	2023-08-25	DataTech	Running	40.000000	116.000000	100.00	Temperature monitoring station
33	DC-TEMP30	Temperature Monitoring	2023-09-05	2023-09-20	DataTech	Running	35.000000	110.000000	150.00	Temperature data collection at 30°C
34	DC-COLD	Cold Region Station	2023-10-15	2023-11-01	DataTech	Running	45.000000	100.000000	2000.00	Operating in cold climate conditions
35	DC-HOT	High Temperature Station	2023-11-20	2023-12-05	DataTech	Running	20.000000	50.000000	500.00	Monitoring extreme high temperature conditions
36	DC-HUMID	Humidity Station	2023-12-10	2023-12-25	DataTech	Running	30.000000	120.000000	100.00	Humidity monitoring station
37	DC-HUM60	Humidity Monitor	2024-01-05	2024-01-20	DataTech	Running	35.000000	115.000000	200.00	Moderate humidity data collection
38	DC-HUM95	High Humidity Station	2024-01-15	2024-02-01	DataTech	Running	25.000000	125.000000	50.00	Operating in high humidity tropical environment
39	DC-HUM200	Extreme Humidity Station	2024-02-05	2024-02-20	DataTech	Running	10.000000	130.000000	20.00	Monitoring abnormal humidity conditions
40	DC-PRESSURE	Standard Pressure Station	2024-01-10	2024-01-25	DataTech	Running	40.000000	116.000000	100.00	Standard atmospheric pressure monitoring
41	DC-PRES500	Low Pressure Station	2023-03-15	2023-04-01	DataTech	Running	28.000000	86.000000	5000.00	Low pressure monitoring at high altitude
42	DC-PRES2000	High Pressure Station	2023-05-20	2023-06-05	DataTech	Running	20.000000	150.000000	-1000.00	High pressure monitoring in deep sea environment
43	DC-PRES100K	Extreme Pressure Station	2023-07-10	2023-07-25	DataTech	Running	0.000000	0.000000	-10000.00	Extreme high pressure monitoring in specialized industrial environment
44	DC-ABSOLUTE	Cryogenic Station	2023-08-15	2023-09-01	DataTech	Running	90.000000	0.000000	10.00	Ultra-low temperature monitoring in cryogenic research
45	DC-HUM0	Zero Humidity Station	2023-09-20	2023-10-05	DataTech	Running	25.000000	55.000000	500.00	Extremely dry environment monitoring
46	DC-VACUUM	Vacuum Station	2023-10-25	2023-11-10	DataTech	Running	0.000000	0.000000	100000.00	Vacuum environment monitoring in space simulation
47	DC-ULTRA	Ultra Low Temp Station	2023-11-30	2023-12-15	DataTech	Running	90.000000	0.000000	10.00	Ultra-low temperature monitoring in cryogenic research
48	DC-HIGHTEMP	High Temperature Station	2023-12-20	2024-01-05	DataTech	Running	20.000000	40.000000	200.00	High temperature monitoring in industrial furnace
49	DC-MAXHUM	Saturation Station	2024-01-10	2024-01-25	DataTech	Running	10.000000	120.000000	50.00	Maximum humidity monitoring in tropical environment
50	DC-STDPRES	Sea Level Station	2024-02-01	2024-02-15	DataTech	Running	40.000000	116.000000	0.00	Standard atmospheric pressure monitoring at sea level
51	DC-EXTREME	Plasma Research Station	2024-02-10	2024-02-25	DataTech	Running	35.000000	139.000000	100.00	Extreme temperature monitoring in plasma physics research
52	DC-3000A	Mountain Station A	2024-01-15	2024-02-01	DataTech	Running	35.000000	102.000000	3000.00	High altitude temperature monitoring
53	DC-2900A	Mountain Station B	2024-01-15	2024-02-01	DataTech	Running	35.000000	102.000000	2900.00	High altitude temperature monitoring
54	DC-TEMP24	24H Temperature Station	2024-02-05	2024-02-20	DataTech	Running	40.000000	116.000000	100.00	24-hour continuous temperature monitoring
55	DC-URBAN	City Center	2024-01-20	2024-02-05	DataTech	Running	40.758900	-73.985100	50.00	Urban temperature monitoring in city center
56	DC-SUBURB	Suburban Area	2024-01-20	2024-02-05	DataTech	Running	40.800000	-74.000000	80.00	Suburban temperature monitoring
57	DC-HIGHTEMP	High Temperature Facility	2024-01-25	2024-02-10	DataTech	Running	35.000000	139.000000	200.00	High temperature industrial monitoring
58	DC-ACCURATE	Precision Temperature Station	2024-02-01	2024-02-15	DataTech	Running	40.000000	116.000000	100.00	High accuracy temperature monitoring
59	DC-HUMACC	High Accuracy Humidity Station	2024-02-08	2024-02-22	DataTech	Running	35.000000	115.000000	150.00	High accuracy humidity monitoring
60	DC-PRESACC	High Accuracy Pressure Station	2024-02-12	2024-02-27	DataTech	Running	40.000000	116.000000	0.00	High accuracy sea level pressure monitoring
61	DC-HUM200P	Abnormal Accuracy Station	2024-02-15	2024-03-01	DataTech	Running	30.000000	120.000000	100.00	Monitoring station with abnormal accuracy reading
62	DC-TEMPSTAT	Temperature Statistics Station	2024-02-18	2024-03-05	DataTech	Running	40.000000	116.000000	100.00	Temperature data collection for statistical analysis
63	DC-HUMSTAT	Humidity Statistics Station	2024-02-20	2024-03-07	DataTech	Running	35.000000	115.000000	150.00	Humidity data collection for statistical analysis
64	DC-PRESSTAT	Pressure Statistics Station	2024-02-22	2024-03-08	DataTech	Running	35.000000	102.000000	500.00	Pressure data collection at 500m altitude
65	DC-TEMPTHRESH	Temperature Threshold Station	2024-02-25	2024-03-12	DataTech	Running	40.000000	116.000000	100.00	Temperature data collection for threshold analysis
66	DC-HUMBELOW	Low Humidity Station	2024-02-28	2024-03-15	DataTech	Running	35.000000	115.000000	200.00	Humidity data collection for low threshold analysis
67	DC-STDPRESSURE	Standard Pressure Station	2024-03-01	2024-03-18	DataTech	Running	40.000000	116.000000	0.00	Sea level pressure monitoring
68	DC-HIGHFREQ	High Frequency Station	2024-03-05	2024-03-22	DataTech	Running	40.000000	116.000000	100.00	High frequency temperature data collection
69	DC-TEMPNOTIFY	Temperature Notification Station	2024-03-08	2024-03-25	DataTech	Running	40.000000	116.000000	100.00	Temperature monitoring for notification system
70	DC-HUMPROCESS	Humidity Process Station	2024-03-12	2024-03-29	DataTech	Running	35.000000	115.000000	150.00	Humidity monitoring for data processing
71	DC-PRESNOTIFY	Pressure Notification Station	2024-03-15	2024-04-01	DataTech	Running	40.000000	116.000000	0.00	Sea level pressure monitoring for notification
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: datacollectionnotificationrecord datacollectionnotificationrecord_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datacollectionnotificationrecord
    ADD CONSTRAINT datacollectionnotificationrecord_pkey PRIMARY KEY (id);


--
-- Name: datacollectionrecord datacollectionrecord_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datacollectionrecord
    ADD CONSTRAINT datacollectionrecord_pkey PRIMARY KEY (id);


--
-- Name: datacollectionrule datacollectionrule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datacollectionrule
    ADD CONSTRAINT datacollectionrule_pkey PRIMARY KEY (id);


--
-- Name: datacollector datacollector_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.datacollector
    ADD CONSTRAINT datacollector_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

