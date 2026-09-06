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
-- Name: machine; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.machine (
    "Machine_ID" integer NOT NULL,
    "Making_Year" integer,
    "Class" text,
    "Team" text,
    "Machine_series" text,
    value_points real,
    quality_rank integer
);


ALTER TABLE public.machine OWNER TO postgres;

--
-- Name: repair; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.repair (
    "repair_ID" integer NOT NULL,
    name text,
    "Launch_integer" text,
    "Notes" text
);


ALTER TABLE public.repair OWNER TO postgres;

--
-- Name: repair_assignment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.repair_assignment (
    technician_id integer NOT NULL,
    "repair_ID" integer NOT NULL,
    "Machine_ID" integer NOT NULL
);


ALTER TABLE public.repair_assignment OWNER TO postgres;

--
-- Name: technician; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.technician (
    technician_id real NOT NULL,
    "Name" text,
    "Team" text,
    "Starting_Year" real,
    "Age" integer
);


ALTER TABLE public.technician OWNER TO postgres;

--
-- Data for Name: machine; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.machine ("Machine_ID", "Making_Year", "Class", "Team", "Machine_series", value_points, quality_rank) FROM stdin;
1	1991	125cc	Hero Sports TS- Honda	RS125	105	2
2	1992	125cc	Marlboro Pileri - Honda	RS125	57	1
3	1993	125cc	Marlboro Pileri - Honda	RS125	129	4
4	1994	125cc	Givi Racing- Honda	RS125	194	5
5	1995	125cc	Givi Racing- Honda	RS125	65	3
6	1996	125cc	Honda	RS125	126	7
7	1997	125cc	Honda	RS125	238	8
8	1998	125cc	Team Givi- Honda LCR	RS125	62	13
9	1999	125cc	Team Givi- Honda LCR	RS125	171	11
\.


--
-- Data for Name: repair; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.repair ("repair_ID", name, "Launch_integer", "Notes") FROM stdin;
1	Discoverer	21 Jan 2009	repair Failed. Failed to achieve orbit
2	Discoverer 1	28 Feb 2009	First object in polar orbit
3	Discoverer 3	03 Jun 2009	repair failed. Failed to achieve orbit
4	OPS 3236	13 Jun 2014	First object in polar orbit
5	OPS 3467	24 Mar 2014	repair failed. Guidance system failed. No orbit.
6	OPS 3754	19 Jun 2014	Out-of-focus area on some film.
7	OPS 3491	10 Jun 2014	Cameras operated satisfactorily
8	OPS 3042	05 Aug 2014	Cameras operated successfully.
9	OPS 3360	18 Nov 2014	Cameras operated successfully.
\.


--
-- Data for Name: repair_assignment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.repair_assignment (technician_id, "repair_ID", "Machine_ID") FROM stdin;
1	1	1
2	2	2
3	3	3
1	4	7
1	5	6
1	2	3
1	8	7
5	5	2
7	2	4
\.


--
-- Data for Name: technician; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.technician (technician_id, "Name", "Team", "Starting_Year", "Age") FROM stdin;
1	Joe Sewell	NYY	2012	37
2	John Brown	NYY	2013	36
3	Tony Sewell	CLE	2005	43
4	Mark Sewell	CLE	2009	28
5	Charlie Hollocher	CHC	2002	35
6	Lou Boudreau	CLE	2016	32
7	Eddie Collins	CWS	2005	45
8	Joe Cochrane	CLE	2006	46
9	Eddie Collins	CWS	2003	47
10	Mickey Cochrane	PHA	2009	38
\.


--
-- Name: machine machine_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine
    ADD CONSTRAINT machine_pkey PRIMARY KEY ("Machine_ID");


--
-- Name: repair_assignment repair_assignment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.repair_assignment
    ADD CONSTRAINT repair_assignment_pkey PRIMARY KEY (technician_id, "repair_ID", "Machine_ID");


--
-- Name: repair repair_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.repair
    ADD CONSTRAINT repair_pkey PRIMARY KEY ("repair_ID");


--
-- Name: technician technician_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.technician
    ADD CONSTRAINT technician_pkey PRIMARY KEY (technician_id);


--
-- PostgreSQL database dump complete
--

