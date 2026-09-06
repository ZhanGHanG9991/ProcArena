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
-- Name: college; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.college (
    "College_ID" integer NOT NULL,
    "Name" text,
    "Leader_Name" text,
    "College_Location" text
);


ALTER TABLE public.college OWNER TO postgres;

--
-- Name: member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member (
    "Member_ID" integer NOT NULL,
    "Name" text,
    "Country" text,
    "College_ID" integer
);


ALTER TABLE public.member OWNER TO postgres;

--
-- Name: round; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.round (
    "Round_ID" integer NOT NULL,
    "Member_ID" integer NOT NULL,
    "Decoration_Theme" text,
    "Rank_in_Round" integer
);


ALTER TABLE public.round OWNER TO postgres;

--
-- Data for Name: college; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.college ("College_ID", "Name", "Leader_Name", "College_Location") FROM stdin;
1	Saskatchewan School	Ousame Tounkara	Ottawa
2	B.C. School	Ryan Thelwell	Minnesota
3	Calgary School	Andre Arlain	St. Francis Xavier
4	Edmonton School	Samir Chahine	McGill
5	Toronto School	Roger Dunbrack	Western Ontario
\.


--
-- Data for Name: member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member ("Member_ID", "Name", "Country", "College_ID") FROM stdin;
1	Jack Nicklaus	United States	1
2	Billy Casper	United States	1
3	Arnold Palmer	Canada	4
4	Tom Watson	United States	4
5	Homero Blancas	United States	2
6	Pat Fitzsimons	Canada	5
7	Bobby Nichols	Canada	5
8	J. C. Snead	Canada	4
9	Lee Trevino	United States	3
10	Tom Weiskopf	United States	3
\.


--
-- Data for Name: round; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.round ("Round_ID", "Member_ID", "Decoration_Theme", "Rank_in_Round") FROM stdin;
1	1	Walk on the Moon	1
1	2	Soft Dream	2
1	10	Dark Nights	4
2	4	Sweetie	3
2	6	Summer	2
2	9	Happiness	1
\.


--
-- Name: college college_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.college
    ADD CONSTRAINT college_pkey PRIMARY KEY ("College_ID");


--
-- Name: member member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member
    ADD CONSTRAINT member_pkey PRIMARY KEY ("Member_ID");


--
-- Name: round round_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.round
    ADD CONSTRAINT round_pkey PRIMARY KEY ("Member_ID", "Round_ID");


--
-- PostgreSQL database dump complete
--

