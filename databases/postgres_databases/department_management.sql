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
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    "Department_ID" integer NOT NULL,
    "Name" text,
    "Creation" text,
    "Ranking" integer,
    "Budget_in_Billions" real,
    "Num_Employees" real
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: head; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.head (
    "head_ID" integer NOT NULL,
    name text,
    born_state text,
    age real
);


ALTER TABLE public.head OWNER TO postgres;

--
-- Name: management; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.management (
    "Department_ID" integer NOT NULL,
    "head_ID" integer NOT NULL,
    temporary_acting text
);


ALTER TABLE public.management OWNER TO postgres;

--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department ("Department_ID", "Name", "Creation", "Ranking", "Budget_in_Billions", "Num_Employees") FROM stdin;
1	State	1789	1	9.96	30266
2	Treasury	1789	2	11.1	115897
3	Defense	1947	3	439.3	3e+06
4	Justice	1870	4	23.4	112557
5	Interior	1849	5	10.7	71436
6	Agriculture	1889	6	77.6	109832
7	Commerce	1903	7	6.2	36000
8	Labor	1913	8	59.7	17347
9	Health and Human Services	1953	9	543.2	67000
10	Housing and Urban Development	1965	10	46.2	10600
11	Transportation	1966	11	58	58622
12	Energy	1977	12	21.5	116100
13	Education	1979	13	62.8	4487
14	Veterans Affairs	1989	14	73.2	235000
15	Homeland Security	2002	15	44.6	208000
\.


--
-- Data for Name: head; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.head ("head_ID", name, born_state, age) FROM stdin;
1	Tiger Woods	Alabama	67
2	Sergio García	California	68
3	K. J. Choi	Alabama	69
4	Dudley Hart	California	52
5	Jeff Maggert	Delaware	53
6	Billy Mayfair	California	69
7	Stewart Cink	Florida	50
8	Nick Faldo	California	56
9	Pádraig Harrington	Connecticut	43
10	Franklin Langham	Connecticut	67
\.


--
-- Data for Name: management; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.management ("Department_ID", "head_ID", temporary_acting) FROM stdin;
2	5	Yes
15	4	Yes
2	6	Yes
7	3	No
11	10	No
\.


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY ("Department_ID");


--
-- Name: head head_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.head
    ADD CONSTRAINT head_pkey PRIMARY KEY ("head_ID");


--
-- Name: management management_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.management
    ADD CONSTRAINT management_pkey PRIMARY KEY ("Department_ID", "head_ID");


--
-- PostgreSQL database dump complete
--

