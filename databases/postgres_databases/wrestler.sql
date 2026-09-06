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
-- Name: Elimination; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Elimination" (
    "Elimination_ID" text NOT NULL,
    "Wrestler_ID" text,
    "Team" text,
    "Eliminated_By" text,
    "Elimination_Move" text,
    "Time" text
);


ALTER TABLE public."Elimination" OWNER TO postgres;

--
-- Name: wrestler; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.wrestler (
    "Wrestler_ID" integer NOT NULL,
    "Name" text,
    "Reign" text,
    "Days_held" text,
    "Location" text,
    "Event" text
);


ALTER TABLE public.wrestler OWNER TO postgres;

--
-- Data for Name: Elimination; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Elimination" ("Elimination_ID", "Wrestler_ID", "Team", "Eliminated_By", "Elimination_Move", "Time") FROM stdin;
1	1	Team Orton	Punk	Go To Sleep	00:11
2	2	Team Batista	Benjamin	Paydirt	07:38
3	4	Team Batista	Orton	Rope hung DDT	10:45
4	5	Team Batista	Rhodes	Silver Spoon DDT	13:06
5	7	Team Batista	Henry	World's Strongest Slam	14:22
6	9	Team Orton	Batista	Spear	14:32
\.


--
-- Data for Name: wrestler; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.wrestler ("Wrestler_ID", "Name", "Reign", "Days_held", "Location", "Event") FROM stdin;
1	Rey Misterio Sr.	1	344	Tijuana , Mexico	Live event
2	Fishman	1	113	Tijuana , Mexico	Live event
3	Villaño IV	1	1285	Tijuana , Mexico	Live event
4	Gran Hamada	1	960	Tokyo , Japan	Live event
5	El Samurai	1	1	Tokyo , Japan	Live event
6	The Great Sasuke §	1	99	Tokyo , Japan	Live event
7	Último Dragón §	1	54	Osaka , Japan	Live event
8	Jushin Liger §	1	183	Tokyo , Japan	Wrestling World 1997
9	El Samurai §	2	35	Sapporo , Japan	Live event
10	Shinjiro Otani §	1	56	Nagoya , Japan	Live event
\.


--
-- Name: Elimination Elimination_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Elimination"
    ADD CONSTRAINT "Elimination_pkey" PRIMARY KEY ("Elimination_ID");


--
-- Name: wrestler wrestler_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.wrestler
    ADD CONSTRAINT wrestler_pkey PRIMARY KEY ("Wrestler_ID");


--
-- PostgreSQL database dump complete
--

