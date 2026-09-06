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
-- Name: AssignedTo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."AssignedTo" (
    "Scientist" integer NOT NULL,
    "Project" text NOT NULL
);


ALTER TABLE public."AssignedTo" OWNER TO postgres;

--
-- Name: Projects; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Projects" (
    "Code" text NOT NULL,
    "Name" text,
    "Hours" integer
);


ALTER TABLE public."Projects" OWNER TO postgres;

--
-- Name: Scientists; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Scientists" (
    "SSN" integer NOT NULL,
    "Name" text
);


ALTER TABLE public."Scientists" OWNER TO postgres;

--
-- Data for Name: AssignedTo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."AssignedTo" ("Scientist", "Project") FROM stdin;
123234877	AeH1
152934485	AeH3
222364883	Ast3
326587417	Ast3
332154719	Bte1
546523478	Che1
631231482	Ast3
654873219	Che1
745685214	AeH3
845657245	Ast1
845657246	Ast2
332569843	AeH4
\.


--
-- Data for Name: Projects; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Projects" ("Code", "Name", "Hours") FROM stdin;
AeH1	Winds: Studying Bernoullis Principle	156
AeH2	Aerodynamics and Bridge Design	189
AeH3	Aerodynamics and Gas Mileage	256
AeH4	Aerodynamics and Ice Hockey	789
AeH5	Aerodynamics of a Football	98
AeH6	Aerodynamics of Air Hockey	89
Ast1	A Matter of Time	112
Ast2	A Puzzling Parallax	299
Ast3	Build Your Own Telescope	6546
Bte1	Juicy: Extracting Apple Juice with Pectinase	321
Bte2	A Magnetic Primer Designer	9684
Bte3	Bacterial Transformation Efficiency	321
Che1	A Silver-Cleaning Battery	545
Che2	A Soluble Separation Solution	778
\.


--
-- Data for Name: Scientists; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Scientists" ("SSN", "Name") FROM stdin;
123234877	Michael Rogers
152934485	Anand Manikutty
222364883	Carol Smith
326587417	Joe Stevens
332154719	Mary-Anne Foster
332569843	George ODonnell
546523478	John Doe
631231482	David Smith
654873219	Zacary Efron
745685214	Eric Goldsmith
845657245	Elizabeth Doe
845657246	Kumar Swamy
\.


--
-- Name: AssignedTo AssignedTo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."AssignedTo"
    ADD CONSTRAINT "AssignedTo_pkey" PRIMARY KEY ("Scientist", "Project");


--
-- Name: Projects Projects_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Projects"
    ADD CONSTRAINT "Projects_pkey" PRIMARY KEY ("Code");


--
-- Name: Scientists Scientists_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Scientists"
    ADD CONSTRAINT "Scientists_pkey" PRIMARY KEY ("SSN");


--
-- PostgreSQL database dump complete
--

