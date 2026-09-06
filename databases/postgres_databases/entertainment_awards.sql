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
-- Name: artwork; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.artwork (
    "Artwork_ID" integer NOT NULL,
    "Type" text,
    "Name" text
);


ALTER TABLE public.artwork OWNER TO postgres;

--
-- Name: festival_detail; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.festival_detail (
    "Festival_ID" integer NOT NULL,
    "Festival_Name" text,
    "Chair_Name" text,
    "Location" text,
    "Year" integer,
    "Num_of_Audience" integer
);


ALTER TABLE public.festival_detail OWNER TO postgres;

--
-- Name: nomination; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nomination (
    "Artwork_ID" integer NOT NULL,
    "Festival_ID" integer NOT NULL,
    "Result" text
);


ALTER TABLE public.nomination OWNER TO postgres;

--
-- Data for Name: artwork; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.artwork ("Artwork_ID", "Type", "Name") FROM stdin;
1	Program Music/Variety Show	Indonesian Idol
2	Program Music/Variety Show	I Know
3	Presenter Music/Variety Show	Loving you
4	Program Music/Variety Show	Why
5	Presenter Music/Variety Show	Boys
6	Program Talent Show	Cats
7	Presenter Talent Show	Daniel Mananta
8	Program Talent Show	Martin
9	Presenter Talent Show	Back Home
\.


--
-- Data for Name: festival_detail; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.festival_detail ("Festival_ID", "Festival_Name", "Chair_Name", "Location", "Year", "Num_of_Audience") FROM stdin;
1	Panasonic Awards	Raymond Floyd	United States	2006	152
2	Flower Awards	Charles Coody	United States	2007	155
3	Cherry Awards	Doug Ford	United States	2007	160
4	Gobel Awards	Arnold Palmer	United States	2008	160
5	LA Awards	Lucy Lu	United States	2010	161
\.


--
-- Data for Name: nomination; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nomination ("Artwork_ID", "Festival_ID", "Result") FROM stdin;
1	2	Nominated
2	2	Won
3	1	Nominated
4	1	Won
8	5	Nominated
9	5	Nominated
\.


--
-- Name: artwork artwork_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artwork
    ADD CONSTRAINT artwork_pkey PRIMARY KEY ("Artwork_ID");


--
-- Name: festival_detail festival_detail_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.festival_detail
    ADD CONSTRAINT festival_detail_pkey PRIMARY KEY ("Festival_ID");


--
-- Name: nomination nomination_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nomination
    ADD CONSTRAINT nomination_pkey PRIMARY KEY ("Artwork_ID", "Festival_ID");


--
-- PostgreSQL database dump complete
--

