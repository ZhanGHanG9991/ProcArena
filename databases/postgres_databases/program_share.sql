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
-- Name: broadcast; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.broadcast (
    "Channel_ID" integer NOT NULL,
    "Program_ID" integer NOT NULL,
    "Time_of_day" text
);


ALTER TABLE public.broadcast OWNER TO postgres;

--
-- Name: broadcast_share; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.broadcast_share (
    "Channel_ID" integer NOT NULL,
    "Program_ID" integer NOT NULL,
    "integer" text,
    "Share_in_percent" real
);


ALTER TABLE public.broadcast_share OWNER TO postgres;

--
-- Name: channel; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.channel (
    "Channel_ID" integer NOT NULL,
    "Name" text,
    "Owner" text,
    "Share_in_percent" real,
    "Rating_in_percent" real
);


ALTER TABLE public.channel OWNER TO postgres;

--
-- Name: program; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.program (
    "Program_ID" integer NOT NULL,
    "Name" text,
    "Origin" text,
    "Launch" real,
    "Owner" text
);


ALTER TABLE public.program OWNER TO postgres;

--
-- Data for Name: broadcast; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.broadcast ("Channel_ID", "Program_ID", "Time_of_day") FROM stdin;
1	1	Morning
2	1	Night
3	2	Morning
4	1	Night
5	4	Morning
6	3	Morning
7	3	Noon
8	2	Night
9	3	Noon
10	4	Night
1	2	Night
\.


--
-- Data for Name: broadcast_share; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.broadcast_share ("Channel_ID", "Program_ID", "integer", "Share_in_percent") FROM stdin;
1	1	01,May	3.1
2	1	02,May	1.8
3	2	03,May	2.8
4	1	04,April	3.2
5	4	01,May	1.1
6	3	03,May	2.1
7	3	10,Jun	1.9
8	2	11,May	4.2
9	3	13,May	3
\.


--
-- Data for Name: channel; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.channel ("Channel_ID", "Name", "Owner", "Share_in_percent", "Rating_in_percent") FROM stdin;
1	CCTV-1	CCTV	4.9	0.54
2	Hunan Satellite TV	HBS	4.81	0.53
3	CCTV-8	CCTV	3.76	0.41
4	CCTV-13	CCTV	2.91	0.32
5	CCTV-3	CCTV	2.86	0.31
6	CCTV-6	CCTV	2.73	0.3
7	CCTV-14	CCTV	2.6	0.29
8	CCTV-4	CCTV	2.33	0.26
9	Anhui Satellite TV	Anhui Television	1.78	0.2
10	Shandong Satellite TV	Shandong Television	1.74	0.19
\.


--
-- Data for Name: program; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.program ("Program_ID", "Name", "Origin", "Launch", "Owner") FROM stdin;
1	Aniworld	Hunan	2005	Hunan Broadcasting System (HBS)
2	Kaku	Beijing	2004	Beijing Television (BTV)
3	Toonmax	Shanghai	2005	Shanghai Media Group (SMG)
4	Jiajia	Guangdong	2007	Southern Media Corporation (SMC)
5	Youman	Jiangsu	2010	Jiangsu Broadcasting Corporation (JSBC)
\.


--
-- Name: broadcast broadcast_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.broadcast
    ADD CONSTRAINT broadcast_pkey PRIMARY KEY ("Channel_ID", "Program_ID");


--
-- Name: broadcast_share broadcast_share_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.broadcast_share
    ADD CONSTRAINT broadcast_share_pkey PRIMARY KEY ("Channel_ID", "Program_ID");


--
-- Name: channel channel_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.channel
    ADD CONSTRAINT channel_pkey PRIMARY KEY ("Channel_ID");


--
-- Name: program program_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.program
    ADD CONSTRAINT program_pkey PRIMARY KEY ("Program_ID");


--
-- PostgreSQL database dump complete
--

