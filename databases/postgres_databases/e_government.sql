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
    line_1_number_building text,
    town_city text,
    zip_postcode text,
    state_province_county text,
    country text
);


ALTER TABLE public."Addresses" OWNER TO postgres;

--
-- Name: Forms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Forms" (
    form_id integer NOT NULL,
    form_type_code text,
    service_id integer,
    form_number text,
    form_name text,
    form_description text
);


ALTER TABLE public."Forms" OWNER TO postgres;

--
-- Name: Individuals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Individuals" (
    individual_id integer NOT NULL,
    individual_first_name text,
    individual_middle_name text,
    inidividual_phone text,
    individual_email text,
    individual_address text,
    individual_last_name text
);


ALTER TABLE public."Individuals" OWNER TO postgres;

--
-- Name: Organization_Contact_Individuals; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Organization_Contact_Individuals" (
    individual_id integer NOT NULL,
    organization_id integer NOT NULL,
    integer_contact_from text,
    integer_contact_to text
);


ALTER TABLE public."Organization_Contact_Individuals" OWNER TO postgres;

--
-- Name: Organizations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Organizations" (
    organization_id integer NOT NULL,
    integer_formed text,
    organization_name text,
    uk_vat_number text
);


ALTER TABLE public."Organizations" OWNER TO postgres;

--
-- Name: Parties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Parties" (
    party_id integer NOT NULL,
    payment_method_code text,
    party_phone text,
    party_email text
);


ALTER TABLE public."Parties" OWNER TO postgres;

--
-- Name: Party_Addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Party_Addresses" (
    party_id integer NOT NULL,
    address_id integer NOT NULL,
    integer_address_from text,
    address_type_code text,
    integer_address_to text
);


ALTER TABLE public."Party_Addresses" OWNER TO postgres;

--
-- Name: Party_Forms; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Party_Forms" (
    party_id integer NOT NULL,
    form_id integer NOT NULL,
    integer_completion_started text,
    form_status_code text,
    integer_fully_completed text
);


ALTER TABLE public."Party_Forms" OWNER TO postgres;

--
-- Name: Party_Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Party_Services" (
    booking_id integer,
    customer_id integer,
    service_id integer,
    service_text text,
    booking_made_integer text
);


ALTER TABLE public."Party_Services" OWNER TO postgres;

--
-- Name: Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Services" (
    service_id integer NOT NULL,
    service_type_code text,
    service_name text,
    service_descriptio text
);


ALTER TABLE public."Services" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" (address_id, line_1_number_building, town_city, zip_postcode, state_province_county, country) FROM stdin;
1	25518 Ortiz Centers	West Stacy	193	NorthCarolina	USA
2	033 Stracke Parkways	Lake Meaghan	227	Colorado	USA
3	269 Flatley Port Suite 062	Breanneberg	527	NewHampshire	USA
4	90928 Garret Mall	New Gabe	993	Missouri	USA
5	0399 Colby Extensions	Carrollland	250	Kentucky	USA
6	538 Schaefer Highway Apt. 472	East Lamonttown	202	Louisiana	USA
7	34580 Mireille Crescent Suite 776	Cletusbury	215	Georgia	USA
8	6862 Kaitlyn Knolls Suite 309	New Katlyn	021	Pennsylvania	USA
9	90236 Kunze Pass	Dangelohaven	259	Louisiana	USA
10	51124 Marquardt Forks	Robertsberg	023	NewYork	USA
11	3986 Bergstrom Stravenue	Lake Taryn	332	Michigan	USA
12	43686 Kihn Corner	Feilmouth	460	Vermont	USA
13	29446 Hauck Ridge	Lake Gertrudeton	603	Montana	USA
14	326 Emile Turnpike Suite 964	East Clair	515	Georgia	USA
15	266 Feeney Falls	West Brandynland	320	Arkansas	USA
\.


