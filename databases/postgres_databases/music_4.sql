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
-- Name: artist; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artist (
    "Artist_ID" integer NOT NULL,
    "Artist" text,
    "Age" integer,
    "Famous_Title" text,
    "Famous_Release_integer" text
);


ALTER TABLE public.artist OWNER TO postgres;

--
-- Name: music_festival; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.music_festival (
    "ID" integer NOT NULL,
    "Music_Festival" text,
    integer_of_ceremony text,
    "Category" text,
    "Volume" integer,
    "Result" text
);


ALTER TABLE public.music_festival OWNER TO postgres;

--
-- Name: volume; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.volume (
    "Volume_ID" integer NOT NULL,
    "Volume_Issue" text,
    "Issue_integer" text,
    "Weeks_on_Top" real,
    "Song" text,
    "Artist_ID" integer
);


ALTER TABLE public.volume OWNER TO postgres;

--
-- Data for Name: artist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.artist ("Artist_ID", "Artist", "Age", "Famous_Title", "Famous_Release_integer") FROM stdin;
1	Gorgoroth	34	Bergen 1996	November 2007
2	Ophiolatry	35	Transmutation	January 21, 2008
3	Ophiolatry	22	Antievangelistical Process (re-release)	2009
4	Black Flame	18	Imperivm	June 23, 2008
5	Tangorodrim	35	Unholy Metal Way (re-release)	2009
6	Tangorodrim	27	Those Who Unleashed (re-release)	2009
7	Triumfall	49	Antithesis of All Flesh	June 15, 2009
\.


--
-- Data for Name: music_festival; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.music_festival ("ID", "Music_Festival", integer_of_ceremony, "Category", "Volume", "Result") FROM stdin;
1	34th England Academy Prize	18 February 2011	Best Song	1	Nominated
2	34th Japan Academy Prize	18 February 2011	Best Lyrics	2	Nominated
3	34th European Academy Prize	18 February 2011	Best Song	3	Awarded
4	36th Japan Academy Prize	18 February 2011	Best Song	4	Awarded
5	34th USA Academy Prize	18 February 2011	Best Song	5	Nominated
6	40th Japan Academy Prize	18 February 2011	Best Song	6	Nominated
7	37th Sweden Academy Prize	18 February 2011	Best Lyrics	7	Nominated
8	37th Canadian Academy Prize	18 February 2011	Best Lyrics	8	Nominated
9	35th China Academy Prize	18 February 2011	Best Sound Song	9	Awarded
\.


--
-- Data for Name: volume; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.volume ("Volume_ID", "Volume_Issue", "Issue_integer", "Weeks_on_Top", "Song", "Artist_ID") FROM stdin;
1	45:14 §	27 December 1986 - 10 January	3	 The Way	1
2	45:15	17 January	1	 Everybody Have Fun Tonight 	2
3	45:16	24 January	1	 Walk Like an Egyptian 	1
4	45:21-22	28 February - 7 March	2	 Touch Me (I Want Your Body) 	2
5	46:5	9 May	1	 With or Without You 	1
6	46:6-8	16 May - 30 May	3	 (I Just) Died in Your Arms 	1
7	46:9	6 June	1	 La Isla Bonita 	4
8	46:10	13 June	1	Looking for a New Love	5
9	46:14-15	11 July - 18 July	2	 Always 	6
10	46:16	25 July	1	Head to Toe 	5
\.


--
-- Name: artist artist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist
    ADD CONSTRAINT artist_pkey PRIMARY KEY ("Artist_ID");


--
-- Name: music_festival music_festival_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.music_festival
    ADD CONSTRAINT music_festival_pkey PRIMARY KEY ("ID");


--
-- Name: volume volume_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.volume
    ADD CONSTRAINT volume_pkey PRIMARY KEY ("Volume_ID");


--
-- PostgreSQL database dump complete
--

