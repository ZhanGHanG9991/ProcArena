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
-- Name: Courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Courses" (
    course_id integer NOT NULL,
    course_name text,
    course_description text,
    other_details text
);


ALTER TABLE public."Courses" OWNER TO postgres;

--
-- Name: Degree_Programs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Degree_Programs" (
    degree_program_id integer NOT NULL,
    department_id integer,
    degree_summary_name text,
    degree_summary_description text,
    other_details text
);


ALTER TABLE public."Degree_Programs" OWNER TO postgres;

--
-- Name: Departments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Departments" (
    department_id integer NOT NULL,
    department_name text,
    department_description text,
    other_details text
);


ALTER TABLE public."Departments" OWNER TO postgres;

--
-- Name: Sections; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Sections" (
    section_id integer NOT NULL,
    course_id integer,
    section_name text,
    section_description text,
    other_details text
);


ALTER TABLE public."Sections" OWNER TO postgres;

--
-- Name: Semesters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Semesters" (
    semester_id integer NOT NULL,
    semester_name text,
    semester_description text,
    other_details text
);


ALTER TABLE public."Semesters" OWNER TO postgres;

--
-- Name: Student_Enrolment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Student_Enrolment" (
    student_enrolment_id integer NOT NULL,
    degree_program_id integer,
    semester_id integer,
    student_id integer,
    other_details text
);


ALTER TABLE public."Student_Enrolment" OWNER TO postgres;

--
-- Name: Student_Enrolment_Courses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Student_Enrolment_Courses" (
    student_course_id integer NOT NULL,
    course_id integer,
    student_enrolment_id integer
);


ALTER TABLE public."Student_Enrolment_Courses" OWNER TO postgres;

--
-- Name: Students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Students" (
    student_id integer NOT NULL,
    current_address_id integer,
    permanent_address_id integer,
    first_name text,
    middle_name text,
    last_name text,
    cell_mobile_number text,
    email_address text,
    ssn text,
    integer_first_registered text,
    integer_left text,
    other_student_details text
);


ALTER TABLE public."Students" OWNER TO postgres;

--
-- Name: Transcript_Contents; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Transcript_Contents" (
    student_course_id integer,
    transcript_id integer
);


ALTER TABLE public."Transcript_Contents" OWNER TO postgres;

--
-- Name: Transcripts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Transcripts" (
    transcript_id integer NOT NULL,
    transcript_integer text,
    other_details text
);


ALTER TABLE public."Transcripts" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" (address_id, line_1, line_2, line_3, city, zip_postcode, state_province_county, country, other_address_details) FROM stdin;
1	2294 Grant Square Apt. 235	Apt. 370	\N	Port Chelsea	148	Virginia	Iceland	\N
2	3999 Aufderhar Ways Suite 593	Apt. 388	\N	Lake Laishafurt	943	Kentucky	Burundi	\N
3	67942 Carlotta Ferry Apt. 686	Apt. 583	\N	Goodwinhaven	541	Kansas	Saudi Arabia	\N
4	0144 Lamar Plaza Apt. 346	Suite 703	\N	Port Evanston	847	Washington	Angola	\N
5	858 Peggie Bypass Suite 212	Apt. 335	\N	Michelleburgh	446	Hawaii	Haiti	\N
6	16998 Mraz Lodge	Apt. 689	\N	North Omer	902	Kentucky	Gibraltar	\N
7	193 Marlin Brook	Apt. 406	\N	Herzoghaven	068	Arkansas	Cook Islands	\N
8	202 Hessel Views Apt. 468	Apt. 305	\N	Mariliehaven	638	Idaho	Croatia	\N
9	0643 Muller Vista	Suite 383	\N	Port Elvisfurt	777	NorthCarolina	Gabon	\N
10	7081 Eda Center	Suite 830	\N	Rutherfordtown	839	Delaware	Kyrgyz Republic	\N
11	9283 Schulist Falls Apt. 037	Suite 239	\N	South Palma	400	WestVirginia	Bermuda	\N
12	979 Haag Shores Suite 656	Apt. 468	\N	Prohaskafort	590	SouthDakota	Lesotho	\N
13	492 Wilkinson Route	Suite 865	\N	New Clemensburgh	386	Florida	Samoa	\N
14	186 Evan Motorway Apt. 409	Suite 079	\N	Lake Careyberg	895	Kentucky	New Caledonia	\N
15	74046 Metz Walk Apt. 113	Suite 674	\N	Port Oceane	669	Wyoming	Norfolk Island	\N
\.


