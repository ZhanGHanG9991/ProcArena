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
-- Name: bank; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bank (
    "branch_ID" integer NOT NULL,
    bname text,
    no_of_customers integer,
    city text,
    state text
);


ALTER TABLE public.bank OWNER TO postgres;

--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    "cust_ID" text NOT NULL,
    cust_name text,
    acc_type text,
    acc_bal integer,
    no_of_loans integer,
    credit_score integer,
    "branch_ID" integer,
    state text
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: loan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loan (
    "loan_ID" text NOT NULL,
    loan_type text,
    "cust_ID" text,
    "branch_ID" text,
    amount integer
);


ALTER TABLE public.loan OWNER TO postgres;

--
-- Data for Name: bank; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bank ("branch_ID", bname, no_of_customers, city, state) FROM stdin;
1	morningside	203	New York City	New York
2	downtown	123	Salt Lake City	Utah
3	broadway	453	New York City	New York
4	high	367	Austin	Texas
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer ("cust_ID", cust_name, acc_type, acc_bal, no_of_loans, credit_score, "branch_ID", state) FROM stdin;
1	Mary	saving	2000	2	30	2	Utah
2	Jack	checking	1000	1	20	1	Texas
3	Owen	saving	800000	0	210	3	New York
\.


--
-- Data for Name: loan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loan ("loan_ID", loan_type, "cust_ID", "branch_ID", amount) FROM stdin;
1	Mortgages	1	1	2050
2	Auto	1	2	3000
3	Business	3	3	5000
\.


--
-- Name: bank bank_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bank
    ADD CONSTRAINT bank_pkey PRIMARY KEY ("branch_ID");


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY ("cust_ID");


--
-- Name: loan loan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loan
    ADD CONSTRAINT loan_pkey PRIMARY KEY ("loan_ID");


--
-- PostgreSQL database dump complete
--

