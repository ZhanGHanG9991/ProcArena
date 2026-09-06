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
-- Name: charging_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.charging_records (
    record_id integer NOT NULL,
    vehicle_id integer,
    station_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    energy_consumed_kwh numeric(10,2),
    cost_usd numeric(10,2),
    initial_battery_percentage numeric(5,2),
    final_battery_percentage numeric(5,2),
    charging_type character varying(50),
    temperature_celsius numeric(5,2),
    weather_conditions character varying(255)
);


ALTER TABLE public.charging_records OWNER TO postgres;

--
-- Name: charging_stations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.charging_stations (
    station_id integer NOT NULL,
    station_name character varying(255) NOT NULL,
    location point NOT NULL,
    charging_speed_kw numeric(10,2),
    number_of_chargers integer,
    operator character varying(255),
    opening_hours character varying(255),
    cost_per_kwh numeric(10,2),
    is_24_hours smallint,
    parking_fee_usd numeric(10,2),
    has_restroom smallint,
    has_cafe smallint,
    is_covered smallint,
    is_solar_powered smallint
);


ALTER TABLE public.charging_stations OWNER TO postgres;

--
-- Name: driving_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.driving_records (
    record_id integer NOT NULL,
    vehicle_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    distance_km numeric(10,2),
    energy_consumed_kwh numeric(10,2),
    average_speed_kmh numeric(10,2),
    max_speed_kmh numeric(10,2),
    start_battery_percentage numeric(5,2),
    end_battery_percentage numeric(5,2),
    elevation_gain_m numeric(10,2),
    elevation_loss_m numeric(10,2),
    weather_conditions character varying(255),
    road_type character varying(50)
);


ALTER TABLE public.driving_records OWNER TO postgres;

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
-- Name: vehicles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vehicles (
    vehicle_id integer NOT NULL,
    manufacturer character varying(255) NOT NULL,
    model character varying(255) NOT NULL,
    production_year integer,
    battery_capacity_kwh numeric(10,2),
    range_km integer,
    weight_kg numeric(10,2),
    motor_power_kw numeric(10,2),
    charging_time_hours numeric(5,2),
    price_usd numeric(15,2),
    release_date date,
    top_speed_kmh numeric(10,2),
    acceleration_0_to_100_sec numeric(5,2),
    seating_capacity integer,
    drivetrain character varying(50),
    warranty_years integer,
    is_autonomous smallint,
    battery_health numeric(5,2) DEFAULT 100.00
);


