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
-- Name: Albums; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Albums" (
    "AId" integer NOT NULL,
    "Title" text,
    "Year" integer,
    "Label" text,
    "Type" text
);


ALTER TABLE public."Albums" OWNER TO postgres;

--
-- Name: Band; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Band" (
    "Id" integer NOT NULL,
    "Firstname" text,
    "Lastname" text
);


ALTER TABLE public."Band" OWNER TO postgres;

--
-- Name: Instruments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Instruments" (
    "SongId" integer NOT NULL,
    "BandmateId" integer NOT NULL,
    "Instrument" text NOT NULL
);


ALTER TABLE public."Instruments" OWNER TO postgres;

--
-- Name: Performance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Performance" (
    "SongId" integer NOT NULL,
    "Bandmate" integer NOT NULL,
    "StagePosition" text
);


ALTER TABLE public."Performance" OWNER TO postgres;

--
-- Name: Songs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Songs" (
    "SongId" integer NOT NULL,
    "Title" text
);


ALTER TABLE public."Songs" OWNER TO postgres;

--
-- Name: Tracklists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Tracklists" (
    "AlbumId" integer NOT NULL,
    "Position" integer NOT NULL,
    "SongId" integer
);


ALTER TABLE public."Tracklists" OWNER TO postgres;

--
-- Name: Vocals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Vocals" (
    "SongId" integer NOT NULL,
    "Bandmate" integer NOT NULL,
    "Type" text
);


ALTER TABLE public."Vocals" OWNER TO postgres;

--
-- Data for Name: Albums; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Albums" ("AId", "Title", "Year", "Label", "Type") FROM stdin;
\.


--
-- Data for Name: Band; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Band" ("Id", "Firstname", "Lastname") FROM stdin;
\.


--
-- Data for Name: Instruments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Instruments" ("SongId", "BandmateId", "Instrument") FROM stdin;
\.


--
-- Data for Name: Performance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Performance" ("SongId", "Bandmate", "StagePosition") FROM stdin;
\.


--
-- Data for Name: Songs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Songs" ("SongId", "Title") FROM stdin;
\.


--
-- Data for Name: Tracklists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Tracklists" ("AlbumId", "Position", "SongId") FROM stdin;
\.


--
-- Data for Name: Vocals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Vocals" ("SongId", "Bandmate", "Type") FROM stdin;
\.


--
-- Name: Albums Albums_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Albums"
    ADD CONSTRAINT "Albums_pkey" PRIMARY KEY ("AId");


--
-- Name: Band Band_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Band"
    ADD CONSTRAINT "Band_pkey" PRIMARY KEY ("Id");


--
-- Name: Instruments Instruments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Instruments"
    ADD CONSTRAINT "Instruments_pkey" PRIMARY KEY ("SongId", "BandmateId", "Instrument");


--
-- Name: Performance Performance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Performance"
    ADD CONSTRAINT "Performance_pkey" PRIMARY KEY ("SongId", "Bandmate");


--
-- Name: Songs Songs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Songs"
    ADD CONSTRAINT "Songs_pkey" PRIMARY KEY ("SongId");


--
-- Name: Tracklists Tracklists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tracklists"
    ADD CONSTRAINT "Tracklists_pkey" PRIMARY KEY ("AlbumId", "Position");


--
-- Name: Vocals Vocals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Vocals"
    ADD CONSTRAINT "Vocals_pkey" PRIMARY KEY ("SongId", "Bandmate");


--
-- PostgreSQL database dump complete
--

