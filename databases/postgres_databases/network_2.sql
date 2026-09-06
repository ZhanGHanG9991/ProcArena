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
-- Name: Person; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Person" (
    name text NOT NULL,
    age integer,
    city text,
    gender text,
    job text
);


ALTER TABLE public."Person" OWNER TO postgres;

--
-- Name: PersonFriend; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."PersonFriend" (
    name text,
    friend text,
    year integer
);


ALTER TABLE public."PersonFriend" OWNER TO postgres;

--
-- Data for Name: Person; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Person" (name, age, city, gender, job) FROM stdin;
Alice	25	new york city	female	student
Bob	35	salt lake city	male	engineer
Zach	45	austin	male	doctor
Dan	26	chicago	female	student
\.


--
-- Data for Name: PersonFriend; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."PersonFriend" (name, friend, year) FROM stdin;
Alice	Bob	10
Zach	Dan	12
Bob	Zach	5
Zach	Alice	6
\.


--
-- Name: Person Person_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Person"
    ADD CONSTRAINT "Person_pkey" PRIMARY KEY (name);


--
-- PostgreSQL database dump complete
--

