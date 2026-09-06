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
-- Name: election; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.election (
    "Election_ID" integer NOT NULL,
    "Representative_ID" integer,
    "integer" text,
    "Votes" real,
    "Vote_Percent" real,
    "Seats" real,
    "Place" real
);


ALTER TABLE public.election OWNER TO postgres;

--
-- Name: representative; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.representative (
    "Representative_ID" integer NOT NULL,
    "Name" text,
    "State" text,
    "Party" text,
    "Lifespan" text
);


ALTER TABLE public.representative OWNER TO postgres;

--
-- Data for Name: election; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.election ("Election_ID", "Representative_ID", "integer", "Votes", "Vote_Percent", "Seats", "Place") FROM stdin;
1	1	July 1942	9423	16.2	6	3
2	2	October 1942	11059	18.5	10	1
3	4	1946	13049	19.5	10	2
4	5	1949	14077	19.5	9	2
5	7	1953	12422	16	7	3
\.


--
-- Data for Name: representative; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.representative ("Representative_ID", "Name", "State", "Party", "Lifespan") FROM stdin;
1	Dan Quayle	Indiana	Republican	1947–
2	John Quayle	New York	Democratic	1868–1930
3	Al Quie	Minnesota	Republican	1923–
4	James M. Quigley	Pennsylvania	Democratic	1918–
5	Jimmy Quillen	Tennessee	Republican	1916–2003
6	Jack Quinn	New York	Republican	1951–
7	James L. Quinn	Pennsylvania	Democratic	1875–1960
\.


--
-- Name: election election_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.election
    ADD CONSTRAINT election_pkey PRIMARY KEY ("Election_ID");


--
-- Name: representative representative_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.representative
    ADD CONSTRAINT representative_pkey PRIMARY KEY ("Representative_ID");


--
-- PostgreSQL database dump complete
--

