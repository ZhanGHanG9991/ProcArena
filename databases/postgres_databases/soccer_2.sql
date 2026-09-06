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
-- Name: College; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."College" (
    "cName" text NOT NULL,
    state text,
    enr real
);


ALTER TABLE public."College" OWNER TO postgres;

--
-- Name: Player; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Player" (
    "pID" real NOT NULL,
    "pName" text,
    "yCard" text,
    "HS" real
);


ALTER TABLE public."Player" OWNER TO postgres;

--
-- Name: Tryout; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Tryout" (
    "pID" real NOT NULL,
    "cName" text NOT NULL,
    "pPos" text,
    decision text
);


ALTER TABLE public."Tryout" OWNER TO postgres;

--
-- Data for Name: College; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."College" ("cName", state, enr) FROM stdin;
LSU	LA	18000
ASU	AZ	12000
OU	OK	22000
FSU	FL	19000
\.


--
-- Data for Name: Player; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Player" ("pID", "pName", "yCard", "HS") FROM stdin;
10001	Andrew	no	1200
20002	Blake	no	1600
30003	Charles	no	300
40004	David	yes	1600
40002	Drago	yes	1600
50005	Eddie	yes	600
\.


--
-- Data for Name: Tryout; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Tryout" ("pID", "cName", "pPos", decision) FROM stdin;
10001	LSU	goalie	no
10001	ASU	goalie	yes
20002	FSU	striker	yes
30003	OU	mid	no
40004	ASU	goalie	no
50005	LSU	mid	no
\.


--
-- Name: College College_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."College"
    ADD CONSTRAINT "College_pkey" PRIMARY KEY ("cName");


--
-- Name: Player Player_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Player"
    ADD CONSTRAINT "Player_pkey" PRIMARY KEY ("pID");


--
-- Name: Tryout Tryout_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tryout"
    ADD CONSTRAINT "Tryout_pkey" PRIMARY KEY ("pID", "cName");


--
-- PostgreSQL database dump complete
--

