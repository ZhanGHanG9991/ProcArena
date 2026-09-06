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
-- Name: Claim_Headers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Claim_Headers" (
    "Claim_Header_ID" integer NOT NULL,
    "Claim_Status_Code" text,
    "Claim_Type_Code" text,
    "Policy_ID" integer,
    "integer_of_Claim" text,
    "integer_of_Settlement" text,
    "Amount_Claimed" numeric(20,4),
    "Amount_Piad" numeric(20,4)
);


ALTER TABLE public."Claim_Headers" OWNER TO postgres;

--
-- Name: Claims_Documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Claims_Documents" (
    "Claim_ID" integer NOT NULL,
    "Document_Type_Code" text NOT NULL,
    "Created_by_Staff_ID" integer,
    "Created_integer" integer
);


ALTER TABLE public."Claims_Documents" OWNER TO postgres;

--
-- Name: Claims_Processing; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Claims_Processing" (
    "Claim_Processing_ID" integer NOT NULL,
    "Claim_ID" integer,
    "Claim_Outcome_Code" text,
    "Claim_Stage_ID" integer,
    "Staff_ID" integer
);


ALTER TABLE public."Claims_Processing" OWNER TO postgres;

--
-- Name: Claims_Processing_Stages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Claims_Processing_Stages" (
    "Claim_Stage_ID" integer NOT NULL,
    "Next_Claim_Stage_ID" integer,
    "Claim_Status_Name" text,
    "Claim_Status_Description" text
);


ALTER TABLE public."Claims_Processing_Stages" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    "Customer_ID" integer NOT NULL,
    "Customer_Details" text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Policies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Policies" (
    "Policy_ID" integer NOT NULL,
    "Customer_ID" integer,
    "Policy_Type_Code" text,
    "Start_integer" text,
    "End_integer" text
);


ALTER TABLE public."Policies" OWNER TO postgres;

--
-- Name: Staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Staff" (
    "Staff_ID" integer NOT NULL,
    "Staff_Details" text
);


ALTER TABLE public."Staff" OWNER TO postgres;

--
-- Data for Name: Claim_Headers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Claim_Headers" ("Claim_Header_ID", "Claim_Status_Code", "Claim_Type_Code", "Policy_ID", "integer_of_Claim", "integer_of_Settlement", "Amount_Claimed", "Amount_Piad") FROM stdin;
15	Settled	Handphone Subsidy	518	2016-05-31 06:07:11	2018-02-23 03:46:38	349.1500	582.0300
24	Disputed	Child Birth	518	2016-12-30 21:43:21	2017-10-08 21:43:14	318.1600	309.2000
27	Disputed	Overtime Meal Subsidy	518	2017-05-01 13:34:43	2017-11-16 04:06:05	362.7100	132.9700
28	Disputed	Child Birth	287	2016-10-01 00:40:00	2017-10-20 02:24:21	789.1900	113.8600
34	Disputed	Handphone Subsidy	518	2016-04-10 01:36:18	2017-10-17 07:02:17	270.4900	643.8200
39	In Progress	Handphone Subsidy	518	2016-09-17 05:05:07	2018-01-07 05:28:53	616.1200	773.5000
45	In Progress	Handphone Subsidy	507	2016-06-12 23:04:58	2018-01-16 06:35:15	676.8100	289.0900
56	In Progress	Handphone Subsidy	626	2016-04-09 03:04:29	2017-11-21 09:06:04	818.1500	826.0000
62	Disputed	Child Birth	626	2017-07-05 02:54:30	2018-03-08 13:00:23	182.7900	558.7000
69	In Progress	Overtime Meal Subsidy	626	2016-12-17 08:28:16	2017-12-20 09:58:14	867.5700	133.7200
72	Disputed	Overtime Meal Subsidy	626	2017-07-09 17:06:09	2017-12-06 15:01:14	672.0600	227.8400
73	Settled	Overtime Meal Subsidy	626	2016-11-15 13:12:02	2018-01-21 05:51:01	228.4500	794.6300
81	In Progress	Overtime Meal Subsidy	628	2016-09-26 04:03:48	2017-12-20 19:06:12	783.4200	779.5900
82	Settled	Overtime Meal Subsidy	125	2016-09-29 02:42:22	2017-12-06 17:10:03	756.2700	612.7400
90	Settled	Child Birth	125	2016-09-28 18:53:22	2017-10-17 22:03:17	425.9800	536.9900
\.


--
-- Data for Name: Claims_Documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Claims_Documents" ("Claim_ID", "Document_Type_Code", "Created_by_Staff_ID", "Created_integer") FROM stdin;
24	Document	718	8
27	Document	986	6
27	Medical	427	8
39	Document	803	2
45	Medical	687	9
62	Document	673	3
62	Medical	771	3
62	Photo	771	6
69	Document	718	1
73	Document	986	2
73	Medical	771	9
81	Photo	589	7
82	Medical	803	9
90	Photo	735	1
\.


