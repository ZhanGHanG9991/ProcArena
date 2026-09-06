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
-- Name: event; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.event (
    "Event_ID" integer NOT NULL,
    "integer" text,
    "Venue" text,
    "Name" text,
    "Event_Attendance" integer
);


ALTER TABLE public.event OWNER TO postgres;

--
-- Name: journalist; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.journalist (
    "journalist_ID" integer NOT NULL,
    "Name" text,
    "Nationality" text,
    "Age" text,
    "Years_working" integer
);


ALTER TABLE public.journalist OWNER TO postgres;

--
-- Name: news_report; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.news_report (
    "journalist_ID" integer NOT NULL,
    "Event_ID" integer NOT NULL,
    "Work_Type" text
);


ALTER TABLE public.news_report OWNER TO postgres;

--
-- Data for Name: event; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.event ("Event_ID", "integer", "Venue", "Name", "Event_Attendance") FROM stdin;
1	13 October 2008	Marathon	Olympia Games Openning	6650
2	11 October 2007	Victoria	Government Hearing	369
3	7 October 2010	Motagua	Public Debating	1675
4	20 June 2018	Platense	Global Awarding	2356
5	9 April 2014	Hispano	Special Exhibition	225
\.


--
-- Data for Name: journalist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.journalist ("journalist_ID", "Name", "Nationality", "Age", "Years_working") FROM stdin;
1	Herbert Swindells	England	37	10
2	Fred Keenor	Wales	27	5
3	George Gilchrist	England	28	6
4	Jackie Waring	England	43	21
5	Fred Chandler	England	34	6
6	Ray Ferris	Northern Ireland	29	3
7	John Meaney	England	28	7
8	Tony Waddington	England	43	12
9	Jack Meaney	England	37	8
10	Frank Mitcheson	England	33	9
11	Tom Briggs	England	25	1
\.


--
-- Data for Name: news_report; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.news_report ("journalist_ID", "Event_ID", "Work_Type") FROM stdin;
1	3	Screening
11	5	Screening
6	1	Screening
4	2	Music
7	5	Music
4	1	Host
8	4	Host
\.


--
-- Name: event event_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.event
    ADD CONSTRAINT event_pkey PRIMARY KEY ("Event_ID");


--
-- Name: journalist journalist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.journalist
    ADD CONSTRAINT journalist_pkey PRIMARY KEY ("journalist_ID");


--
-- Name: news_report news_report_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.news_report
    ADD CONSTRAINT news_report_pkey PRIMARY KEY ("journalist_ID", "Event_ID");


--
-- PostgreSQL database dump complete
--

