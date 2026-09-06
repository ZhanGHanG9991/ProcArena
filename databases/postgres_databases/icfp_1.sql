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
-- Name: Authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Authors" (
    "authID" integer NOT NULL,
    lname text,
    fname text
);


ALTER TABLE public."Authors" OWNER TO postgres;

--
-- Name: Authorship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Authorship" (
    "authID" integer NOT NULL,
    "instID" integer NOT NULL,
    "paperID" integer NOT NULL,
    "authOrder" integer
);


ALTER TABLE public."Authorship" OWNER TO postgres;

--
-- Name: Inst; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Inst" (
    "instID" integer NOT NULL,
    name text,
    country text
);


ALTER TABLE public."Inst" OWNER TO postgres;

--
-- Name: Papers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Papers" (
    "paperID" integer NOT NULL,
    title text
);


ALTER TABLE public."Papers" OWNER TO postgres;

--
-- Data for Name: Authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Authors" ("authID", lname, fname) FROM stdin;
50	Gibbons	Jeremy
51	Hinze	Ralf
52	James	Daniel W. H.
53	Shivers	Olin
54	Turon	Aaron
55	Ahmed	Amal
56	Blume	Matthias
57	Ohori	Atsushi
58	Ueno	Katsuhiro
59	Pouillard	Nicolas
60	Weirich	Stephanie
61	Yorgey	Brent
62	Sheard	Tim
\.


--
-- Data for Name: Authorship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Authorship" ("authID", "instID", "paperID", "authOrder") FROM stdin;
50	1000	200	1
51	1000	200	2
51	1000	201	1
52	1000	201	2
53	1010	202	1
54	1010	202	2
55	1020	203	1
56	1030	203	2
57	1040	204	1
58	1040	204	2
59	1070	205	1
60	1050	206	1
61	1050	206	2
62	1060	206	3
\.


--
-- Data for Name: Inst; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Inst" ("instID", name, country) FROM stdin;
1000	University of Oxford	UK
1010	Northeastern University	USA
1020	Indiana University	USA
1030	Google	USA
1040	Tohoku University	Japan
1050	University of Pennsylvania	USA
1060	Portland State University	Japan
1070	INRIA	France
\.


--
-- Data for Name: Papers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Papers" ("paperID", title) FROM stdin;
200	Just do it: Simple Monadic Equational Reasoning
201	Proving the Unique Fixed-Point Principle Correct: An Adventure with Category Theory
202	Functional Pearl: Modular Rollback through Control Logging
203	An Equivalence-Preserving CPS Translation via Multi-Language Semantics
204	Making Standard ML a Practical Database Programming Language
205	Nameless, Painless
206	Binders Unbound
\.


--
-- Name: Authors Authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Authors"
    ADD CONSTRAINT "Authors_pkey" PRIMARY KEY ("authID");


--
-- Name: Authorship Authorship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Authorship"
    ADD CONSTRAINT "Authorship_pkey" PRIMARY KEY ("authID", "instID", "paperID");


--
-- Name: Inst Inst_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Inst"
    ADD CONSTRAINT "Inst_pkey" PRIMARY KEY ("instID");


--
-- Name: Papers Papers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Papers"
    ADD CONSTRAINT "Papers_pkey" PRIMARY KEY ("paperID");


--
-- PostgreSQL database dump complete
--

