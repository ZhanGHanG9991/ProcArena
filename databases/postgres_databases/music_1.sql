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
    artist_name text NOT NULL,
    country text,
    gender text,
    preferred_genre text
);


ALTER TABLE public.artist OWNER TO postgres;

--
-- Name: files; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.files (
    f_id integer NOT NULL,
    artist_name text,
    file_size text,
    duration text,
    formats text
);


ALTER TABLE public.files OWNER TO postgres;

--
-- Name: genre; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genre (
    g_name text NOT NULL,
    rating text,
    most_popular_in text
);


ALTER TABLE public.genre OWNER TO postgres;

--
-- Name: song; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.song (
    song_name text NOT NULL,
    artist_name text,
    country text,
    f_id integer,
    genre_is text,
    rating integer,
    languages text,
    releaseinteger text,
    resolution integer
);


ALTER TABLE public.song OWNER TO postgres;

--
-- Data for Name: artist; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.artist (artist_name, country, gender, preferred_genre) FROM stdin;
Shrikanta	India	Male	tagore
Prity	Bangladesh	Female	nazrul
Farida	Bangladesh	Female	folk
Topu	India	Female	modern
Enrique	USA	Male	blues
Michel	UK	Male	pop
\.


--
-- Data for Name: files; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.files (f_id, artist_name, file_size, duration, formats) FROM stdin;
1	Shrikanta	3.78 MB	3:45	mp4
2	Prity	4.12 MB	2:56	mp3
3	Farida	3.69 MB	4:12	mp4
4	Enrique	4.58 MB	5:23	mp4
5	Michel	5.10 MB	4:34	mp3
6	Topu	4.10 MB	4:30	mp4
\.


--
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genre (g_name, rating, most_popular_in) FROM stdin;
tagore	8	Bangladesh
nazrul	7	Bangladesh
folk	9	Sylhet,Chittagong,Kustia
modern	8	Bangladesh
blues	7	Canada
pop	9	America
\.


--
-- Data for Name: song; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.song (song_name, artist_name, country, f_id, genre_is, rating, languages, releaseinteger, resolution) FROM stdin;
Tumi robe nirobe	Shrikanta	India	1	tagore	8	bangla	28-AUG-2011	1080
Shukno patar nupur pae	Prity	Bangladesh	2	nazrul	5	bangla	21-SEP-1997	512
Ami opar hoye	Farida	Bangladesh	3	folk	7	bangla	7-APR-2001	320
My love	Enrique	USA	4	blues	6	english	24-JAN-2007	1080
Just beat it	Michel	UK	5	pop	8	english	17-MAR-2002	720
Aj ei akash	Topu	India	6	modern	10	bangla	27-MAR-2004	320
\.


--
-- Name: artist artist_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.artist
    ADD CONSTRAINT artist_pkey PRIMARY KEY (artist_name);


--
-- Name: files files_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.files
    ADD CONSTRAINT files_pkey PRIMARY KEY (f_id);


--
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (g_name);


--
-- Name: song song_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.song
    ADD CONSTRAINT song_pkey PRIMARY KEY (song_name);


--
-- PostgreSQL database dump complete
--

