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
-- Name: basketball_match; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.basketball_match (
    "Team_ID" integer NOT NULL,
    "School_ID" integer,
    "Team_Name" text,
    "ACC_Regular_Season" text,
    "ACC_Percent" text,
    "ACC_Home" text,
    "ACC_Road" text,
    "All_Games" text,
    "All_Games_Percent" integer,
    "All_Home" text,
    "All_Road" text,
    "All_Neutral" text
);


ALTER TABLE public.basketball_match OWNER TO postgres;

--
-- Name: university; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.university (
    "School_ID" integer NOT NULL,
    "School" text,
    "Location" text,
    "Founded" real,
    "Affiliation" text,
    "Enrollment" real,
    "Nickname" text,
    "Primary_conference" text
);


ALTER TABLE public.university OWNER TO postgres;

--
-- Data for Name: basketball_match; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.basketball_match ("Team_ID", "School_ID", "Team_Name", "ACC_Regular_Season", "ACC_Percent", "ACC_Home", "ACC_Road", "All_Games", "All_Games_Percent", "All_Home", "All_Road", "All_Neutral") FROM stdin;
1	1	North Carolina	14–2	.875	6–2	8–0	35–2	1	14–2	13–0	9–1
2	2	Duke	13–3	.813	7–1	6–2	28–6	1	15–1	8–2	5–3
3	4	Clemson	10–6	.625	7–1	3–5	24–10	1	14–2	6–5	4–3
4	5	Virginia Tech	9–7	.563	6–2	3–5	21–14	1	14–3	4–8	3–3
\.


--
-- Data for Name: university; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.university ("School_ID", "School", "Location", "Founded", "Affiliation", "Enrollment", "Nickname", "Primary_conference") FROM stdin;
1	University of Delaware	Newark, DE	1743	Public	19067	Fightin' Blue Hens	Colonial Athletic Association ( D-I )
2	Lebanon Valley College	Annville, PA	1866	Private/Methodist	2100	Flying Dutchmen	MAC Commonwealth Conference ( D-III )
3	University of Rhode Island	Kingston, RI	1892	Public	19095	Rams	Atlantic 10 Conference ( D-I )
4	Rutgers University	New Brunswick, NJ	1766	Public	56868	Scarlet Knights	American Athletic Conference ( D-I )
5	Stony Brook University	Stony Brook, NY	1957	Public	23997	Seawolves	America East Conference ( D-I )
\.


--
-- Name: basketball_match basketball_match_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.basketball_match
    ADD CONSTRAINT basketball_match_pkey PRIMARY KEY ("Team_ID");


--
-- Name: university university_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.university
    ADD CONSTRAINT university_pkey PRIMARY KEY ("School_ID");


--
-- PostgreSQL database dump complete
--

