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
-- Name: game; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.game (
    stadium_id integer,
    id integer NOT NULL,
    "Season" integer,
    "integer" text,
    "Home_team" text,
    "Away_team" text,
    "Score" text,
    "Competition" text
);


ALTER TABLE public.game OWNER TO postgres;

--
-- Name: injury_accident; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.injury_accident (
    game_id integer,
    id integer NOT NULL,
    "Player" text,
    "Injury" text,
    "Number_of_matches" text,
    "Source" text
);


ALTER TABLE public.injury_accident OWNER TO postgres;

--
-- Name: stadium; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stadium (
    id integer NOT NULL,
    name text,
    "Home_Games" integer,
    "Average_Attendance" real,
    "Total_Attendance" real,
    "Capacity_Percentage" real
);


ALTER TABLE public.stadium OWNER TO postgres;

--
-- Data for Name: game; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.game (stadium_id, id, "Season", "integer", "Home_team", "Away_team", "Score", "Competition") FROM stdin;
1	1	2007	18 May 2007	Quruvchi	Pakhtakor	1–1	League
2	2	2007	22 September 2007	Pakhtakor	Quruvchi	0–0	League
3	3	2007	9 December 2007	Pakhtakor	Quruvchi	0–0 (7:6)	Cup
4	4	2008	10 July 2008	Pakhtakor	Quruvchi	1–1	League
5	5	2008	16 August 2008	Bunyodkor	Pakhtakor	1–1	League
6	6	2008	31 October 2008	Bunyodkor	Pakhtakor	3–1	Cup
7	7	2009	12 July 2009	Bunyodkor	Pakhtakor	2–1	League
8	8	2009	14 October 2009	Pakhtakor	Bunyodkor	0–0	League
9	9	2009	8 August 2009	Pakhtakor	Bunyodkor	1–0	Cup
10	10	2010	14 March 2010	Bunyodkor	Pakhtakor	2–1	League
10	11	2010	31 October 2010	Pakhtakor	Bunyodkor	0–0	League
10	12	2011	7 July 2011	Pakhtakor	Bunyodkor	0–0	League
1	13	2011	21 August 2011	Bunyodkor	Pakhtakor	2–1	League
2	14	2012	11 March 2012	Bunyodkor	Pakhtakor	–	Supercup
3	15	2012	26 June 2012	Bunyodkor	Pakhtakor	2–0	League
4	16	2012	9 August 2012	Pakhtakor	Bunyodkor	1–1	League
5	17	2012	22 August 2012	Bunyodkor	Pakhtakor	1–1	Cup
11	18	2012	25 November 2012	Pakhtakor	Bunyodkor	1–3	Cup
12	19	2013	30 June 2013	Pakhtakor	Bunyodkor	0–2	League
7	20	2013	8 August 2013	Bunyodkor	Pakhtakor	1–2	League
\.


--
-- Data for Name: injury_accident; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.injury_accident (game_id, id, "Player", "Injury", "Number_of_matches", "Source") FROM stdin;
1	1	Davide Santon	Clean-up surgery on his right knee	12	inter.it
2	2	Maicon	Knee problem	2	inter.it
3	3	Dejan Stanković	Hamstring muscle strain in his left thigh	2	inter.it
4	4	Wesley Sneijder	Foot injury	1	inter.it
5	5	Diego Milito	Slight thigh strain in right leg	1	inter.it
5	6	Javier Zanetti	Post-traumatic pneumothrorax	4	inter.it
6	7	Walter Samuel	Right thigh muscle strain	3	inter.it
6	8	Thiago Motta	Surgery on his right knee	10	inter.it
6	9	Goran Pandev	Ankle problem	3	inter.it
8	10	Iván Córdoba	Sustained a biceps femoris strain in his left leg	1	inter.it
9	11	Esteban Cambiasso	First-degree strain left hamstring muscles	2	inter.it
10	12	Dejan Stanković (2)	Right calf strain	4 (6)	inter.it
10	13	Wesley Sneijder (2)	Fainted during half time	1 (2)	inter.it
11	14	Esteban Cambiasso (2)	Sustained posterior thigh strains in his left leg	4 (6)	inter.it
12	15	Thiago Motta (2)	Knee problem	7 (17)	inter.it
\.


--
-- Data for Name: stadium; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stadium (id, name, "Home_Games", "Average_Attendance", "Total_Attendance", "Capacity_Percentage") FROM stdin;
1	Cowboys Stadium	8	87047	696377	108.8
2	FedExField	8	83172	665380	90.7
3	New Meadowlands Stadium	8	79019	632156	95.8
4	New Meadowlands Stadium	8	78596	628768	95.3
5	Invesco Field at Mile High	8	74908	599264	98.4
6	Bank of America Stadium	8	72620	580965	98.4
7	M&T Bank Stadium	8	71227	569817	100.3
8	Reliant Stadium	8	71080	568643	100
9	Lambeau Field	8	70795	566362	97.1
10	Louisiana Superdome	8	70038	560304	96
11	Lincoln Financial Field	8	69144	553152	102.3
12	LP Field	8	69143	553144	100
13	Gillette Stadium	8	68756	550048	100
\.


--
-- Name: game game_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.game
    ADD CONSTRAINT game_pkey PRIMARY KEY (id);


--
-- Name: injury_accident injury_accident_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.injury_accident
    ADD CONSTRAINT injury_accident_pkey PRIMARY KEY (id);


--
-- Name: stadium stadium_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stadium
    ADD CONSTRAINT stadium_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