ALTER TABLE public.vehicles OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: charging_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.charging_records (record_id, vehicle_id, station_id, start_time, end_time, energy_consumed_kwh, cost_usd, initial_battery_percentage, final_battery_percentage, charging_type, temperature_celsius, weather_conditions) FROM stdin;
1	1	1	2023-10-01 10:00:00	2023-10-01 12:30:00	50.00	15.00	20.00	80.00	Fast	25.00	Sunny
2	2	2	2023-10-02 14:00:00	2023-10-02 16:00:00	60.00	15.00	15.00	85.00	Ultra-Fast	28.00	Cloudy
3	3	3	2023-10-03 09:00:00	2023-10-03 11:00:00	40.00	8.00	10.00	70.00	Fast	22.00	Rainy
4	4	4	2023-10-04 18:00:00	2023-10-04 20:00:00	30.00	8.40	25.00	75.00	Fast	20.00	Clear
5	5	5	2023-10-05 12:00:00	2023-10-05 14:00:00	20.00	4.40	30.00	80.00	Standard	18.00	Sunny
7	12	6	2023-11-01 08:00:00	2023-11-01 09:00:00	1000.00	500.00	20.00	30.00	Ultra-Fast	25.00	Sunny
8	12	6	2023-11-02 09:00:00	2023-11-02 10:00:00	1000.00	500.00	25.00	35.00	Ultra-Fast	26.00	Cloudy
9	12	6	2023-11-03 10:00:00	2023-11-03 11:00:00	1000.00	500.00	30.00	40.00	Ultra-Fast	24.00	Rainy
10	12	6	2023-11-04 11:00:00	2023-11-04 12:00:00	1000.00	500.00	35.00	45.00	Ultra-Fast	23.00	Clear
11	12	6	2023-11-05 12:00:00	2023-11-05 13:00:00	1000.00	500.00	40.00	50.00	Ultra-Fast	22.00	Sunny
12	12	6	2023-11-06 13:00:00	2023-11-06 14:00:00	1000.00	500.00	45.00	55.00	Ultra-Fast	21.00	Cloudy
13	12	6	2023-11-07 14:00:00	2023-11-07 15:00:00	1000.00	500.00	50.00	60.00	Ultra-Fast	20.00	Rainy
14	12	6	2023-11-08 15:00:00	2023-11-08 16:00:00	1000.00	500.00	55.00	65.00	Ultra-Fast	19.00	Foggy
15	12	6	2023-11-09 16:00:00	2023-11-09 17:00:00	1000.00	500.00	60.00	70.00	Ultra-Fast	18.00	Snowy
16	12	6	2023-11-10 17:00:00	2023-11-10 18:00:00	1000.00	500.00	65.00	75.00	Ultra-Fast	17.00	Windy
17	12	6	2023-11-11 18:00:00	2023-11-11 19:00:00	1000.00	500.00	70.00	80.00	Ultra-Fast	16.00	Stormy
18	13	1	2023-11-20 09:00:00	2023-11-20 10:00:00	15.00	4.50	30.00	40.00	Standard	20.00	Clear
19	14	7	2023-11-01 08:00:00	2023-11-01 08:30:00	42.00	10.50	30.00	40.00	Fast	25.00	Sunny
20	14	7	2023-11-01 09:00:00	2023-11-01 09:30:00	42.00	10.50	35.00	45.00	Fast	24.00	Cloudy
21	14	7	2023-11-01 10:00:00	2023-11-01 10:30:00	42.00	10.50	40.00	50.00	Fast	23.00	Rainy
22	14	7	2023-11-01 11:00:00	2023-11-01 11:30:00	42.00	10.50	45.00	55.00	Fast	22.00	Foggy
23	14	7	2023-11-01 12:00:00	2023-11-01 12:30:00	42.00	10.50	50.00	60.00	Fast	21.00	Snowy
24	14	7	2023-11-01 13:00:00	2023-11-01 13:30:00	42.00	10.50	55.00	65.00	Fast	20.00	Windy
25	14	7	2023-11-01 14:00:00	2023-11-01 14:30:00	42.00	10.50	60.00	70.00	Fast	19.00	Clear
26	14	7	2023-11-01 15:00:00	2023-11-01 15:30:00	42.00	10.50	65.00	75.00	Fast	18.00	Hazy
27	14	7	2023-11-01 16:00:00	2023-11-01 16:30:00	42.00	10.50	70.00	80.00	Fast	17.00	Overcast
28	14	7	2023-11-01 17:00:00	2023-11-01 17:30:00	42.00	10.50	75.00	85.00	Fast	16.00	Mist
29	14	7	2023-11-01 18:00:00	2023-11-01 18:30:00	42.00	10.50	80.00	90.00	Fast	15.00	Thunderstorm
39	18	1	2023-11-15 14:00:00	2023-11-15 15:00:00	80.00	24.00	20.00	80.00	Ultra-Fast	35.00	Sunny
44	22	8	2023-11-20 08:00:00	2023-11-20 09:00:00	50.00	17.50	20.00	80.00	Ultra-Fast	28.00	Clear
45	22	8	2023-11-20 09:00:00	2023-11-20 10:00:00	50.00	17.50	25.00	85.00	Ultra-Fast	27.00	Cloudy
46	22	8	2023-11-20 10:00:00	2023-11-20 11:00:00	50.00	17.50	30.00	90.00	Ultra-Fast	26.00	Rainy
47	23	8	2023-11-20 09:00:00	2023-11-20 10:00:00	50.00	17.50	25.00	85.00	Ultra-Fast	27.00	Cloudy
48	24	8	2023-11-20 10:00:00	2023-11-20 11:00:00	50.00	17.50	30.00	90.00	Ultra-Fast	26.00	Rainy
50	30	9	2023-11-20 08:00:00	2023-11-20 09:00:00	50.00	17.50	20.00	80.00	Ultra-Fast	28.00	Clear
51	31	9	2023-11-20 09:00:00	2023-11-20 10:00:00	50.00	17.50	25.00	85.00	Ultra-Fast	27.00	Cloudy
52	32	9	2023-11-20 10:00:00	2023-11-20 11:00:00	50.00	17.50	30.00	90.00	Ultra-Fast	26.00	Rainy
60	33	1	2023-12-01 08:00:00	2023-12-01 09:00:00	65.00	19.50	40.00	70.00	Ultra-Fast	4.00	Snowy
61	33	1	2023-12-02 09:00:00	2023-12-02 10:00:00	65.00	19.50	70.00	95.00	Ultra-Fast	3.00	Blizzard
62	34	1	2023-12-10 07:00:00	2023-12-10 08:00:00	42.00	14.70	30.00	80.00	Ultra-Fast	25.00	Clear
63	36	10	2023-08-01 14:00:00	2023-08-01 15:00:00	36.00	14.40	20.00	60.00	Ultra-Fast	38.00	Sunny
64	37	11	2023-12-01 08:00:00	2023-12-01 09:00:00	10.00	3.00	40.00	50.00	Ultra-Fast	25.00	Clear
65	37	11	2023-12-02 09:00:00	2023-12-02 10:00:00	15.00	4.50	50.00	65.00	Ultra-Fast	26.00	Cloudy
66	37	11	2023-12-03 10:00:00	2023-12-03 11:00:00	20.00	6.00	65.00	80.00	Ultra-Fast	27.00	Rainy
67	38	12	2023-07-15 15:00:00	2023-07-15 16:00:00	40.00	16.00	20.00	60.00	Ultra-Fast	37.00	Sunny
68	38	10	2023-07-16 16:00:00	2023-07-16 17:00:00	42.67	17.07	25.00	65.00	Ultra-Fast	39.00	Clear
69	38	13	2023-08-10 14:00:00	2023-08-10 15:00:00	50.00	15.00	20.00	70.00	Ultra-Fast	38.00	Clear
70	38	13	2023-08-11 15:00:00	2023-08-11 16:00:00	50.00	15.00	25.00	75.00	Ultra-Fast	39.00	Sunny
71	38	13	2023-08-12 16:00:00	2023-08-12 17:00:00	50.00	15.00	30.00	80.00	Ultra-Fast	40.00	Cloudy
72	38	13	2023-08-13 17:00:00	2023-08-13 18:00:00	50.00	15.00	35.00	85.00	Ultra-Fast	41.00	Rainy
73	38	13	2023-08-14 18:00:00	2023-08-14 19:00:00	50.00	15.00	40.00	90.00	Ultra-Fast	42.00	Thunderstorm
74	38	13	2023-08-15 19:00:00	2023-08-15 20:00:00	50.00	15.00	45.00	95.00	Ultra-Fast	43.00	Stormy
75	39	1	2023-11-01 08:00:00	2023-11-01 09:00:00	20.00	7.00	40.00	60.00	Fast	25.00	Sunny
76	39	1	2023-11-02 08:00:00	2023-11-02 09:00:00	20.00	7.00	45.00	65.00	Fast	24.00	Cloudy
77	39	1	2023-11-03 08:00:00	2023-11-03 09:00:00	20.00	7.00	50.00	70.00	Fast	23.00	Rainy
78	39	1	2023-11-06 08:00:00	2023-11-06 09:00:00	20.00	7.00	55.00	75.00	Fast	22.00	Clear
79	39	1	2023-11-07 08:00:00	2023-11-07 09:00:00	20.00	7.00	60.00	80.00	Fast	21.00	Foggy
80	39	1	2023-11-11 10:00:00	2023-11-11 11:00:00	30.00	10.50	70.00	90.00	Fast	20.00	Sunny
81	39	1	2023-11-12 11:00:00	2023-11-12 12:00:00	30.00	10.50	75.00	95.00	Fast	19.00	Clear
82	40	1	2023-11-06 09:00:00	2023-11-06 10:00:00	20.00	6.00	40.00	60.00	Fast	22.00	Clear
83	40	1	2023-11-07 09:00:00	2023-11-07 10:00:00	20.00	6.00	60.00	80.00	Fast	23.00	Cloudy
84	40	1	2023-11-08 09:00:00	2023-11-08 10:00:00	20.00	6.00	80.00	100.00	Fast	24.00	Rainy
85	40	1	2023-11-09 09:00:00	2023-11-09 10:00:00	20.00	6.00	20.00	40.00	Fast	25.00	Foggy
86	40	1	2023-11-10 09:00:00	2023-11-10 10:00:00	20.00	6.00	40.00	60.00	Fast	26.00	Overcast
87	40	1	2023-11-11 10:00:00	2023-11-11 11:00:00	40.00	12.00	60.00	80.00	Fast	20.00	Sunny
88	40	1	2023-11-12 11:00:00	2023-11-12 12:00:00	40.00	12.00	80.00	100.00	Fast	21.00	Clear
89	41	14	2023-10-10 08:00:00	2023-10-10 09:00:00	50.00	22.50	20.00	60.00	Fast	15.00	Clear
90	42	1	2023-12-20 08:00:00	2023-12-20 09:00:00	61.00	18.30	10.00	100.00	Ultra-Fast	25.00	Clear
91	43	1	2023-12-25 08:00:00	2023-12-25 09:00:00	91.00	27.30	10.00	100.00	Ultra-Fast	22.00	Clear
92	44	12	2023-12-24 20:00:00	2023-12-24 21:00:00	70.00	21.00	20.00	90.00	Ultra-Fast	25.00	Clear
93	45	16	2023-11-20 14:00:00	2023-11-20 15:00:00	60.00	21.00	20.00	80.00	Ultra-Fast	25.00	Rainy
94	46	16	2023-07-15 10:00:00	2023-07-15 11:00:00	51.00	25.50	15.00	100.00	Fast	45.00	Clear
95	47	17	2023-12-01 07:30:00	2023-12-01 08:00:00	40.00	12.00	30.00	70.00	Fast	25.00	Sunny
96	51	18	2023-12-01 00:00:00	2023-12-02 00:00:00	150.00	52.50	0.00	100.00	Ultra-Fast	28.00	Clear
97	52	18	2023-12-02 00:00:00	2023-12-03 00:00:00	150.00	52.50	0.00	100.00	Ultra-Fast	29.00	Cloudy
98	53	18	2023-12-03 00:00:00	2023-12-04 00:00:00	150.00	52.50	0.00	100.00	Ultra-Fast	30.00	Rainy
99	30	18	2023-12-04 00:00:00	2023-12-05 00:00:00	150.00	52.50	0.00	100.00	Ultra-Fast	31.00	Storm
101	54	20	2023-11-17 14:00:00	2023-11-17 15:00:00	30.00	9.00	60.00	80.00	Ultra-Fast	25.00	Clear
102	55	20	2023-08-01 08:00:00	2023-08-01 09:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	36.00	Sunny
103	55	20	2023-08-02 09:00:00	2023-08-02 10:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	37.00	Clear
104	55	20	2023-08-03 10:00:00	2023-08-03 11:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	38.00	Cloudy
105	55	20	2023-08-04 11:00:00	2023-08-04 12:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	39.00	Rainy
106	55	20	2023-08-05 12:00:00	2023-08-05 13:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	40.00	Thunderstorm
107	55	20	2023-08-06 13:00:00	2023-08-06 14:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	41.00	Stormy
108	55	20	2023-08-07 14:00:00	2023-08-07 15:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	42.00	Clear
109	55	20	2023-08-08 15:00:00	2023-08-08 16:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	43.00	Hazy
110	55	20	2023-08-09 16:00:00	2023-08-09 17:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	44.00	Overcast
111	55	20	2023-08-10 17:00:00	2023-08-10 18:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	45.00	Hot
112	55	20	2023-08-11 08:00:00	2023-08-11 09:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	36.00	Sunny
113	55	20	2023-08-12 09:00:00	2023-08-12 10:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	37.00	Clear
114	55	20	2023-08-13 10:00:00	2023-08-13 11:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	38.00	Cloudy
115	55	20	2023-08-14 11:00:00	2023-08-14 12:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	39.00	Rainy
116	55	20	2023-08-15 12:00:00	2023-08-15 13:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	40.00	Foggy
117	55	20	2023-08-16 13:00:00	2023-08-16 14:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	41.00	Snow
118	55	20	2023-08-17 14:00:00	2023-08-17 15:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	42.00	Blizzard
119	55	20	2023-08-18 15:00:00	2023-08-18 16:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	43.00	Windy
120	55	20	2023-08-19 16:00:00	2023-08-19 17:00:00	80.00	24.00	20.00	70.00	Ultra-Fast	44.00	Mist
121	55	20	2023-08-20 17:00:00	2023-08-20 18:00:00	80.00	24.00	70.00	20.00	Ultra-Fast	45.00	Hail
122	55	20	2023-08-21 18:00:00	2023-08-21 19:00:00	80.00	24.00	20.00	70.00	Standard	46.00	Clear
123	56	20	2023-08-20 08:00:00	2023-08-20 09:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	25.00	Sunny
124	56	20	2023-08-23 09:00:00	2023-08-23 10:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	26.00	Clear
125	56	20	2023-08-26 10:00:00	2023-08-26 11:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	27.00	Cloudy
126	56	20	2023-08-29 11:00:00	2023-08-29 12:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	28.00	Rainy
127	56	20	2023-09-01 12:00:00	2023-09-01 13:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	29.00	Foggy
128	56	20	2023-09-04 13:00:00	2023-09-04 14:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	30.00	Snowy
129	56	20	2023-09-07 14:00:00	2023-09-07 15:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	31.00	Stormy
130	56	20	2023-09-10 15:00:00	2023-09-10 16:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	32.00	Hail
131	56	20	2023-09-13 16:00:00	2023-09-13 17:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	33.00	Mist
132	56	20	2023-09-16 17:00:00	2023-09-16 18:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	34.00	Hot
133	56	20	2023-09-19 18:00:00	2023-09-19 19:00:00	70.00	21.00	10.00	95.00	Ultra-Fast	35.00	Sunny
134	1	1	2023-07-15 12:00:00	2023-07-15 13:00:00	85.00	25.50	80.00	95.00	Ultra-Fast	42.00	Clear
135	1	1	2023-07-15 13:30:00	2023-07-15 14:30:00	85.00	25.50	95.00	100.00	Ultra-Fast	41.00	Clear
136	57	1	2023-12-01 08:00:00	2023-12-01 09:00:00	60.00	18.00	20.00	80.00	Standard	3.00	Snow
137	57	1	2023-12-02 09:00:00	2023-12-02 10:00:00	60.00	18.00	80.00	100.00	Standard	4.00	Frost
138	57	1	2023-12-03 10:00:00	2023-12-03 11:00:00	60.00	18.00	10.00	70.00	Standard	3.50	Blizzard
139	57	1	2023-12-04 11:00:00	2023-12-04 12:00:00	60.00	18.00	70.00	90.00	Standard	4.50	Clear
140	58	1	2023-12-05 14:00:00	2023-12-05 15:00:00	60.00	18.00	60.00	80.00	Standard	30.00	Sunny
141	59	21	2023-10-05 08:00:00	2023-10-05 09:00:00	90.00	36.00	20.00	80.00	Standard	3.00	Snow
142	59	21	2023-10-15 10:00:00	2023-10-15 11:00:00	60.00	24.00	50.00	90.00	Standard	2.00	Blizzard
143	60	21	2023-10-25 12:00:00	2023-10-25 14:00:00	170.00	68.00	30.00	70.00	Standard	1.00	Stormy
144	64	22	2023-11-06 14:00:00	2023-11-06 15:00:00	50.00	17.50	60.00	80.00	Fast	25.00	Sunny
145	64	23	2023-11-07 15:00:00	2023-11-07 16:00:00	50.00	15.00	80.00	100.00	Ultra-Fast	26.00	Clear
146	65	24	2023-11-22 12:00:00	2023-11-22 13:00:00	100.00	100.00	50.00	100.00	Ultra-Fast	25.00	Magnetic_Storm
\.