--
-- Data for Name: Claims_Processing; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Claims_Processing" ("Claim_Processing_ID", "Claim_ID", "Claim_Outcome_Code", "Claim_Stage_ID", "Staff_ID") FROM stdin;
118	28	In progress	1	771
145	62	In progress	1	589
213	27	In progress	1	589
221	45	Disputed	1	427
242	15	In progress	3	673
243	15	Settled	1	687
309	34	Disputed	3	771
342	15	In progress	3	673
480	45	In progress	1	822
659	62	Settled	3	510
686	27	Settled	1	718
720	24	In progress	1	822
818	90	Disputed	3	986
833	81	Disputed	3	822
898	24	In progress	1	718
\.


--
-- Data for Name: Claims_Processing_Stages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Claims_Processing_Stages" ("Claim_Stage_ID", "Next_Claim_Stage_ID", "Claim_Status_Name", "Claim_Status_Description") FROM stdin;
1	1	Open	Open a new claim
3	1	Close	Close a claim
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" ("Customer_ID", "Customer_Details") FROM stdin;
252	America Jaskolski
263	Ellsworth Paucek
334	Mrs. Hanna Willms
380	Dr. Diana Rath
430	Selena Gerhold
435	Lauriane Ferry PhD
520	Sydnie Friesen
588	Dayana Robel
593	Mr. Edwardo Blanda I
799	Augustine Kerluke
808	Buddy Marquardt
810	Mr. Randal Lynch III
857	Mrs. Liza Heller V
858	Mrs. Lilly Graham III
994	Miss Felicita Reichel
\.


--
-- Data for Name: Policies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Policies" ("Policy_ID", "Customer_ID", "Policy_Type_Code", "Start_integer", "End_integer") FROM stdin;
125	808	Deputy	2018-02-10 08:56:30	2018-03-18 09:17:26
151	380	Jurisdiction	2017-12-20 06:02:31	2017-09-16 22:04:13
287	334	Jurisdiction	2017-03-16 18:16:52	2017-11-24 06:36:51
299	857	Uniformed	2018-03-13 12:30:19	2018-01-22 05:24:10
507	858	Uniformed	2017-03-19 03:11:19	2017-11-01 00:41:27
518	808	Uniformed	2016-05-11 14:56:17	2018-03-15 05:02:00
626	435	Uniformed	2016-05-14 19:09:36	2018-01-18 06:17:36
628	430	Deputy	2018-09-19 17:22:07	2018-01-01 23:58:06
703	380	Deputy	2016-06-04 00:10:01	2018-01-19 22:45:33
708	252	Normal	2018-07-21 10:36:53	2018-03-07 13:52:47
768	588	Uniformed	2017-01-01 01:48:08	2017-09-30 03:16:49
773	334	Uniformed	2017-02-11 01:53:11	2018-01-15 03:23:05
780	435	Uniformed	2016-08-02 01:46:25	2018-03-03 18:36:22
801	380	Uniformed	2018-09-05 22:15:23	2018-03-17 10:16:59
936	994	Jurisdiction	2016-07-23 04:08:35	2017-10-07 08:29:25
\.


--
-- Data for Name: Staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Staff" ("Staff_ID", "Staff_Details") FROM stdin;
406	Clifton
427	Cathryn
510	Kaci
589	Margaretta
634	Maryse
673	Roman
687	Eladio
718	Vernie
735	Evans
771	Bo
803	Zachery
822	Julius
833	Allen
986	Alexander
987	Gideon
\.


--
-- Name: Claim_Headers Claim_Headers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Claim_Headers"
    ADD CONSTRAINT "Claim_Headers_pkey" PRIMARY KEY ("Claim_Header_ID");


--
-- Name: Claims_Documents Claims_Documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Claims_Documents"
    ADD CONSTRAINT "Claims_Documents_pkey" PRIMARY KEY ("Claim_ID", "Document_Type_Code");


--
-- Name: Claims_Processing_Stages Claims_Processing_Stages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Claims_Processing_Stages"
    ADD CONSTRAINT "Claims_Processing_Stages_pkey" PRIMARY KEY ("Claim_Stage_ID");


--
-- Name: Claims_Processing Claims_Processing_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Claims_Processing"
    ADD CONSTRAINT "Claims_Processing_pkey" PRIMARY KEY ("Claim_Processing_ID");


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY ("Customer_ID");


--
-- Name: Policies Policies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Policies"
    ADD CONSTRAINT "Policies_pkey" PRIMARY KEY ("Policy_ID");


--
-- Name: Staff Staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Staff"
    ADD CONSTRAINT "Staff_pkey" PRIMARY KEY ("Staff_ID");


--
-- PostgreSQL database dump complete
--

