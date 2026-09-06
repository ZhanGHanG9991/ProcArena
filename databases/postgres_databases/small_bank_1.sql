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
-- Name: ACCOUNTS; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."ACCOUNTS" (
    custid integer NOT NULL,
    name text
);


ALTER TABLE public."ACCOUNTS" OWNER TO postgres;

--
-- Name: CHECKING; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."CHECKING" (
    custid integer NOT NULL,
    balance real
);


ALTER TABLE public."CHECKING" OWNER TO postgres;

--
-- Name: SAVINGS; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."SAVINGS" (
    custid integer NOT NULL,
    balance real
);


ALTER TABLE public."SAVINGS" OWNER TO postgres;

--
-- Data for Name: ACCOUNTS; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."ACCOUNTS" (custid, name) FROM stdin;
1	Brown
2	Wang
3	O'mahony
4	Weeks
5	Granger
6	Porter
7	Wesley
\.


--
-- Data for Name: CHECKING; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."CHECKING" (custid, balance) FROM stdin;
1	10000
2	2000
3	3000
4	7000
5	10000
6	77
7	7
\.


--
-- Data for Name: SAVINGS; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."SAVINGS" (custid, balance) FROM stdin;
1	200000
2	1e+09
3	230000
4	60
5	80000
6	240
\.


--
-- Name: ACCOUNTS ACCOUNTS_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."ACCOUNTS"
    ADD CONSTRAINT "ACCOUNTS_pkey" PRIMARY KEY (custid);


--
-- Name: CHECKING CHECKING_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."CHECKING"
    ADD CONSTRAINT "CHECKING_pkey" PRIMARY KEY (custid);


--
-- Name: SAVINGS SAVINGS_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."SAVINGS"
    ADD CONSTRAINT "SAVINGS_pkey" PRIMARY KEY (custid);


--
-- PostgreSQL database dump complete
--

