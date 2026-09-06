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
-- Name: station; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.station (
    "Station_ID" integer NOT NULL,
    "Name" text,
    "Annual_entry_exit" real,
    "Annual_interchanges" real,
    "Total_Passengers" real,
    "Location" text,
    "Main_Services" text,
    "Number_of_Platforms" integer
);


ALTER TABLE public.station OWNER TO postgres;

--
-- Name: train; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.train (
    "Train_ID" integer NOT NULL,
    "Name" text,
    "Time" text,
    "Service" text
);


ALTER TABLE public.train OWNER TO postgres;

--
-- Name: train_station; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.train_station (
    "Train_ID" integer NOT NULL,
    "Station_ID" integer NOT NULL
);


ALTER TABLE public.train_station OWNER TO postgres;

--
-- Data for Name: station; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.station ("Station_ID", "Name", "Annual_entry_exit", "Annual_interchanges", "Total_Passengers", "Location", "Main_Services", "Number_of_Platforms") FROM stdin;
1	London Waterloo	94.046	9.489	103.534	London	South Western Main Line West of England Main Line	19
2	London Victoria	76.231	9.157	85.38	London	Brighton Main Line Chatham Main Line	19
3	London Bridge	52.634	8.742	61.376	London	South Eastern Main Line Thameslink	12
4	London Liverpool Street	57.107	2.353	59.46	London	Great Eastern Main Line West Anglia Main Line	18
5	London Euston	36.609	3.832	40.44	London	West Coast Main Line	18
6	London Charing Cross	38.005	1.99	39.995	London	South Eastern Main Line	6
7	Birmingham New Street	31.214	5.118	36.331	Birmingham	West Coast Main Line Cross Country Route	13
8	London King's Cross	27.875	3.022	30.896	London	East Coast Main Line	12
9	Glasgow Central	26.639	3.018	29.658	Glasgow	West Coast Main Line	17
10	East Croydon	20.551	6.341	26.892	London	Brighton Main Line	6
11	London St Pancras	22.996	3.676	26.672	London	Midland Main Line Thameslink High-Speed 1 Eurostar	15
12	Stratford	21.797	2.064	23.862	London	Great Eastern Main Line Lea Valley Lines	15
\.


--
-- Data for Name: train; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.train ("Train_ID", "Name", "Time", "Service") FROM stdin;
1	Ananthapuri Express	17:15	Daily
2	Guruvayur Express	22:10	Daily
3	Guruvayur Express	4:49	Daily
4	Ananthapuri Express	11:35	Daily
5	Jayanthi Janatha Express	06:30	Daily
6	Island Express	11:15	Daily
7	Madurai Fast Passenger	21:49	Daily
8	Quilon Fast Passenger	04:55	Daily
9	Island Express	16:59	Daily
10	Jayanthi Janatha Express	10:38	Daily
11	Parasuram Express	04:20	Daily
\.


--
-- Data for Name: train_station; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.train_station ("Train_ID", "Station_ID") FROM stdin;
1	1
2	1
3	1
4	2
5	3
6	5
7	8
8	9
9	9
10	10
11	10
\.


--
-- Name: station station_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.station
    ADD CONSTRAINT station_pkey PRIMARY KEY ("Station_ID");


--
-- Name: train train_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.train
    ADD CONSTRAINT train_pkey PRIMARY KEY ("Train_ID");


--
-- Name: train_station train_station_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.train_station
    ADD CONSTRAINT train_station_pkey PRIMARY KEY ("Train_ID", "Station_ID");


--
-- PostgreSQL database dump complete
--

