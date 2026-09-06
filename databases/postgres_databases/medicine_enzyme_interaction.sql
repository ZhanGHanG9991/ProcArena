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
-- Name: enzyme; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enzyme (
    id integer NOT NULL,
    name text,
    "Location" text,
    "Product" text,
    "Chromosome" text,
    "OMIM" integer,
    "Porphyria" text
);


ALTER TABLE public.enzyme OWNER TO postgres;

--
-- Name: medicine; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.medicine (
    id integer NOT NULL,
    name text,
    "Trade_Name" text,
    "FDA_approved" text
);


ALTER TABLE public.medicine OWNER TO postgres;

--
-- Name: medicine_enzyme_interaction; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.medicine_enzyme_interaction (
    enzyme_id integer NOT NULL,
    medicine_id integer NOT NULL,
    interaction_type text
);


ALTER TABLE public.medicine_enzyme_interaction OWNER TO postgres;

--
-- Data for Name: enzyme; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enzyme (id, name, "Location", "Product", "Chromosome", "OMIM", "Porphyria") FROM stdin;
1	ALA synthase	Mitochondrion	δ-Aminolevulinic acid	3p21.1	125290	none
2	ALA dehydratase	Cytosol	Porphobilinogen	9q34	125270	ALA-Dehydratase deficiency
3	PBG deaminase	Cytosol	Hydroxymethyl bilane	11q23.3	176000	acute intermittent porphyria
4	Uroporphyrinogen III synthase	Cytosol	Uroporphyrinogen III	10q25.2-q26.3	606938	congenital erythropoietic porphyria
5	Uroporphyrinogen III decarboxylase	Cytosol	Coproporphyrinogen III	1p34	176100	porphyria cutanea tarda
6	Coproporphyrinogen III oxidase	Mitochondrion	Protoporphyrinogen IX	3q12	121300	coproporphyria
7	Protoporphyrinogen oxidase	Mitochondrion	Protoporphyrin IX	1q22	600923	variegate porphyria
8	Ferrochelatase	Mitochondrion	Heme	18q21.3	177000	erythropoietic protoporphyria
\.


--
-- Data for Name: medicine; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.medicine (id, name, "Trade_Name", "FDA_approved") FROM stdin;
1	Amisulpride	Solian	No
2	Aripiprazole	Abilify	Yes
3	Asenapine	Saphris	Yes
4	Blonanserin	Lonasen	No
5	Carpipramine	Prazinil	No
6	Clocapramine	Clofekton	No
7	Clozapine	Clozaril	Yes
8	Iloperidone	Fanapt	Yes
9	Lurasidone	Latuda	Yes
10	Melperone	Buronil	No
11	Mosapramine	Cremin	No
12	Olanzapine	Zyprexa	Yes
13	Paliperidone	Invega	Yes
14	Perospirone	Lullan	No
15	Quetiapine	Seroquel	Yes
16	Remoxipride	Roxiam	No
17	Risperidone	Risperdal	Yes
18	Sertindole	Serdolect	No
19	Sulpiride	Sulpirid	No
20	Ziprasidone	Geodon	Yes
21	Zotepine	Nipolept	No
\.


--
-- Data for Name: medicine_enzyme_interaction; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.medicine_enzyme_interaction (enzyme_id, medicine_id, interaction_type) FROM stdin;
1	1	inhibitor
1	2	inhibitor
1	3	inhibitor
1	4	inhibitor
2	2	inhibitor
2	3	inhibitor
2	5	inhibitor
2	6	inhibitor
2	7	inhibitor
2	8	inhibitor
3	2	inhibitor
4	13	activitor
4	3	activitor
3	8	activitor
3	9	activitor
4	10	activitor
5	20	activitor
5	19	activitor
6	20	activitor
\.


--
-- Name: enzyme enzyme_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enzyme
    ADD CONSTRAINT enzyme_pkey PRIMARY KEY (id);


--
-- Name: medicine_enzyme_interaction medicine_enzyme_interaction_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medicine_enzyme_interaction
    ADD CONSTRAINT medicine_enzyme_interaction_pkey PRIMARY KEY (enzyme_id, medicine_id);


--
-- Name: medicine medicine_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medicine
    ADD CONSTRAINT medicine_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

