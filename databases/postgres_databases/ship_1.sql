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
-- Name: Ship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ship" (
    "Ship_ID" integer NOT NULL,
    "Name" text,
    "Type" text,
    "Built_Year" real,
    "Class" text,
    "Flag" text
);


ALTER TABLE public."Ship" OWNER TO postgres;

--
-- Name: captain; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.captain (
    "Captain_ID" integer NOT NULL,
    "Name" text,
    "Ship_ID" integer,
    age text,
    "Class" text,
    "Rank" text
);


ALTER TABLE public.captain OWNER TO postgres;

--
-- Data for Name: Ship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ship" ("Ship_ID", "Name", "Type", "Built_Year", "Class", "Flag") FROM stdin;
1	HMS Manxman	Panamax	1997	KR	Panama
2	HMS Gorgon	Panamax	1998	KR	Panama
3	HM Cutter Avenger	Panamax	1997	KR	Panama
4	HM Schooner Hotspur	Panamax	1998	KR	Panama
5	HMS Destiny	Panamax	1998	KR	Panama
6	HMS Trojan	Panamax	1997	KR	Panama
7	HM Sloop Sparrow	Panamax	1997	KR	Panama
8	HMS Phalarope	Panamax	1997	KR	Panama
9	HMS Undine	Panamax	1998	GL	Malta
\.


--
-- Data for Name: captain; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.captain ("Captain_ID", "Name", "Ship_ID", age, "Class", "Rank") FROM stdin;
1	Captain Sir Henry Langford	1	40	Third-rate ship of the line	Midshipman
2	Captain Beves Conway	2	54	Third-rate ship of the line	Midshipman
3	Lieutenant Hugh Bolitho	3	43	Cutter	Midshipman
4	Lieutenant Montagu Verling	4	45	Armed schooner	Midshipman
5	Captain Henry Dumaresq	5	38	Frigate	Lieutenant
6	Captain Gilbert Pears	2	60	Third-rate ship of the line	Lieutenant
7	Commander Richard Bolitho	3	38	Sloop-of-war	Commander, junior captain
\.


--
-- Name: Ship Ship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ship"
    ADD CONSTRAINT "Ship_pkey" PRIMARY KEY ("Ship_ID");


--
-- Name: captain captain_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.captain
    ADD CONSTRAINT captain_pkey PRIMARY KEY ("Captain_ID");


--
-- PostgreSQL database dump complete
--

