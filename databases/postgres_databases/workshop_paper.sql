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
-- Name: Acceptance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Acceptance" (
    "Submission_ID" integer NOT NULL,
    "Workshop_ID" integer NOT NULL,
    "Result" text
);


ALTER TABLE public."Acceptance" OWNER TO postgres;

--
-- Name: submission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.submission (
    "Submission_ID" integer NOT NULL,
    "Scores" real,
    "Author" text,
    "College" text
);


ALTER TABLE public.submission OWNER TO postgres;

--
-- Name: workshop; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.workshop (
    "Workshop_ID" integer NOT NULL,
    "integer" text,
    "Venue" text,
    "Name" text
);


ALTER TABLE public.workshop OWNER TO postgres;

--
-- Data for Name: Acceptance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Acceptance" ("Submission_ID", "Workshop_ID", "Result") FROM stdin;
2	5	Accepted
2	3	Rejected
3	2	Rejected
4	6	Rejected
5	6	Rejected
1	1	Accepted
\.


--
-- Data for Name: submission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.submission ("Submission_ID", "Scores", "Author", "College") FROM stdin;
1	72	Steve Niehaus	Notre Dame
2	79	Sammy Green	Florida
3	78	Sherman Smith	Miami (OH)
4	79	Steve Raible	Georgia Tech
5	82	Jeff Lloyd	West Texas State
6	89	Rick Engles	Tulsa
7	92	Don Bitterlich	Temple
8	93	Steve Myer	New Mexico
9	82	Randy Johnson	Georgia
10	83	Andy Bolton	Fisk
\.


--
-- Data for Name: workshop; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.workshop ("Workshop_ID", "integer", "Venue", "Name") FROM stdin;
1	August 18, 2007	London UK	ABC 2007
2	August 21, 2007	London UK	Conference 2007
3	August 25, 2007	New Jersey USA	Workshop 2007
4	October 8, 2007	New York USA	2007 qualification
5	January 14, 2008	New York USA	2008 qualification
6	July 5, 2011	Istanbul Turkey	Anual Workshop 2011
\.


--
-- Name: Acceptance Acceptance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Acceptance"
    ADD CONSTRAINT "Acceptance_pkey" PRIMARY KEY ("Submission_ID", "Workshop_ID");


--
-- Name: submission submission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.submission
    ADD CONSTRAINT submission_pkey PRIMARY KEY ("Submission_ID");


--
-- Name: workshop workshop_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.workshop
    ADD CONSTRAINT workshop_pkey PRIMARY KEY ("Workshop_ID");


--
-- PostgreSQL database dump complete
--

