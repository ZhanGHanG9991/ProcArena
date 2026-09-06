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
-- Name: book; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book (
    "Book_ID" integer NOT NULL,
    "Title" text,
    "Issues" real,
    "Writer" text
);


ALTER TABLE public.book OWNER TO postgres;

--
-- Name: publication; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publication (
    "Publication_ID" integer NOT NULL,
    "Book_ID" integer,
    "Publisher" text,
    "Publication_integer" text,
    "Price" real
);


ALTER TABLE public.publication OWNER TO postgres;

--
-- Data for Name: book; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.book ("Book_ID", "Title", "Issues", "Writer") FROM stdin;
1	The Black Lamb	6	Timothy Truman
2	Bloody Mary	4	Garth Ennis
3	Bloody Mary : Lady Liberty	4	Garth Ennis
4	BrainBanx	6	Elaine Lee
5	Cyberella	12	Howard Chaykin
6	Dead Corps	4	Christopher Hinz
7	The Dome: Ground Zero	1	Dave Gibbons
8	Gemini Blood	9	Christopher Hinz
9	Michael Moorcock's Multiverse	12	Michael Moorcock
10	Sheva's War	5	Christopher Moeller
\.


--
-- Data for Name: publication; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publication ("Publication_ID", "Book_ID", "Publisher", "Publication_integer", "Price") FROM stdin;
1	1	Pearson	August 2008	1.5e+07
2	3	Thomson Reuters	March 2008	6e+06
3	4	Wiley	June 2006	4.1e+06
4	5	Wiley	October 2005	3e+06
5	7	Springer Nature	August 2008	3e+06
6	9	Pearson	March 2007	2e+06
7	10	Bertelsmann	April 2007	2e+06
\.


--
-- Name: book book_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book
    ADD CONSTRAINT book_pkey PRIMARY KEY ("Book_ID");


--
-- Name: publication publication_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publication
    ADD CONSTRAINT publication_pkey PRIMARY KEY ("Publication_ID");


--
-- PostgreSQL database dump complete
--

