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
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    "City_ID" integer NOT NULL,
    "City" text,
    "Hanzi" text,
    "Hanyu_Pinyin" text,
    "Regional_Population" integer,
    "GDP" real
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: hosting_city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hosting_city (
    "Year" integer NOT NULL,
    "Match_ID" integer,
    "Host_City" text
);


ALTER TABLE public.hosting_city OWNER TO postgres;

--
-- Name: match; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.match (
    "Match_ID" integer NOT NULL,
    "integer" text,
    "Venue" text,
    "Score" text,
    "Result" text,
    "Competition" text
);


ALTER TABLE public.match OWNER TO postgres;

--
-- Name: temperature; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.temperature (
    "City_ID" integer NOT NULL,
    "Jan" real,
    "Feb" real,
    "Mar" real,
    "Apr" real,
    "Jun" real,
    "Jul" real,
    "Aug" real,
    "Sep" real,
    "Oct" real,
    "Nov" real,
    "Dec" real
);


ALTER TABLE public.temperature OWNER TO postgres;

--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city ("City_ID", "City", "Hanzi", "Hanyu_Pinyin", "Regional_Population", "GDP") FROM stdin;
1	Shanghai	上海	Shànghǎi	23019148	1919.57
2	Nanjing ( Jiangsu )	南京	Nánjīng	8004680	614.55
3	Hangzhou ( Zhejiang )	杭州	Hángzhōu	8700400	701.18
4	Suzhou ( Jiangsu )	苏州/ 蘇州	Sūzhōu	10465994	1071.7
5	Ningbo ( Zhejiang )	宁波/ 寧波	Níngbō	7605689	601.05
6	Wuxi ( Jiangsu )	无锡/ 無錫	Wúxī	6372624	688.02
7	Nantong ( Jiangsu )	南通	Nántōng	7282835	408.02
8	Shaoxing ( Zhejiang )	绍兴/ 紹興	Shàoxīng	4912200	329.12
9	Changzhou ( Jiangsu )	常州	Chángzhōu	4591972	358.04
10	Jinhua ( Zhejiang )	金华/ 金華	Jīnhuá	4614100	244.77
11	Jiaxing ( Zhejiang )	嘉兴/ 嘉興	Jiāxīng	4501700	266.81
12	Taizhou ( Zhejiang )	台州	Tāizhōu	5968800	279.49
13	Yangzhou ( Jiangsu )	扬州/ 揚州	Yángzhōu	4459760	263.03
\.


--
-- Data for Name: hosting_city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hosting_city ("Year", "Match_ID", "Host_City") FROM stdin;
2008	1	1
2009	2	2
2010	3	2
2011	4	6
2012	5	12
2013	6	11
\.


--
-- Data for Name: match; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.match ("Match_ID", "integer", "Venue", "Score", "Result", "Competition") FROM stdin;
1	18 February 1992	Estadio Cuscatlán , San Salvador , El Salvador	1-0	2-0	Friendly match
2	19 July 1992	Estadio Rigoberto López , Managua , Nicaragua	3-0	5-0	1994 FIFA World Cup qualification
3	23 July 1992	Estadio Cuscatlán , San Salvador , El Salvador	1-0	5-1	1994 FIFA World Cup qualification
4	23 July 1992	Estadio Cuscatlán , San Salvador , El Salvador	3-0	5-1	1994 FIFA World Cup qualification
5	4 April 1993	Estadio Cuscatlán , San Salvador , El Salvador	1–0	2–1	1994 FIFA World Cup qualification
6	23 July 2000	Estadio Cuscatlán , San Salvador , El Salvador	2–1	7–1	2002 FIFA World Cup qualification
\.


--
-- Data for Name: temperature; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.temperature ("City_ID", "Jan", "Feb", "Mar", "Apr", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec") FROM stdin;
1	17.8	17.8	18.3	18.9	20	20.6	20.6	20.6	20	19.4	18.3
2	26.1	26.1	26.1	26.1	27.8	27.8	28.3	28.3	28.3	27.2	26.7
3	18.9	18.3	19.4	20	22.2	23.3	23.9	23.3	22.8	21.7	20
4	26.7	27.2	27.8	28.3	30.6	31.1	31.7	31.7	30.6	28.9	27.8
6	17.2	17.2	18.3	18.9	20.6	21.7	21.7	21.1	20.6	20	18.3
10	26.7	27.2	27.8	27.8	30	30.6	31.1	31.1	30.6	28.9	27.8
7	18.3	18.9	19.4	20.6	22.8	23.3	23.3	23.3	22.8	21.7	20
11	25.6	26.6	26.6	26.1	28.3	28.9	29.4	29.4	28.9	27.2	26.1
\.


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY ("City_ID");


--
-- Name: hosting_city hosting_city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.hosting_city
    ADD CONSTRAINT hosting_city_pkey PRIMARY KEY ("Year");


--
-- Name: match match_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.match
    ADD CONSTRAINT match_pkey PRIMARY KEY ("Match_ID");


--
-- Name: temperature temperature_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.temperature
    ADD CONSTRAINT temperature_pkey PRIMARY KEY ("City_ID");


--
-- PostgreSQL database dump complete
--

