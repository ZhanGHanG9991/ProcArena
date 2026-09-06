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
-- Name: architect; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.architect (
    id text NOT NULL,
    name text,
    nationality text,
    gender text
);


ALTER TABLE public.architect OWNER TO postgres;

--
-- Name: bridge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bridge (
    architect_id integer,
    id integer NOT NULL,
    name text,
    location text,
    length_meters real,
    length_feet real
);


ALTER TABLE public.bridge OWNER TO postgres;

--
-- Name: mill; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mill (
    architect_id integer,
    id integer NOT NULL,
    location text,
    name text,
    type text,
    built_year integer,
    notes text
);


ALTER TABLE public.mill OWNER TO postgres;

--
-- Data for Name: architect; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.architect (id, name, nationality, gender) FROM stdin;
1	Frank Lloyd Wright	American	male
2	Frank Gehry	Canadian	male
3	Zaha Hadid	Iraqi, British	female
4	Mies Van Der Rohe	German, American	male
5	Le Corbusier	Swiss, French	male
\.


--
-- Data for Name: bridge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bridge (architect_id, id, name, location, length_meters, length_feet) FROM stdin;
1	1	Xian Ren Qiao (Fairy Bridge)	Guangxi , China	121	400
2	2	Landscape Arch	Arches National Park , Utah , USA	88	290
3	3	Kolob Arch	Zion National Park , Utah , USA	87	287
4	4	Aloba Arch	Ennedi Plateau , Chad	76	250
5	5	Morning Glory Natural Bridge	Negro Bill Canyon , Utah , USA	74	243
5	6	Rainbow Bridge	Glen Canyon National Recreation Area , Utah , USA	71	234
4	7	Gaotun Natural Bridge	Guizhou , China	70	230
3	8	Sipapu Natural Bridge	Natural Bridges National Monument , Utah , USA	69	225
2	9	Stevens Arch	Escalante Canyon , Utah , USA	67	220
1	10	Shipton's Arch	Xinjiang , China	65	212
1	11	Jiangzhou Arch	Guangxi , China	65	212
1	12	Hazarchishma Natural Bridge	Bamiyan Province , Afghanistan	64.2	210.6
2	13	Outlaw Arch	Dinosaur National Monument , Colorado , USA	63	206
2	14	Snake Bridge	Sanostee , New Mexico , USA	62	204
5	15	Wrather Arch	Wrather Canyon , Arizona , USA	75	246
\.


--
-- Data for Name: mill; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mill (architect_id, id, location, name, type, built_year, notes) FROM stdin;
1	1	Coswarem	Le Vieux Molen	Grondzeiler	1840	Molenechos (Dutch)
1	2	Donceel	Moulin Bertrand	Grondzeiler	1890	Molenechos (Dutch)
2	3	Fexhe-le-haut-Clocher	Moulin de Fexhe	Grondzeiler	1843	Molenechos (Dutch)
3	4	Momalle	Moulin de Momalle	Bergmolen	1850	Molenechos (Dutch)
4	5	Othée	Moulin du Château	Grondzeiler	1856	Molenechos (Dutch)
4	6	Pousset	Moulin de Pousset	Grondzeiler	1819	Molenechos (Dutch)
\.


--
-- Name: architect architect_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.architect
    ADD CONSTRAINT architect_pkey PRIMARY KEY (id);


--
-- Name: bridge bridge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bridge
    ADD CONSTRAINT bridge_pkey PRIMARY KEY (id);


--
-- Name: mill mill_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mill
    ADD CONSTRAINT mill_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

