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
-- Name: market; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.market (
    "Market_ID" integer NOT NULL,
    "District" text,
    "Num_of_employees" integer,
    "Num_of_shops" real,
    "Ranking" integer
);


ALTER TABLE public.market OWNER TO postgres;

--
-- Name: phone; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phone (
    "Name" text,
    "Phone_ID" integer NOT NULL,
    "Memory_in_G" integer,
    "Carrier" text,
    "Price" real
);


ALTER TABLE public.phone OWNER TO postgres;

--
-- Name: phone_market; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phone_market (
    "Market_ID" integer NOT NULL,
    "Phone_ID" text NOT NULL,
    "Num_of_stock" integer
);


ALTER TABLE public.phone_market OWNER TO postgres;

--
-- Data for Name: market; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.market ("Market_ID", "District", "Num_of_employees", "Num_of_shops", "Ranking") FROM stdin;
1	Alberta	1966	40	1
2	British Columbia	1965	49	21
3	New Brunswick	1978	10	4
4	Nova Scotia	1968	32	5
5	Ontario	1958	54	3
6	Quebec	1958	54	8
\.


--
-- Data for Name: phone; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phone ("Name", "Phone_ID", "Memory_in_G", "Carrier", "Price") FROM stdin;
IPhone 5s	1	32	Sprint	320
IPhone 6	5	128	Sprint	480
IPhone 6s	2	128	TMobile	699
IPhone 7	4	16	TMobile	899
IPhone X	3	64	TMobile	1000
\.


--
-- Data for Name: phone_market; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phone_market ("Market_ID", "Phone_ID", "Num_of_stock") FROM stdin;
1	1	2232
2	2	4324
1	4	874
5	1	682
2	3	908
6	3	1632
\.


--
-- Name: market market_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.market
    ADD CONSTRAINT market_pkey PRIMARY KEY ("Market_ID");


--
-- Name: phone_market phone_market_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone_market
    ADD CONSTRAINT phone_market_pkey PRIMARY KEY ("Market_ID", "Phone_ID");


--
-- Name: phone phone_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone
    ADD CONSTRAINT phone_pkey PRIMARY KEY ("Phone_ID");


--
-- PostgreSQL database dump complete
--

