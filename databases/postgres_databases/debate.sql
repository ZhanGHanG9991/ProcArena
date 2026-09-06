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
-- Name: debate; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.debate (
    "Debate_ID" integer,
    "integer" text,
    "Venue" text,
    "Num_of_Audience" integer
);


ALTER TABLE public.debate OWNER TO postgres;

--
-- Name: debate_people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.debate_people (
    "Debate_ID" integer,
    "Affirmative" integer,
    "Negative" integer,
    "If_Affirmative_Win" text
);


ALTER TABLE public.debate_people OWNER TO postgres;

--
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer,
    "District" text,
    "Name" text,
    "Party" text,
    "Age" integer
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Data for Name: debate; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.debate ("Debate_ID", "integer", "Venue", "Num_of_Audience") FROM stdin;
1	October 21, 2011	Manama , Bahrain	342
2	December 17, 2014	Doha , Qatar	134
3	August 3, 2015	Manama , Bahrain	90
4	October 27, 2015	Manama , Bahrain	209
5	January 12, 2017	Dubai , UAE	313
6	January 21, 2017	Abu Dhabi , UAE	159
\.


--
-- Data for Name: debate_people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.debate_people ("Debate_ID", "Affirmative", "Negative", "If_Affirmative_Win") FROM stdin;
1	1	10	F
5	2	8	F
3	4	7	T
6	5	6	T
4	5	8	F
\.


--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "District", "Name", "Party", "Age") FROM stdin;
1	New York 1	Luther C. Carter	Republican	35
2	New York 2	James Humphrey	Republican	38
3	New York 3	Daniel Sickles	Democratic	46
4	New York 4	Thomas J. Barr	Independent Democrat	48
5	New York 5	William B. Maclay	Democratic	36
6	New York 6	John Cochrane	Democratic	46
7	New York 7	George Briggs	Republican	42
8	New York 8	Horace F. Clark	Anti-Lecompton Democrat	45
9	New York 9	John B. Haskin	Anti-Lecompton Democrat	43
10	New York 10	Charles Van Wyck	Republican	36
\.


--
-- PostgreSQL database dump complete
--