--
-- Data for Name: Forms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Forms" (form_id, form_type_code, service_id, form_number, form_name, form_description) FROM stdin;
1	Basic	13	8069	SSN Application	Form for SSN Application
2	Complex	9	2675	Marriage Certificate	Marriage Certificate
3	Complex	2	9837	Divorce  Certificate	Divorce  Certificate
4	Complex	14	9173	Moving Form	Form for moving house
5	Basic	3	6673	Account Application	Form for Account Application
6	Complex	7	9130	Property Change	Form for Property Change
\.


--
-- Data for Name: Individuals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Individuals" (individual_id, individual_first_name, individual_middle_name, inidividual_phone, individual_email, individual_address, individual_last_name) FROM stdin;
1	Oscar	Hosea	1-925-696-5232	amie.okuneva@example.org	6956 Lia Plaza	Maggio
2	Geovanny	Antonia	075.012.6775x409	jamey.effertz@example.net	69578 Baylee Prairie	Kerluke
3	Casper	Mitchell	1-818-062-2837	brandon.hermiston@example.com	4555 Hane Orchard	Kutch
4	Guy	Erick	1-014-109-1968x40778	reinger.leola@example.net	919 Cummerata Burgs Apt. 063	Wunsch
5	Matteo	Rene	634.660.8469	strosin.conor@example.org	13223 Torphy Point	Schuster
6	Nella	Tommie	892.154.8492	austyn.effertz@example.org	640 Johns Branch	Kertzmann
7	Jeffery	Alberto	317.382.4425x7924	august78@example.net	384 Carter Flat Suite 896	Jacobs
8	Shany	Colleen	(030)939-8437x6141	mbahringer@example.com	407 Sofia Knoll Suite 591	D'Amore
9	Allene	Erwin	1-797-739-0925	autumn.fisher@example.net	3889 Theodore Radial Suite 795	Rutherford
10	Lafayette	Raoul	396.348.9925x9122	hickle.ewell@example.com	3203 Hermann Port Apt. 429	Rau
11	Daniella	Jamel	(121)788-2928	ericka97@example.net	4643 Ismael Pines Apt. 899	Rogahn
12	Daron	Howard	+94(0)3793557310	allison.lemke@example.org	104 Bernier Loop	Hand
13	Ressie	Alysson	1-727-057-0382x999	delpha81@example.com	5114 Jakubowski Port Apt. 758	Bradtke
14	Katarina	Lacey	(348)944-9700	zlehner@example.net	16688 Powlowski Views Apt. 341	Dooley
15	Jaylen	Jewell	(468)679-4017	shanahan.julien@example.net	06409 Beatty Glen Suite 000	O'Conner
\.


--
-- Data for Name: Organization_Contact_Individuals; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Organization_Contact_Individuals" (individual_id, organization_id, integer_contact_from, integer_contact_to) FROM stdin;
13	1	2016-08-16 22:09:11	2018-03-25 10:27:18
11	1	2017-03-02 00:00:16	2018-03-06 05:39:43
10	3	2016-08-23 03:24:24	2018-03-12 07:55:28
10	4	2017-08-08 12:05:25	2018-03-04 09:30:20
13	3	2016-04-21 03:55:35	2018-03-06 21:22:49
5	4	2016-08-27 16:55:59	2018-03-18 05:47:36
9	1	2017-01-06 09:38:54	2018-02-27 09:20:42
11	5	2017-09-14 08:24:22	2018-03-24 16:54:36
13	2	2016-09-16 13:53:24	2018-03-18 16:33:16
6	3	2017-05-24 11:38:02	2018-03-24 03:43:00
6	5	2016-05-15 13:16:35	2018-03-05 19:29:24
7	2	2016-11-24 03:57:30	2018-03-07 16:40:29
14	5	2017-02-19 08:51:41	2018-03-23 22:06:48
9	2	2016-04-30 14:39:31	2018-03-20 00:33:08
8	3	2016-07-26 09:08:15	2018-03-02 03:50:51
\.


