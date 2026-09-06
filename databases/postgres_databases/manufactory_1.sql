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
-- Name: Manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Manufacturers" (
    "Code" integer NOT NULL,
    "Name" text,
    "Headquarter" text,
    "Founder" text,
    "Revenue" real
);


ALTER TABLE public."Manufacturers" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    "Code" integer NOT NULL,
    "Name" text,
    "Price" numeric,
    "Manufacturer" integer
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Data for Name: Manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Manufacturers" ("Code", "Name", "Headquarter", "Founder", "Revenue") FROM stdin;
1	Sony	Tokyo	Andy	120
2	Creative Labs	Austin	Owen	100
3	Hewlett-Packard	Los Angeles	James	50
4	Iomega	Beijing	Mary	200
5	Fujitsu	Taiwan	John	130
6	Winchester	Paris	Robert	30
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" ("Code", "Name", "Price", "Manufacturer") FROM stdin;
1	Hard drive	240	5
2	Memory	120	6
3	ZIP drive	150	4
4	Floppy disk	5	6
5	Monitor	240	1
6	DVD drive	180	2
7	CD drive	90	2
8	Printer	270	3
9	Toner cartridge	66	3
10	DVD burner	180	2
11	DVD drive	150	3
\.


--
-- Name: Manufacturers Manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Manufacturers"
    ADD CONSTRAINT "Manufacturers_pkey" PRIMARY KEY ("Code");


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY ("Code");


--
-- PostgreSQL database dump complete
--

