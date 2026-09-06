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
-- Name: Institution; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Institution" (
    "Institution_id" text NOT NULL,
    "Institution" text,
    "Location" text,
    "Founded" real,
    "Type" text,
    "Enrollment" integer,
    "Team" text,
    "Primary_Conference" text,
    building_id text
);


ALTER TABLE public."Institution" OWNER TO postgres;

--
-- Name: building; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.building (
    building_id text NOT NULL,
    "Name" text,
    "Street_address" text,
    "Years_as_tallest" text,
    "Height_feet" integer,
    "Floors" integer
);


ALTER TABLE public.building OWNER TO postgres;

--
-- Name: protein; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.protein (
    common_name text NOT NULL,
    protein_name text,
    divergence_from_human_lineage real,
    accession_number text,
    sequence_length real,
    sequence_identity_to_human_protein text,
    "Institution_id" text
);


ALTER TABLE public.protein OWNER TO postgres;

--
-- Data for Name: Institution; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Institution" ("Institution_id", "Institution", "Location", "Founded", "Type", "Enrollment", "Team", "Primary_Conference", building_id) FROM stdin;
0	Ave Maria University	Ave Maria, Florida	1998	Private	1200	Gyrenes	The Sun	1
1	Dakota State University	Madison, South Dakota	1881	Public	3102	Trojans	none	1
2	Edward Waters College	Jacksonville, Florida	1866	Private	800	Tigers	Gulf Coast (GCAC)	3
3	Haskell Indian Nations University	Lawrence, Kansas	1884	Tribal	1000	Fighting Indians	MCAC	5
4	Jamestown College	Jamestown, North Dakota	1883	Private	967	Jimmies	none	2
5	Lindenwood University–Belleville	Belleville, Illinois	2003	Private	2600	Lynx	none	0
6	Mayville State University	Mayville, North Dakota	1889	Public	825	Comets	none	0
7	Menlo College	Atherton, California	1927	Private	650	Oaks	CalPac	4
8	Point University	West Point, Georgia	1937	Private	1035	Skyhawks	AAC	7
9	Valley City State University	Valley City, North Dakota	1890	Public	1340	Vikings	none	3
10	Webber International University	Babson Park, Florida	1927	Private	616	Warriors	The Sun	5
\.


--
-- Data for Name: building; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.building (building_id, "Name", "Street_address", "Years_as_tallest", "Height_feet", "Floors") FROM stdin;
0	Citizens Bank Building	701 North Franklin Street	1913–1915	145	12
1	Tampa City Hall	315 John F. Kennedy Boulevard	1915–1926	160	10
2	Floridan Hotel	905 Franklin Street	1926–1966	204	17
3	Franklin Exchange Building	655 North Franklin Street	1966–1972	280	22
4	Park Tower	400 North Tampa Street	1972–1981	458	36
5	One Tampa City Center	201 North Franklin Street	1981–1986	537	39
6	Bank of America Tower	101 East Kennedy Boulevard	1986–1992	577	42
7	100 North Tampa	100 North Tampa Street	1992–present	579	42
\.


--
-- Data for Name: protein; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.protein (common_name, protein_name, divergence_from_human_lineage, accession_number, sequence_length, sequence_identity_to_human_protein, "Institution_id") FROM stdin;
Tropical Clawed Frog	uncharacterized protein C20orf117-like	371.2	XP_002942331.1	1584	39%	1
purple sea urchin	uncharacterized protein LOC578090	742.9	XP_783370.2	1587	47%	3
body louse	Centromeric protein E, putative	782.7	XP_002429877.1	2086	30%	5
southern house mosquito	conserved hypothetical protein	782.7	XP_001843754.1	1878	32%	5
porkworm	surface antigen repeat family protein	937.5	XP_003380263.1	2030	36%	9
\.


--
-- Name: Institution Institution_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Institution"
    ADD CONSTRAINT "Institution_pkey" PRIMARY KEY ("Institution_id");


--
-- Name: building building_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.building
    ADD CONSTRAINT building_pkey PRIMARY KEY (building_id);


--
-- Name: protein protein_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.protein
    ADD CONSTRAINT protein_pkey PRIMARY KEY (common_name);


--
-- PostgreSQL database dump complete
--

