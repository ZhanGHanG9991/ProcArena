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
-- Name: race; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.race (
    "Race_ID" integer NOT NULL,
    "Name" text,
    "Class" text,
    "integer" text,
    "Track_ID" text
);


ALTER TABLE public.race OWNER TO postgres;

--
-- Name: track; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.track (
    "Track_ID" integer NOT NULL,
    "Name" text,
    "Location" text,
    "Seating" real,
    "Year_Opened" real
);


ALTER TABLE public.track OWNER TO postgres;

--
-- Data for Name: race; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.race ("Race_ID", "Name", "Class", "integer", "Track_ID") FROM stdin;
1	Rolex 24 At Daytona	DP/GT	January 26 January 27	1
2	Gainsco Grand Prix of Miami	DP/GT	March 29	2
3	Mexico City 250	DP/GT	April 19	2
4	Bosch Engineering 250 at VIR	GT	April 27	4
5	RumBum.com 250	DP/GT	May 17	5
6	Lime Rock GT Classic 250	GT	May 26	6
7	Sahlen's Six Hours of the Glen	DP/GT	June 7	7
\.


--
-- Data for Name: track; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.track ("Track_ID", "Name", "Location", "Seating", "Year_Opened") FROM stdin;
1	Auto Club Speedway	Fontana, CA	92000	1997
2	Chicagoland Speedway	Joliet, IL	75000	2001
3	Darlington Raceway	Darlington, SC	63000	1950
4	Daytona International Speedway	Daytona Beach, FL	168000	1959
5	Homestead-Miami Speedway	Homestead, FL	65000	1995
6	Kansas Speedway	Kansas City, KS	81687	2001
7	Martinsville Speedway	Ridgeway, VA	65000	1947
8	Michigan International Speedway	Brooklyn, MI	137243	1968
9	Phoenix International Raceway	Avondale, AZ	76812	1964
\.


--
-- Name: race race_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.race
    ADD CONSTRAINT race_pkey PRIMARY KEY ("Race_ID");


--
-- Name: track track_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.track
    ADD CONSTRAINT track_pkey PRIMARY KEY ("Track_ID");


--
-- PostgreSQL database dump complete
--

