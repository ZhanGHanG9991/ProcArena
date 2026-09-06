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
-- Name: Restaurant; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Restaurant" (
    "ResID" integer NOT NULL,
    "ResName" text,
    "Address" text,
    "Rating" integer
);


ALTER TABLE public."Restaurant" OWNER TO postgres;

--
-- Name: Restaurant_Type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Restaurant_Type" (
    "ResTypeID" integer NOT NULL,
    "ResTypeName" text,
    "ResTypeDescription" text
);


ALTER TABLE public."Restaurant_Type" OWNER TO postgres;

--
-- Name: Student; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Student" (
    "StuID" integer NOT NULL,
    "LName" text,
    "Fname" text,
    "Age" integer,
    "Sex" text,
    "Major" integer,
    "Advisor" integer,
    city_code text
);


ALTER TABLE public."Student" OWNER TO postgres;

--
-- Name: Type_Of_Restaurant; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Type_Of_Restaurant" (
    "ResID" integer,
    "ResTypeID" integer
);


ALTER TABLE public."Type_Of_Restaurant" OWNER TO postgres;

--
-- Name: Visits_Restaurant; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Visits_Restaurant" (
    "StuID" integer,
    "ResID" integer,
    "Time" timestamp without time zone,
    "Spent" real
);


ALTER TABLE public."Visits_Restaurant" OWNER TO postgres;

--
-- Data for Name: Restaurant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Restaurant" ("ResID", "ResName", "Address", "Rating") FROM stdin;
1	Subway	3233 St Paul St, Baltimore, MD 21218	3
2	Honeygrow	3212 St Paul St, Baltimore, MD 21218	4
\.


--
-- Data for Name: Restaurant_Type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Restaurant_Type" ("ResTypeID", "ResTypeName", "ResTypeDescription") FROM stdin;
1	Sandwich	Simplest there is.
2	Stir-fry	Classic Chinese cooking.
\.


--
-- Data for Name: Student; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Student" ("StuID", "LName", "Fname", "Age", "Sex", "Major", "Advisor", city_code) FROM stdin;
1001	Smith	Linda	18	F	600	1121	BAL
1002	Kim	Tracy	19	F	600	7712	HKG
1003	Jones	Shiela	21	F	600	7792	WAS
1004	Kumar	Dinesh	20	M	600	8423	CHI
1005	Gompers	Paul	26	M	600	1121	YYZ
1006	Schultz	Andy	18	M	600	1148	BAL
1007	Apap	Lisa	18	F	600	8918	PIT
1008	Nelson	Jandy	20	F	600	9172	BAL
1009	Tai	Eric	19	M	600	2192	YYZ
1010	Lee	Derek	17	M	600	2192	HOU
1011	Adams	David	22	M	600	1148	PHL
1012	Davis	Steven	20	M	600	7723	PIT
1014	Norris	Charles	18	M	600	8741	DAL
1015	Lee	Susan	16	F	600	8721	HKG
1016	Schwartz	Mark	17	M	600	2192	DET
1017	Wilson	Bruce	27	M	600	1148	LON
1018	Leighton	Michael	20	M	600	1121	PIT
1019	Pang	Arthur	18	M	600	2192	WAS
1020	Thornton	Ian	22	M	520	7271	NYC
1021	Andreou	George	19	M	520	8722	NYC
1022	Woods	Michael	17	M	540	8722	PHL
1023	Shieber	David	20	M	520	8722	NYC
1024	Prater	Stacy	18	F	540	7271	BAL
1025	Goldman	Mark	18	M	520	7134	PIT
1026	Pang	Eric	19	M	520	7134	HKG
1027	Brody	Paul	18	M	520	8723	LOS
1028	Rugh	Eric	20	M	550	2311	ROC
1029	Han	Jun	17	M	100	2311	PEK
1030	Cheng	Lisa	21	F	550	2311	SFO
1031	Smith	Sarah	20	F	550	8772	PHL
1032	Brown	Eric	20	M	550	8772	ATL
1033	Simms	William	18	M	550	8772	NAR
1034	Epp	Eric	18	M	50	5718	BOS
1035	Schmidt	Sarah	26	F	50	5718	WAS
\.


--
-- Data for Name: Type_Of_Restaurant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Type_Of_Restaurant" ("ResID", "ResTypeID") FROM stdin;
1	1
2	2
\.


--
-- Data for Name: Visits_Restaurant; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Visits_Restaurant" ("StuID", "ResID", "Time", "Spent") FROM stdin;
1001	1	2017-10-09 18:15:00	6.53
1032	2	2017-10-08 13:00:30	13.2
\.


--
-- Name: Restaurant_Type Restaurant_Type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Restaurant_Type"
    ADD CONSTRAINT "Restaurant_Type_pkey" PRIMARY KEY ("ResTypeID");


--
-- Name: Restaurant Restaurant_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Restaurant"
    ADD CONSTRAINT "Restaurant_pkey" PRIMARY KEY ("ResID");


--
-- Name: Student Student_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Student"
    ADD CONSTRAINT "Student_pkey" PRIMARY KEY ("StuID");


--
-- PostgreSQL database dump complete
--

