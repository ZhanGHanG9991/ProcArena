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
-- Name: church; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.church (
    "Church_ID" integer NOT NULL,
    "Name" text,
    "Organized_by" text,
    "Open_integer" integer,
    "Continuation_of" text
);


ALTER TABLE public.church OWNER TO postgres;

--
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Name" text,
    "Country" text,
    "Is_Male" text,
    "Age" integer
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Name: wedding; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wedding (
    "Church_ID" integer NOT NULL,
    "Male_ID" integer NOT NULL,
    "Female_ID" integer NOT NULL,
    "Year" integer
);


ALTER TABLE public.wedding OWNER TO postgres;

--
-- Data for Name: church; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.church ("Church_ID", "Name", "Organized_by", "Open_integer", "Continuation_of") FROM stdin;
1	Pure Church of Christ	Wycam Clark	1831	Church of Christ
2	Independent Church	– Hoton	1832	Church of Christ
3	Church of Christ	Ezra Booth	1836	Church of the Latter Day Saints
4	Church of Christ (Parrishite)	Warren Parrish	1837	Church of the Latter Day Saints
5	Alston Church	Isaac Russell	1839	Church of Jesus Christ of Latter Day Saints
6	Church of Christ	William Chubby	1830	Church of Jesus Christ of Latter Day Saints
7	Church of Jesus Christ, the Bride, the Lamb's Wife	George M. Hinkle	1840	Church of Jesus Christ of Latter Day Saints
8	Church of Christ	Hiram Page	1842	Church of Jesus Christ of Latter Day Saints
9	True Church of Jesus Christ of Latter Day Saints	William Law	1844	Church of Jesus Christ of Latter Day Saints
\.


--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Name", "Country", "Is_Male", "Age") FROM stdin;
1	Mike Weir	Canada	T	34
2	Juli Hanson	Sweden	F	32
3	Ricky Barnes	United States	T	30
4	Summer Duval	United States	F	30
5	Todd Hamilton	United States	T	27
6	Annie Mediate	United States	F	26
7	Lucas Glover	United States	T	31
8	Joe O'Hair	United States	F	31
9	Graeme McDowell	Northern Ireland	T	34
10	Jamie Mickelson	United States	F	36
11	Adam Scott	Australia	T	26
12	Danny Toms	United States	F	25
\.


--
-- Data for Name: wedding; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wedding ("Church_ID", "Male_ID", "Female_ID", "Year") FROM stdin;
1	1	2	2014
3	3	4	2015
5	5	6	2016
4	7	8	2016
\.


--
-- Name: church church_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.church
    ADD CONSTRAINT church_pkey PRIMARY KEY ("Church_ID");


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- Name: wedding wedding_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wedding
    ADD CONSTRAINT wedding_pkey PRIMARY KEY ("Church_ID", "Male_ID", "Female_ID");


--
-- PostgreSQL database dump complete
--

