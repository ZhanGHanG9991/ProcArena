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
-- Name: business; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.business (
    bid integer NOT NULL,
    business_id text,
    name text,
    full_address text,
    city text,
    latitude text,
    longitude text,
    review_count integer,
    is_open integer,
    rating real,
    state text
);


ALTER TABLE public.business OWNER TO postgres;

--
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    id integer NOT NULL,
    business_id text,
    category_name text
);


ALTER TABLE public.category OWNER TO postgres;

--
-- Name: checkin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.checkin (
    cid integer NOT NULL,
    business_id text,
    count integer,
    day text
);


ALTER TABLE public.checkin OWNER TO postgres;

--
-- Name: neighbourhood; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.neighbourhood (
    id integer NOT NULL,
    business_id text,
    neighbourhood_name text
);


ALTER TABLE public.neighbourhood OWNER TO postgres;

--
-- Name: review; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.review (
    rid integer NOT NULL,
    business_id text,
    user_id text,
    rating real,
    text text,
    year integer,
    month text
);


ALTER TABLE public.review OWNER TO postgres;

--
-- Name: tip; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tip (
    tip_id integer NOT NULL,
    business_id text,
    text text,
    user_id text,
    likes integer,
    year integer,
    month text
);


ALTER TABLE public.tip OWNER TO postgres;

--
-- Name: user; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."user" (
    uid integer NOT NULL,
    user_id text,
    name text
);


ALTER TABLE public."user" OWNER TO postgres;

--
-- Data for Name: business; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.business (bid, business_id, name, full_address, city, latitude, longitude, review_count, is_open, rating, state) FROM stdin;
\.


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category (id, business_id, category_name) FROM stdin;
\.


--
-- Data for Name: checkin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.checkin (cid, business_id, count, day) FROM stdin;
\.


--
-- Data for Name: neighbourhood; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.neighbourhood (id, business_id, neighbourhood_name) FROM stdin;
\.


--
-- Data for Name: review; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.review (rid, business_id, user_id, rating, text, year, month) FROM stdin;
\.


--
-- Data for Name: tip; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tip (tip_id, business_id, text, user_id, likes, year, month) FROM stdin;
\.


--
-- Data for Name: user; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."user" (uid, user_id, name) FROM stdin;
\.


--
-- Name: business business_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.business
    ADD CONSTRAINT business_pkey PRIMARY KEY (bid);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (id);


--
-- Name: checkin checkin_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.checkin
    ADD CONSTRAINT checkin_pkey PRIMARY KEY (cid);


--
-- Name: neighbourhood neighbourhood_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.neighbourhood
    ADD CONSTRAINT neighbourhood_pkey PRIMARY KEY (id);


--
-- Name: review review_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.review
    ADD CONSTRAINT review_pkey PRIMARY KEY (rid);


--
-- Name: tip tip_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tip
    ADD CONSTRAINT tip_pkey PRIMARY KEY (tip_id);


--
-- Name: user user_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."user"
    ADD CONSTRAINT user_pkey PRIMARY KEY (uid);


--
-- PostgreSQL database dump complete
--

