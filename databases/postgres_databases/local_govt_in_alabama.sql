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
-- Name: Events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Events" (
    "Event_ID" integer NOT NULL,
    "Service_ID" integer,
    "Event_Details" text
);


ALTER TABLE public."Events" OWNER TO postgres;

--
-- Name: Participants; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Participants" (
    "Participant_ID" integer NOT NULL,
    "Participant_Type_Code" text,
    "Participant_Details" text
);


ALTER TABLE public."Participants" OWNER TO postgres;

--
-- Name: Participants_in_Events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Participants_in_Events" (
    "Event_ID" integer NOT NULL,
    "Participant_ID" integer NOT NULL
);


ALTER TABLE public."Participants_in_Events" OWNER TO postgres;

--
-- Name: Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Services" (
    "Service_ID" integer NOT NULL,
    "Service_Type_Code" text
);


ALTER TABLE public."Services" OWNER TO postgres;

--
-- Data for Name: Events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Events" ("Event_ID", "Service_ID", "Event_Details") FROM stdin;
3	5	Success
8	8	Success
13	8	Fail
16	2	Fail
17	5	Fail
38	6	Fail
40	6	Fail
43	8	Fail
48	8	Fail
57	5	Success
60	2	Fail
74	2	Success
80	5	Success
95	2	Fail
96	2	Success
\.


--
-- Data for Name: Participants; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Participants" ("Participant_ID", "Participant_Type_Code", "Participant_Details") FROM stdin;
9	Organizer	Karlee Batz
26	Organizer	Vilma Schinner
28	Organizer	Lupe Deckow
36	Organizer	Kenyatta Kuhn
37	Participant	Miss Kaci Lebsack
38	Organizer	Macy Mayer DDS
60	Participant	Dewitt Walter
63	Participant	Prof. Michelle Maggio Jr.
64	Participant	Dr. Jaydon Renner
66	Participant	Justyn Lebsack
75	Participant	Berniece Weimann
86	Organizer	Neil Blick
90	Participant	Dedrick Ebert
96	Organizer	Miss Joyce Cremin
98	Participant	Dr. Kris Deckow
\.


--
-- Data for Name: Participants_in_Events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Participants_in_Events" ("Event_ID", "Participant_ID") FROM stdin;
3	26
3	66
8	86
13	64
13	90
16	60
17	37
17	66
38	66
40	37
40	86
57	90
60	26
80	36
80	66
80	96
95	63
96	90
\.


--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Services" ("Service_ID", "Service_Type_Code") FROM stdin;
2	Marriage
5	Death Proof
6	Birth Proof
8	Property Change
\.


--
-- Name: Events Events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Events"
    ADD CONSTRAINT "Events_pkey" PRIMARY KEY ("Event_ID");


--
-- Name: Participants_in_Events Participants_in_Events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Participants_in_Events"
    ADD CONSTRAINT "Participants_in_Events_pkey" PRIMARY KEY ("Event_ID", "Participant_ID");


--
-- Name: Participants Participants_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Participants"
    ADD CONSTRAINT "Participants_pkey" PRIMARY KEY ("Participant_ID");


--
-- Name: Services Services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Services"
    ADD CONSTRAINT "Services_pkey" PRIMARY KEY ("Service_ID");


--
-- PostgreSQL database dump complete
--

