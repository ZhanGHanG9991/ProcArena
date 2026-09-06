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
-- Name: actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.actor (
    "Actor_ID" integer NOT NULL,
    "Name" text,
    "Musical_ID" integer,
    "Character" text,
    "Duration" text,
    age integer
);


ALTER TABLE public.actor OWNER TO postgres;

--
-- Name: musical; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.musical (
    "Musical_ID" integer NOT NULL,
    "Name" text,
    "Year" integer,
    "Award" text,
    "Category" text,
    "Nominee" text,
    "Result" text
);


ALTER TABLE public.musical OWNER TO postgres;

--
-- Data for Name: actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.actor ("Actor_ID", "Name", "Musical_ID", "Character", "Duration", age) FROM stdin;
1	Ray Meagher	1	Alf Stewart	1988—	26
2	Tom Oliver	1	Lou Carpenter	1988, 1992—	22
3	Lynne McGranger	2	Irene Roberts	1993—	21
4	Kate Ritchie	2	Sally Fletcher	1988–2008, 2013	20
5	Alan Fletcher	4	Karl Kennedy	1994—	20
6	Jackie Woodburne	6	Susan Kennedy	1994—	20
7	Ryan Moloney	6	Toadfish Rebecchi	1995, 1996—	18
8	Ian Smith	6	Harold Bishop	1987–1991, 1996–2009, 2011	17
9	Stefan Dennis	6	Paul Robinson	1985–1992, 1993, 2004—	17
\.


--
-- Data for Name: musical; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.musical ("Musical_ID", "Name", "Year", "Award", "Category", "Nominee", "Result") FROM stdin;
1	The Phantom of the Opera	1986	Tony Award	Best Book of a Musical	Bob Fosse	Nominated
2	Les Misérables	1986	Tony Award	Best Performance by a Leading Actor in a Musical	Cleavant Derricks	Nominated
3	Wicked	1986	Tony Award	Best Direction of a Musical	Bob Fosse	Nominated
4	West Side Story	1986	Tony Award	Best Choreography	Bob Fosse	Won
5	Rent	1986	Drama Desk Award	Outstanding Actor in a Musical	Cleavant Derricks	Nominated
6	The Book of Mormon	1986	Drama Desk Award	Outstanding Director of a Musical	Bob Fosse	Nominated
7	Chicago	1986	Drama Desk Award	Outstanding Choreography	Bob Fosse	Won
\.


--
-- Name: actor actor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actor
    ADD CONSTRAINT actor_pkey PRIMARY KEY ("Actor_ID");


--
-- Name: musical musical_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.musical
    ADD CONSTRAINT musical_pkey PRIMARY KEY ("Musical_ID");


--
-- PostgreSQL database dump complete
--

