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
-- Name: driver; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.driver (
    "Driver_ID" integer NOT NULL,
    "Name" text,
    "Party" text,
    "Home_city" text,
    "Age" integer
);


ALTER TABLE public.driver OWNER TO postgres;

--
-- Name: school; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.school (
    "School_ID" integer NOT NULL,
    "Grade" text,
    "School" text,
    "Location" text,
    "Type" text
);


ALTER TABLE public.school OWNER TO postgres;

--
-- Name: school_bus; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.school_bus (
    "School_ID" integer NOT NULL,
    "Driver_ID" integer NOT NULL,
    "Years_Working" integer,
    "If_full_time" text
);


ALTER TABLE public.school_bus OWNER TO postgres;

--
-- Data for Name: driver; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.driver ("Driver_ID", "Name", "Party", "Home_city", "Age") FROM stdin;
1	Matthew Ritter	Dem	Hartford	40
2	Dan Carter	Rep	Bethel	30
3	Minnie Gonzalez	Dem	Hartford	46
4	Angel Acre	Dem	Hartford	42
5	Brandon McGee	Dem	Hartford	45
6	Edwin Vargas	Dem	Hartford	52
7	Douglas McCrory	Dem	Hartford	36
8	Timothy Ackert	Rep	Coventry	35
9	Jason Rojas	Dem	East Hartford	38
10	Henry Genga	Dem	East Hartford	37
11	Tim Larson	Dem	East Hartford	36
12	Geoff Luxenberg	Dem	Manchester	52
\.


--
-- Data for Name: school; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.school ("School_ID", "Grade", "School", "Location", "Type") FROM stdin;
1	Kindergarten	Noelani Elementary School	Honolulu, Hawaii	Public
2	1st-3rd grade	St. Francis Assisi	Jakarta, Indonesia	Private Catholic
3	4th grade	State Elementary School Menteng 01	Jakarta, Indonesia	Public
4	5th-12th grade	Punahou School	Honolulu, Hawaii	Private
5	Freshman–Sophomore year	Occidental College	Los Angeles, California	Private
6	Junior–Senior year	Columbia University	New York City	Private
7	College	Harvard Law School	Cambridge, Massachusetts	Private
\.


--
-- Data for Name: school_bus; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.school_bus ("School_ID", "Driver_ID", "Years_Working", "If_full_time") FROM stdin;
1	10	10	F
5	7	8	T
3	4	6	T
7	9	2	T
4	3	3	T
\.


--
-- Name: driver driver_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.driver
    ADD CONSTRAINT driver_pkey PRIMARY KEY ("Driver_ID");


--
-- Name: school_bus school_bus_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.school_bus
    ADD CONSTRAINT school_bus_pkey PRIMARY KEY ("School_ID", "Driver_ID");


--
-- Name: school school_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.school
    ADD CONSTRAINT school_pkey PRIMARY KEY ("School_ID");


--
-- PostgreSQL database dump complete
--

