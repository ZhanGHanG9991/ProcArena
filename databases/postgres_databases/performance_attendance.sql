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
-- Name: member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member (
    "Member_ID" text NOT NULL,
    "Name" text,
    "Nationality" text,
    "Role" text
);


ALTER TABLE public.member OWNER TO postgres;

--
-- Name: member_attendance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member_attendance (
    "Member_ID" integer NOT NULL,
    "Performance_ID" integer NOT NULL,
    "Num_of_Pieces" integer
);


ALTER TABLE public.member_attendance OWNER TO postgres;

--
-- Name: performance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance (
    "Performance_ID" real NOT NULL,
    "integer" text,
    "Host" text,
    "Location" text,
    "Attendance" integer
);


ALTER TABLE public.performance OWNER TO postgres;

--
-- Data for Name: member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member ("Member_ID", "Name", "Nationality", "Role") FROM stdin;
1	Wilfredo Ruiz	Uruguay	Prime Violin
2	Luis González	Argentina	Violin
3	Héctor Campana	Argentina	Violin
4	Héctor Campana	Argentina	Violin
5	Juan Espil	Argentina	Viola
6	Andrew Moten	United States	Viola
7	Charlie Burke	United States	Viola
8	Corey Allen	United States	Cello
9	John Eubanks	United States	Cello
10	Joshua Pittman	United States	Bass
11	Joseph Bunn	United States	Bass
\.


--
-- Data for Name: member_attendance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member_attendance ("Member_ID", "Performance_ID", "Num_of_Pieces") FROM stdin;
11	3	2
7	2	3
4	6	4
2	1	1
3	1	1
4	3	2
5	1	2
1	4	4
\.


--
-- Data for Name: performance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance ("Performance_ID", "integer", "Host", "Location", "Attendance") FROM stdin;
1	February 2	Boston Bruins	TD Garden	165
2	February 4	New York Rangers	Madison Square Garden	1820
3	February 5	Atlanta Thrashers	Verizon Center	1878
4	February 7	Pittsburgh Penguins	Verizon Center	1877
5	February 10	Montreal Canadiens	Bell Centre	2173
6	February 11	Ottawa Senators	Scotiabank Place	1982
\.


--
-- Name: member_attendance member_attendance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member_attendance
    ADD CONSTRAINT member_attendance_pkey PRIMARY KEY ("Member_ID", "Performance_ID");


--
-- Name: member member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member
    ADD CONSTRAINT member_pkey PRIMARY KEY ("Member_ID");


--
-- Name: performance performance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance
    ADD CONSTRAINT performance_pkey PRIMARY KEY ("Performance_ID");


--
-- PostgreSQL database dump complete
--

