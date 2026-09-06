--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Debian 12.22-1.pgdg120+1)
-- Dumped by pg_dump version 12.22 (Debian 12.22-1.pgdg120+1)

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
    club_id integer NOT NULL,
    club_name text,
    region text,
    start_year integer
);


ALTER TABLE public.club OWNER TO postgres;

--
-- Name: coach; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.coach (
    coach_id integer NOT NULL,
    coach_name character varying(255),
    gender character varying(255),
    club_id integer,
    rank integer
);


ALTER TABLE public.coach OWNER TO postgres;

--
-- Name: match_result; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.match_result (
    rank integer NOT NULL,
    club_id integer,
    gold integer,
    big_silver integer,
    small_silver integer,
    bronze integer,
    points integer
);


ALTER TABLE public.match_result OWNER TO postgres;

--
-- Name: player; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player (
    player_id integer NOT NULL,
    sponsor_name character varying(255),
    player_name character varying(255),
    gender character varying(255),
    residence character varying(255),
    occupation character varying(255),
    votes integer,
    rank character varying(255)
);


ALTER TABLE public.player OWNER TO postgres;

--
-- Name: player_coach; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player_coach (
    player_id integer NOT NULL,
    coach_id integer NOT NULL,
    starting_year integer
);


ALTER TABLE public.player_coach OWNER TO postgres;

--
-- Data for Name: club; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.club (club_id, club_name, region, start_year) FROM stdin;
1	AIK	USA	2009
2	BK H?cken	UK	1998
3	Djurg?rdens IF	USA	2005
4	Gefle IF	Korea	2001
5	Halmstads BK	Russia	2000
6	Helsingborgs IF	France	2011
\.


--
-- Data for Name: coach; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.coach (coach_id, coach_name, gender, club_id, rank) FROM stdin;
1	Jameson Tomas	M	1	1
2	Joe Fabbri	F	1	2
3	Robert Chen	M	3	3
4	James Wong	M	3	4
5	Smith Brown	M	1	5
\.


--
-- Data for Name: match_result; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.match_result (rank, club_id, gold, big_silver, small_silver, bronze, points) FROM stdin;
1	1	20	14	9	8	168
2	2	13	11	16	9	139
3	3	12	9	4	7	102
4	4	5	12	10	8	89
5	5	7	7	9	10	84
6	6	6	6	6	6	66
\.


--
-- Data for Name: player; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player (player_id, sponsor_name, player_name, gender, residence, occupation, votes, rank) FROM stdin;
1	Brandon¡ªSouris	Jean Luc Bouch¨¦	M	Brandon	Locomotive Engineer	6055	2nd
2	Charleswood¡ªSt. James¡ªAssiniboia	Fiona Shiells	F	Winnipeg	Ministerial Assistant	7190	3rd
3	Churchill	Niki Ashton	F	Thompson	Researcher	8734	1st
4	Dauphin¡ªSwan River¡ªMarquette	Ron Strynadka	M	Birtle	Retired	4914	2nd
5	Elmwood¡ªTranscona	Jim Maloway	M	Winnipeg	Small Businessman	14355	1st
6	Kildonan¡ªSt. Paul	Ross Eadie	M	Winnipeg	Self Employed / Consultant	12093	2nd
7	Portage¡ªLisgar	Mohamed Alli	M	Winnipeg	Distribution Centre Associate	2353	4th
8	Provencher	Ross C. Martin	M	Oakbank	Design Coordinator	4947	2nd
9	Saint Boniface	Matt Schaubroeck	M	Winnipeg	Student	5502	3rd
10	Selkirk¡ªInterlake	Patricia Cordner	F	Selkirk	Retired	9506	2nd
11	Winnipeg Centre	Pat Martin	M	Winnipeg	Parliamentarian	12285	1st
12	Winnipeg North	Judy Wasylycia-Leis	F	Winnipeg	Parliamentarian	14097	1st
13	Winnipeg South	Sean Robert	M	Winnipeg	Product Consultant - MLCC	4673	3rd
14	Winnipeg South Centre	Rachel Heinrichs	F	Winnipeg	Student	5490	3rd
\.


--
-- Data for Name: player_coach; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player_coach (player_id, coach_id, starting_year) FROM stdin;
1	1	2010
2	1	2011
3	1	2012
4	2	2013
6	3	2012
10	3	2011
14	5	2010
\.


--
-- Name: club club_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.club
    ADD CONSTRAINT club_pkey PRIMARY KEY (club_id);


--
-- Name: coach coach_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.coach
    ADD CONSTRAINT coach_pkey PRIMARY KEY (coach_id);


--
-- Name: match_result match_result_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match_result
    ADD CONSTRAINT match_result_pkey PRIMARY KEY (rank);


--
-- Name: player_coach player_coach_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.player_coach
    ADD CONSTRAINT player_coach_pkey PRIMARY KEY (player_id, coach_id);


--
-- Name: player player_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_pkey PRIMARY KEY (player_id);


--
-- PostgreSQL database dump complete
--

