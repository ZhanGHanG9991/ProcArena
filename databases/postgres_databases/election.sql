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
-- Name: county; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.county (
    "County_Id" integer NOT NULL,
    "County_name" text,
    "Population" real,
    "Zip_code" text
);


ALTER TABLE public.county OWNER TO postgres;

--
-- Name: election; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.election (
    "Election_ID" integer NOT NULL,
    "Counties_Represented" text,
    "District" integer,
    "Delegate" text,
    "Party" integer,
    "First_Elected" real,
    "Committee" text
);


ALTER TABLE public.election OWNER TO postgres;

--
-- Name: party; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.party (
    "Party_ID" integer NOT NULL,
    "Year" real,
    "Party" text,
    "Governor" text,
    "Lieutenant_Governor" text,
    "Comptroller" text,
    "Attorney_General" text,
    "US_Senate" text
);


ALTER TABLE public.party OWNER TO postgres;

--
-- Data for Name: county; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.county ("County_Id", "County_name", "Population", "Zip_code") FROM stdin;
1	Howard	21000	D21
2	Baltimore County	90000	D08
3	Colony	79000	D02
4	Mansfield	87200	D09
5	Manning	13300	D11
\.


--
-- Data for Name: election; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.election ("Election_ID", "Counties_Represented", "District", "Delegate", "Party", "First_Elected", "Committee") FROM stdin;
1	09.1 9A	1	Bates, Gail H. Gail H. Bates	1	2002	Appropriations
2	09.1 9A	1	Miller, Warren E. Warren E. Miller	1	2003	Economic Matters
3	12.1 12A	2	DeBoy, Steven J. Sr. Steven J. DeBoy, Sr.	2	2002	Appropriations
4	12.1 12A	3	Malone, James E. Jr. James E. Malone, Jr.	2	1994	Environmental Matters (Vice-Chair)
5	12.2 12B	2	Bobo, Elizabeth Elizabeth Bobo	3	1994	Environmental Matters
6	13	1	Pendergrass, Shane E. Shane Pendergrass	4	1994	Health and Government Operations
7	13	4	Guzzone, Guy Guy Guzzone	1	2006	Appropriations
8	13	3	Turner, Frank S. Frank S. Turner	7	1994	Ways and Means
\.


--
-- Data for Name: party; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.party ("Party_ID", "Year", "Party", "Governor", "Lieutenant_Governor", "Comptroller", "Attorney_General", "US_Senate") FROM stdin;
1	1998	Democratic	Peter Vallone	Sandra Frankel	Carl McCall	Eliot Spitzer	Charles Schumer
2	1998	Liberal	Betsy McCaughey Ross	Jonathan Reiter	Carl McCall	Eliot Spitzer	Charles Schumer
3	2002	Democratic	Carl McCall	Dennis Mehiel	Alan Hevesi	Eliot Spitzer	(no election)
4	2002	Independence	Tom Golisano	Mary Donohue	John Faso	Eliot Spitzer	(no election)
5	2006	Democratic	Eliot Spitzer	David Paterson	Alan Hevesi	Andrew Cuomo	Hillary Rodham Clinton
6	2006	Independence	Eliot Spitzer	David Paterson	Alan Hevesi	Jeanine Pirro	Hillary Rodham Clinton
7	2006	Working Families	Eliot Spitzer	David Paterson	Alan Hevesi	Andrew Cuomo	Hillary Rodham Clinton
\.


--
-- Name: county county_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.county
    ADD CONSTRAINT county_pkey PRIMARY KEY ("County_Id");


--
-- Name: election election_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.election
    ADD CONSTRAINT election_pkey PRIMARY KEY ("Election_ID");


--
-- Name: party party_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT party_pkey PRIMARY KEY ("Party_ID");


--
-- PostgreSQL database dump complete
--