--
-- Data for Name: Organizations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Organizations" (organization_id, integer_formed, organization_name, uk_vat_number) FROM stdin;
1	2016-08-24 23:52:48	Labour Party	2157
2	2016-10-01 12:42:01	Plaid Cymru	7459
3	2016-10-09 07:22:53	Conservative	1211
4	2017-04-06 23:59:16	Liberal Democrats	7237
5	2016-07-28 01:45:10	Green Party	4271
\.


--
-- Data for Name: Parties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Parties" (party_id, payment_method_code, party_phone, party_email) FROM stdin;
1	Cheque	05374656172	enrico09@example.com
2	Credit Card	1-525-947-7867x51521	brakus.aliya@example.com
3	Cheque	1-606-232-3728x3568	frida57@example.org
4	Cash	019-302-5166	wuckert.misty@example.com
5	Cheque	529-074-5348	alanna.boehm@example.net
6	Credit Card	1-950-874-1693x65923	daniel.charity@example.net
7	Direct Debit	112-477-4433x137	lucinda83@example.org
8	Cash	(919)169-1514x55820	erick.mills@example.com
9	Cash	04177934231	evie97@example.org
10	Credit Card	(211)528-0733x8063	hilll.elyssa@example.net
11	Credit Card	1-985-957-5462	jamir.hyatt@example.net
12	Cheque	1-386-339-9244	eden67@example.net
13	Direct Debit	186-726-9855	ora.hyatt@example.net
14	Cash	971-607-7001x08626	rhauck@example.org
15	Cash	231.232.0099	noe.ziemann@example.org
\.


--
-- Data for Name: Party_Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Party_Addresses" (party_id, address_id, integer_address_from, address_type_code, integer_address_to) FROM stdin;
10	8	2016-04-08 22:40:02	Residence	2018-02-28 23:14:41
15	5	2016-05-20 23:22:06	Billing	2018-01-29 16:48:01
4	4	2016-05-14 15:13:30	Delivery	2018-02-25 19:39:16
4	10	2017-02-21 12:12:50	Residence	2018-03-11 12:12:52
5	10	2016-04-04 03:57:02	Billing	2018-02-11 06:11:11
11	2	2016-07-21 08:39:50	Billing	2018-03-03 22:17:09
3	2	2016-06-09 00:48:07	Billing	2018-03-11 00:08:16
5	7	2016-09-05 11:53:36	Billing	2018-03-07 13:28:44
5	4	2016-05-24 08:11:04	Residence	2018-03-04 08:34:45
8	7	2017-02-07 02:51:33	Residence	2018-02-27 09:21:41
15	2	2016-09-23 19:59:54	Billing	2018-03-01 13:51:27
10	1	2016-11-02 02:06:07	Delivery	2018-02-02 00:37:45
11	5	2017-01-07 12:02:39	Residence	2018-02-09 08:47:26
6	9	2016-12-21 03:54:15	Delivery	2018-02-25 07:34:22
5	13	2016-04-15 03:54:06	Billing	2018-03-23 17:52:47
\.


--
-- Data for Name: Party_Forms; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Party_Forms" (party_id, form_id, integer_completion_started, form_status_code, integer_fully_completed) FROM stdin;
2	4	2017-12-17 11:29:47	Completed	2018-02-11 16:46:10
15	4	2017-12-16 15:25:48	Partially Completed	2018-02-18 16:09:04
8	5	2017-12-09 21:26:11	Partially Completed	2018-02-05 16:16:58
6	2	2017-12-04 16:57:31	Partially Completed	2018-01-28 22:29:07
7	2	2017-11-30 18:49:37	Not Started	2018-02-21 17:59:08
11	5	2017-12-20 01:10:33	Not Started	2018-02-10 14:07:46
11	3	2017-12-18 01:32:49	Not Started	2018-02-04 05:57:01
8	6	2017-12-07 18:17:01	Work In Progress	2018-02-15 23:09:42
5	6	2017-12-05 19:48:45	Partially Completed	2018-01-30 09:33:37
7	6	2017-11-29 03:11:38	Not Started	2018-02-01 10:26:47
13	3	2017-12-04 18:20:10	Work In Progress	2018-01-31 17:09:32
2	5	2017-11-26 09:09:29	Not Started	2018-02-09 09:49:09
9	2	2017-11-27 11:57:03	Completed	2018-02-15 13:15:25
\.


