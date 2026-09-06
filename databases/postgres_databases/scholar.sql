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
-- Name: author; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.author (
    "authorId" integer NOT NULL,
    "authorName" text
);


ALTER TABLE public.author OWNER TO postgres;

--
-- Name: cite; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cite (
    "citingPaperId" integer NOT NULL,
    "citedPaperId" integer NOT NULL
);


ALTER TABLE public.cite OWNER TO postgres;

--
-- Name: dataset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dataset (
    "datasetId" integer NOT NULL,
    "datasetName" text
);


ALTER TABLE public.dataset OWNER TO postgres;

--
-- Name: journal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.journal (
    "journalId" integer NOT NULL,
    "journalName" text
);


ALTER TABLE public.journal OWNER TO postgres;

--
-- Name: keyphrase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.keyphrase (
    "keyphraseId" integer NOT NULL,
    "keyphraseName" text
);


ALTER TABLE public.keyphrase OWNER TO postgres;

--
-- Name: paper; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.paper (
    "paperId" integer NOT NULL,
    title text,
    "venueId" integer,
    year integer,
    "numCiting" integer,
    "numCitedBy" integer,
    "journalId" integer
);


ALTER TABLE public.paper OWNER TO postgres;

--
-- Name: paperDataset; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."paperDataset" (
    "paperId" integer NOT NULL,
    "datasetId" integer NOT NULL
);


ALTER TABLE public."paperDataset" OWNER TO postgres;

--
-- Name: paperKeyphrase; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."paperKeyphrase" (
    "paperId" integer NOT NULL,
    "keyphraseId" integer NOT NULL
);


ALTER TABLE public."paperKeyphrase" OWNER TO postgres;

--
-- Name: venue; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.venue (
    "venueId" integer NOT NULL,
    "venueName" text
);


ALTER TABLE public.venue OWNER TO postgres;

--
-- Name: writes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.writes (
    "paperId" integer NOT NULL,
    "authorId" integer NOT NULL
);


ALTER TABLE public.writes OWNER TO postgres;

--
-- Data for Name: author; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.author ("authorId", "authorName") FROM stdin;
\.


--
-- Data for Name: cite; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cite ("citingPaperId", "citedPaperId") FROM stdin;
\.


--
-- Data for Name: dataset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dataset ("datasetId", "datasetName") FROM stdin;
\.


--
-- Data for Name: journal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.journal ("journalId", "journalName") FROM stdin;
\.


--
-- Data for Name: keyphrase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.keyphrase ("keyphraseId", "keyphraseName") FROM stdin;
\.


--
-- Data for Name: paper; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.paper ("paperId", title, "venueId", year, "numCiting", "numCitedBy", "journalId") FROM stdin;
\.


--
-- Data for Name: paperDataset; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."paperDataset" ("paperId", "datasetId") FROM stdin;
\.


--
-- Data for Name: paperKeyphrase; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."paperKeyphrase" ("paperId", "keyphraseId") FROM stdin;
\.


--
-- Data for Name: venue; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.venue ("venueId", "venueName") FROM stdin;
\.


--
-- Data for Name: writes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.writes ("paperId", "authorId") FROM stdin;
\.


--
-- Name: author author_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.author
    ADD CONSTRAINT author_pkey PRIMARY KEY ("authorId");


--
-- Name: cite cite_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cite
    ADD CONSTRAINT cite_pkey PRIMARY KEY ("citingPaperId", "citedPaperId");


--
-- Name: dataset dataset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dataset
    ADD CONSTRAINT dataset_pkey PRIMARY KEY ("datasetId");


--
-- Name: journal journal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.journal
    ADD CONSTRAINT journal_pkey PRIMARY KEY ("journalId");


--
-- Name: keyphrase keyphrase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.keyphrase
    ADD CONSTRAINT keyphrase_pkey PRIMARY KEY ("keyphraseId");


--
-- Name: paperDataset paperDataset_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."paperDataset"
    ADD CONSTRAINT "paperDataset_pkey" PRIMARY KEY ("datasetId", "paperId");


--
-- Name: paperKeyphrase paperKeyphrase_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."paperKeyphrase"
    ADD CONSTRAINT "paperKeyphrase_pkey" PRIMARY KEY ("keyphraseId", "paperId");


--
-- Name: paper paper_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.paper
    ADD CONSTRAINT paper_pkey PRIMARY KEY ("paperId");


--
-- Name: venue venue_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.venue
    ADD CONSTRAINT venue_pkey PRIMARY KEY ("venueId");


--
-- Name: writes writes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.writes
    ADD CONSTRAINT writes_pkey PRIMARY KEY ("paperId", "authorId");


--
-- PostgreSQL database dump complete
--

