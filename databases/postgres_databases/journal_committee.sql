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
-- Name: editor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.editor (
    "Editor_ID" integer NOT NULL,
    "Name" text,
    "Age" real
);


ALTER TABLE public.editor OWNER TO postgres;

--
-- Name: journal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.journal (
    "Journal_ID" integer NOT NULL,
    "integer" text,
    "Theme" text,
    "Sales" integer
);


ALTER TABLE public.journal OWNER TO postgres;

--
-- Name: journal_committee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.journal_committee (
    "Editor_ID" integer NOT NULL,
    "Journal_ID" integer NOT NULL,
    "Work_Type" text
);


ALTER TABLE public.journal_committee OWNER TO postgres;

--
-- Data for Name: editor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.editor ("Editor_ID", "Name", "Age") FROM stdin;
1	Kamila Porczyk	34
2	Anna Powierza	35
3	Marek Siudym	21
4	Piotr Pręgowski	43
5	Szymon Wydra	20
6	Władysław Grzywna	24
7	Mariusz Zalejski	25
8	Grażyna Wolszczak	54
9	Maria Góralczyk	38
\.


--
-- Data for Name: journal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.journal ("Journal_ID", "integer", "Theme", "Sales") FROM stdin;
1	September 9, 2001	Miami Dolphins	798
2	September 23, 2001	at Jacksonville Jaguars	994
4	October 7, 2001	at Baltimore Ravens	7494
5	October 14, 2001	Tampa Bay Buccaneers	4798
6	October 21, 2001	at Detroit Lions	2940
7	October 29, 2001	at Pittsburgh Steelers	1763
8	November 4, 2001	Jacksonville Jaguars	1232
9	November 12, 2001	Baltimore Ravens	6532
10	November 18, 2001	at Cincinnati Bengals	3421
11	November 25, 2001	Pittsburgh Steelers	3342
12	December 2, 2001	at Cleveland Browns	3534
13	December 9, 2001	at Minnesota Vikings	4271
14	December 16, 2001	Green Bay Packers	2804
15	December 22, 2001	at Oakland Raiders	1934
16	December 30, 2001	Cleveland Browns	3798
17	January 6, 2002	Cincinnati Bengals	5342
\.


--
-- Data for Name: journal_committee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.journal_committee ("Editor_ID", "Journal_ID", "Work_Type") FROM stdin;
1	13	Photo
8	17	Article
6	11	Photo
4	2	Article
3	6	Title
9	12	Photo
8	4	Photo
\.


--
-- Name: editor editor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.editor
    ADD CONSTRAINT editor_pkey PRIMARY KEY ("Editor_ID");


--
-- Name: journal_committee journal_committee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.journal_committee
    ADD CONSTRAINT journal_committee_pkey PRIMARY KEY ("Editor_ID", "Journal_ID");


--
-- Name: journal journal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.journal
    ADD CONSTRAINT journal_pkey PRIMARY KEY ("Journal_ID");


--
-- PostgreSQL database dump complete
--

