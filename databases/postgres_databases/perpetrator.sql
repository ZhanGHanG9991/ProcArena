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
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Name" text,
    "Height" real,
    "Weight" real,
    "Home Town" text
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Name: perpetrator; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.perpetrator (
    "Perpetrator_ID" integer NOT NULL,
    "People_ID" integer,
    "integer" text,
    "Year" real,
    "Location" text,
    "Country" text,
    "Killed" integer,
    "Injured" integer
);


ALTER TABLE public.perpetrator OWNER TO postgres;

--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Name", "Height", "Weight", "Home Town") FROM stdin;
1	Ron Baxter	6.4	205	Los Angeles, CA
2	Brent Boyd	6.3	185	Baton Rouge, LA
3	Tyrone Brayan	6.7	220	Placentia, CA
4	Rob Cunningham	6.8	215	Westport, CT
5	John Danks	6.6	190	Beaver Dam, KY
6	Ovie Dotson	6.5	200	San Antonio, TX
7	Gary Goodner	6.7	220	Denton, TX
8	Henry Johnson	6.6	190	Los Angeles, CA
9	Jim Krivacs	6.1	160	Indianapolis, IN
10	John Moore	6.1	170	Altoona, PA
11	Mike Murphy	6.8	215	Austin, TX
\.


--
-- Data for Name: perpetrator; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.perpetrator ("Perpetrator_ID", "People_ID", "integer", "Year", "Location", "Country", "Killed", "Injured") FROM stdin;
1	1	04.26 April 26/27	1982	Uiryeong	South Korea	56	37
2	3	11.18 Nov. 18	1995	Zhaodong	China	32	16
3	4	05.21 May 21	1938	Kaio	Japan	30	3
4	6	09.20 Sep. 20	1994	Beijing	China	23	80
5	8	04.00 April	1950	Nainital	India	22	0
\.


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- Name: perpetrator perpetrator_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.perpetrator
    ADD CONSTRAINT perpetrator_pkey PRIMARY KEY ("Perpetrator_ID");


--
-- PostgreSQL database dump complete
--

