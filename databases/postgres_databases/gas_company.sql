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
-- Name: company; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.company (
    "Company_ID" integer NOT NULL,
    "Rank" integer,
    "Company" text,
    "Headquarters" text,
    "Main_Industry" text,
    "Sales_billion" real,
    "Profits_billion" real,
    "Assets_billion" real,
    "Market_Value" real
);


ALTER TABLE public.company OWNER TO postgres;

--
-- Name: gas_station; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.gas_station (
    "Station_ID" integer NOT NULL,
    "Open_Year" integer,
    "Location" text,
    "Manager_Name" text,
    "Vice_Manager_Name" text,
    "Representative_Name" text
);


ALTER TABLE public.gas_station OWNER TO postgres;

--
-- Name: station_company; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.station_company (
    "Station_ID" integer NOT NULL,
    "Company_ID" integer NOT NULL,
    "Rank_of_the_Year" integer
);


ALTER TABLE public.station_company OWNER TO postgres;

--
-- Data for Name: company; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.company ("Company_ID", "Rank", "Company", "Headquarters", "Main_Industry", "Sales_billion", "Profits_billion", "Assets_billion", "Market_Value") FROM stdin;
1	1	ExxonMobil	USA	Oil and gas	433.5	41.1	331.1	407.4
2	3	General Electric	USA	Conglomerate	147.3	14.2	717.2	213.7
3	4	Royal Dutch Shell	Netherlands	Oil and gas	470.2	30.9	340.5	227.6
4	5	Industrial and Commercial Bank of China	China	Banking	82.6	25.1	2039.1	237.4
5	6	HSBC	UK	Banking	102	16.2	2550	164.3
6	7	PetroChina	China	Oil and gas	310.1	20.6	304.7	294.7
7	8	Berkshire Hathaway	USA	Conglomerate	143.7	10.3	392.6	202.2
8	9	Wells Fargo	USA	Banking	87.6	15.9	1313.9	178.7
9	10	Petrobras	Brazil	Oil and gas	145.9	20.1	319.4	180
10	11	BP	UK	Oil and gas	375.5	25.7	292.5	147.4
\.


--
-- Data for Name: gas_station; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.gas_station ("Station_ID", "Open_Year", "Location", "Manager_Name", "Vice_Manager_Name", "Representative_Name") FROM stdin;
1	1998	Herne Hill	BrianWingrave	Russell Denman	Clive Burr
2	1999	Channel Hill	SimonMarloe	Russell Brown	Rob Jefferies 
3	2000	Reading North	Simon Cope Derek Marloe	James Colin 	Dave Edwards Roger 
4	2002	Herne St	Colin Denman	Martin Garnham	Ray Hughes
5	2003	Reading	Colin Denman	Martin Freeman	Andrew Russell
6	2004	Herne Ave	Tom Whit	Simon Gaywood	Tony Gibb
7	2005	Hennry Hill	Bryan Taylor	James Holland-Leader	Simon Gaywood
8	2006	Jane Ave	BryanDenman	James Holland-Leader	Simon Gaywood
9	2007	Maindy Hill	Tony Bristow	JameMarloe	Courtney Rowe
10	2008	Maindy Ave	Luke Rowe	TonyBristow	Chris Pyatt
11	2009	Newport Rd	Jon Rowe	Steve Parsons	Tim Read
\.


--
-- Data for Name: station_company; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.station_company ("Station_ID", "Company_ID", "Rank_of_the_Year") FROM stdin;
11	1	1
1	3	2
6	6	3
7	9	4
10	10	9
4	1	13
\.


--
-- Name: company company_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company
    ADD CONSTRAINT company_pkey PRIMARY KEY ("Company_ID");


--
-- Name: gas_station gas_station_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.gas_station
    ADD CONSTRAINT gas_station_pkey PRIMARY KEY ("Station_ID");


--
-- Name: station_company station_company_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.station_company
    ADD CONSTRAINT station_company_pkey PRIMARY KEY ("Station_ID", "Company_ID");


--
-- PostgreSQL database dump complete
--

