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
-- Name: border_info; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.border_info (
    state_name text NOT NULL,
    border text NOT NULL
);


ALTER TABLE public.border_info OWNER TO postgres;

--
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    city_name text NOT NULL,
    population integer,
    country_name text DEFAULT ''::text,
    state_name text NOT NULL
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: highlow; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.highlow (
    state_name text NOT NULL,
    highest_elevation text,
    lowest_point text,
    highest_point text,
    lowest_elevation text
);


ALTER TABLE public.highlow OWNER TO postgres;

--
-- Name: lake; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lake (
    lake_name text,
    area real,
    country_name text DEFAULT ''::text,
    state_name text
);


ALTER TABLE public.lake OWNER TO postgres;

--
-- Name: mountain; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mountain (
    mountain_name text NOT NULL,
    mountain_altitude integer,
    country_name text DEFAULT ''::text,
    state_name text NOT NULL
);


ALTER TABLE public.mountain OWNER TO postgres;

--
-- Name: river; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.river (
    river_name text NOT NULL,
    length integer,
    country_name text DEFAULT ''::text,
    traverse text
);


ALTER TABLE public.river OWNER TO postgres;

--
-- Name: state; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.state (
    state_name text NOT NULL,
    population integer,
    area real,
    country_name text DEFAULT ''::text,
    capital text,
    density real
);


ALTER TABLE public.state OWNER TO postgres;

--
-- Data for Name: border_info; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.border_info (state_name, border) FROM stdin;
\.


--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city (city_name, population, country_name, state_name) FROM stdin;
\.


--
-- Data for Name: highlow; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.highlow (state_name, highest_elevation, lowest_point, highest_point, lowest_elevation) FROM stdin;
\.


--
-- Data for Name: lake; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lake (lake_name, area, country_name, state_name) FROM stdin;
\.


--
-- Data for Name: mountain; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mountain (mountain_name, mountain_altitude, country_name, state_name) FROM stdin;
\.


--
-- Data for Name: river; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.river (river_name, length, country_name, traverse) FROM stdin;
\.


--
-- Data for Name: state; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.state (state_name, population, area, country_name, capital, density) FROM stdin;
\.


--
-- Name: border_info border_info_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.border_info
    ADD CONSTRAINT border_info_pkey PRIMARY KEY (border, state_name);


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY (city_name, state_name);


--
-- Name: highlow highlow_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.highlow
    ADD CONSTRAINT highlow_pkey PRIMARY KEY (state_name);


--
-- Name: mountain mountain_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mountain
    ADD CONSTRAINT mountain_pkey PRIMARY KEY (mountain_name, state_name);


--
-- Name: river river_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.river
    ADD CONSTRAINT river_pkey PRIMARY KEY (river_name);


--
-- Name: state state_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.state
    ADD CONSTRAINT state_pkey PRIMARY KEY (state_name);


--
-- PostgreSQL database dump complete
--

