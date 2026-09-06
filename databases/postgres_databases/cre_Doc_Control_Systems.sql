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
-- Name: Addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Addresses" (
    address_id integer NOT NULL,
    address_details text
);


ALTER TABLE public."Addresses" OWNER TO postgres;

--
-- Name: Circulation_History; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Circulation_History" (
    document_id integer NOT NULL,
    draft_number integer NOT NULL,
    copy_number integer NOT NULL,
    employee_id integer NOT NULL
);


ALTER TABLE public."Circulation_History" OWNER TO postgres;

--
-- Name: Document_Drafts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Document_Drafts" (
    document_id integer NOT NULL,
    draft_number integer NOT NULL,
    draft_details text
);


ALTER TABLE public."Document_Drafts" OWNER TO postgres;

--
-- Name: Documents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents" (
    document_id integer NOT NULL,
    document_status_code text,
    document_type_code text,
    shipping_agent_code text,
    receipt_integer text,
    receipt_number text,
    other_details text
);


ALTER TABLE public."Documents" OWNER TO postgres;

--
-- Name: Documents_Mailed; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Documents_Mailed" (
    document_id integer NOT NULL,
    mailed_to_address_id integer NOT NULL,
    mailing_integer text
);


ALTER TABLE public."Documents_Mailed" OWNER TO postgres;

--
-- Name: Draft_Copies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Draft_Copies" (
    document_id integer NOT NULL,
    draft_number integer NOT NULL,
    copy_number integer NOT NULL
);


ALTER TABLE public."Draft_Copies" OWNER TO postgres;

--
-- Name: Employees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Employees" (
    employee_id integer NOT NULL,
    role_code text,
    employee_name text,
    other_details text
);


ALTER TABLE public."Employees" OWNER TO postgres;

--
-- Name: Ref_Document_Status; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Document_Status" (
    document_status_code text NOT NULL,
    document_status_description text
);


ALTER TABLE public."Ref_Document_Status" OWNER TO postgres;

--
-- Name: Ref_Document_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Document_Types" (
    document_type_code text NOT NULL,
    document_type_description text
);


ALTER TABLE public."Ref_Document_Types" OWNER TO postgres;

--
-- Name: Ref_Shipping_Agents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Shipping_Agents" (
    shipping_agent_code text NOT NULL,
    shipping_agent_name text,
    shipping_agent_description text
);


ALTER TABLE public."Ref_Shipping_Agents" OWNER TO postgres;

--
-- Name: Roles; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Roles" (
    role_code text NOT NULL,
    role_description text
);


ALTER TABLE public."Roles" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" (address_id, address_details) FROM stdin;
0	IT
1	MX
2	DE
3	ES
4	ES
5	IE
6	US
7	PT
8	IE
9	MX
\.


--
-- Data for Name: Circulation_History; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Circulation_History" (document_id, draft_number, copy_number, employee_id) FROM stdin;
20	17	15	8
1	2	5	1
2	1	4	2
10	20	10	2
\.


--
-- Data for Name: Document_Drafts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Document_Drafts" (document_id, draft_number, draft_details) FROM stdin;
1	0	e
1	2	k
2	1	v
2	8	v
4	9	r
7	10	m
10	20	k
12	11	b
12	12	r
13	4	w
13	16	p
14	14	x
17	19	a
20	17	l
23	9	r
\.


--
-- Data for Name: Documents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents" (document_id, document_status_code, document_type_code, shipping_agent_code, receipt_integer, receipt_number, other_details) FROM stdin;
1	working	CD	UP	2008-04-21 20:42:25	19	z
2	done	Paper	US	1974-05-08 00:00:46	34	h
3	done	Paper	UP	2014-12-25 17:22:44	93	h
4	done	Paper	US	1973-11-05 21:48:53	80	q
7	working	CD	SH	1982-09-27 14:52:15	61	w
10	overdue	Paper	UP	1976-09-15 19:24:17	8	m
12	overdue	Hard Drive	US	1996-05-31 06:51:58	69	n
13	working	CD	UP	2015-04-03 09:36:19	79	y
14	working	CD	FE	2017-07-02 17:39:09	117	u
15	overdue	CD	UP	1986-12-14 14:18:59	37	r
17	done	Paper	FE	1983-09-26 09:32:56	55	p
20	working	Paper	UP	1996-07-27 03:30:40	189	x
23	working	Hard Drive	FE	1999-04-17 14:19:32	124	b
24	working	Hard Drive	FE	2005-09-30 00:10:02	114	j
25	overdue	Hard Drive	AL	1985-11-05 17:59:34	83	u
\.


