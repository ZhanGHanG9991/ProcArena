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
-- Name: follows; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.follows (
    f1 integer NOT NULL,
    f2 integer NOT NULL
);


ALTER TABLE public.follows OWNER TO postgres;

--
-- Name: tweets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tweets (
    id integer NOT NULL,
    uid integer,
    text text,
    createinteger text
);


ALTER TABLE public.tweets OWNER TO postgres;

--
-- Name: user_profiles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_profiles (
    uid integer NOT NULL,
    name text,
    email text,
    partitionid integer,
    followers integer
);


ALTER TABLE public.user_profiles OWNER TO postgres;

--
-- Data for Name: follows; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.follows (f1, f2) FROM stdin;
1	2
2	3
7	1
1	3
3	6
5	6
5	1
1	5
3	4
\.


--
-- Data for Name: tweets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tweets (id, uid, text, createinteger) FROM stdin;
1	1	Hello I'm Tony Stark.	2018-03-09 20:00:14
2	3	Today I have went shopping at Laffayette.	2018-03-09 20:01:02
4	1	My company is hiring interns.	2018-03-12 02:30:30
5	4	Oh, I only have a few fans.	2018-03-12 02:30:30
6	6	Let’s celebrate women, fight for equality and support each other,  not just today, but everyday!	2018-03-12 02:30:30
7	5	I love my new boyfriend.	2018-03-12 02:30:30
8	4	I feel tired and don't want to write SQLs.	2018-03-12 02:30:30
9	6	I had a pretty rough time during the last couple of weeks	2018-03-12 02:30:30
\.


--
-- Data for Name: user_profiles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_profiles (uid, name, email, partitionid, followers) FROM stdin;
1	Iron Man	ts@richest.com	1	6662425
2	Mary	Mary@yale.edu	2	890
3	Black Widow	bw@superhero.com	23	35425845
4	Susan	susan@gmail.com	1	100
5	Tyler Swift	ts@superstar.com	10	99999998
6	Celine Dion	cd@superstar.com	5	23927492
7	Natalie Portman	np@superstar.com	5	94375428
\.


--
-- Name: follows follows_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.follows
    ADD CONSTRAINT follows_pkey PRIMARY KEY (f1, f2);


--
-- Name: tweets tweets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tweets
    ADD CONSTRAINT tweets_pkey PRIMARY KEY (id);


--
-- Name: user_profiles user_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_profiles
    ADD CONSTRAINT user_profiles_pkey PRIMARY KEY (uid);


--
-- PostgreSQL database dump complete
--

