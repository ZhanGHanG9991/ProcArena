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
-- Name: people; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.people (
    "People_ID" integer NOT NULL,
    "Nationality" text,
    "Name" text,
    "Birth_integer" text,
    "Height" real
);


ALTER TABLE public.people OWNER TO postgres;

--
-- Name: poker_player; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.poker_player (
    "Poker_Player_ID" integer NOT NULL,
    "People_ID" integer,
    "Final_Table_Made" real,
    "Best_Finish" real,
    "Money_Rank" real,
    "Earnings" real
);


ALTER TABLE public.poker_player OWNER TO postgres;

--
-- Data for Name: people; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.people ("People_ID", "Nationality", "Name", "Birth_integer", "Height") FROM stdin;
1	Russia	Aleksey Ostapenko	May 26, 1986	207
2	Bulgaria	Teodor Salparov	August 16, 1982	182
3	Russia	Roman Bragin	April 17, 1987	187
4	Russia	Sergey Grankin	January 22, 1987	193
5	Russia	Yevgeni Sivozhelez	August 8, 1986	196
6	Russia	Maksim Botin	July 14, 1983	194
7	Russia	Semen Poltavskiy	February 8, 1981	205
\.


--
-- Data for Name: poker_player; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.poker_player ("Poker_Player_ID", "People_ID", "Final_Table_Made", "Best_Finish", "Money_Rank", "Earnings") FROM stdin;
1	1	42	1	68	476090
2	2	10	2	141	189233
3	5	21	1	166	104871
4	6	19	2	58	596462
5	7	26	3	154	142800
\.


--
-- Name: people people_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.people
    ADD CONSTRAINT people_pkey PRIMARY KEY ("People_ID");


--
-- Name: poker_player poker_player_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.poker_player
    ADD CONSTRAINT poker_player_pkey PRIMARY KEY ("Poker_Player_ID");


--
-- PostgreSQL database dump complete
--

