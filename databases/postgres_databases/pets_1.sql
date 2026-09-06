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
-- Name: Has_Pet; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Has_Pet" (
    "StuID" integer,
    "PetID" integer
);


ALTER TABLE public."Has_Pet" OWNER TO postgres;

--
-- Name: Pets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Pets" (
    "PetID" integer NOT NULL,
    "PetType" text,
    pet_age integer,
    weight real
);


ALTER TABLE public."Pets" OWNER TO postgres;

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
-- Data for Name: Has_Pet; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Has_Pet" ("StuID", "PetID") FROM stdin;
1001	2001
1002	2002
1002	2003
\.


--
-- Data for Name: Pets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Pets" ("PetID", "PetType", pet_age, weight) FROM stdin;
2001	cat	3	12
2002	dog	2	13.4
2003	dog	1	9.3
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
-- Name: Pets Pets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Pets"
    ADD CONSTRAINT "Pets_pkey" PRIMARY KEY ("PetID");


--
-- Name: Student Student_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Student"
    ADD CONSTRAINT "Student_pkey" PRIMARY KEY ("StuID");


--
-- PostgreSQL database dump complete
--

