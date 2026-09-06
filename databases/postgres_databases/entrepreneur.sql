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
-- Name: entrepreneur; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.entrepreneur (
    "Entrepreneur_ID" integer NOT NULL,
    "People_ID" integer,
    "Company" text,
    "Money_Requested" real,
    "Investor" text
);


ALTER TABLE public.entrepreneur OWNER TO postgres;

--
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Name" text,
    "Height" real,
    "Weight" real,
    "integer_of_Birth" text
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Data for Name: entrepreneur; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.entrepreneur ("Entrepreneur_ID", "People_ID", "Company", "Money_Requested", "Investor") FROM stdin;
1	1	Umbrolly	150000	Duncan Bannatyne
2	2	Grails Ltd	120000	Doug Richard
3	3	Le Beanock	54000	Rachel Elnaugh
4	5	IV Cam	50000	Peter Jones
5	6	Mycorrhizal Systems	75000	Simon Woodroffe
6	8	Elizabeth Galton Ltd	110000	Duncan Bannatyne
\.


--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Name", "Height", "Weight", "integer_of_Birth") FROM stdin;
1	Francesco Postiglione	1.9	80	1972-04-29
2	Leonardo Binchi	1.86	57	1975-08-27
3	Fabrizio Buonocore	1.83	45	1977-04-28
4	Marco Gerini	1.72	75	1971-08-05
5	Roberto Calcaterra	1.75	67	1972-02-06
6	Goran Fiorentini	1.78	89	1981-11-21
7	Alberto Angelini	1.82	58	1974-09-28
8	Maurizio Felugo	1.95	76	1981-03-04
\.


--
-- Name: entrepreneur entrepreneur_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.entrepreneur
    ADD CONSTRAINT entrepreneur_pkey PRIMARY KEY ("Entrepreneur_ID");


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- PostgreSQL database dump complete
--

