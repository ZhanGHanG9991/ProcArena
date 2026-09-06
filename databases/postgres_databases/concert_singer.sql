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
-- Name: concert; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.concert (
    "concert_ID" integer NOT NULL,
    "concert_Name" text,
    "Theme" text,
    "Stadium_ID" text,
    "Year" text
);


ALTER TABLE public.concert OWNER TO postgres;

--
-- Name: singer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.singer (
    "Singer_ID" integer NOT NULL,
    "Name" text,
    "Country" text,
    "Song_Name" text,
    "Song_release_year" text,
    "Age" integer,
    "Is_male" text
);


ALTER TABLE public.singer OWNER TO postgres;

--
-- Name: singer_in_concert; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.singer_in_concert (
    "concert_ID" integer NOT NULL,
    "Singer_ID" text NOT NULL
);


ALTER TABLE public.singer_in_concert OWNER TO postgres;

--
-- Name: stadium; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stadium (
    "Stadium_ID" integer NOT NULL,
    "Location" text,
    "Name" text,
    "Capacity" integer,
    "Highest" integer,
    "Lowest" integer,
    "Average" integer
);


ALTER TABLE public.stadium OWNER TO postgres;

--
-- Data for Name: concert; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.concert ("concert_ID", "concert_Name", "Theme", "Stadium_ID", "Year") FROM stdin;
1	Auditions	Free choice	1	2014
2	Super bootcamp	Free choice 2	2	2014
3	Home Visits	Bleeding Love	2	2015
4	Week 1	Wide Awake	10	2014
5	Week 1	Happy Tonight	9	2015
6	Week 2	Party All Night	7	2015
\.


--
-- Data for Name: singer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.singer ("Singer_ID", "Name", "Country", "Song_Name", "Song_release_year", "Age", "Is_male") FROM stdin;
1	Joe Sharp	Netherlands	You	1992	52	F
2	Timbaland	United States	Dangerous	2008	32	T
3	Justin Brown	France	Hey Oh	2013	29	T
4	Rose White	France	Sun	2003	41	F
5	John Nizinik	France	Gentleman	2014	43	T
6	Tribal King	France	Love	2016	25	T
\.


--
-- Data for Name: singer_in_concert; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.singer_in_concert ("concert_ID", "Singer_ID") FROM stdin;
1	2
1	3
1	5
2	3
2	6
3	5
4	4
5	6
5	3
6	2
\.


--
-- Data for Name: stadium; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stadium ("Stadium_ID", "Location", "Name", "Capacity", "Highest", "Lowest", "Average") FROM stdin;
1	Raith Rovers	Stark's Park	10104	4812	1294	2106
2	Ayr United	Somerset Park	11998	2363	1057	1477
3	East Fife	Bayview Stadium	2000	1980	533	864
4	Queen's Park	Hampden Park	52500	1763	466	730
5	Stirling Albion	Forthbank Stadium	3808	1125	404	642
6	Arbroath	Gayfield Park	4125	921	411	638
7	Alloa Athletic	Recreation Park	3100	1057	331	637
9	Peterhead	Balmoor	4000	837	400	615
10	Brechin City	Glebe Park	3960	780	315	552
\.


--
-- Name: concert concert_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.concert
    ADD CONSTRAINT concert_pkey PRIMARY KEY ("concert_ID");


--
-- Name: singer_in_concert singer_in_concert_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.singer_in_concert
    ADD CONSTRAINT singer_in_concert_pkey PRIMARY KEY ("concert_ID", "Singer_ID");


--
-- Name: singer singer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.singer
    ADD CONSTRAINT singer_pkey PRIMARY KEY ("Singer_ID");


--
-- Name: stadium stadium_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stadium
    ADD CONSTRAINT stadium_pkey PRIMARY KEY ("Stadium_ID");


--
-- PostgreSQL database dump complete
--

