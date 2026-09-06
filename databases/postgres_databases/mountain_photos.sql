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
-- Name: camera_lens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.camera_lens (
    id integer NOT NULL,
    brand text,
    name text,
    focal_length_mm real,
    max_aperture real
);


ALTER TABLE public.camera_lens OWNER TO postgres;

--
-- Name: mountain; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mountain (
    id integer NOT NULL,
    name text,
    "Height" real,
    "Prominence" real,
    "Range" text,
    "Country" text
);


ALTER TABLE public.mountain OWNER TO postgres;

--
-- Name: photos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.photos (
    id integer NOT NULL,
    camera_lens_id integer,
    mountain_id integer,
    color text,
    name text
);


ALTER TABLE public.photos OWNER TO postgres;

--
-- Data for Name: camera_lens; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.camera_lens (id, brand, name, focal_length_mm, max_aperture) FROM stdin;
1	Olympus	Olympus 15mm f/8.0 Body Cap	15	8
2	Olympus	Olympus M.Zuiko Digital ED 45mm f/1.8	45	1.8
3	Olympus	Olympus M.Zuiko Digital ED 75mm f/1.8	75	1.8
4	Panasonic	Panasonic Leica DG Summilux 25mm f /1.4 Asph.	25	1.4
5	Panasonic	Panasonic Leica DG Nocticron 42.5mm f /1.2	42.5	1.2
6	Panasonic	Panasonic Lumix G 150mm f /2.8	150	2.8
7	Schneider Kreuznach	Schneider Kreuznach Super Angulon 14mm f /2.0	14	2
8	Schneider Kreuznach	Schneider Kreuznach Xenon 30mm f /1.4	30	1.4
9	Sigma	Sigma 19mm f2.8 DN	19	2.8
10	Sigma	Sigma 19mm f2.8 EX DN	19	2.8
11	Sigma	Sigma 30mm f2.8 DN	30	2.8
\.


--
-- Data for Name: mountain; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mountain (id, name, "Height", "Prominence", "Range", "Country") FROM stdin;
1	Abune Yosef / Guliba Amba	4260	1909	Lasta Massif	Ethiopia
2	Ioll / Yoll	4220	350	Kollo Massif	Ethiopia
3	Bada	4195	1605	Arsi Mountains	Ethiopia
4	Kaka / Kecha / Chiqe	4193	1215	Arsi Mountains	Ethiopia
5	Jbel Toubkal	4167	3755	Toubkal Atlas	Morocco
6	Muhavura	4127	1530	Virunga Mountains	Rwanda Uganda
7	Hey / Hay	4125	660	Semien Mountains	Ethiopia
8	Guna	4120	1510	Guna Massif	Ethiopia
9	Choqa / Choke / Birhan	4100	2225	Choqa Mountains	Ethiopia
10	Ouanoukrim	4088	420	Toubkal Atlas	Morocco
11	Chilalo	4071	610	Arsi Mountains	Ethiopia
12	Mount Cameroon	4070	3931	Cameroon line	Cameroon
13	Inatye	4070	500	Semien Mountains	Ethiopia
14	Ighil Mgoun	4068	1904	Central High Atlas	Morocco
15	Weshema / Wasema?	4030	420	Bale Mountains	Ethiopia
16	Oldoinyo Lesatima	4001	2081	Aberdare Range	Kenya
17	Jebel n'Tarourt / Tifnout / Iferouane	3996	910	Toubkal Atlas	Morocco
18	Muggia	3950	500	Lasta Massif	Ethiopia
19	Dubbai	3941	1540	Tigray Mountains	Ethiopia
20	Taska n’Zat	3912	460	Toubkal Atlas	Morocco
21	Aksouâl	3903	450	Toubkal Atlas	Morocco
22	Mount Kinangop	3902	530	Aberdare Range	Kenya
23	Cimbia	3900	590	Kollo Massif	Ethiopia
\.


--
-- Data for Name: photos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.photos (id, camera_lens_id, mountain_id, color, name) FROM stdin;
1	1	20	RBG	monkey
2	10	2	RBG	rabbits
3	10	1	Black/White	deers
4	1	10	RBG	grass
5	5	14	RBG	cloud
6	6	12	RBG	sunset
7	7	12	RBG	river
8	7	12	Black/White	wolfs
9	10	14	RBG	the mountain
10	10	20	RBG	life
\.


--
-- Name: camera_lens camera_lens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.camera_lens
    ADD CONSTRAINT camera_lens_pkey PRIMARY KEY (id);


--
-- Name: mountain mountain_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mountain
    ADD CONSTRAINT mountain_pkey PRIMARY KEY (id);


--
-- Name: photos photos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.photos
    ADD CONSTRAINT photos_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

