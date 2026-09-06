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
-- Name: film; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film (
    "Film_ID" integer NOT NULL,
    "Title" text,
    "Studio" text,
    "Director" text,
    "Gross_in_dollar" integer
);


ALTER TABLE public.film OWNER TO postgres;

--
-- Name: film_market_estimation; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_market_estimation (
    "Estimation_ID" integer NOT NULL,
    "Low_Estimate" real,
    "High_Estimate" real,
    "Film_ID" integer,
    "Type" text,
    "Market_ID" integer,
    "Year" integer
);


ALTER TABLE public.film_market_estimation OWNER TO postgres;

--
-- Name: market; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.market (
    "Market_ID" integer NOT NULL,
    "Country" text,
    "Number_cities" integer
);


ALTER TABLE public.market OWNER TO postgres;

--
-- Data for Name: film; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film ("Film_ID", "Title", "Studio", "Director", "Gross_in_dollar") FROM stdin;
1	ET the Extra-Terrestrial	Universal	Steven Spielberg	435110554
2	Tootsie	Columbia	Sydney Pollack	177200000
3	An Officer and a Gentleman	Paramount / Lorimar	Taylor Hackford	129795554
4	Rocky III	United Artists	Sylvester Stallone	125049125
5	Porky's	20th Century Fox	Bob Clark	109492484
6	Star Trek II: The Wrath of Khan	Paramount	Nicholas Meyer	79912963
7	48 Hrs	Paramount	Walter Hill	78868508
8	Poltergeist	MGM	Tobe Hooper	76606280
9	The Best Little Whorehouse in Texas	Universal / RKO	Colin Higgins	69701637
10	Annie	Columbia / Rastar	John Huston	57059003
11	The Verdict	20th Century Fox	Sidney Lumet	53977250
12	Gandhi	Columbia	Richard Attenborough	52767889
13	First Blood	Orion / Carolco	Ted Kotcheff	47212904
\.


--
-- Data for Name: film_market_estimation; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film_market_estimation ("Estimation_ID", "Low_Estimate", "High_Estimate", "Film_ID", "Type", "Market_ID", "Year") FROM stdin;
1	80000	80400	1	Mass suicide murder	1	1945
2	8000	8000	2	Mass suicide	2	1944
3	3000	80400	3	Mass human sacrifice	3	1487
4	960	960	4	Mass suicide	2	1973
5	913	913	4	Mass suicide murder	1	1978
6	300	1000	4	Mass suicide	1	2000
7	53	53	4	Mass suicide	1	1994
8	39	39	1	Mass suicide	2	1997
9	16	16	1	Mass suicide	3	1995
\.


--
-- Data for Name: market; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.market ("Market_ID", "Country", "Number_cities") FROM stdin;
1	Japan	209
2	China	540
3	USA	700
4	Russia	231
5	France	212
6	Poland	453
\.


--
-- Name: film_market_estimation film_market_estimation_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_market_estimation
    ADD CONSTRAINT film_market_estimation_pkey PRIMARY KEY ("Estimation_ID");


--
-- Name: film film_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film
    ADD CONSTRAINT film_pkey PRIMARY KEY ("Film_ID");


--
-- Name: market market_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.market
    ADD CONSTRAINT market_pkey PRIMARY KEY ("Market_ID");


--
-- PostgreSQL database dump complete
--

