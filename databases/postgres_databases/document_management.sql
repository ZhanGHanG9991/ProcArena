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
-- Name: Document_Functional_Areas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Functional_Areas" (
    document_code text,
    functional_area_code text
);


ALTER TABLE public."Document_Functional_Areas" OWNER TO postgres;

--
-- Name: Document_Sections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Sections" (
    section_id integer NOT NULL,
    document_code text,
    section_sequence integer,
    section_code text,
    section_title text
);


ALTER TABLE public."Document_Sections" OWNER TO postgres;

--
-- Name: Document_Sections_Images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Sections_Images" (
    section_id integer NOT NULL,
    image_id integer NOT NULL
);


ALTER TABLE public."Document_Sections_Images" OWNER TO postgres;

--
-- Name: Document_Structures; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Structures" (
    document_structure_code text NOT NULL,
    parent_document_structure_code text,
    document_structure_description text
);


ALTER TABLE public."Document_Structures" OWNER TO postgres;

--
-- Name: Documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents" (
    document_code text NOT NULL,
    document_structure_code text,
    document_type_code text,
    access_count integer,
    document_name text
);


ALTER TABLE public."Documents" OWNER TO postgres;

--
-- Name: Functional_Areas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Functional_Areas" (
    functional_area_code text NOT NULL,
    parent_functional_area_code text,
    functional_area_description text
);


ALTER TABLE public."Functional_Areas" OWNER TO postgres;

--
-- Name: Images; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Images" (
    image_id integer NOT NULL,
    image_alt_text text,
    image_name text,
    image_url text
);


ALTER TABLE public."Images" OWNER TO postgres;

--
-- Name: Roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Roles" (
    role_code text NOT NULL,
    role_description text
);


ALTER TABLE public."Roles" OWNER TO postgres;

--
-- Name: Users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Users" (
    user_id integer NOT NULL,
    role_code text,
    user_name text,
    user_login text,
    password text
);


ALTER TABLE public."Users" OWNER TO postgres;

--
-- Data for Name: Document_Functional_Areas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Functional_Areas" (document_code, functional_area_code) FROM stdin;
675	9
930	1
217	1
465	1
958	1
958	9
217	9
961	9
928	9
958	9
349	1
961	8
989	1
706	8
713	8
\.


--
-- Data for Name: Document_Sections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Sections" (section_id, document_code, section_sequence, section_code, section_title) FROM stdin;
12	714	6072	70	after
15	217	4510	14	after
19	675	7236	90	after
21	675	9847	72	before
23	465	8548	49	after
27	566	6016	18	before
38	930	6521	58	after
40	465	4964	93	after
54	961	4794	34	before
57	989	6349	22	after
62	621	5552	16	after
86	706	2170	60	after
89	566	2354	34	before
93	713	4433	91	before
95	621	8805	38	before
\.


--
-- Data for Name: Document_Sections_Images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Sections_Images" (section_id, image_id) FROM stdin;
93	6
86	2
27	3
12	12
19	12
38	12
89	8
23	8
40	5
19	2
62	14
21	2
86	4
15	14
54	12
38	7
15	13
27	10
40	6
19	6
\.


--
-- Data for Name: Document_Structures; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Structures" (document_structure_code, parent_document_structure_code, document_structure_description) FROM stdin;
1	1	Header
6	1	Main section
8	1	Bib
5	6	Image section
9	8	Author section
\.


--
-- Data for Name: Documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents" (document_code, document_structure_code, document_type_code, access_count, document_name) FROM stdin;
217	8	Book	1864	Learning English
621	1	Paper	8208	Research about Art history
958	8	Book	3769	Learning Database
961	5	Advertisement	6661	Summer Sails
989	9	Book	2910	Learning Japanese
930	9	CV	6345	David CV
928	8	Book	2045	How to cook pasta
510	6	Paper	3479	Humanity: a fact
706	9	Advertisement	8623	Winter Sails
465	9	CV	5924	John CV
713	8	CV	2294	Joe CV
566	5	Advertisement	3289	Spring Sails
349	9	Book	1219	Life about Claude Monet
675	1	Advertisement	7509	Fall Sails
714	6	Paper	9948	Relationships between History and Arts
\.


--
-- Data for Name: Functional_Areas; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Functional_Areas" (functional_area_code, parent_functional_area_code, functional_area_description) FROM stdin;
8	8	Signature
1	8	Acknowledgement
9	8	Keep blank
\.


