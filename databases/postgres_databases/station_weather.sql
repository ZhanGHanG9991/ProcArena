--
-- PostgreSQL database dump
--

-- Dumped from database version 12.20 (Ubuntu 12.20-0ubuntu0.20.04.1)
-- Dumped by pg_dump version 12.20 (Ubuntu 12.20-0ubuntu0.20.04.1)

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
-- Name: route; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.route (
    train_id integer NOT NULL,
    station_id integer NOT NULL
);


ALTER TABLE public.route OWNER TO postgres;

--
-- Name: station; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.station (
    id integer NOT NULL,
    network_name text,
    services text,
    local_authority text
);


ALTER TABLE public.station OWNER TO postgres;

--
-- Name: train; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.train (
    id integer NOT NULL,
    train_number integer,
    name text,
    origin text,
    destination text,
    "time" text,
    "interval" text
);


ALTER TABLE public.train OWNER TO postgres;

--
-- Name: weekly_weather; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.weekly_weather (
    station_id integer NOT NULL,
    day_of_week text NOT NULL,
    high_temperature integer,
    low_temperature integer,
    precipitation real,
    wind_speed_mph integer
);


ALTER TABLE public.weekly_weather OWNER TO postgres;

--
-- Data for Name: route; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.route (train_id, station_id) FROM stdin;
1	1
1	2
1	3
2	1
2	3
2	7
3	4
4	6
4	2
5	1
6	5
7	4
7	5
7	8
8	8
9	7
9	8
10	9
\.


--
-- Data for Name: station; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.station (id, network_name, services, local_authority) FROM stdin;
1	Amersham	Metropolitan line and Chiltern Railways	Chiltern
2	Bushey	London Overground and London Midland	Watford
3	Brentwood	Greater Anglia	Brentwood
4	Broxbourne	Greater Anglia	Broxbourne
5	Carpenders Park	London Overground	Three Rivers
6	Chafford Hundred	c2c	Thurrock
7	Chalfont & Latimer	Metropolitan line and Chiltern Railways	Chiltern
8	Chesham	Metropolitan line	Chiltern
9	Cheshunt	Greater Anglia	Broxbourne
10	Chorleywood	Metropolitan line and Chiltern Railways	Three Rivers
11	Croxley	Metropolitan line	Three Rivers
\.


--
-- Data for Name: train; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.train (id, train_number, name, origin, destination, "time", "interval") FROM stdin;
1	16724	Ananthapuri Express	Trivandrum	Chennai	17:15	Daily
2	16127	Guruvayur Express	Chennai	Guruvayur	22:10	Daily
3	16128	Guruvayur Express	Guruvayur	Chennai	4:49	Daily
4	16723	Ananthapuri Express	Chennai	Trivandrum	11:35	Daily
5	16382	Jayanthi Janatha Express	Kanniyakumari	Mumbai	06:30	Daily
6	16525	Island Express	Kanniyakumari	Bangalore	11:15	Daily
7	56701	Madurai Fast Passenger	Quilon	Madurai	21:49	Daily
8	56700	Quilon Fast Passenger	Madurai	Quilon Junction	04:55	Daily
9	16526	Island Express	Bangalore	Kanniyakumari	16:59	Daily
10	16381	Jayanthi Janatha Express	Mumbai	Kanniyakumari	10:38	Daily
11	16650	Parasuram Express	Nagercoil	Mangalore	04:20	Daily
\.


--
-- Data for Name: weekly_weather; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.weekly_weather (station_id, day_of_week, high_temperature, low_temperature, precipitation, wind_speed_mph) FROM stdin;
1	Monday	59	54	90	13
1	Tuesday	66	55	20	12
1	Wednesday	60	52	10	14
1	Thursday	55	50	30	13
1	Friday	55	52	50	17
1	Saturday	55	52	50	14
1	Sunday	54	52	50	12
2	Monday	58	54	60	20
2	Tuesday	57	54	80	22
2	Wednesday	59	55	90	23
2	Thursday	59	56	70	24
3	Monday	49	46	30	10
3	Tuesday	50	49	50	9
3	Wednesday	55	54	60	8
4	Monday	58	54	70	7
10	Tuesday	59	52	90	22
\.


--
-- Name: route route_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.route
    ADD CONSTRAINT route_pkey PRIMARY KEY (train_id, station_id);


--
-- Name: station station_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_pkey PRIMARY KEY (id);


--
-- Name: train train_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.train
    ADD CONSTRAINT train_pkey PRIMARY KEY (id);


--
-- Name: weekly_weather weekly_weather_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.weekly_weather
    ADD CONSTRAINT weekly_weather_pkey PRIMARY KEY (station_id, day_of_week);


--
-- PostgreSQL database dump complete
--