--
-- Data for Name: Courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Courses" (course_id, course_name, course_description, other_details) FROM stdin;
1	ds	p	\N
2	math	q	\N
3	os	v	\N
4	en	k	\N
5	fr	c	\N
6	la	n	\N
7	cal	l	\N
8	nlp	q	\N
9	dl	l	\N
10	ml	b	\N
11	ai	w	\N
12	db	q	\N
13	rs	v	\N
14	pl	p	\N
15	oop	d	\N
\.


--
-- Data for Name: Degree_Programs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Degree_Programs" (degree_program_id, department_id, degree_summary_name, degree_summary_description, other_details) FROM stdin;
1	13	Master	architecto	\N
2	2	Master	cumque	\N
3	13	Master	placeat	\N
4	8	Bachelor	unde	\N
5	11	Master	officiis	\N
6	8	Bachelor	aperiam	\N
7	14	Bachelor	assumenda	\N
8	15	Master	earum	\N
9	3	Bachelor	voluptas	\N
10	8	Bachelor	aut	\N
11	14	Bachelor	aut	\N
12	4	Master	qui	\N
13	7	Bachelor	quam	\N
14	2	PHD	et	\N
15	12	PHD	esse	\N
\.


--
-- Data for Name: Departments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Departments" (department_id, department_name, department_description, other_details) FROM stdin;
1	computer science	error	\N
2	history	nostrum	\N
3	art	aliquam	\N
4	linguistic	natus	\N
5	management	nihil	\N
6	engineer	autem	\N
7	math	doloribus	\N
8	statistics	nihil	\N
9	law	dolorem	\N
10	economics	non	\N
11	biology	consequatur	\N
12	medical	ea	\N
13	dance	consequatur	\N
14	drama	in	\N
15	geography	nisi	\N
\.


--
-- Data for Name: Sections; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Sections" (section_id, course_id, section_name, section_description, other_details) FROM stdin;
1	9	a	non	\N
2	2	b	voluptatem	\N
3	8	c	qui	\N
4	1	d	voluptas	\N
5	5	e	ex	\N
6	7	f	doloremque	\N
7	12	g	provident	\N
8	14	h	et	\N
9	8	j	quis	\N
10	14	k	nesciunt	\N
11	1	l	ad	\N
12	4	o	et	\N
13	5	p	facilis	\N
14	6	u	reprehenderit	\N
15	10	y	qui	\N
\.


--
-- Data for Name: Semesters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Semesters" (semester_id, semester_name, semester_description, other_details) FROM stdin;
1	spring 2010	x	\N
2	summer 2010	g	\N
3	fall 2010	w	\N
4	winter 2010	c	\N
5	spring 2018	c	\N
6	spring 2012	l	\N
7	spring 2013	y	\N
8	spring 2014	x	\N
9	spring 2015	x	\N
10	spring 2016	f	\N
11	spring 2017	g	\N
12	spring 2018	m	\N
13	fall 2018	q	\N
14	winter 2018	t	\N
15	spring 2019	o	\N
\.


--
-- Data for Name: Student_Enrolment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Student_Enrolment" (student_enrolment_id, degree_program_id, semester_id, student_id, other_details) FROM stdin;
1	12	13	14	\N
2	4	2	9	\N
3	10	2	7	\N
4	4	15	9	\N
5	5	1	14	\N
6	3	13	1	\N
7	9	9	4	\N
8	8	5	12	\N
9	12	6	7	\N
10	11	2	7	\N
11	10	13	4	\N
12	9	2	5	\N
13	2	12	6	\N
14	9	15	6	\N
15	2	4	6	\N
\.


--
-- Data for Name: Student_Enrolment_Courses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Student_Enrolment_Courses" (student_course_id, course_id, student_enrolment_id) FROM stdin;
0	6	2
1	6	8
2	14	5
7	11	5
8	2	5
76	10	13
96	2	4
9860	14	10
438800	3	4
604750	4	6
681404	10	4
28982908	8	9
45105806	13	14
70882679	13	9
83814225	12	14
\.