--
-- Data for Name: Party_Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Party_Services" (booking_id, customer_id, service_id, service_text, booking_made_integer) FROM stdin;
1	10	12	2018-03-10 22:43:12	2018-03-23 23:56:51
2	14	11	2018-03-05 15:06:23	2018-03-25 11:08:29
3	4	7	2018-03-08 10:39:29	2018-03-24 11:09:52
4	13	3	2018-03-08 23:52:44	2018-03-25 12:56:09
5	2	6	2018-03-17 18:35:26	2018-03-25 02:57:32
6	14	6	2018-03-17 08:16:30	2018-03-24 06:50:50
7	6	12	2018-03-15 09:48:27	2018-03-25 11:52:29
8	3	6	2018-03-01 18:31:32	2018-03-24 07:55:33
9	5	7	2018-03-05 13:02:22	2018-03-24 10:17:36
10	15	13	2018-02-28 16:29:04	2018-03-24 09:20:46
11	13	12	2018-03-09 07:27:30	2018-03-25 15:09:54
12	9	1	2018-03-19 14:38:29	2018-03-24 18:05:07
13	3	11	2018-03-14 18:53:35	2018-03-24 12:21:20
14	3	5	2018-03-18 17:53:02	2018-03-24 22:12:30
15	12	6	2018-03-01 04:41:58	2018-03-25 16:47:47
\.


--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Services" (service_id, service_type_code, service_name, service_descriptio) FROM stdin;
1	Education	Education	Education
2	Welfare	Health	Welfare
3	Education	Education	Health
4	Welfare	Education	Education
5	Education	Education	Health
6	Welfare	Welfare	Health
7	Welfare	Welfare	Welfare
8	Education	Education	Welfare
9	Education	Health	Education
10	Education	Health	Welfare
11	Welfare	Education	Health
12	Education	Education	Health
13	Health	Welfare	Education
14	Education	Education	Health
15	Welfare	Health	Education
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY (address_id);


--
-- Name: Forms Forms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Forms"
    ADD CONSTRAINT "Forms_pkey" PRIMARY KEY (form_id);


--
-- Name: Individuals Individuals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Individuals"
    ADD CONSTRAINT "Individuals_pkey" PRIMARY KEY (individual_id);


--
-- Name: Organization_Contact_Individuals Organization_Contact_Individuals_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Organization_Contact_Individuals"
    ADD CONSTRAINT "Organization_Contact_Individuals_pkey" PRIMARY KEY (individual_id, organization_id);


--
-- Name: Organizations Organizations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Organizations"
    ADD CONSTRAINT "Organizations_pkey" PRIMARY KEY (organization_id);


--
-- Name: Parties Parties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Parties"
    ADD CONSTRAINT "Parties_pkey" PRIMARY KEY (party_id);


--
-- Name: Party_Addresses Party_Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Party_Addresses"
    ADD CONSTRAINT "Party_Addresses_pkey" PRIMARY KEY (party_id, address_id);


--
-- Name: Party_Forms Party_Forms_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Party_Forms"
    ADD CONSTRAINT "Party_Forms_pkey" PRIMARY KEY (party_id, form_id);


--
-- Name: Services Services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Services"
    ADD CONSTRAINT "Services_pkey" PRIMARY KEY (service_id);


--
-- PostgreSQL database dump complete
--

