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
    line_1 text,
    line_2 text,
    line_3 text,
    city text,
    zip_postcode text,
    state_province_county text,
    country text,
    other_address_details text
);


ALTER TABLE public."Addresses" OWNER TO postgres;

--
-- Name: Assessment_Notes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Assessment_Notes" (
    notes_id integer,
    student_id integer,
    teacher_id integer,
    integer_of_notes text,
    text_of_notes text,
    other_details text
);


ALTER TABLE public."Assessment_Notes" OWNER TO postgres;

--
-- Name: Behavior_Incident; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Behavior_Incident" (
    incident_id integer NOT NULL,
    incident_type_code text,
    student_id integer,
    integer_incident_start text,
    integer_incident_end text,
    incident_summary text,
    recommendations text,
    other_details text
);


ALTER TABLE public."Behavior_Incident" OWNER TO postgres;

--
-- Name: Detention; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Detention" (
    detention_id integer NOT NULL,
    detention_type_code text,
    teacher_id integer,
    text_detention_start text,
    text_detention_end text,
    detention_summary text,
    other_details text
);


ALTER TABLE public."Detention" OWNER TO postgres;

--
-- Name: Ref_Address_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Address_Types" (
    address_type_code text NOT NULL,
    address_type_description text
);


ALTER TABLE public."Ref_Address_Types" OWNER TO postgres;

--
-- Name: Ref_Detention_Type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Detention_Type" (
    detention_type_code text NOT NULL,
    detention_type_description text
);


ALTER TABLE public."Ref_Detention_Type" OWNER TO postgres;

--
-- Name: Ref_Incident_Type; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Incident_Type" (
    incident_type_code text NOT NULL,
    incident_type_description text
);


ALTER TABLE public."Ref_Incident_Type" OWNER TO postgres;

--
-- Name: Student_Addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Student_Addresses" (
    student_id integer,
    address_id integer,
    integer_address_from text,
    integer_address_to text,
    monthly_rental numeric(19,4),
    other_details text
);


ALTER TABLE public."Student_Addresses" OWNER TO postgres;

--
-- Name: Students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Students" (
    student_id integer NOT NULL,
    address_id integer,
    first_name text,
    middle_name text,
    last_name text,
    cell_mobile_number text,
    email_address text,
    integer_first_rental text,
    integer_left_university text,
    other_student_details text
);


ALTER TABLE public."Students" OWNER TO postgres;

--
-- Name: Students_in_Detention; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Students_in_Detention" (
    student_id integer,
    detention_id integer,
    incident_id integer
);


ALTER TABLE public."Students_in_Detention" OWNER TO postgres;

--
-- Name: Teachers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Teachers" (
    teacher_id integer NOT NULL,
    address_id integer,
    first_name text,
    middle_name text,
    last_name text,
    gender text,
    cell_mobile_number text,
    email_address text,
    other_details text
);


ALTER TABLE public."Teachers" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" (address_id, line_1, line_2, line_3, city, zip_postcode, state_province_county, country, other_address_details) FROM stdin;
1	020 Orie Canyon	\N	\N	North Loyceville	197	Hawaii	USA	\N
2	1333 Boyle Lane	\N	\N	West Sean	937	Illinois	USA	\N
3	027 Kim Divide Apt. 492	\N	\N	Beierview	918	Texas	USA	\N
4	056 Murphy Stravenue Apt. 600	\N	\N	Elinoreport	238	Wisconsin	USA	\N
5	719 Pfannerstill Ridge Suite 663	\N	\N	Meganeland	002	SouthDakota	USA	\N
6	420 Zieme Oval	\N	\N	Corkeryborough	744	Wisconsin	USA	\N
7	27712 Marks Lake Apt. 752	\N	\N	Gleasonshire	182	Maryland	USA	\N
8	6960 O'Connell Dale Suite 622	\N	\N	New Annabellefort	062	Kentucky	USA	\N
9	18327 Jaime Terrace Suite 343	\N	\N	Edmundton	520	Oregon	USA	\N
10	3069 Garrison Squares	\N	\N	Lake Ahmadland	748	Nevada	USA	\N
11	668 Wilkinson Corners Apt. 992	\N	\N	North Jayceton	612	Illinois	USA	\N
12	11940 Pauline Shoals	\N	\N	West Lianafurt	619	Arkansas	USA	\N
13	39834 Anne Mission Apt. 956	\N	\N	North Orlobury	663	Utah	USA	\N
14	4115 Ebert Fall	\N	\N	North Fletcherside	607	Arizona	USA	\N
15	920 Brayan Harbors	\N	\N	Caitlynstad	435	Montana	USA	\N
16	014 Runte Haven Apt. 870	\N	\N	Tressamouth	637	NewYork	USA	\N
17	654 Fisher Roads	\N	\N	Hegmannborough	397	Tennessee	USA	\N
18	266 Kub Crossing	\N	\N	Hintzport	865	Alabama	USA	\N
19	51391 Dach Parkways Apt. 124	\N	\N	Unachester	753	Wisconsin	USA	\N
20	2451 Wiza Inlet	\N	\N	Larkinport	545	NewYork	USA	\N
\.