--
-- Data for Name: charging_stations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.charging_stations (station_id, station_name, location, charging_speed_kw, number_of_chargers, operator, opening_hours, cost_per_kwh, is_24_hours, parking_fee_usd, has_restroom, has_cafe, is_covered, is_solar_powered) FROM stdin;
1	SuperCharge Station 1	(34.0522,-118.244)	120.00	10	Tesla	24/7	0.30	1	5.00	1	1	1	0
2	NIO Power Station 1	(31.2304,121.474)	150.00	8	NIO	06:00-22:00	0.25	0	3.00	1	0	1	1
3	BYD Charging Hub	(22.3964,114.109)	100.00	12	BYD	07:00-23:00	0.20	0	2.50	0	0	0	0
4	Xpeng Charging Point	(23.1291,113.264)	90.00	6	Xpeng	08:00-20:00	0.28	0	4.00	1	1	1	1
5	Li Auto Charging Station	(39.9042,116.407)	80.00	4	Li Auto	09:00-21:00	0.22	0	3.50	0	0	0	0
6	HyperCharge Hub	(40.7128,-74.006)	250.00	15	GreenEnergy Co	00:00-24:00	0.50	1	10.00	1	1	1	1
7	LowEfficiency Hub	(37.751,-97.821)	100.00	8	GreenEnergy Co	06:00-22:00	0.25	0	3.00	0	1	1	0
8	PeakPower Hub	(39.9042,116.407)	120.00	5	FastCharge Inc	00:00-24:00	0.35	1	5.00	1	1	1	0
9	PeakPower Hub	(39.9042,116.407)	120.00	5	FastCharge Inc	00:00-24:00	0.35	1	5.00	1	1	1	0
10	HeatWave Charge	(34.0522,-118.244)	250.00	8	FastCharge Co	00:00-24:00	0.40	1	6.00	1	1	1	0
11	GrowthCharge Hub	(40.7128,-74.006)	150.00	10	GreenCharge Inc	00:00-24:00	0.30	1	4.00	1	1	1	1
12	SunnyPeak Charge	(34.0522,-118.244)	180.00	12	SolarCharge Co	00:00-24:00	0.40	1	5.00	1	1	0	1
13	HeatLoss Hub	(31.2304,121.474)	100.00	8	GreenCharge Co	00:00-24:00	0.30	1	5.00	1	1	0	0
14	HighAltitude Peak	(0,0)	150.00	6	MountainCharge Co	06:00-22:00	0.45	0	8.00	1	1	1	1
15	SnowCover Charge	(40.7128,-74.006)	180.00	10	Tesla	24/7	0.30	1	5.00	1	1	1	0
16	RainyPeak Charge	(31.2304,121.474)	150.00	8	FastCharge Inc	06:00-22:00	0.35	0	3.00	0	0	0	0
17	EarlyCharge Hub	(34.0522,-118.244)	120.00	5	FastCharge Co	08:00-20:00	0.30	0	2.00	0	0	0	1
18	NonStop Charge	(39.9042,116.407)	150.00	1	GreenCharge Co	00:00-12:00	0.35	0	0.00	0	0	0	1
20	CoveredPeak Hub 2	(34.0522,-118.244)	250.00	10	Tesla	00:00-24:00	0.30	1	5.00	1	1	1	1
21	PolarCharge Hub	(85.0522,-170.244)	150.00	8	SnowCharge Co	00:00-24:00	0.40	1	6.00	1	1	1	1
22	PowerRange Hub	(34.0522,-118.244)	120.00	6	FastCharge Co	00:00-24:00	0.35	1	4.00	0	0	1	0
23	PowerPeak Station	(40.7128,-74.006)	200.00	8	Tesla	00:00-23:59	0.30	1	5.00	1	1	1	1
24	QuantumStorm Hub	(0,0)	1000.00	3	QuantumCharge Co	00:00-24:00	1.00	1	0.00	0	0	0	1
\.


