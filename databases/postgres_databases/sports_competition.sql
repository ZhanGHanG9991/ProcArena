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
-- Name: club; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.club (
    "Club_ID" integer NOT NULL,
    name text,
    "Region" text,
    "Start_year" text
);


ALTER TABLE public.club OWNER TO postgres;

--
-- Name: club_rank; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.club_rank (
    "Rank" real NOT NULL,
    "Club_ID" integer NOT NULL,
    "Gold" real,
    "Silver" real,
    "Bronze" real,
    "Total" real
);


ALTER TABLE public.club_rank OWNER TO postgres;

--
-- Name: competition; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competition (
    "Competition_ID" integer NOT NULL,
    "Year" real,
    "Competition_type" text,
    "Country" text
);


ALTER TABLE public.competition OWNER TO postgres;

--
-- Name: competition_result; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.competition_result (
    "Competition_ID" integer NOT NULL,
    "Club_ID_1" integer NOT NULL,
    "Club_ID_2" integer NOT NULL,
    "Score" text
);


ALTER TABLE public.competition_result OWNER TO postgres;

--
-- Name: player; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player (
    "Player_ID" integer NOT NULL,
    name text,
    "Position" text,
    "Club_ID" integer,
    "Apps" real,
    "Tries" real,
    "Goals" text,
    "Points" real
);


ALTER TABLE public.player OWNER TO postgres;

--
-- Data for Name: club; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.club ("Club_ID", name, "Region", "Start_year") FROM stdin;
1	AIB	USA	2009
2	BK Slide	UK	1998
3	IFG	China	2005
4	ASC	Japan	2001
5	HGS2	England	2000
6	HSBIF	Brazil	2011
\.


--
-- Data for Name: club_rank; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.club_rank ("Rank", "Club_ID", "Gold", "Silver", "Bronze", "Total") FROM stdin;
1	2	11	11	9	31
2	3	8	7	6	21
3	1	7	4	2	13
4	4	4	2	6	12
5	5	3	3	0	6
6	6	2	1	0	3
\.


--
-- Data for Name: competition; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competition ("Competition_ID", "Year", "Competition_type", "Country") FROM stdin;
1	2006	Friendly	Italy
2	2006	Friendly	Spain
3	2006	Friendly	Australia
4	2006	Friendly	Russia
5	2007	Friendly	Russia
6	2007	Friendly	Australia
7	2007	Tournament	Russia
8	2007	Tournament	Slovenia
9	2007	Tournament	Slovenia
10	2007	Friendly	Italy
11	2007	Friendly	Ireland
\.


--
-- Data for Name: competition_result; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.competition_result ("Competition_ID", "Club_ID_1", "Club_ID_2", "Score") FROM stdin;
1	1	2	11:10
2	3	2	25:2
10	4	2	13:10
4	1	2	12:9
5	1	4	10:3
6	1	6	10:11
\.


--
-- Data for Name: player; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player ("Player_ID", name, "Position", "Club_ID", "Apps", "Tries", "Goals", "Points") FROM stdin;
1	Michael Platt	Full Back	1	20	5	0	20
2	Dave Halley	Right Wing	2	23	9	0	36
3	James Evans	Right Centre	1	30	9	0	36
4	Tame Tupou	Left Wing	2	10	3	0	12
5	Iestyn Harris	Stand Off	4	27	3	50/60	110
6	Paul Deacon (c)	Scrum Half	4	20	3	90/106	188
7	Joe Vagana	Prop	5	19	1	0/1	4
8	Terry Newton	Hooker	5	26	9	0	36
9	Andy Lynch	Prop	2	29	5	0	20
10	David Solomona	Second Row	2	24	5	0	20
11	Glenn Morrison (vc)	Second Row	2	14	6	0	24
12	Jamie Langley (vc)	Loose Forward	2	28	2	0	8
13	Chris Feather	Prop	3	13	1	0	4
14	Matt Cook	Second Row	4	17	4	0	16
15	Sam Burgess	Loose Forward	4	23	8	0	32
\.


--
-- Name: club club_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.club
    ADD CONSTRAINT club_pkey PRIMARY KEY ("Club_ID");


--
-- Name: club_rank club_rank_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.club_rank
    ADD CONSTRAINT club_rank_pkey PRIMARY KEY ("Rank", "Club_ID");


--
-- Name: competition competition_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competition
    ADD CONSTRAINT competition_pkey PRIMARY KEY ("Competition_ID");


--
-- Name: competition_result competition_result_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.competition_result
    ADD CONSTRAINT competition_result_pkey PRIMARY KEY ("Competition_ID", "Club_ID_1", "Club_ID_2");


--
-- Name: player player_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_pkey PRIMARY KEY ("Player_ID");


--
-- PostgreSQL database dump complete
--