--
-- Data for Name: Assessment_Notes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Assessment_Notes" (notes_id, student_id, teacher_id, integer_of_notes, text_of_notes, other_details) FROM stdin;
1	7	3	1978-04-15 04:49:18	\N	\N
2	11	10	2005-06-30 02:48:35	\N	\N
3	15	3	1988-06-09 00:24:01	\N	\N
4	12	9	1991-08-15 01:22:08	\N	\N
5	4	10	1971-05-05 20:07:08	\N	\N
6	12	6	2014-01-31 02:05:02	\N	\N
7	12	7	1984-12-13 23:04:28	\N	\N
8	7	14	1988-04-11 04:56:26	\N	\N
9	14	15	1972-04-27 04:51:51	\N	\N
10	13	6	2017-12-14 08:21:54	\N	\N
11	3	14	1993-08-16 17:39:53	\N	\N
12	1	1	1991-08-20 08:03:23	\N	\N
13	13	3	2014-04-28 02:07:53	\N	\N
14	14	15	1974-11-26 04:23:22	\N	\N
15	1	9	1984-09-10 01:18:34	\N	\N
\.


--
-- Data for Name: Behavior_Incident; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Behavior_Incident" (incident_id, incident_type_code, student_id, integer_incident_start, integer_incident_end, incident_summary, recommendations, other_details) FROM stdin;
1	NOISE	6	2017-07-09 10:04:13	2018-03-08 14:08:54	\N	\N	\N
2	DISTURB	13	2018-01-31 10:51:13	2018-03-18 18:40:05	\N	\N	\N
3	VIOLENCE	1	2017-10-10 22:43:54	2018-03-22 02:10:35	\N	Transfer schools	\N
4	VIOLENCE	10	2017-07-20 17:43:50	2018-03-09 06:28:44	\N	\N	\N
5	NOISE	7	2017-08-13 22:15:05	2018-02-25 05:38:58	\N	\N	\N
6	VIOLENCE	8	2017-06-09 18:32:28	2018-03-20 10:32:10	\N	\N	\N
7	VIOLENCE	4	2017-04-23 07:03:17	2018-03-19 02:35:39	\N	\N	\N
8	DISTURB	1	2017-05-02 12:52:09	2018-03-18 01:23:29	\N	\N	\N
9	NOISE	11	2017-06-19 14:25:54	2018-03-08 09:36:36	\N	\N	\N
10	NOISE	1	2018-01-27 09:24:45	2018-03-13 05:18:05	\N	\N	\N
11	VIOLENCE	9	2018-03-06 21:03:58	2018-03-06 14:44:37	\N	Transfer schools	\N
12	DISTURB	7	2017-08-27 03:21:30	2018-03-02 16:06:34	\N	\N	\N
13	VIOLENCE	5	2017-05-25 15:02:53	2018-03-10 21:12:22	\N	\N	\N
14	NOISE	1	2017-08-29 20:48:56	2018-03-16 14:37:20	\N	Transfer schools	\N
15	NOISE	15	2018-02-05 13:13:45	2018-03-08 09:00:48	\N	\N	\N
\.


--
-- Data for Name: Detention; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Detention" (detention_id, detention_type_code, teacher_id, text_detention_start, text_detention_end, detention_summary, other_details) FROM stdin;
1	AFTER	7	2017-09-05 00:38:25	2018-03-08 02:08:32	\N	\N
2	AFTER	14	2018-01-10 08:09:02	2018-03-07 04:24:48	\N	\N
3	BREAK 	11	2017-12-14 06:40:29	2018-03-08 09:16:38	\N	\N
4	AFTER	8	2017-06-09 06:13:09	2018-03-21 19:34:56	\N	\N
5	BREAK 	3	2017-08-25 12:00:46	2018-03-11 13:21:07	\N	\N
6	BREAK 	12	2017-10-20 22:34:44	2018-03-11 12:58:40	\N	\N
7	BREAK 	15	2018-02-19 11:44:52	2018-03-17 12:35:41	\N	\N
8	BREAK 	5	2017-11-26 15:05:05	2018-03-16 01:37:25	\N	\N
9	LUNCH	15	2017-10-30 16:04:00	2018-03-22 20:15:47	\N	\N
10	AFTER	15	2018-01-29 20:43:45	2018-03-05 03:31:24	\N	\N
11	AFTER	8	2017-10-03 18:44:31	2018-03-03 14:58:43	\N	\N
12	LUNCH	3	2018-01-20 19:06:56	2018-02-25 07:20:30	\N	\N
13	BREAK 	10	2017-08-02 07:46:39	2018-03-10 14:58:31	\N	\N
14	AFTER	12	2017-12-18 13:47:51	2018-03-04 20:52:51	\N	\N
15	LUNCH	11	2017-08-21 06:41:29	2018-03-13 20:37:39	\N	\N
\.


