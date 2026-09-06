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
    aid integer NOT NULL,
    gender text,
    name text,
    nationality text,
    birth_city text,
    birth_year integer
);


ALTER TABLE public.actor OWNER TO postgres;

--
-- Name: cast; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."cast" (
    id integer NOT NULL,
    msid integer,
    aid integer,
    role integer
);


ALTER TABLE public."cast" OWNER TO postgres;

--
-- Name: classification; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classification (
    id integer NOT NULL,
    msid integer,
    gid integer
);


ALTER TABLE public.classification OWNER TO postgres;

--
-- Name: company; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.company (
    id integer NOT NULL,
    name text,
    country_code text
);


ALTER TABLE public.company OWNER TO postgres;

--
-- Name: copyright; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.copyright (
    id integer NOT NULL,
    msid integer,
    cid integer
);


ALTER TABLE public.copyright OWNER TO postgres;

--
-- Name: directed_by; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.directed_by (
    id integer NOT NULL,
    msid integer,
    did integer
);


ALTER TABLE public.directed_by OWNER TO postgres;

--
-- Name: director; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.director (
    did integer NOT NULL,
    gender text,
    name text,
    nationality text,
    birth_city text,
    birth_year integer
);


ALTER TABLE public.director OWNER TO postgres;

--
-- Name: genre; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genre (
    gid integer NOT NULL,
    genre text
);


ALTER TABLE public.genre OWNER TO postgres;

--
-- Name: keyword; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.keyword (
    id integer NOT NULL,
    keyword text
);


ALTER TABLE public.keyword OWNER TO postgres;

--
-- Name: made_by; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.made_by (
    id integer NOT NULL,
    msid integer,
    pid integer
);


ALTER TABLE public.made_by OWNER TO postgres;

--
-- Name: movie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movie (
    mid integer NOT NULL,
    title text,
    release_year integer,
    title_aka text,
    budget text
);


ALTER TABLE public.movie OWNER TO postgres;

--
-- Name: producer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.producer (
    pid integer NOT NULL,
    gender text,
    name text,
    nationality text,
    birth_city text,
    birth_year integer
);


ALTER TABLE public.producer OWNER TO postgres;

--
-- Name: tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tags (
    id integer NOT NULL,
    msid integer,
    kid integer
);


ALTER TABLE public.tags OWNER TO postgres;

--
-- Name: tv_series; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tv_series (
    sid integer NOT NULL,
    title text,
    release_year integer,
    num_of_seasons integer,
    num_of_episodes integer,
    title_aka text,
    budget text
);


ALTER TABLE public.tv_series OWNER TO postgres;

--
-- Name: writer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.writer (
    wid integer NOT NULL,
    gender text,
    name integer,
    nationality integer,
    num_of_episodes integer,
    birth_city text,
    birth_year integer
);


ALTER TABLE public.writer OWNER TO postgres;

--
-- Name: written_by; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.written_by (
    id integer,
    msid integer,
    wid integer
);


ALTER TABLE public.written_by OWNER TO postgres;

--
-- Data for Name: actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.actor (aid, gender, name, nationality, birth_city, birth_year) FROM stdin;
\.


--
-- Data for Name: cast; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."cast" (id, msid, aid, role) FROM stdin;
\.


--
-- Data for Name: classification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classification (id, msid, gid) FROM stdin;
\.


--
-- Data for Name: company; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.company (id, name, country_code) FROM stdin;
\.


--
-- Data for Name: copyright; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.copyright (id, msid, cid) FROM stdin;
\.


--
-- Data for Name: directed_by; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.directed_by (id, msid, did) FROM stdin;
\.


--
-- Data for Name: director; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.director (did, gender, name, nationality, birth_city, birth_year) FROM stdin;
\.


--
-- Data for Name: genre; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genre (gid, genre) FROM stdin;
\.


--
-- Data for Name: keyword; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.keyword (id, keyword) FROM stdin;
\.


--
-- Data for Name: made_by; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.made_by (id, msid, pid) FROM stdin;
\.


--
-- Data for Name: movie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.movie (mid, title, release_year, title_aka, budget) FROM stdin;
\.


--
-- Data for Name: producer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.producer (pid, gender, name, nationality, birth_city, birth_year) FROM stdin;
\.


--
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tags (id, msid, kid) FROM stdin;
\.


--
-- Data for Name: tv_series; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tv_series (sid, title, release_year, num_of_seasons, num_of_episodes, title_aka, budget) FROM stdin;
\.


--
-- Data for Name: writer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.writer (wid, gender, name, nationality, num_of_episodes, birth_city, birth_year) FROM stdin;
\.


--
-- Data for Name: written_by; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.written_by (id, msid, wid) FROM stdin;
\.


--
-- Name: actor actor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actor
    ADD CONSTRAINT actor_pkey PRIMARY KEY (aid);


--
-- Name: cast cast_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."cast"
    ADD CONSTRAINT cast_pkey PRIMARY KEY (id);


--
-- Name: classification classification_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classification
    ADD CONSTRAINT classification_pkey PRIMARY KEY (id);


--
-- Name: company company_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.company
    ADD CONSTRAINT company_pkey PRIMARY KEY (id);


--
-- Name: copyright copyright_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.copyright
    ADD CONSTRAINT copyright_pkey PRIMARY KEY (id);


--
-- Name: directed_by directed_by_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.directed_by
    ADD CONSTRAINT directed_by_pkey PRIMARY KEY (id);


--
-- Name: director director_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.director
    ADD CONSTRAINT director_pkey PRIMARY KEY (did);


--
-- Name: genre genre_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genre
    ADD CONSTRAINT genre_pkey PRIMARY KEY (gid);


--
-- Name: keyword keyword_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.keyword
    ADD CONSTRAINT keyword_pkey PRIMARY KEY (id);


--
-- Name: made_by made_by_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.made_by
    ADD CONSTRAINT made_by_pkey PRIMARY KEY (id);


--
-- Name: movie movie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movie
    ADD CONSTRAINT movie_pkey PRIMARY KEY (mid);


--
-- Name: producer producer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.producer
    ADD CONSTRAINT producer_pkey PRIMARY KEY (pid);


--
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (id);


--
-- Name: tv_series tv_series_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tv_series
    ADD CONSTRAINT tv_series_pkey PRIMARY KEY (sid);


--
-- Name: writer writer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.writer
    ADD CONSTRAINT writer_pkey PRIMARY KEY (wid);


--
-- PostgreSQL database dump complete
--

