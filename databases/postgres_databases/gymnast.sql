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
-- Name: gymnast; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.gymnast (
    "Gymnast_ID" integer NOT NULL,
    "Floor_Exercise_Points" real,
    "Pommel_Horse_Points" real,
    "Rings_Points" real,
    "Vault_Points" real,
    "Parallel_Bars_Points" real,
    "Horizontal_Bar_Points" real,
    "Total_Points" real
);


ALTER TABLE public.gymnast OWNER TO postgres;

--
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Name" text,
    "Age" real,
    "Height" real,
    "Hometown" text
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Data for Name: gymnast; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.gymnast ("Gymnast_ID", "Floor_Exercise_Points", "Pommel_Horse_Points", "Rings_Points", "Vault_Points", "Parallel_Bars_Points", "Horizontal_Bar_Points", "Total_Points") FROM stdin;
1	9.725	9.737	9.512	9.575	9.762	9.75	58.061
2	9.7	9.625	9.625	9.65	9.587	9.737	57.924
4	8.987	9.75	9.75	9.65	9.787	9.725	57.649
6	9.762	9.325	9.475	9.762	9.562	9.55	57.436
7	9.687	9.675	9.3	9.537	9.725	9.5	57.424
8	9.65	9.712	9.487	9.637	9.5	9.412	57.398
10	9.412	9.525	9.712	9.55	9.625	9.55	57.374
\.


--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Name", "Age", "Height", "Hometown") FROM stdin;
1	Paul Hamm	24	1.71	Santo Domingo
2	Lorraine Súarez Carmona	21	1.75	Bonao
3	Ashley Pérez Cabrera	19	1.7	Miami
4	Elizabeth Quiñónez Aroyo	20	1.71	Santo Domingo
5	Eve Tatiana Cruz Oviedo	19	1.72	Santo Domingo
6	Nadia Caba Rodríguez	22	1.79	Santo Domingo
7	Clary Sermina Delgado Cid	21	1.75	Santiago de los Caballeros
8	Marina Castro Medina	20	1.76	Santo Domingo
9	Rosa Clarissa Ortíz Melo	23	1.81	La Romana
10	Endis de los Santos Álvarez	24	1.72	Los Alcarrizos
\.


--
-- Name: gymnast gymnast_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.gymnast
    ADD CONSTRAINT gymnast_pkey PRIMARY KEY ("Gymnast_ID");


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- PostgreSQL database dump complete
--

