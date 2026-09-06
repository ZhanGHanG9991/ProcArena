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
-- Name: body_builder; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.body_builder (
    "Body_Builder_ID" integer NOT NULL,
    "People_ID" integer,
    "Snatch" real,
    "Clean_Jerk" real,
    "Total" real
);


ALTER TABLE public.body_builder OWNER TO postgres;

--
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Name" text,
    "Height" real,
    "Weight" real,
    "Birth_integer" text,
    "Birth_Place" text
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Data for Name: body_builder; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.body_builder ("Body_Builder_ID", "People_ID", "Snatch", "Clean_Jerk", "Total") FROM stdin;
1	1	142.5	175	317.5
2	2	137.5	177.5	315
3	3	140	175	315
4	5	137.5	175	312.5
5	6	130	162.5	292.5
\.


--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Name", "Height", "Weight", "Birth_integer", "Birth_Place") FROM stdin;
1	Jack Campbell	182	80	January 1, 1992	Port Huron, Michigan
2	Ty Conklin	192	90	March 30, 1976	Anchorage, Alaska
3	Al Montoya	195	100	February 13, 1985	Glenview, Illinois
4	Mark Fayne	215	102	May 5, 1987	Nashua, New Hampshire
5	Cam Fowler	196	89	December 5, 1991	Farmington Hills, Michigan
6	Jake Gardiner	205	92	July 4, 1990	Minnetonka, Minnesota
\.


--
-- Name: body_builder body_builder_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.body_builder
    ADD CONSTRAINT body_builder_pkey PRIMARY KEY ("Body_Builder_ID");


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- PostgreSQL database dump complete
--

