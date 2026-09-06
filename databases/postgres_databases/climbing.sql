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
-- Name: climber; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.climber (
    "Climber_ID" integer NOT NULL,
    "Name" text,
    "Country" text,
    "Time" text,
    "Points" real,
    "Mountain_ID" integer
);


ALTER TABLE public.climber OWNER TO postgres;

--
-- Name: mountain; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mountain (
    "Mountain_ID" integer NOT NULL,
    "Name" text,
    "Height" real,
    "Prominence" real,
    "Range" text,
    "Country" text
);


ALTER TABLE public.mountain OWNER TO postgres;

--
-- Data for Name: climber; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.climber ("Climber_ID", "Name", "Country", "Time", "Points", "Mountain_ID") FROM stdin;
1	Klaus Enders	West Germany	1:13.05.6	15	1
2	Siegfried Schauzu	West Germany	1:14.56.4	12	1
3	Hans Luthringhauser	West Germany	1:16.58.0	10	2
4	Jean Claude Castella	Switzerland	1:17.16.0	8	2
5	Horst Owesle	West Germany	1:17.22.0	6	2
6	Georg Auerbacher	West Germany	1:18.14.6	5	3
7	Arseneus Butscher	West Germany	1:21.35.6	4	5
8	Charlie Freedman	United Kingdom	1:25.02.8	3	5
9	L Currie	United Kingdom	1:25.40.6	2	7
10	Mick Horsepole	United Kingdom	1:27.28.8	1	7
\.


--
-- Data for Name: mountain; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mountain ("Mountain_ID", "Name", "Height", "Prominence", "Range", "Country") FROM stdin;
1	Kibo (Uhuru Pk)	5895	5885	Kilimanjaro	Tanzania
2	Mount Kenya (Batian)	5199	3825	Mount Kenya	Kenya
3	Mawenzi (Hans Meyer Pk)	5148	850	Kilimanjaro	Tanzania
4	Ngaliema / Mt Stanley (Margherita Pk)	5109	3951	Rwenzori	DR Congo Uganda
5	Mount Kenya (Lenana)	4985	130	Mount Kenya	Kenya
6	Ngaliema / Mt Stanley (Savoia Pk)	4977	110	Rwenzori	Uganda
7	Duwoni / Mt Speke (Vittorio Emanuele Pk)	4890	720	Rwenzori	Uganda
\.


--
-- Name: climber climber_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.climber
    ADD CONSTRAINT climber_pkey PRIMARY KEY ("Climber_ID");


--
-- Name: mountain mountain_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mountain
    ADD CONSTRAINT mountain_pkey PRIMARY KEY ("Mountain_ID");


--
-- PostgreSQL database dump complete
--

