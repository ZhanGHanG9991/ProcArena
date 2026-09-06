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
-- Name: singer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.singer (
    "Singer_ID" integer NOT NULL,
    "Name" text,
    "Birth_Year" real,
    "Net_Worth_Millions" real,
    "Citizenship" text
);


ALTER TABLE public.singer OWNER TO postgres;

--
-- Name: song; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.song (
    "Song_ID" integer NOT NULL,
    "Title" text,
    "Singer_ID" integer,
    "Sales" real,
    "Highest_Position" real
);


ALTER TABLE public.song OWNER TO postgres;

--
-- Data for Name: singer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.singer ("Singer_ID", "Name", "Birth_Year", "Net_Worth_Millions", "Citizenship") FROM stdin;
1	Liliane Bettencourt	1944	30	France
2	Christy Walton	1948	28.8	United States
3	Alice Walton	1949	26.3	United States
4	Iris Fontbona	1942	17.4	Chile
5	Jacqueline Mars	1940	17.8	United States
6	Gina Rinehart	1953	17	Australia
7	Susanne Klatten	1962	14.3	Germany
8	Abigail Johnson	1961	12.7	United States
\.


--
-- Data for Name: song; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.song ("Song_ID", "Title", "Singer_ID", "Sales", "Highest_Position") FROM stdin;
1	Do They Know It's Christmas	1	1.094e+06	1
2	F**k It (I Don't Want You Back)	1	552407	1
3	Cha Cha Slide	2	351421	1
4	Call on Me	4	335000	1
5	Yeah	2	300000	1
6	All This Time	6	292000	1
7	Left Outside Alone	5	275000	3
8	Mysterious Girl	7	261000	1
\.


--
-- Name: singer singer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.singer
    ADD CONSTRAINT singer_pkey PRIMARY KEY ("Singer_ID");


--
-- Name: song song_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.song
    ADD CONSTRAINT song_pkey PRIMARY KEY ("Song_ID");


--
-- PostgreSQL database dump complete
--

