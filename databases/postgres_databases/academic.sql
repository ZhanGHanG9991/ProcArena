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
    aid integer NOT NULL,
    homepage text,
    name text,
    oid integer
);


ALTER TABLE public.author OWNER TO postgres;

--
-- Name: cite; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cite (
    cited integer,
    citing integer
);


ALTER TABLE public.cite OWNER TO postgres;

--
-- Name: conference; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conference (
    cid integer NOT NULL,
    homepage text,
    name text
);


ALTER TABLE public.conference OWNER TO postgres;

--
-- Name: domain; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.domain (
    did integer NOT NULL,
    name text
);


ALTER TABLE public.domain OWNER TO postgres;

--
-- Name: domain_author; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.domain_author (
    aid integer NOT NULL,
    did integer NOT NULL
);


ALTER TABLE public.domain_author OWNER TO postgres;

--
-- Name: domain_conference; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.domain_conference (
    cid integer NOT NULL,
    did integer NOT NULL
);


ALTER TABLE public.domain_conference OWNER TO postgres;

--
-- Name: domain_journal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.domain_journal (
    did integer NOT NULL,
    jid integer NOT NULL
);


ALTER TABLE public.domain_journal OWNER TO postgres;

--
-- Name: domain_keyword; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.domain_keyword (
    did integer NOT NULL,
    kid integer NOT NULL
);


ALTER TABLE public.domain_keyword OWNER TO postgres;

--
-- Name: domain_publication; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.domain_publication (
    did integer NOT NULL,
    pid integer NOT NULL
);


ALTER TABLE public.domain_publication OWNER TO postgres;

--
-- Name: journal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.journal (
    homepage text,
    jid integer NOT NULL,
    name text
);


ALTER TABLE public.journal OWNER TO postgres;

--
-- Name: keyword; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.keyword (
    keyword text,
    kid integer NOT NULL
);


ALTER TABLE public.keyword OWNER TO postgres;

--
-- Name: organization; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organization (
    continent text,
    homepage text,
    name text,
    oid integer NOT NULL
);


ALTER TABLE public.organization OWNER TO postgres;

--
-- Name: publication; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publication (
    abstract text,
    cid text,
    citation_num integer,
    jid integer,
    pid integer NOT NULL,
    reference_num integer,
    title text,
    year integer
);


ALTER TABLE public.publication OWNER TO postgres;

--
-- Name: publication_keyword; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publication_keyword (
    pid integer NOT NULL,
    kid integer NOT NULL
);


ALTER TABLE public.publication_keyword OWNER TO postgres;

--
-- Name: writes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.writes (
    aid integer NOT NULL,
    pid integer NOT NULL
);


ALTER TABLE public.writes OWNER TO postgres;

--
-- Data for Name: author; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.author (aid, homepage, name, oid) FROM stdin;
\.


--
-- Data for Name: cite; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cite (cited, citing) FROM stdin;
\.


--
-- Data for Name: conference; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.conference (cid, homepage, name) FROM stdin;
\.


--
-- Data for Name: domain; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.domain (did, name) FROM stdin;
\.


--
-- Data for Name: domain_author; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.domain_author (aid, did) FROM stdin;
\.


--
-- Data for Name: domain_conference; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.domain_conference (cid, did) FROM stdin;
\.


--
-- Data for Name: domain_journal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.domain_journal (did, jid) FROM stdin;
\.


--
-- Data for Name: domain_keyword; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.domain_keyword (did, kid) FROM stdin;
\.


--
-- Data for Name: domain_publication; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.domain_publication (did, pid) FROM stdin;
\.


--
-- Data for Name: journal; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.journal (homepage, jid, name) FROM stdin;
\.


--
-- Data for Name: keyword; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.keyword (keyword, kid) FROM stdin;
\.


--
-- Data for Name: organization; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.organization (continent, homepage, name, oid) FROM stdin;
\.


--
-- Data for Name: publication; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publication (abstract, cid, citation_num, jid, pid, reference_num, title, year) FROM stdin;
\.


--
-- Data for Name: publication_keyword; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publication_keyword (pid, kid) FROM stdin;
\.


--
-- Data for Name: writes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.writes (aid, pid) FROM stdin;
\.


--
-- Name: author author_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.author
    ADD CONSTRAINT author_pkey PRIMARY KEY (aid);


--
-- Name: conference conference_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conference
    ADD CONSTRAINT conference_pkey PRIMARY KEY (cid);


--
-- Name: domain_author domain_author_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.domain_author
    ADD CONSTRAINT domain_author_pkey PRIMARY KEY (did, aid);


--
-- Name: domain_conference domain_conference_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.domain_conference
    ADD CONSTRAINT domain_conference_pkey PRIMARY KEY (did, cid);


--
-- Name: domain_journal domain_journal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.domain_journal
    ADD CONSTRAINT domain_journal_pkey PRIMARY KEY (did, jid);


--
-- Name: domain_keyword domain_keyword_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.domain_keyword
    ADD CONSTRAINT domain_keyword_pkey PRIMARY KEY (did, kid);


--
-- Name: domain domain_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.domain
    ADD CONSTRAINT domain_pkey PRIMARY KEY (did);


--
-- Name: domain_publication domain_publication_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.domain_publication
    ADD CONSTRAINT domain_publication_pkey PRIMARY KEY (did, pid);


--
-- Name: journal journal_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.journal
    ADD CONSTRAINT journal_pkey PRIMARY KEY (jid);


--
-- Name: keyword keyword_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.keyword
    ADD CONSTRAINT keyword_pkey PRIMARY KEY (kid);


--
-- Name: organization organization_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organization
    ADD CONSTRAINT organization_pkey PRIMARY KEY (oid);


--
-- Name: publication_keyword publication_keyword_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publication_keyword
    ADD CONSTRAINT publication_keyword_pkey PRIMARY KEY (kid, pid);


--
-- Name: publication publication_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publication
    ADD CONSTRAINT publication_pkey PRIMARY KEY (pid);


--
-- Name: writes writes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.writes
    ADD CONSTRAINT writes_pkey PRIMARY KEY (aid, pid);


--
-- PostgreSQL database dump complete
--

