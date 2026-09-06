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
-- Name: Friend; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Friend" (
    student_id integer NOT NULL,
    friend_id integer NOT NULL
);


ALTER TABLE public."Friend" OWNER TO postgres;

--
-- Name: Highschooler; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Highschooler" (
    "ID" integer NOT NULL,
    name text,
    grade integer
);


ALTER TABLE public."Highschooler" OWNER TO postgres;

--
-- Name: Likes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Likes" (
    student_id integer NOT NULL,
    liked_id integer NOT NULL
);


ALTER TABLE public."Likes" OWNER TO postgres;

--
-- Data for Name: Friend; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Friend" (student_id, friend_id) FROM stdin;
1510	1381
1510	1689
1689	1709
1381	1247
1709	1247
1689	1782
1782	1468
1782	1316
1782	1304
1468	1101
1468	1641
1101	1641
1247	1911
1247	1501
1911	1501
1501	1934
1316	1934
1934	1304
1304	1661
1661	1025
\.


--
-- Data for Name: Highschooler; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Highschooler" ("ID", name, grade) FROM stdin;
1510	Jordan	9
1689	Gabriel	9
1381	Tiffany	9
1709	Cassandra	9
1101	Haley	10
1782	Andrew	10
1468	Kris	10
1641	Brittany	10
1247	Alexis	11
1316	Austin	11
1911	Gabriel	11
1501	Jessica	11
1304	Jordan	12
1025	John	12
1934	Kyle	12
1661	Logan	12
\.


--
-- Data for Name: Likes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Likes" (student_id, liked_id) FROM stdin;
1689	1709
1709	1689
1782	1709
1911	1247
1247	1468
1641	1468
1316	1304
1501	1934
1934	1501
1025	1101
\.


--
-- Name: Friend Friend_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Friend"
    ADD CONSTRAINT "Friend_pkey" PRIMARY KEY (student_id, friend_id);


--
-- Name: Highschooler Highschooler_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Highschooler"
    ADD CONSTRAINT "Highschooler_pkey" PRIMARY KEY ("ID");


--
-- Name: Likes Likes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Likes"
    ADD CONSTRAINT "Likes_pkey" PRIMARY KEY (student_id, liked_id);


--
-- PostgreSQL database dump complete
--