--
-- Data for Name: Ref_Address_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Address_Types" (address_type_code, address_type_description) FROM stdin;
BILL	Billing
HOME	Home or Residence
\.


--
-- Data for Name: Ref_Detention_Type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Detention_Type" (detention_type_code, detention_type_description) FROM stdin;
BREAK 	During Break time
AFTER	After School
LUNCH	Lunch-time
\.


--
-- Data for Name: Ref_Incident_Type; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Incident_Type" (incident_type_code, incident_type_description) FROM stdin;
NOISE	Noise
VIOLENCE	Violence
DISTURB	Disturbance
\.


--
-- Data for Name: Student_Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Student_Addresses" (student_id, address_id, integer_address_from, integer_address_to, monthly_rental, other_details) FROM stdin;
6	12	2017-10-16 13:56:34	2018-03-15 10:37:19	826.4319	house
3	18	2017-06-19 12:39:39	2018-03-02 00:19:57	1113.0996	house
8	1	2017-10-31 12:40:34	2018-02-25 05:21:34	1297.3186	apartment
7	3	2017-04-28 06:27:14	2018-03-23 09:52:56	894.0958	house
13	16	2018-03-23 08:25:36	2018-03-12 17:21:24	1297.8070	apartment
11	12	2018-02-18 06:58:49	2018-02-27 04:45:57	747.5312	house
4	1	2017-06-22 12:20:52	2018-03-04 17:04:35	756.6745	house
2	8	2017-07-21 10:13:10	2018-03-20 09:02:48	1287.5604	house
7	13	2018-01-13 22:56:06	2018-03-22 17:56:20	1067.8383	house
4	2	2017-09-10 19:41:10	2018-03-04 06:51:19	1132.7420	house
8	16	2018-01-12 13:23:23	2018-03-04 06:05:45	683.0735	house
5	13	2017-03-29 18:22:55	2018-03-14 09:12:05	1036.8462	apartment
2	3	2017-08-12 18:28:31	2018-03-06 21:41:20	800.1214	house
2	8	2017-04-18 05:36:44	2018-03-07 04:29:28	865.2615	house
9	9	2018-02-04 02:28:04	2018-03-12 02:57:48	679.2988	house
13	19	2017-08-17 11:51:00	2018-03-04 13:24:28	644.9306	apartment
15	1	2018-03-05 19:28:26	2018-03-15 04:44:58	1032.8717	apartment
12	10	2017-09-23 05:16:17	2018-03-05 21:12:37	1032.9782	apartment
1	5	2017-11-12 04:24:02	2018-03-14 17:00:44	1007.2597	apartment
10	18	2017-10-09 17:31:44	2018-03-18 03:28:47	620.2801	house
\.


--
-- Data for Name: Students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Students" (student_id, address_id, first_name, middle_name, last_name, cell_mobile_number, email_address, integer_first_rental, integer_left_university, other_student_details) FROM stdin;
1	19	Emma	Frederic	Rohan	235.899.9744	derrick.jenkins@example.com	2017-12-05 15:20:04	2018-03-03 03:33:05	\N
2	9	Louvenia	Fatima	Hansen	1-247-673-8446	rohan.clarabelle@example.org	2017-08-08 22:30:36	2018-02-24 11:12:11	\N
3	10	Rhea	Gardner	Bergnaum	1-751-162-9676x115	kkirlin@example.org	2017-11-15 04:57:28	2018-03-19 12:49:20	\N
4	8	David	Darlene	Gorczany	1-895-196-9979	eolson@example.com	2018-02-15 20:03:11	2018-03-11 02:21:24	\N
5	8	Lucile	Stone	Gottlieb	1-036-062-5465	dicki.kathryne@example.org	2017-07-20 18:20:27	2018-03-18 16:07:42	\N
6	12	Antonietta	Crystal	Fahey	(874)070-9495	norwood.howell@example.org	2017-10-31 12:33:09	2018-03-20 22:01:07	\N
7	20	Rupert	Lincoln	Marks	763.072.5520x5907	lisette.brekke@example.net	2017-09-25 12:02:23	2018-03-01 08:56:04	first honor
8	14	Julia	Arno	Balistreri	319.497.4575x2214	jasmin.schuppe@example.com	2018-02-23 02:28:07	2018-03-01 16:03:55	\N
9	19	Christy	Devonte	Huels	(568)451-0917x3945	dora.zboncak@example.org	2018-01-11 19:49:39	2018-03-15 01:47:11	\N
10	2	Adella	Chesley	Krajcik	08605192839	frederique.mante@example.org	2017-07-05 19:15:29	2018-03-11 15:57:19	first honor
11	2	Isac	Cleta	Fadel	+60(5)3280072514	qharvey@example.com	2017-09-13 04:06:15	2018-03-05 07:30:22	first honor
12	1	Ferne	Jerod	Weimann	(921)011-7909x3518	mitchel55@example.net	2017-05-24 05:00:18	2018-02-28 12:33:53	\N
13	17	Misael	Justyn	Will	(062)892-7033	gbeatty@example.com	2017-10-15 06:52:46	2018-03-18 07:01:27	\N
14	9	Fanny	Ashlee	Haley	(820)260-5721	foster.zemlak@example.com	2018-03-14 11:37:10	2018-03-12 15:05:53	\N
15	15	Eugene	Mustafa	Tremblay	1-498-138-8088	kertzmann.devon@example.net	2018-03-11 22:42:47	2018-03-07 11:41:26	first honor
\.


