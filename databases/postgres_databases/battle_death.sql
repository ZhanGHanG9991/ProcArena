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
-- Name: battle; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.battle (
    id integer NOT NULL,
    name text,
    "integer" text,
    bulgarian_commander text,
    latin_commander text,
    result text
);


ALTER TABLE public.battle OWNER TO postgres;

--
-- Name: death; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.death (
    caused_by_ship_id integer,
    id integer NOT NULL,
    note text,
    killed integer,
    injured integer
);


ALTER TABLE public.death OWNER TO postgres;

--
-- Name: ship; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ship (
    lost_in_battle integer,
    id integer NOT NULL,
    name text,
    tonnage text,
    ship_type text,
    location text,
    disposition_of_ship text
);


ALTER TABLE public.ship OWNER TO postgres;

--
-- Data for Name: battle; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.battle (id, name, "integer", bulgarian_commander, latin_commander, result) FROM stdin;
1	Battle of Adrianople	14 April 1205	Kaloyan	Baldwin I	Bulgarian victory
2	Battle of Serres	June 1205	Kaloyan	Unknown	Bulgarian victory
3	Battle of Rusion	31 January 1206	Kaloyan	Thierry de Termond	Bulgarian victory
4	Battle of Rodosto	February 1206	Kaloyan	Unknown	Bulgarian victory
5	Battle of Messinopolis	4 September 1207	Unknown	Boniface of Montferrat	Bulgarian victory
6	Battle of Boruy	June 1205	Boril	Henry I	Bulgarian victory
7	Battle of Philippopolis	31 June 1208	Boril	Henry I	Latin victory
8	Siege of Constantinople	1235	Ivan Asen II	John of Brienne	Two Year Truce
\.


--
-- Data for Name: death; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.death (caused_by_ship_id, id, note, killed, injured) FROM stdin;
1	1	Dantewada, Chhattisgarh	8	0
2	2	Dantewada, Chhattisgarh	3	0
3	13	Erraboru, Chhattisgarh	25	0
3	3	East Champaran, Bihar	2	0
4	4	Gajapati, Odisha	3	0
4	5	Sundargarh, Odisha	0	9
5	6	Dantewada, Chhattisgarh	0	0
5	7	Dantewada, Chhattisgarh	4	5
6	8	Kanker, Chhattisgarh	0	0
1	9	Dantewada, Chhattisgarh	29	0
3	10	WestMidnapore, West Bengal	0	0
2	11	Bastar, Chattisgarh	0	0
5	12	Bokaro, Jharkhand	14	0
\.


--
-- Data for Name: ship; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ship (lost_in_battle, id, name, tonnage, ship_type, location, disposition_of_ship) FROM stdin;
8	1	Lettice	t	Brig	English Channel	Captured
7	2	Bon Accord	t	Brig	English Channel	Captured
6	3	Mary	t	Brig	English Channel	Captured
5	4	HMS Avon	391	18-gun Brig	English Channel	Wrecked
5	5	Three Brothers	t	Brig	SW Approaches	Scuttled
4	6	Bacchus	t	Brig	English Channel	Sank
8	7	HMS Atalanta	225	8 gun Brig	Mid-Atlantic	Captured
\.


--
-- Name: battle battle_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.battle
    ADD CONSTRAINT battle_pkey PRIMARY KEY (id);


--
-- Name: death death_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.death
    ADD CONSTRAINT death_pkey PRIMARY KEY (id);


--
-- Name: ship ship_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ship
    ADD CONSTRAINT ship_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

