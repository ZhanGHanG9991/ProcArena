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
-- Name: School; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."School" (
    "School_id" text NOT NULL,
    "School_name" text,
    "Location" text,
    "Mascot" text,
    "Enrollment" integer,
    "IHSAA_Class" text,
    "IHSAA_Football_Class" text,
    "County" text
);


ALTER TABLE public."School" OWNER TO postgres;

--
-- Name: budget; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.budget (
    "School_id" integer NOT NULL,
    "Year" integer NOT NULL,
    "Budgeted" integer,
    total_budget_percent_budgeted real,
    "Invested" integer,
    total_budget_percent_invested real,
    "Budget_invested_percent" text
);


ALTER TABLE public.budget OWNER TO postgres;

--
-- Name: endowment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.endowment (
    endowment_id integer NOT NULL,
    "School_id" integer,
    donator_name text,
    amount real
);


ALTER TABLE public.endowment OWNER TO postgres;

--
-- Data for Name: School; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."School" ("School_id", "School_name", "Location", "Mascot", "Enrollment", "IHSAA_Class", "IHSAA_Football_Class", "County") FROM stdin;
1	Bremen	Bremen	Lions	495	AA	AA	50 Marshall
2	Culver Community	Culver	Cavaliers	287	A	A	50 Marshall
3	Glenn	Walkerton	Falcons	605	AAA	AAA	71 St. Joseph
4	Jimtown	Elkhart	Jimmies	601	AAA	AAA	20 Elkhart
5	Knox Community	Knox	Redskins	620	AAA	AAA	75 Starke
6	LaVille	Lakeville	Lancers	379	AA	A	71 St. Joseph
7	New Prairie 1	New Carlisle	Cougars	852	AAA	AAAA	46 LaPorte 71 St. Joseph
8	Triton	Bourbon	Trojans	316	A	A	50 Marshall
\.


--
-- Data for Name: budget; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.budget ("School_id", "Year", "Budgeted", total_budget_percent_budgeted, "Invested", total_budget_percent_invested, "Budget_invested_percent") FROM stdin;
2	1999	4979	2	2134	2	42.9
2	2000	3666	2	5840	2	159.3
2	2001	6803	2	8335	2	122.5
3	2002	6803	2	8335	2	146.9
1	2003	119527	2.4	85249	2.2	71.3
4	2004	74849	2	95542	2.2	127.6
5	2005	61283	1.3	140102	2.7	228.8
5	2006	113531	2	146102	2.7	228.6
\.


--
-- Data for Name: endowment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.endowment (endowment_id, "School_id", donator_name, amount) FROM stdin;
1	1	Monte Plata	9.51
2	2	San José de Ocoa	9.83
3	3	Distrito Nacional	9.55
4	3	Valverde	9.73
5	3	San Cristóbal	9.05
6	4	Santo Domingo Este	8.99
7	4	Santiago	8.85
8	5	Duarte	8.53
9	6	Com. Dom. En Estados Unidos	8.43
10	7	La Vega	8.82
11	8	Peravia	8.33
\.


--
-- Name: School School_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."School"
    ADD CONSTRAINT "School_pkey" PRIMARY KEY ("School_id");


--
-- Name: budget budget_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.budget
    ADD CONSTRAINT budget_pkey PRIMARY KEY ("School_id", "Year");


--
-- Name: endowment endowment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.endowment
    ADD CONSTRAINT endowment_pkey PRIMARY KEY (endowment_id);


--
-- PostgreSQL database dump complete
--

