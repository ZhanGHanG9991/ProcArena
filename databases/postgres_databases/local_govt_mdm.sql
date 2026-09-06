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
-- Name: Benefits_Overpayments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Benefits_Overpayments" (
    council_tax_id integer NOT NULL,
    cmi_cross_ref_id integer
);


ALTER TABLE public."Benefits_Overpayments" OWNER TO postgres;

--
-- Name: Business_Rates; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Business_Rates" (
    business_rates_id integer NOT NULL,
    cmi_cross_ref_id integer
);


ALTER TABLE public."Business_Rates" OWNER TO postgres;

--
-- Name: CMI_Cross_References; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CMI_Cross_References" (
    cmi_cross_ref_id integer NOT NULL,
    master_customer_id integer,
    source_system_code text
);


ALTER TABLE public."CMI_Cross_References" OWNER TO postgres;

--
-- Name: Council_Tax; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Council_Tax" (
    council_tax_id integer NOT NULL,
    cmi_cross_ref_id integer
);


ALTER TABLE public."Council_Tax" OWNER TO postgres;

--
-- Name: Customer_Master_Index; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customer_Master_Index" (
    master_customer_id integer NOT NULL,
    cmi_details text
);


ALTER TABLE public."Customer_Master_Index" OWNER TO postgres;

--
-- Name: Electoral_Register; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Electoral_Register" (
    electoral_register_id integer NOT NULL,
    cmi_cross_ref_id integer
);


ALTER TABLE public."Electoral_Register" OWNER TO postgres;

--
-- Name: Parking_Fines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Parking_Fines" (
    council_tax_id integer NOT NULL,
    cmi_cross_ref_id integer
);


ALTER TABLE public."Parking_Fines" OWNER TO postgres;

--
-- Name: Rent_Arrears; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Rent_Arrears" (
    council_tax_id integer NOT NULL,
    cmi_cross_ref_id integer
);


ALTER TABLE public."Rent_Arrears" OWNER TO postgres;

--
-- Data for Name: Benefits_Overpayments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Benefits_Overpayments" (council_tax_id, cmi_cross_ref_id) FROM stdin;
3	65
6	41
7	83
8	48
\.


--
-- Data for Name: Business_Rates; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Business_Rates" (business_rates_id, cmi_cross_ref_id) FROM stdin;
2	99
5	49
8	95
\.


--
-- Data for Name: CMI_Cross_References; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CMI_Cross_References" (cmi_cross_ref_id, master_customer_id, source_system_code) FROM stdin;
2	4	Rent
4	5	Parking
8	1	Rent
41	5	Benefits
48	5	Benefits
49	1	Business
59	1	Rent
65	9	Benefits
75	5	Electoral
77	4	Electoral
81	9	Parking
83	3	Benefits
95	2	Business
99	9	Business
100	4	Rent
101	2	Tax
102	4	Tax
103	9	Tax
104	2	Tax
105	2	Tax
106	1	Tax
\.


--
-- Data for Name: Council_Tax; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Council_Tax" (council_tax_id, cmi_cross_ref_id) FROM stdin;
1	101
2	103
3	104
7	102
8	106
9	105
\.


--
-- Data for Name: Customer_Master_Index; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customer_Master_Index" (master_customer_id, cmi_details) FROM stdin;
1	Schmitt-Lang
2	Volkman, Mills and Ferry
3	Gusikowski PLC
4	Schmidt, Kertzmann and Lubowitz
5	Gottlieb, Becker and Wyman
6	Mayer-Hagenes
7	Streich-Morissette
8	Quigley-Paucek
9	Reynolds-McClure
\.


--
-- Data for Name: Electoral_Register; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Electoral_Register" (electoral_register_id, cmi_cross_ref_id) FROM stdin;
2	83
3	65
4	100
6	95
7	65
8	75
\.


--
-- Data for Name: Parking_Fines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Parking_Fines" (council_tax_id, cmi_cross_ref_id) FROM stdin;
9	4
10	81
\.


--
-- Data for Name: Rent_Arrears; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Rent_Arrears" (council_tax_id, cmi_cross_ref_id) FROM stdin;
1	100
2	8
6	59
7	2
\.


--
-- Name: Benefits_Overpayments Benefits_Overpayments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Benefits_Overpayments"
    ADD CONSTRAINT "Benefits_Overpayments_pkey" PRIMARY KEY (council_tax_id);


--
-- Name: Business_Rates Business_Rates_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Business_Rates"
    ADD CONSTRAINT "Business_Rates_pkey" PRIMARY KEY (business_rates_id);


--
-- Name: CMI_Cross_References CMI_Cross_References_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CMI_Cross_References"
    ADD CONSTRAINT "CMI_Cross_References_pkey" PRIMARY KEY (cmi_cross_ref_id);


--
-- Name: Council_Tax Council_Tax_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Council_Tax"
    ADD CONSTRAINT "Council_Tax_pkey" PRIMARY KEY (council_tax_id);


--
-- Name: Customer_Master_Index Customer_Master_Index_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customer_Master_Index"
    ADD CONSTRAINT "Customer_Master_Index_pkey" PRIMARY KEY (master_customer_id);


--
-- Name: Electoral_Register Electoral_Register_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Electoral_Register"
    ADD CONSTRAINT "Electoral_Register_pkey" PRIMARY KEY (electoral_register_id);


--
-- Name: Parking_Fines Parking_Fines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Parking_Fines"
    ADD CONSTRAINT "Parking_Fines_pkey" PRIMARY KEY (council_tax_id);


--
-- Name: Rent_Arrears Rent_Arrears_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Rent_Arrears"
    ADD CONSTRAINT "Rent_Arrears_pkey" PRIMARY KEY (council_tax_id);


--
-- PostgreSQL database dump complete
--