--
-- Data for Name: Students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Students" (student_id, current_address_id, permanent_address_id, first_name, middle_name, last_name, cell_mobile_number, email_address, ssn, integer_first_registered, integer_left, other_student_details) FROM stdin;
1	10	15	Timmothy	Anna	Ward	(096)889-8954x524	erwin.zboncak@example.com	965	1971-02-05 07:28:23	1971-05-17 19:28:49	quia
2	12	5	Hobart	Lorenz	Balistreri	1-009-710-5151	swift.kolby@example.com	304246	1976-10-26 02:33:06	2013-10-05 17:41:28	autem
3	9	5	Warren	Violet	Gleichner	07661787471	johns.unique@example.net	3	2007-08-29 23:25:41	2007-03-31 09:53:19	facilis
4	7	11	Jarvis	Aaliyah	Carroll	09700166582	jillian26@example.net	141072406	2014-03-28 05:48:23	2007-08-02 04:12:58	atque
5	9	9	Milton	Vaughn	Christiansen	171-642-5684	lhartmann@example.org		1973-05-19 19:12:46	2007-11-28 12:50:21	laborum
6	6	3	Stanford	Mona	Rogahn	436.613.7683	skassulke@example.net	248	1997-03-20 16:47:25	2016-04-09 12:27:04	qui
7	15	3	Frida	Aisha	Huel	1-879-796-8987x164	baumbach.lucious@example.org	668	2018-03-13 09:56:22	1997-11-16 08:54:33	dolorum
8	1	5	Delaney	Judd	Ankunding	03174364122	dell43@example.net	402	1982-02-14 08:46:35	2004-12-08 05:29:11	voluptatem
9	2	15	Reva	Golda	Osinski	(507)365-8405	qo'kon@example.com	39	2017-01-04 08:10:25	1990-09-01 05:03:27	nesciunt
10	15	14	Helga	Cleve	Mohr	677.401.9382	nya.lesch@example.net	43	2009-09-25 00:14:25	2017-07-09 21:38:43	rerum
11	14	4	Gregg	Mossie	Schuppe	(462)246-7921	nbruen@example.org	494	1989-05-24 23:31:29	1975-10-09 00:49:27	omnis
12	14	9	Orrin	Neal	Kemmer	(982)153-1469x1733	beth42@example.org	6274274	2005-12-15 08:42:10	2006-08-04 17:26:49	non
13	9	8	Deon	Brooklyn	Weimann	(213)445-0399x85208	jhuel@example.com	68095	1986-02-24 21:12:23	2014-05-30 23:32:02	assumenda
14	12	11	Jordy	Osborne	Rempel	(605)919-3594x3661	gracie29@example.com	34458427	2004-12-24 12:36:46	1999-08-24 00:07:10	et
15	2	9	Jett	Alberta	Jaskolski	877.549.9067x8723	mya88@example.org	156	1982-06-19 13:15:18	1982-06-11 00:25:39	omnis
\.


--
-- Data for Name: Transcript_Contents; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Transcript_Contents" (student_course_id, transcript_id) FROM stdin;
0	2
96	8
76	9
7	4
0	15
76	15
0	6
96	13
76	12
28982908	11
2	8
0	5
8	5
45105806	8
70882679	6
\.


--
-- Data for Name: Transcripts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Transcripts" (transcript_id, transcript_integer, other_details) FROM stdin;
1	1988-04-30 01:19:47	\N
2	1975-10-28 15:16:51	\N
3	1984-12-19 00:37:21	\N
4	1999-01-06 20:06:46	\N
5	2013-06-30 13:01:40	\N
6	2010-12-13 10:55:15	\N
7	1990-03-05 11:59:41	\N
8	1975-05-06 12:04:47	\N
9	1984-01-18 23:07:07	\N
10	1975-05-20 18:31:21	\N
11	1986-07-12 07:27:29	\N
12	1985-08-21 09:32:39	\N
13	1985-04-29 01:20:20	\N
14	2002-09-24 06:11:49	\N
15	1998-11-22 12:18:29	\N
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY (address_id);


--
-- Name: Courses Courses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Courses"
    ADD CONSTRAINT "Courses_pkey" PRIMARY KEY (course_id);


--
-- Name: Degree_Programs Degree_Programs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Degree_Programs"
    ADD CONSTRAINT "Degree_Programs_pkey" PRIMARY KEY (degree_program_id);


--
-- Name: Departments Departments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Departments"
    ADD CONSTRAINT "Departments_pkey" PRIMARY KEY (department_id);


--
-- Name: Sections Sections_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Sections"
    ADD CONSTRAINT "Sections_pkey" PRIMARY KEY (section_id);


--
-- Name: Semesters Semesters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Semesters"
    ADD CONSTRAINT "Semesters_pkey" PRIMARY KEY (semester_id);


--
-- Name: Student_Enrolment_Courses Student_Enrolment_Courses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Student_Enrolment_Courses"
    ADD CONSTRAINT "Student_Enrolment_Courses_pkey" PRIMARY KEY (student_course_id);


--
-- Name: Student_Enrolment Student_Enrolment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Student_Enrolment"
    ADD CONSTRAINT "Student_Enrolment_pkey" PRIMARY KEY (student_enrolment_id);


--
-- Name: Students Students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Students"
    ADD CONSTRAINT "Students_pkey" PRIMARY KEY (student_id);


--
-- Name: Transcripts Transcripts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Transcripts"
    ADD CONSTRAINT "Transcripts_pkey" PRIMARY KEY (transcript_id);


--
-- PostgreSQL database dump complete
--

