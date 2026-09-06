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
-- Name: airport; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airport (
    id integer NOT NULL,
    "City" text,
    "Country" text,
    "IATA" text,
    "ICAO" text,
    name text
);


ALTER TABLE public.airport OWNER TO postgres;

--
-- Name: flight; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.flight (
    id integer NOT NULL,
    "Vehicle_Flight_number" text,
    "integer" text,
    "Pilot" text,
    "Velocity" real,
    "Altitude" real,
    airport_id integer,
    company_id integer
);


ALTER TABLE public.flight OWNER TO postgres;

--
-- Name: operate_company; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.operate_company (
    id integer NOT NULL,
    name text,
    "Type" text,
    "Principal_activities" text,
    "Incorporated_in" text,
    "Group_Equity_Shareholding" real
);


ALTER TABLE public.operate_company OWNER TO postgres;

--
-- Data for Name: airport; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airport (id, "City", "Country", "IATA", "ICAO", name) FROM stdin;
1	Akureyri	Iceland	AEY	BIAR	Akureyri Airport
2	Amsterdam	Netherlands	AMS	EHAM	Schiphol Airport
3	Anchorage	United States	ANC	PANC	Ted Stevens Airport
4	Baltimore	United States	BWI	KBWI	Baltimore-Washington Airport
5	Barcelona	Spain	BCN	LEBL	El Prat Airport
6	Bergen	Norway	BGO	ENBR	Bergen Airport
7	Billund	Denmark	BLL	EKBI	Billund Airport
8	Boston	United States	BOS	KBOS	Logan International Airport
9	Brussels	Belgium	BRU	EBBR	National Airport
\.


--
-- Data for Name: flight; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.flight (id, "Vehicle_Flight_number", "integer", "Pilot", "Velocity", "Altitude", airport_id, company_id) FROM stdin;
1	M2-F1 #0	March 1, 1963	Thompson	135	0	1	2
2	M2-F1 #1	August 16, 1963	Thompson	240	3650	2	3
3	M2-F1 #6	September 3, 1963	Thompson	240	3650	2	4
4	M2-F1 #13	October 25, 1963	Thompson	240	3650	3	4
5	M2-F1 #14	November 8, 1963	Thompson	240	3650	4	5
6	M2-F1 #21	January 29, 1964	Thompson	240	3650	4	6
7	M2-F1 #33	March 30, 1964	Peterson	240	3650	5	11
8	M2-F1 #39	May 19, 1964	Peterson	240	3650	2	13
9	M2-F1 #61	July 16, 1965	Thompson	240	3650	6	11
10	M2-F1 #64	August 30, 1965	Thompson	240	3650	9	1
11	M2-F1 #70	October 8, 1965	Thompson	240	3650	4	5
12	M2-F1 #71	March 28, 1966	Thompson	240	3650	6	7
13	M2-F1 #73	August 4, 1966	Peterson	240	3650	8	9
\.


--
-- Data for Name: operate_company; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.operate_company (id, name, "Type", "Principal_activities", "Incorporated_in", "Group_Equity_Shareholding") FROM stdin;
1	Air China	Corporate	Airline	China	18.77
2	Air China Cargo	Joint Venture	Cargo airline	China	49
3	Air Hong Kong	Joint Venture	Cargo airline	Hong Kong	60
4	Dragonair	Subsidiary	Airline	Hong Kong	100
5	Cathay Pacific Cargo	Subsidiary	Cargo airline	Hong Kong	100
6	Cathay Pacific Catering Services (HK) Limited	Subsidiary	Catering services	Hong Kong	100
7	Cathay Pacific Services Limited	Subsidiary	Cargo	Hong Kong	100
8	Cathay Pacific Holidays	Subsidiary	Travel agency	Hong Kong	100
9	Dragonair Holidays	Subsidiary	Travel agency	Hong Kong	100
10	Hong Kong Airport Services	Subsidiary	Ground handling	Hong Kong	100
11	Vogue Laundry Service Limited	Subsidiary	Laundry	Hong Kong	100
12	China Pacific Laundry Services	Joint Venture	Laundry	Taiwan	45
13	VN/CX Catering Services Limited	Joint Venture	Catering services	Vietnam	40
14	CLS Catering Services Limited	Joint Venture	Catering services	Canada	30
\.


--
-- Name: airport airport_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airport
    ADD CONSTRAINT airport_pkey PRIMARY KEY (id);


--
-- Name: flight flight_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight
    ADD CONSTRAINT flight_pkey PRIMARY KEY (id);


--
-- Name: operate_company operate_company_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.operate_company
    ADD CONSTRAINT operate_company_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