--
-- Data for Name: Students_in_Detention; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Students_in_Detention" (student_id, detention_id, incident_id) FROM stdin;
3	15	1
8	13	3
11	6	11
12	12	1
14	15	13
7	7	8
13	9	12
10	14	8
12	2	13
12	12	1
9	15	15
10	7	12
13	3	3
8	15	14
8	14	14
\.


--
-- Data for Name: Teachers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Teachers" (teacher_id, address_id, first_name, middle_name, last_name, gender, cell_mobile_number, email_address, other_details) FROM stdin;
1	15	Lyla	Wilson	Medhurst	1	792.333.7714	ohammes@example.com	\N
2	7	Sid	Tremayne	Brakus	1	202.626.1698x9242	deborah37@example.com	\N
3	8	Trystan	Alexane	Schuster	1	583-467-0403x647	hilll.kitty@example.com	\N
4	7	Donnie	Morgan	Kuhic	1	07928511102	destany.reichert@example.net	\N
5	15	Aniya	Ian	Becker	1	599.373.0773x67706	hahn.isom@example.com	Dean
6	16	Citlalli	Ahmad	Kuhic	1	017.636.7409	kozey.adeline@example.org	\N
7	3	Alvis	Macey	Schultz	1	944-154-5379x4990	everardo.lynch@example.net	\N
8	13	Cecilia	Mitchel	Ward	0	809.852.7009	paula.abbott@example.org	\N
9	2	Woodrow	Lilla	Goldner	1	084-270-4880	ierdman@example.com	\N
10	8	Gregory	Ardith	Heller	0	908-759-1808x63115	valentina.yost@example.com	\N
11	12	Edmond	Kailyn	Lang	0	(659)018-0143x379	lila58@example.com	\N
12	10	Camren	Kendall	Moore	1	(381)799-4759x169	randy.gerhold@example.org	\N
13	19	Stephanie	Tamara	Price	0	952.821.3392	kiana.lang@example.net	\N
14	14	Evelyn	Keanu	Hansen	0	1-787-044-8336x606	maribel21@example.org	\N
15	10	Hobart	Michel	Bergnaum	1	796-453-5175x64012	willms.lane@example.com	\N
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY (address_id);


--
-- Name: Behavior_Incident Behavior_Incident_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Behavior_Incident"
    ADD CONSTRAINT "Behavior_Incident_pkey" PRIMARY KEY (incident_id);


--
-- Name: Detention Detention_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Detention"
    ADD CONSTRAINT "Detention_pkey" PRIMARY KEY (detention_id);


--
-- Name: Ref_Address_Types Ref_Address_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Address_Types"
    ADD CONSTRAINT "Ref_Address_Types_pkey" PRIMARY KEY (address_type_code);


--
-- Name: Ref_Detention_Type Ref_Detention_Type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Detention_Type"
    ADD CONSTRAINT "Ref_Detention_Type_pkey" PRIMARY KEY (detention_type_code);


--
-- Name: Ref_Incident_Type Ref_Incident_Type_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Incident_Type"
    ADD CONSTRAINT "Ref_Incident_Type_pkey" PRIMARY KEY (incident_type_code);


--
-- Name: Students Students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Students"
    ADD CONSTRAINT "Students_pkey" PRIMARY KEY (student_id);


--
-- Name: Teachers Teachers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Teachers"
    ADD CONSTRAINT "Teachers_pkey" PRIMARY KEY (teacher_id);


--
-- PostgreSQL database dump complete
--

