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
-- Name: list; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.list (
    "LastName" text NOT NULL,
    "FirstName" text NOT NULL,
    "Grade" integer,
    "Classroom" integer
);


ALTER TABLE public.list OWNER TO postgres;

--
-- Name: teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teachers (
    "LastName" text NOT NULL,
    "FirstName" text NOT NULL,
    "Classroom" integer
);


ALTER TABLE public.teachers OWNER TO postgres;

--
-- Data for Name: list; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.list ("LastName", "FirstName", "Grade", "Classroom") FROM stdin;
CAR	 MAUDE	2	101
KRISTENSEN	 STORMY	6	112
VANDERWOUDE	 SHERWOOD	3	107
NOGODA	 ISMAEL	0	105
DANESE	 JANEE	4	111
AMY	 PATRINA	1	102
PREHM	 SHANEL	0	104
GRUNIN	 EMILE	5	109
GELL	 TAMI	0	104
MADLOCK	 RAY	4	110
SUDA	 DARLEEN	4	110
DROP	 SHERMAN	0	104
PINNELL	 ROBBY	3	107
BROMLEY	 EVELINA	1	103
YUEN	 ANIKA	1	103
BUSTILLOS	 HILMA	0	106
GOODNOE	 GAYLE	4	111
BALBOA	 MEL	1	103
BARTKUS	 REYNALDO	1	102
GROENEWEG	 CRYSTA	3	107
HOUTCHENS	 THEO	0	106
GERSTEIN	 AL	5	109
MACIAG	 CHET	5	109
SAADE	 TOBIE	4	110
BRINE	 FRANKLYN	0	106
HANNEMANN	 CHANTAL	1	102
BYRUM	 BENNIE	0	105
NETZEL	 JODY	0	105
VANVLIET	 COLLIN	0	106
HONES	 GUILLERMINA	0	104
FLACHS	 JEFFRY	5	109
GRABILL	 JULIENNE	0	106
AREHART	 VERTIE	3	107
RUNKLE	 MARCUS	1	102
MOWATT	 KITTIE	0	105
HOOSOCK	 LANCE	1	103
LEAPER	 ADRIAN	4	111
PASSEY	 RAYLENE	4	110
NAKAHARA	 SHERON	0	105
STIRE	 SHIRLEY	6	112
RODDEY	 CYRUS	4	110
CRANMER	 CAREY	5	109
SCHUTZE	 LANELLE	5	109
FULVIO	 ELTON	4	111
HOESCHEN	 LYNNETTE	4	108
SOLOMAN	 BRODERICK	0	106
LAPLANT	 SUMMER	2	101
LUSKEY	 BRITT	4	108
JAGNEAUX	 ELVIRA	6	112
BIBB	 SHANAE	1	103
WIRTZFELD	 DELORAS	0	106
RANSLER	 RODGER	1	102
NABOZNY	 CHRISSY	3	107
ATWOOD	 BETHEL	5	109
CHIARAMONTE	 NOVELLA	2	101
TRAYWICK	 KERI	1	102
BRIGHTBILL	 ANTONY	1	102
HUANG	 TAWANNA	5	109
SANTORY	 JORDON	3	107
LARKINS	 GAYLE	4	110
\.


--
-- Data for Name: teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teachers ("LastName", "FirstName", "Classroom") FROM stdin;
MACROSTIE	 MIN	101
COVIN	 JEROME	102
MOYER	 OTHA	103
NIBLER	 JERLENE	104
MARROTTE	 KIRK	105
TARRING	 LEIA	106
URSERY	 CHARMAINE	107
ONDERSMA	 LORIA	108
KAWA	 GORDON	109
SUMPTION	 GEORGETTA	110
KRIENER	 BILLIE	111
SUGAI	 ALFREDA	112
\.


--
-- Name: list list_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.list
    ADD CONSTRAINT list_pkey PRIMARY KEY ("LastName", "FirstName");


--
-- Name: teachers teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teachers
    ADD CONSTRAINT teachers_pkey PRIMARY KEY ("LastName", "FirstName");


--
-- PostgreSQL database dump complete
--

