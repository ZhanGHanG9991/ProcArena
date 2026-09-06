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
-- Name: Available_Policies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Available_Policies" (
    "Policy_ID" integer NOT NULL,
    policy_type_code text,
    "Customer_Phone" text
);


ALTER TABLE public."Available_Policies" OWNER TO postgres;

--
-- Name: Claims; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Claims" (
    "Claim_ID" integer NOT NULL,
    "FNOL_ID" integer,
    "Effective_integer" text
);


ALTER TABLE public."Claims" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    "Customer_ID" integer NOT NULL,
    "Customer_name" text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Customers_Policies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers_Policies" (
    "Customer_ID" integer NOT NULL,
    "Policy_ID" integer NOT NULL,
    "integer_Opened" text,
    "integer_Closed" text
);


ALTER TABLE public."Customers_Policies" OWNER TO postgres;

--
-- Name: First_Notification_of_Loss; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."First_Notification_of_Loss" (
    "FNOL_ID" integer NOT NULL,
    "Customer_ID" integer,
    "Policy_ID" integer,
    "Service_ID" integer
);


ALTER TABLE public."First_Notification_of_Loss" OWNER TO postgres;

--
-- Name: Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Services" (
    "Service_ID" integer NOT NULL,
    "Service_name" text
);


ALTER TABLE public."Services" OWNER TO postgres;

--
-- Name: Settlements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Settlements" (
    "Settlement_ID" integer NOT NULL,
    "Claim_ID" integer,
    "Effective_integer" text,
    "Settlement_Amount" real
);


ALTER TABLE public."Settlements" OWNER TO postgres;

--
-- Data for Name: Available_Policies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Available_Policies" ("Policy_ID", policy_type_code, "Customer_Phone") FROM stdin;
246	Life Insurance	+16(2)5838999222
257	Property Insurance	242.763.9214
300	Property Insurance	1-416-503-7735x94204
301	Property Insurance	(777)537-7792
346	Mortgage Insurance	1-446-940-9907x257
366	Mortgage Insurance	(379)862-8274x12620
472	Mortgage Insurance	+85(6)1302858396
583	Travel Insurance	1-797-927-3585x9321
586	Life Insurance	991.642.6485x822
630	Property Insurance	813.178.8211x557
636	Life Insurance	889-572-0609x552
751	Life Insurance	1-138-841-3073
879	Mortgage Insurance	1-381-132-0127x3801
927	Mortgage Insurance	00481937923
993	Property Insurance	405.090.8654x021
\.


--
-- Data for Name: Claims; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Claims" ("Claim_ID", "FNOL_ID", "Effective_integer") FROM stdin;
134	1722	1973-08-18
145	1611	2014-10-19
228	532	1975-05-07
309	2543	1982-05-03
311	4226	1992-02-09
360	4226	2006-06-10
428	4226	1992-01-05
604	4323	2009-02-11
641	4525	1985-03-24
717	4525	1996-11-29
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" ("Customer_ID", "Customer_name") FROM stdin;
194	America Jaskolski
214	Ellsworth Paucek
256	Mrs. Hanna Willms
562	Dr. Diana Rath
582	Selena Gerhold
641	Dayana Robel
682	Mr. Edwardo Blanda I
756	Mr. Randal Lynch III
805	Mrs. Liza Heller V
826	Mrs. Lilly Graham III
882	Miss Felicita Reichel
892	Sydnie Friesen
923	David Ross
956	Cai Zhang
996	Jay Chou
\.


--
-- Data for Name: Customers_Policies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers_Policies" ("Customer_ID", "Policy_ID", "integer_Opened", "integer_Closed") FROM stdin;
214	257	2016-11-19	2018-03-04
214	301	2016-04-12	2018-02-07
256	583	2016-07-22	2018-02-20
562	346	2017-01-09	2018-03-08
562	583	2016-06-24	2018-02-22
582	586	2016-04-11	2018-03-17
641	366	2016-07-10	2018-02-24
641	472	2016-07-07	2018-03-10
682	583	2016-11-01	2018-03-03
826	630	2016-11-18	2018-02-13
892	927	2017-01-08	2018-02-25
996	366	2016-10-31	2018-03-19
996	879	2017-01-05	2018-02-20
996	993	2016-07-03	2018-03-20
\.


--
-- Data for Name: First_Notification_of_Loss; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."First_Notification_of_Loss" ("FNOL_ID", "Customer_ID", "Policy_ID", "Service_ID") FROM stdin;
532	214	257	6
1611	996	993	9
1722	996	879	6
2543	996	366	1
4226	892	927	1
4323	826	630	4
4525	582	586	1
\.


--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Services" ("Service_ID", "Service_name") FROM stdin;
1	New policy application
4	Close a policy
6	Change a policy
9	Upgrade a policy
\.


--
-- Data for Name: Settlements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Settlements" ("Settlement_ID", "Claim_ID", "Effective_integer", "Settlement_Amount") FROM stdin;
161	717	2009-11-20	6451.65
176	641	1971-06-29	1588.45
205	604	1978-09-09	9814.39
208	428	2003-12-28	8827.06
393	360	2006-04-19	8013.95
543	309	1972-03-02	2722.67
544	311	1973-10-27	9164.1
604	228	2014-12-09	2138.96
616	145	1995-04-02	3101.3
628	134	2001-07-02	1721.17
\.


--
-- Name: Available_Policies Available_Policies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Available_Policies"
    ADD CONSTRAINT "Available_Policies_pkey" PRIMARY KEY ("Policy_ID");


--
-- Name: Claims Claims_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Claims"
    ADD CONSTRAINT "Claims_pkey" PRIMARY KEY ("Claim_ID");


--
-- Name: Customers_Policies Customers_Policies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers_Policies"
    ADD CONSTRAINT "Customers_Policies_pkey" PRIMARY KEY ("Customer_ID", "Policy_ID");


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY ("Customer_ID");


--
-- Name: First_Notification_of_Loss First_Notification_of_Loss_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."First_Notification_of_Loss"
    ADD CONSTRAINT "First_Notification_of_Loss_pkey" PRIMARY KEY ("FNOL_ID");


--
-- Name: Services Services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Services"
    ADD CONSTRAINT "Services_pkey" PRIMARY KEY ("Service_ID");


--
-- Name: Settlements Settlements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Settlements"
    ADD CONSTRAINT "Settlements_pkey" PRIMARY KEY ("Settlement_ID");


--
-- PostgreSQL database dump complete
--