--
-- Data for Name: Images; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Images" (image_id, image_alt_text, image_name, image_url) FROM stdin;
1	Lea	top1	http://www.rempelnader.com/1.jpg
2	Arden	top2	http://connellykertzmann.org/1.jpg
3	Mohamed	top3	http://www.bernierconnelly.com/1.jpg
4	Chaya	top4	http://abernathyboehm.com/1.jpg
5	Percival	chapter1	http://gaylord.info/1.jpg
6	Lincoln	chapter2	http://www.hellerreinger.com/1.jpg
7	Camylle	chapter3	http://faycummerata.net/1.jpg
8	Ashtyn	chapter4	http://haleychamplin.net/1.jpg
9	Filomena	chapter5	http://www.fritsch.net/1.jpg
10	Jeanette	data1	http://sauer.com/1.jpg
11	Name	data2	http://www.heller.com/1.jpg
12	Marianna	data3	http://www.hermann.com/1.jpg
13	Stephen	data4	http://rowelakin.com/1.jpg
14	Miller	data5	http://andersonluettgen.net/1.jpg
15	Trycia	data6	http://www.beahan.biz/1.jpg
\.


--
-- Data for Name: Roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Roles" (role_code, role_description) FROM stdin;
DBA	Database Administrator
PROJ-MGR	Project Manager
\.


--
-- Data for Name: Users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Users" (user_id, role_code, user_name, user_login, password) FROM stdin;
1	PROJ-MGR	dickens.elta	0	e72b5a2d50b39a8760764a5f7a9d68ca2f076877
2	DBA	tremblay.raheem	1	9bc25a040d5647ced5ec32e1a455e90fafc10bcb
3	DBA	lynn.haley	0	90db8f51449e6c39e2a01f0b649d5a92fe76bbbb
4	PROJ-MGR	ycremin	0	f6977378f409f5d2d230016a6678a582e14f43b0
5	PROJ-MGR	larson.vesta	1	da383455a05a824606c54e99f671c4d6a2ddae26
6	DBA	amelie53	0	6aa66440864ff8143fe7dee5940a6af3460bad07
7	DBA	jacklyn.schmitt	1	3f6affa583bfdf7fac6faeb2ca418431909d4b39
8	PROJ-MGR	joanne.deckow	0	20241478f890508ac47870cfba472e1db04a71ca
9	PROJ-MGR	dickinson.lenora	0	a0fe5434a5f4c218e37b0082f2408b357feb0fa6
10	DBA	heller.harley	1	11af7569a5c1e8b455add5755e18131be2ac8636
11	DBA	roger.o'conner	0	3d478d7056d6417966f6b1676f6ec81b3094f44f
12	DBA	gussie00	1	75f7b5ed8e70e86467155e003ccda6fce1011c29
13	PROJ-MGR	johanna.fisher	1	1fb26eea854962d41512827bf90a5b7ce4b359d8
14	DBA	faye30	0	27cca8f94136f0e8971b5ca555a21ff756871b27
15	PROJ-MGR	glenna.simonis	1	95f489fc0921bbb3e7d661a550ae208b88d9b11a
\.


--
-- Name: Document_Sections_Images Document_Sections_Images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Document_Sections_Images"
    ADD CONSTRAINT "Document_Sections_Images_pkey" PRIMARY KEY (section_id, image_id);


--
-- Name: Document_Sections Document_Sections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Document_Sections"
    ADD CONSTRAINT "Document_Sections_pkey" PRIMARY KEY (section_id);


--
-- Name: Document_Structures Document_Structures_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Document_Structures"
    ADD CONSTRAINT "Document_Structures_pkey" PRIMARY KEY (document_structure_code);


--
-- Name: Documents Documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents"
    ADD CONSTRAINT "Documents_pkey" PRIMARY KEY (document_code);


--
-- Name: Functional_Areas Functional_Areas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Functional_Areas"
    ADD CONSTRAINT "Functional_Areas_pkey" PRIMARY KEY (functional_area_code);


--
-- Name: Images Images_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Images"
    ADD CONSTRAINT "Images_pkey" PRIMARY KEY (image_id);


--
-- Name: Roles Roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Roles"
    ADD CONSTRAINT "Roles_pkey" PRIMARY KEY (role_code);


--
-- Name: Users Users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Users"
    ADD CONSTRAINT "Users_pkey" PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

