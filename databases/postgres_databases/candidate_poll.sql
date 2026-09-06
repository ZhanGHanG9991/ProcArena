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
-- Name: candiinteger; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.candiinteger (
    "Candiinteger_ID" integer NOT NULL,
    "People_ID" integer,
    "Poll_Source" text,
    "integer" text,
    "Support_rate" real,
    "Consider_rate" real,
    "Oppose_rate" real,
    "Unsure_rate" real
);


ALTER TABLE public.candiinteger OWNER TO postgres;

--
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Sex" text,
    "Name" text,
    "integer_of_Birth" text,
    "Height" real,
    "Weight" real
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Data for Name: candiinteger; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.candiinteger ("Candiinteger_ID", "People_ID", "Poll_Source", "integer", "Support_rate", "Consider_rate", "Oppose_rate", "Unsure_rate") FROM stdin;
1	1	WNBC/Marist Poll	Feb 12–15, 2007	0.25	0.3	0.43	0.2
2	3	WNBC/Marist Poll	Feb 12–15, 2007	0.17	0.42	0.32	0.9
3	4	FOX News/Opinion Dynamics Poll	Feb 13–14, 2007	0.18	0.34	0.44	0.3
4	6	Newsweek Poll	Nov 9–10, 2006	0.33	0.2	0.45	0.2
5	7	Newsweek Poll	Nov 9–10, 2006	0.24	0.3	0.32	0.4
6	9	Newsweek Poll	Nov 9–10, 2006	0.24	0.27	0.43	0.2
\.


--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Sex", "Name", "integer_of_Birth", "Height", "Weight") FROM stdin;
1	M	Hubert Henno	06.10.1976	188	83
2	M	Dominique Daquin	10.11.1972	197	85
3	F	Stéphane Antiga	03.02.1976	200	94
4	M	Laurent Capet	05.05.1972	202	92
5	F	Frantz Granvorka	10.03.1976	195	90
6	M	Vincent Montméat	01.09.1977	196	88
7	M	Loïc De Kergret	20.08.1970	193	89
8	M	Philippe Barça-Cysique	22.04.1977	194	88
9	M	Guillaume Samica	28.09.1981	196	82
\.


--
-- Name: candiinteger candiinteger_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.candiinteger
    ADD CONSTRAINT candiinteger_pkey PRIMARY KEY ("Candiinteger_ID");


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- PostgreSQL database dump complete
--