--
-- Data for Name: Documents_Mailed; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Documents_Mailed" (document_id, mailed_to_address_id, mailing_integer) FROM stdin;
2	8	1977-04-01 17:03:50
4	3	1992-11-07 15:03:41
4	9	1973-02-21 10:17:01
7	5	1979-09-21 10:30:52
10	3	1993-05-24 22:13:48
12	0	1999-05-22 23:21:07
12	7	2007-01-01 22:32:11
12	8	2007-03-20 05:22:01
13	4	1991-05-27 14:17:37
14	5	1986-05-16 06:25:33
20	2	2010-11-04 04:00:16
20	7	1982-01-14 05:50:54
23	8	1971-11-03 12:32:14
24	0	2013-01-27 03:29:31
\.


--
-- Data for Name: Draft_Copies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Draft_Copies" (document_id, draft_number, copy_number) FROM stdin;
2	8	5
4	9	6
23	9	15
10	20	10
2	1	4
1	2	5
20	17	15
12	12	10
\.


--
-- Data for Name: Employees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Employees" (employee_id, role_code, employee_name, other_details) FROM stdin;
1	ED	Koby	h
2	ED	Kenyon	f
3	PR	Haley	b
5	PT	Clemens	b
7	PT	Jordyn	v
8	MG	Erling	u
\.


--
-- Data for Name: Ref_Document_Status; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Document_Status" (document_status_code, document_status_description) FROM stdin;
working	currently working on
done	mailed
overdue	mailed late
\.


--
-- Data for Name: Ref_Document_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Document_Types" (document_type_code, document_type_description) FROM stdin;
CD	b
Paper	u
Hard Drive	f
\.


--
-- Data for Name: Ref_Shipping_Agents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Shipping_Agents" (shipping_agent_code, shipping_agent_name, shipping_agent_description) FROM stdin;
UP	UPS	g
US	USPS	q
AL	Airline	w
FE	Fedex	k
SH	Ship	t
\.


--
-- Data for Name: Roles; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Roles" (role_code, role_description) FROM stdin;
ED	Editor
PT	Photo
MG	Manager
PR	Proof Manager
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY (address_id);


--
-- Name: Circulation_History Circulation_History_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Circulation_History"
    ADD CONSTRAINT "Circulation_History_pkey" PRIMARY KEY (document_id, draft_number, copy_number, employee_id);


--
-- Name: Document_Drafts Document_Drafts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Document_Drafts"
    ADD CONSTRAINT "Document_Drafts_pkey" PRIMARY KEY (document_id, draft_number);


--
-- Name: Documents_Mailed Documents_Mailed_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents_Mailed"
    ADD CONSTRAINT "Documents_Mailed_pkey" PRIMARY KEY (document_id, mailed_to_address_id);


--
-- Name: Documents Documents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Documents"
    ADD CONSTRAINT "Documents_pkey" PRIMARY KEY (document_id);


--
-- Name: Draft_Copies Draft_Copies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Draft_Copies"
    ADD CONSTRAINT "Draft_Copies_pkey" PRIMARY KEY (document_id, draft_number, copy_number);


--
-- Name: Employees Employees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Employees"
    ADD CONSTRAINT "Employees_pkey" PRIMARY KEY (employee_id);


--
-- Name: Ref_Document_Status Ref_Document_Status_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Document_Status"
    ADD CONSTRAINT "Ref_Document_Status_pkey" PRIMARY KEY (document_status_code);


--
-- Name: Ref_Document_Types Ref_Document_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Document_Types"
    ADD CONSTRAINT "Ref_Document_Types_pkey" PRIMARY KEY (document_type_code);


--
-- Name: Ref_Shipping_Agents Ref_Shipping_Agents_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Shipping_Agents"
    ADD CONSTRAINT "Ref_Shipping_Agents_pkey" PRIMARY KEY (shipping_agent_code);


--
-- Name: Roles Roles_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Roles"
    ADD CONSTRAINT "Roles_pkey" PRIMARY KEY (role_code);


--
-- PostgreSQL database dump complete
--

