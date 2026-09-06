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
-- Name: course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course (
    "Course_ID" integer NOT NULL,
    "Staring_integer" text,
    "Course" text
);


ALTER TABLE public.course OWNER TO postgres;

--
-- Name: course_arrange; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course_arrange (
    "Course_ID" integer NOT NULL,
    "Teacher_ID" integer NOT NULL,
    "Grade" integer NOT NULL
);


ALTER TABLE public.course_arrange OWNER TO postgres;

--
-- Name: teacher; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teacher (
    "Teacher_ID" integer NOT NULL,
    "Name" text,
    "Age" text,
    "Hometown" text
);


ALTER TABLE public.teacher OWNER TO postgres;

--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course ("Course_ID", "Staring_integer", "Course") FROM stdin;
1	5 May	Language Arts
2	6 May	Math
3	7 May	Science
4	9 May	History
5	10 May	Bible
6	11 May	Geography
7	13 May	Sports
8	14 May	French
9	15 May	Health
10	17 May	Music
\.


--
-- Data for Name: course_arrange; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course_arrange ("Course_ID", "Teacher_ID", "Grade") FROM stdin;
2	5	1
2	3	3
3	2	5
4	6	7
5	6	1
10	7	4
\.


--
-- Data for Name: teacher; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teacher ("Teacher_ID", "Name", "Age", "Hometown") FROM stdin;
1	Joseph Huts	32	Blackrod Urban District
2	Gustaaf Deloor	29	Bolton County Borough
3	Vicente Carretero	26	Farnworth Municipal Borough
4	John Deloor	33	Horwich Urban District
5	Kearsley Brown	45	Kearsley Urban District
6	Anne Walker	41	Little Lever Urban District
7	Lucy Wong	39	Turton Urban District
\.


--
-- Name: course_arrange course_arrange_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course_arrange
    ADD CONSTRAINT course_arrange_pkey PRIMARY KEY ("Course_ID", "Teacher_ID", "Grade");


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY ("Course_ID");


--
-- Name: teacher teacher_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teacher
    ADD CONSTRAINT teacher_pkey PRIMARY KEY ("Teacher_ID");


--
-- PostgreSQL database dump complete
--

