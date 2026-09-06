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
-- Name: Movie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Movie" (
    "mID" integer NOT NULL,
    title text,
    year integer,
    director text
);


ALTER TABLE public."Movie" OWNER TO postgres;

--
-- Name: Rating; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Rating" (
    "rID" integer,
    "mID" integer,
    stars integer,
    ratinginteger text
);


ALTER TABLE public."Rating" OWNER TO postgres;

--
-- Name: Reviewer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Reviewer" (
    "rID" integer NOT NULL,
    name text
);


ALTER TABLE public."Reviewer" OWNER TO postgres;

--
-- Data for Name: Movie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Movie" ("mID", title, year, director) FROM stdin;
101	Gone with the Wind	1939	Victor Fleming
102	Star Wars	1977	George Lucas
103	The Sound of Music	1965	Robert Wise
104	E.T.	1982	Steven Spielberg
105	Titanic	1997	James Cameron
107	Avatar	2009	James Cameron
108	Raiders of the Lost Ark	1981	Steven Spielberg
\.


--
-- Data for Name: Rating; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Rating" ("rID", "mID", stars, ratinginteger) FROM stdin;
201	101	2	2011-01-22
201	101	4	2011-01-27
203	103	2	2011-01-20
203	108	4	2011-01-12
203	108	2	2011-01-30
204	101	3	2011-01-09
205	103	3	2011-01-27
205	104	2	2011-01-22
206	107	3	2011-01-15
206	106	5	2011-01-19
207	107	5	2011-01-20
208	104	3	2011-01-02
\.


--
-- Data for Name: Reviewer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Reviewer" ("rID", name) FROM stdin;
201	Sarah Martinez
202	Daniel Lewis
203	Brittany Harris
204	Mike Anderson
205	Chris Jackson
206	Elizabeth Thomas
207	James Cameron
208	Ashley White
\.


--
-- Name: Movie Movie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Movie"
    ADD CONSTRAINT "Movie_pkey" PRIMARY KEY ("mID");


--
-- Name: Reviewer Reviewer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Reviewer"
    ADD CONSTRAINT "Reviewer_pkey" PRIMARY KEY ("rID");


--
-- PostgreSQL database dump complete
--

