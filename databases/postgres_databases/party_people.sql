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
-- Name: member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member (
    "Member_ID" integer NOT NULL,
    "Member_Name" text,
    "Party_ID" text,
    "In_office" text
);


ALTER TABLE public.member OWNER TO postgres;

--
-- Name: party; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.party (
    "Party_ID" integer NOT NULL,
    "Minister" text,
    "Took_office" text,
    "Left_office" text,
    "Region_ID" integer,
    "Party_name" text
);


ALTER TABLE public.party OWNER TO postgres;

--
-- Name: party_events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.party_events (
    "Event_ID" integer NOT NULL,
    "Event_Name" text,
    "Party_ID" integer,
    "Member_in_charge_ID" integer
);


ALTER TABLE public.party_events OWNER TO postgres;

--
-- Name: region; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.region (
    "Region_ID" integer NOT NULL,
    "Region_name" text,
    "integer" text,
    "Label" text,
    "Format" text,
    "Catalogue" text
);


ALTER TABLE public.region OWNER TO postgres;

--
-- Data for Name: member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member ("Member_ID", "Member_Name", "Party_ID", "In_office") FROM stdin;
1	Hon Tony Abbott	3	1994–present
2	Hon Dick Adams	2	1993–2013
3	Anthony Albanese	2	1996–present
4	Hon John Anderson	1	1989–2007
5	Peter Andren	3	1996–2007
6	Hon Kevin Andrews	3	1991–present
7	Hon Fran Bailey	3	1990–1993, 1996–2010
8	Hon Bruce Baird	3	2001–2007
9	Mark Baker	3	2004–2007
10	Hon Bob Baldwin	3	2001–present
11	Phil Barresi	3	1996–2007
12	Kerry Bartlett	1	1996–2007
13	Hon Kim Beazley	2	1980–2007
14	Hon Arch Bevis	2	1990–2010
15	Hon Bruce Billson	3	1996–present
\.


--
-- Data for Name: party; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.party ("Party_ID", "Minister", "Took_office", "Left_office", "Region_ID", "Party_name") FROM stdin;
1	Dr. Kwame Nkrumah (MP)	1957	1958	1	Convention Peoples Party
2	Kojo Botsio (MP)	1958	1959	2	Progress Party
3	Ebenezer Ako-Adjei (MP)	1959	1960	3	3
4	Imoru Egala (MP)	1960	1961	4	Convention Union Party
5	Ebenezer Ako-Adjei (MP)	1961	1962	5	Sinefine Party
\.


--
-- Data for Name: party_events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.party_events ("Event_ID", "Event_Name", "Party_ID", "Member_in_charge_ID") FROM stdin;
1	Annaual Meeting	1	4
2	Conference	1	12
3	Annaual Meeting	2	2
4	Budget Meeting	2	3
5	Annaual Meeting	3	10
6	Election Meeting	3	11
7	Budget Meeting	3	15
8	Election Meeting	1	4
\.


--
-- Data for Name: region; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.region ("Region_ID", "Region_name", "integer", "Label", "Format", "Catalogue") FROM stdin;
1	United Kingdom	1 July 2002	Parlophone	CD	540 3622
2	United Kingdom	1 July 2002	Parlophone	2× LP	539 9821
3	Japan	3 July 2002	Toshiba-EMI	CD	TOCP-66045
4	United States	16 July 2002	Astralwerks	CD	ASW 40362
5	United States	16 July 2002	Astralwerks	CD digipak	ASW 40522
\.


--
-- Name: member member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member
    ADD CONSTRAINT member_pkey PRIMARY KEY ("Member_ID");


--
-- Name: party_events party_events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.party_events
    ADD CONSTRAINT party_events_pkey PRIMARY KEY ("Event_ID");


--
-- Name: party party_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT party_pkey PRIMARY KEY ("Party_ID");


--
-- Name: region region_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.region
    ADD CONSTRAINT region_pkey PRIMARY KEY ("Region_ID");


--
-- PostgreSQL database dump complete
--

