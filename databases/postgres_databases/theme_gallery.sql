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
    "Name" text,
    "Country" text,
    "Year_Join" integer,
    "Age" integer
);


ALTER TABLE public.artist OWNER TO postgres;

--
-- Name: exhibition; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.exhibition (
    "Exhibition_ID" integer NOT NULL,
    "Year" integer,
    "Theme" text,
    "Artist_ID" integer,
    "Ticket_Price" real
);


ALTER TABLE public.exhibition OWNER TO postgres;

--
-- Name: exhibition_record; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.exhibition_record (
    "Exhibition_ID" integer NOT NULL,
    "integer" text NOT NULL,
    "Attendance" integer
);


ALTER TABLE public.exhibition_record OWNER TO postgres;

--
-- Data for Name: artist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.artist ("Artist_ID", "Name", "Country", "Year_Join", "Age") FROM stdin;
1	Vijay Singh	Fiji	1998	45
2	John Daly	United States	1991	46
3	Paul Azinger	United States	1993	47
4	Jeff Sluman	United States	1988	57
5	Mark Brooks	United States	1996	48
6	Nick Price	Zimbabwe	1994	48
7	Larry Nelson	United States	1981	50
\.


--
-- Data for Name: exhibition; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.exhibition ("Exhibition_ID", "Year", "Theme", "Artist_ID", "Ticket_Price") FROM stdin;
1	2004	Santa Claus	1	19.95
2	2005	Christmas stocking	2	19.95
3	2006	Santa Claus and Rudolph the Red-Nosed Reindeer	4	14.95
4	2007	Christmas Tree	1	16.95
5	2008	Spring	6	29.95
6	2009	Summer	3	9.95
\.


--
-- Data for Name: exhibition_record; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.exhibition_record ("Exhibition_ID", "integer", "Attendance") FROM stdin;
1	December 2	965
1	December 5	1098
1	December 7	2983
2	December 9	1239
2	December 12	1313
2	December 13	10908
3	December 16	1134
3	February 19	1233
3	February 21	9089
4	February 23	3139
5	February 25	24808
5	February 26	13142
5	February 28	4231
\.


--
-- Name: artist artist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist
    ADD CONSTRAINT artist_pkey PRIMARY KEY ("Artist_ID");


--
-- Name: exhibition exhibition_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.exhibition
    ADD CONSTRAINT exhibition_pkey PRIMARY KEY ("Exhibition_ID");


--
-- Name: exhibition_record exhibition_record_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.exhibition_record
    ADD CONSTRAINT exhibition_record_pkey PRIMARY KEY ("Exhibition_ID", "integer");


--
-- PostgreSQL database dump complete
--

