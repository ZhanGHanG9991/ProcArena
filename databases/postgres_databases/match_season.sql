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
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    "Country_id" integer NOT NULL,
    "Country_name" text,
    "Capital" text,
    "Official_native_language" text
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: match_season; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.match_season (
    "Season" real NOT NULL,
    "Player" text,
    "Position" text,
    "Country" integer,
    "Team" integer,
    "Draft_Pick_Number" integer,
    "Draft_Class" text,
    "College" text
);


ALTER TABLE public.match_season OWNER TO postgres;

--
-- Name: player; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player (
    "Player_ID" integer NOT NULL,
    "Player" text,
    "Years_Played" text,
    "Total_WL" text,
    "Singles_WL" text,
    "reals_WL" text,
    "Team" integer
);


ALTER TABLE public.player OWNER TO postgres;

--
-- Name: team; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team (
    "Team_id" integer NOT NULL,
    "Name" text
);


ALTER TABLE public.team OWNER TO postgres;

--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.country ("Country_id", "Country_name", "Capital", "Official_native_language") FROM stdin;
1	Indonesia	Jakarta	Bahasa Indonesia
2	Iran	Tehran	Persian ( Arabic script )
3	Iraq	Baghdad	Arabic ( Arabic script ) Kurdish
4	Ireland	Dublin	Irish English
5	Isle of Man	Douglas	English Manx
6	United States	Washington	English
\.


--
-- Data for Name: match_season; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.match_season ("Season", "Player", "Position", "Country", "Team", "Draft_Pick_Number", "Draft_Class", "College") FROM stdin;
1996	Steve Ralston Category:Articles with hCards	Midfielder	6	1	18	1996 MLS College Draft	Florida International
1997	Mike Duhaney Category:Articles with hCards	Defender	6	2	87	1996 MLS Inaugural Player Draft	UNLV
1998	Ben Olsen Category:Articles with hCards	Midfielder	4	3	2	Project-40	Virginia
1999	Jay Heaps Category:Articles with hCards	Defender	5	4	5	1999 MLS College Draft	Duke
2000	Carlos Bocanegra Category:Articles with hCards	Defender	5	5	4	2000 MLS SuperDraft	UCLA
2001	Rodrigo Faria Category:Articles with hCards	Forward	4	5	13	2001 MLS SuperDraft	Concordia College
2002	Kyle Martino Category:Articles with hCards	Midfielder	6	3	8	2002 MLS SuperDraft	Virginia
2003	Damani Ralph Category:Articles with hCards	Forward	1	2	18	2003 MLS SuperDraft	Connecticut
2004	Clint Dempsey Category:Articles with hCards	Midfielder	6	3	8	2004 MLS SuperDraft	Furman
2005	Michael Parkhurst Category:Articles with hCards	Defender	6	4	9	2005 MLS SuperDraft	Wake Forest
2006	Jonathan Bornstein Category:Articles with hCards	Defender	6	10	37	2006 MLS SuperDraft	UCLA
2007	Maurice Edu Category:Articles with hCards	Midfielder	4	9	1	2007 MLS SuperDraft	Maryland
2008	Sean Franklin Category:Articles with hCards	Defender	6	5	4	2008 MLS SuperDraft	Cal State Northridge
2009	Omar Gonzalez Category:Articles with hCards	Defender	6	5	3	2009 MLS SuperDraft	Maryland
2010	Andy Najar Category:Articles with hCards	Midfielder	4	5	6	D.C. United Academy	none
2011	C. J. Sapong Category:Articles with hCards	Forward	6	3	10	2011 MLS SuperDraft	James Madison
\.


--
-- Data for Name: player; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player ("Player_ID", "Player", "Years_Played", "Total_WL", "Singles_WL", "reals_WL", "Team") FROM stdin;
1	Cho Soong-Jae (630)	1 (2011)	2–0	1–0	1–0	1
2	Chung Hong (717)	1 (2011)	0–0	0–0	0–0	1
3	Im Kyu-tae (492)	8 (2003–2005, 2007–2011)	6–9	5–7	1–2	1
4	Jeong Suk-Young (793)	2 (2010–2011)	1–2	1–2	0–0	1
5	Kim Hyun-Joon (908)	2 (2010–2011)	3–4	2–1	1–3	2
6	Kim Young-Jun (474)	4 (2003–2004, 2010–2011)	6–4	6–3	0–1	4
7	Lim Yong-Kyu (288)	3 (2009–2011)	7–6	5–6	2–0	6
8	Seol Jae-Min (none)	2 (2010-2011)	2–2	0–0	2–2	1
9	An Jae-Sung	3 (2005, 2007–2008)	4–3	3–2	1–1	1
10	Bae Nam-Ju	2 (1988, 1990)	1–3	0–2	1–1	8
\.


--
-- Data for Name: team; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team ("Team_id", "Name") FROM stdin;
1	Columbus Crew
2	Evalyn Feil
3	Anais VonRueden
4	Miami Fusion
5	Enrique Osinski
6	Brown Erdman
7	Los Angeles Galaxy
8	Berneice Hand
9	Ryley Goldner
10	D.C. United
\.


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY ("Country_id");


--
-- Name: match_season match_season_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match_season
    ADD CONSTRAINT match_season_pkey PRIMARY KEY ("Season");


--
-- Name: player player_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.player
    ADD CONSTRAINT player_pkey PRIMARY KEY ("Player_ID");


--
-- Name: team team_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.team
    ADD CONSTRAINT team_pkey PRIMARY KEY ("Team_id");


--
-- PostgreSQL database dump complete
--