--
-- Data for Name: driving_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.driving_records (record_id, vehicle_id, start_time, end_time, distance_km, energy_consumed_kwh, average_speed_kmh, max_speed_kmh, start_battery_percentage, end_battery_percentage, elevation_gain_m, elevation_loss_m, weather_conditions, road_type) FROM stdin;
1	1	2023-10-01 08:00:00	2023-10-01 10:00:00	150.00	30.00	75.00	120.00	90.00	60.00	200.00	100.00	Sunny	Highway
2	2	2023-10-02 12:00:00	2023-10-02 14:00:00	120.00	25.00	60.00	100.00	85.00	65.00	150.00	80.00	Cloudy	City
3	3	2023-10-03 07:00:00	2023-10-03 09:00:00	100.00	20.00	50.00	90.00	70.00	50.00	100.00	50.00	Rainy	Rural
4	4	2023-10-04 16:00:00	2023-10-04 18:00:00	80.00	15.00	40.00	80.00	75.00	60.00	50.00	30.00	Clear	City
5	5	2023-10-05 10:00:00	2023-10-05 12:00:00	60.00	10.00	30.00	60.00	80.00	70.00	20.00	10.00	Sunny	Rural
6	11	2023-11-01 08:00:00	2023-11-01 09:45:00	100.00	30.00	70.00	120.00	50.00	20.00	100.00	50.00	Sunny	Highway
30	15	2023-11-01 08:00:00	2023-11-01 12:00:00	160.00	40.00	40.00	100.00	90.00	70.00	200.00	1.50	Sunny	Highway
31	15	2023-11-02 09:00:00	2023-11-02 13:00:00	160.00	40.00	40.00	100.00	70.00	50.00	150.00	1.20	Cloudy	Highway
32	15	2023-11-03 10:00:00	2023-11-03 14:00:00	160.00	40.00	40.00	100.00	50.00	30.00	100.00	0.80	Rainy	Highway
33	16	2023-11-01 07:00:00	2023-11-01 11:00:00	160.00	38.00	40.00	95.00	85.00	65.00	180.00	1.00	Clear	Highway
34	16	2023-11-02 08:00:00	2023-11-02 12:00:00	160.00	38.00	40.00	95.00	65.00	45.00	150.00	0.90	Sunny	Highway
35	16	2023-11-03 09:00:00	2023-11-03 13:00:00	160.00	38.00	40.00	95.00	45.00	25.00	120.00	0.70	Foggy	Highway
36	17	2023-11-01 06:00:00	2023-11-01 10:00:00	160.00	35.00	40.00	90.00	80.00	60.00	100.00	0.50	Windy	Highway
37	17	2023-11-02 07:00:00	2023-11-02 11:00:00	160.00	35.00	40.00	90.00	60.00	40.00	80.00	0.40	Snowy	Highway
38	17	2023-11-03 08:00:00	2023-11-03 12:00:00	160.00	35.00	40.00	90.00	40.00	20.00	50.00	0.30	Stormy	Highway
39	19	2023-10-01 08:00:00	2023-10-01 10:00:00	100.00	10.00	50.00	120.00	80.00	70.00	100.00	50.00	Sunny	Highway
40	19	2023-10-02 12:00:00	2023-10-02 14:00:00	100.00	12.50	50.00	120.00	75.00	60.00	120.00	60.00	Heatwave	Highway
41	19	2023-10-03 09:00:00	2023-10-03 11:00:00	100.00	13.50	50.00	120.00	70.00	55.00	150.00	80.00	Snow	Highway
42	20	2023-11-20 08:00:00	2023-11-20 12:00:00	150.00	80.00	37.50	100.00	20.00	100.00	300.00	300.00	Snow	Mountain
43	21	2023-11-25 08:00:00	2023-11-25 10:00:00	80.00	0.82	40.00	90.00	90.00	95.00	100.00	250.00	Snowy	Mountain
44	35	2023-12-25 09:00:00	2023-12-25 10:00:00	20.00	-1.00	20.00	60.00	95.00	96.00	100.00	350.00	Snowy	Mountain
45	42	2023-12-19 09:00:00	2023-12-19 10:00:00	50.00	15.00	50.00	100.00	80.00	70.00	100.00	50.00	Sunny	Highway
46	43	2023-12-24 09:00:00	2023-12-24 10:00:00	30.00	10.00	30.00	80.00	90.00	80.00	50.00	30.00	Sunny	City
47	44	2023-12-25 08:00:00	2023-12-25 10:00:00	240.00	60.00	120.00	200.00	85.00	65.00	100.00	50.00	Blizzard	Highway
48	48	2023-12-01 09:00:00	2023-12-01 11:00:00	120.00	30.00	60.00	120.00	80.00	50.00	100.00	50.00	Rainy	Highway
49	49	2023-12-02 10:00:00	2023-12-02 12:00:00	160.00	40.00	80.00	140.00	70.00	50.00	150.00	75.00	Snow	Mountain
50	50	2023-12-03 11:00:00	2023-12-03 13:00:00	200.00	50.00	100.00	160.00	60.00	30.00	200.00	100.00	Rainy	Highway
53	54	2023-11-15 08:00:00	2023-11-15 10:00:00	165.00	45.00	82.50	130.00	80.00	70.00	100.00	60.00	Rainy	Highway
54	54	2023-11-16 09:00:00	2023-11-16 11:00:00	170.00	46.00	85.00	135.00	70.00	60.00	110.00	70.00	Cloudy	Highway
55	2	2023-10-02 14:00:00	2023-10-02 16:00:00	120.00	38.00	60.00	100.00	85.00	65.00	150.00	80.00	Heavy Rain	Highway
56	61	2023-10-15 09:00:00	2023-10-15 10:00:00	30.00	5.00	30.00	80.00	50.00	60.00	50.00	600.00	Snowy	Mountain
57	62	2023-10-20 10:00:00	2023-10-20 11:00:00	25.00	3.00	25.00	70.00	40.00	90.00	100.00	640.00	Clear	Mountain
58	64	2023-11-01 08:00:00	2023-11-01 09:00:00	100.00	100.00	100.00	120.00	80.00	70.00	100.00	50.00	Sunny	Highway
59	64	2023-11-02 09:00:00	2023-11-02 10:00:00	100.00	120.00	100.00	120.00	70.00	60.00	150.00	60.00	Clear	Highway
60	64	2023-11-03 10:00:00	2023-11-03 11:00:00	100.00	140.00	100.00	120.00	60.00	50.00	200.00	70.00	Cloudy	Highway
61	64	2023-11-04 11:00:00	2023-11-04 12:00:00	100.00	160.00	100.00	120.00	50.00	40.00	250.00	80.00	Rainy	Highway
62	64	2023-11-05 12:00:00	2023-11-05 13:00:00	100.00	180.00	100.00	120.00	40.00	30.00	300.00	90.00	Snowy	Highway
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
-- Data for Name: vehicles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vehicles (vehicle_id, manufacturer, model, production_year, battery_capacity_kwh, range_km, weight_kg, motor_power_kw, charging_time_hours, price_usd, release_date, top_speed_kmh, acceleration_0_to_100_sec, seating_capacity, drivetrain, warranty_years, is_autonomous, battery_health) FROM stdin;
1	Tesla	Model S	2022	100.00	600	2100.00	500.00	8.50	79990.00	2022-01-15	250.00	2.30	5	AWD	4	1	100.00
2	NIO	ET7	2023	150.00	700	2200.00	480.00	10.00	69900.00	2023-03-20	240.00	3.80	5	AWD	5	1	88.00
3	BYD	Han EV	2022	85.00	550	2000.00	360.00	9.00	45900.00	2022-05-10	230.00	3.90	5	RWD	6	0	100.00
4	Xpeng	P7	2023	80.00	500	1900.00	300.00	8.00	39900.00	2023-02-01	220.00	4.30	5	RWD	5	1	85.00
5	Li Auto	Li ONE	2022	40.50	180	2300.00	240.00	6.00	46900.00	2022-07-25	180.00	6.50	6	AWD	5	0	100.00
6	Tesla	Model S	2022	100.00	600	2100.00	500.00	8.50	79990.00	2022-01-15	250.00	2.30	5	AWD	4	1	100.00
7	NIO	ET7	2023	150.00	700	2200.00	480.00	10.00	69900.00	2023-03-20	240.00	3.80	5	AWD	5	1	100.00
8	BYD	Han EV	2022	85.00	550	2000.00	360.00	9.00	45900.00	2022-05-10	230.00	3.90	5	RWD	6	0	100.00
9	Xpeng	P7	2023	80.00	500	1900.00	300.00	8.00	39900.00	2023-02-01	220.00	4.30	5	RWD	5	1	100.00
10	Li Auto	Li ONE	2022	40.50	180	2300.00	240.00	6.00	46900.00	2022-07-25	180.00	6.50	6	AWD	5	0	100.00
11	GreenPower Motors	HyperDrive X	2023	70.00	400	1800.00	200.00	7.00	35000.00	2023-01-01	200.00	5.00	5	AWD	5	1	90.00
12	FutureDrive Inc	TurboBlade X	2023	100.00	600	1800.00	400.00	6.00	80000.00	2023-01-01	260.00	2.50	4	AWD	5	1	95.00
13	EcoDrive Motors	EcoBlade X	2023	120.00	500	2000.00	150.00	10.00	60000.00	2023-05-15	200.00	4.50	5	AWD	6	1	95.00
14	EcoDrive Motors	EcoBlade Z	2023	120.00	500	2000.00	150.00	10.00	60000.00	2023-05-15	200.00	4.50	5	AWD	6	1	95.00
15	GreenDrive Inc.	EcoBlade X	2023	80.00	400	1800.00	200.00	8.00	45000.00	2023-01-10	220.00	5.00	5	RWD	5	0	90.00
16	GreenDrive Inc.	EcoBlade Y	2023	85.00	420	1700.00	180.00	7.00	42000.00	2023-01-10	210.00	5.50	5	FWD	5	0	88.00
17	GreenDrive Inc.	EcoBlade Z	2023	90.00	450	1750.00	220.00	7.50	48000.00	2023-01-10	230.00	4.80	5	AWD	6	0	92.00
18	HeatBattery Tech	HeatBlade X	2023	95.00	500	2100.00	250.00	6.00	75000.00	2023-04-10	250.00	3.50	5	AWD	4	1	85.00
19	GreenDrive Motors	ExtremeBlade X	2023	85.00	450	2000.00	200.00	7.00	50000.00	2023-03-10	220.00	4.00	5	AWD	5	1	90.00
20	MountainDrive Co	PeakBlade X	2023	80.00	380	2200.00	250.00	8.00	58000.00	2023-06-01	180.00	5.50	5	AWD	5	1	95.00
21	AlpineTech Motors	EcoSummit X	2023	75.00	350	2200.00	180.00	6.50	48000.00	2023-07-15	180.00	5.20	5	AWD	5	1	92.00
22	UrbanDrive Motors	CityBlade Z	2023	60.00	300	1800.00	150.00	5.00	38000.00	2023-02-15	180.00	6.00	5	FWD	4	1	98.00
23	UrbanDrive Motors	CityBlade Z	2023	60.00	300	1800.00	150.00	5.00	38000.00	2023-02-15	180.00	6.00	5	FWD	4	1	98.00
24	UrbanDrive Motors	CityBlade Z	2023	60.00	300	1800.00	150.00	5.00	38000.00	2023-02-15	180.00	6.00	5	FWD	4	1	98.00
30	UrbanDrive Motors	CityBlade Z	2023	60.00	300	1800.00	150.00	5.00	38000.00	2023-02-15	180.00	6.00	5	FWD	4	1	98.00
31	UrbanDrive Motors	CityBlade Z	2023	60.00	300	1800.00	150.00	5.00	38000.00	2023-02-15	180.00	6.00	5	FWD	4	1	98.00
32	UrbanDrive Motors	CityBlade Z	2023	60.00	300	1800.00	150.00	5.00	38000.00	2023-02-15	180.00	6.00	5	FWD	4	1	98.00
33	ArcticDrive Co	FrostBlade Y	2023	75.00	320	2100.00	200.00	7.00	52000.00	2023-02-10	210.00	4.20	5	AWD	5	1	92.00
34	EfficiencyTech Inc	EfficiencyDrain X	2023	75.00	300	2100.00	180.00	6.00	48000.00	2023-05-20	190.00	5.00	5	AWD	5	1	95.00
35	MountainDrive Ltd	MountainBlade Z	2023	80.00	380	2200.00	200.00	7.00	55000.00	2023-09-01	180.00	5.00	5	AWD	5	1	90.00
36	HeatBattery Inc	Overheat X	2023	70.00	300	2300.00	220.00	5.00	62000.00	2023-08-15	240.00	3.80	4	AWD	4	1	88.00
37	SlopeTech Motors	GrowthBlade X	2023	80.00	350	2000.00	180.00	6.00	50000.00	2023-04-01	200.00	4.50	5	AWD	5	1	90.00
38	HeatDrive Tech	HeatBlade Z	2023	75.00	320	2100.00	190.00	6.50	53000.00	2023-06-10	210.00	4.00	5	RWD	4	1	89.00
39	WeekendDrive Co	WeekendBlade X	2023	80.00	400	1900.00	180.00	7.00	47000.00	2023-03-01	200.00	4.50	5	FWD	5	1	92.00
40	WeekendDrive Inc	WeekendBlade Z	2023	75.00	350	1800.00	170.00	6.00	42000.00	2023-05-01	190.00	5.00	5	AWD	5	1	95.00
41	AltitudeDrive Inc	PeakBlade Z	2023	80.00	300	2000.00	180.00	7.00	50000.00	2023-07-10	180.00	5.00	5	AWD	5	1	90.00
42	GhostDrive Inc	PhantomBlade X	2023	20.00	150	1800.00	150.00	5.00	35000.00	2023-01-01	180.00	6.00	5	FWD	4	0	95.00
43	GhostRider Motors	SpectreBlade X	2023	30.00	200	1900.00	160.00	5.50	40000.00	2023-03-15	200.00	5.50	5	AWD	5	1	98.00
44	SnowPilot Motors	BlizzardBlade X	2023	90.00	400	2200.00	250.00	6.00	75000.00	2023-02-10	250.00	3.80	5	AWD	5	1	93.00
45	StormDrive Co	RainBlade X	2023	80.00	350	2000.00	200.00	6.00	50000.00	2023-01-15	210.00	4.00	5	AWD	5	1	90.00
46	OverheatDrive Inc	ThermoBlade X	2023	60.00	300	1900.00	180.00	5.00	45000.00	2023-04-01	180.00	5.00	5	FWD	4	1	88.00
47	TimeViolation Motors	TimeBlade X	2023	75.00	350	1800.00	170.00	6.00	48000.00	2023-05-01	200.00	4.50	5	AWD	5	1	90.00
48	WeatherDrive Inc	WeatherBlade X	2023	80.00	400	2000.00	200.00	6.00	50000.00	2023-06-01	220.00	4.50	5	AWD	5	1	92.00
49	WeatherDrive Inc	WeatherBlade Y	2023	80.00	400	2000.00	200.00	6.00	50000.00	2023-06-01	220.00	4.50	5	AWD	5	1	92.00
50	WeatherDrive Inc	WeatherBlade Z	2023	80.00	400	2000.00	200.00	6.00	50000.00	2023-06-01	220.00	4.50	5	AWD	5	1	92.00
51	Workhorse Motors	WorkBlade X	2023	100.00	500	2000.00	200.00	8.00	60000.00	2023-01-01	200.00	5.00	5	AWD	5	1	95.00
52	Workhorse Motors	WorkBlade Y	2023	100.00	500	2000.00	200.00	8.00	60000.00	2023-01-01	200.00	5.00	5	AWD	5	1	95.00
53	Workhorse Motors	WorkBlade Z	2023	100.00	500	2000.00	200.00	8.00	60000.00	2023-01-01	200.00	5.00	5	AWD	5	1	95.00
54	AllWeather Drive	StormMaster Z	2023	120.00	650	2300.00	260.00	6.50	85000.00	2023-09-01	250.00	3.20	5	AWD	6	1	92.00
55	ExtremeDrive Tech	CycleBlade X	2023	80.00	600	1900.00	200.00	6.00	70000.00	2023-07-01	220.00	4.00	5	AWD	5	1	85.00
56	HybridDrive Co	HybridBlade X	2023	45.00	120	1700.00	150.00	4.50	42000.00	2023-05-10	180.00	6.50	5	PHEV	5	0	95.00
57	Tesla	Model S	2019	100.00	600	2100.00	200.00	8.00	79990.00	2019-01-15	250.00	2.30	5	AWD	4	1	90.00
58	SunDrive Inc	HeatBlade X	2022	85.00	450	2000.00	180.00	7.00	65000.00	2022-05-20	220.00	4.00	5	FWD	5	0	95.00
59	SnowDrive Inc	ArcticBlade X	2022	85.00	380	2000.00	180.00	7.00	50000.00	2022-04-10	200.00	4.80	5	AWD	5	1	92.00
60	SnowDrive Inc	ArcticBlade Y	2021	85.00	380	2000.00	180.00	7.00	50000.00	2021-05-15	200.00	4.80	5	AWD	5	1	95.00
61	MountainDrive Ltd	SummitBlade Z	2022	75.00	300	2200.00	210.00	6.50	58000.00	2022-06-15	190.00	4.20	5	AWD	5	1	89.00
62	AlpineTech Inc	PeakBlade Y	2021	80.00	350	2000.00	190.00	7.00	62000.00	2021-08-01	200.00	4.50	5	RWD	6	0	93.00
63	ValleyDrive Co	ValleyBlade X	2020	60.00	250	1800.00	160.00	5.00	40000.00	2020-03-10	180.00	5.00	5	FWD	4	1	85.00
64	HighwayDrive Inc	HighwayMaster X	2023	85.00	450	2100.00	200.00	6.00	65000.00	2023-01-01	220.00	4.00	5	AWD	5	1	95.00
65	QuantumDrive Inc	QBlade X	2023	200.00	1000	2500.00	501.00	2.00	150000.00	2023-08-01	300.00	2.00	4	AWD	7	1	98.00
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: charging_records charging_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.charging_records
    ADD CONSTRAINT charging_records_pkey PRIMARY KEY (record_id);


--
-- Name: charging_stations charging_stations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.charging_stations
    ADD CONSTRAINT charging_stations_pkey PRIMARY KEY (station_id);


--
-- Name: driving_records driving_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.driving_records
    ADD CONSTRAINT driving_records_pkey PRIMARY KEY (record_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: vehicles vehicles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vehicles
    ADD CONSTRAINT vehicles_pkey PRIMARY KEY (vehicle_id);


--
-- PostgreSQL database dump complete
--

