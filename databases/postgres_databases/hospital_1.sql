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
-- Name: Affiliated_With; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Affiliated_With" (
    "Physician" integer NOT NULL,
    "Department" integer NOT NULL,
    "PrimaryAffiliation" text
);


ALTER TABLE public."Affiliated_With" OWNER TO postgres;

--
-- Name: Appointment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Appointment" (
    "AppointmentID" integer NOT NULL,
    "Patient" integer,
    "PrepNurse" integer,
    "Physician" integer,
    "Start" text,
    "End" text,
    "ExaminationRoom" text
);


ALTER TABLE public."Appointment" OWNER TO postgres;

--
-- Name: Block; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Block" (
    "BlockFloor" integer NOT NULL,
    "BlockCode" integer NOT NULL
);


ALTER TABLE public."Block" OWNER TO postgres;

--
-- Name: Department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Department" (
    "DepartmentID" integer NOT NULL,
    "Name" text,
    "Head" integer
);


ALTER TABLE public."Department" OWNER TO postgres;

--
-- Name: Medication; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Medication" (
    "Code" integer NOT NULL,
    "Name" text,
    "Brand" text,
    "Description" text
);


ALTER TABLE public."Medication" OWNER TO postgres;

--
-- Name: Nurse; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Nurse" (
    "EmployeeID" integer NOT NULL,
    "Name" text,
    "Position" text,
    "Registered" text,
    "SSN" integer
);


ALTER TABLE public."Nurse" OWNER TO postgres;

--
-- Name: On_Call; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."On_Call" (
    "Nurse" integer NOT NULL,
    "BlockFloor" integer NOT NULL,
    "BlockCode" integer NOT NULL,
    "OnCallStart" text NOT NULL,
    "OnCallEnd" text NOT NULL
);


ALTER TABLE public."On_Call" OWNER TO postgres;

--
-- Name: Patient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Patient" (
    "SSN" integer NOT NULL,
    "Name" text,
    "Address" text,
    "Phone" text,
    "InsuranceID" integer,
    "PCP" integer
);


ALTER TABLE public."Patient" OWNER TO postgres;

--
-- Name: Physician; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Physician" (
    "EmployeeID" integer NOT NULL,
    "Name" text,
    "Position" text,
    "SSN" integer
);


ALTER TABLE public."Physician" OWNER TO postgres;

--
-- Name: Prescribes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Prescribes" (
    "Physician" integer NOT NULL,
    "Patient" integer NOT NULL,
    "Medication" integer NOT NULL,
    "integer" text NOT NULL,
    "Appointment" integer,
    "Dose" text
);


ALTER TABLE public."Prescribes" OWNER TO postgres;

--
-- Name: Procedures; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Procedures" (
    "Code" integer NOT NULL,
    "Name" text,
    "Cost" real
);


ALTER TABLE public."Procedures" OWNER TO postgres;

--
-- Name: Room; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Room" (
    "RoomNumber" integer NOT NULL,
    "RoomType" text,
    "BlockFloor" integer,
    "BlockCode" integer,
    "Unavailable" text
);


ALTER TABLE public."Room" OWNER TO postgres;

--
-- Name: Stay; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Stay" (
    "StayID" integer NOT NULL,
    "Patient" integer,
    "Room" integer,
    "StayStart" text,
    "StayEnd" text
);


ALTER TABLE public."Stay" OWNER TO postgres;

--
-- Name: Trained_In; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Trained_In" (
    "Physician" integer NOT NULL,
    "Treatment" integer NOT NULL,
    "Certificationinteger" text,
    "CertificationExpires" text
);


ALTER TABLE public."Trained_In" OWNER TO postgres;

--
-- Name: Undergoes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Undergoes" (
    "Patient" integer NOT NULL,
    "Procedures" integer NOT NULL,
    "Stay" integer NOT NULL,
    "integerUndergoes" text NOT NULL,
    "Physician" integer,
    "AssistingNurse" integer
);


ALTER TABLE public."Undergoes" OWNER TO postgres;

--
-- Data for Name: Affiliated_With; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Affiliated_With" ("Physician", "Department", "PrimaryAffiliation") FROM stdin;
1	1	1
2	1	1
3	1	0
3	2	1
4	1	1
5	1	1
6	2	1
7	1	0
7	2	1
8	1	1
9	3	1
\.


--
-- Data for Name: Appointment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Appointment" ("AppointmentID", "Patient", "PrepNurse", "Physician", "Start", "End", "ExaminationRoom") FROM stdin;
13216584	100000001	101	1	2008-04-24 10:00	2008-04-24 11:00	A
26548913	100000002	101	2	2008-04-24 10:00	2008-04-24 11:00	B
36549879	100000001	102	1	2008-04-25 10:00	2008-04-25 11:00	A
46846589	100000004	103	4	2008-04-25 10:00	2008-04-25 11:00	B
59871321	100000004	\N	4	2008-04-26 10:00	2008-04-26 11:00	C
69879231	100000003	103	2	2008-04-26 11:00	2008-04-26 12:00	C
76983231	100000001	\N	3	2008-04-26 12:00	2008-04-26 13:00	C
86213939	100000004	102	9	2008-04-27 10:00	2008-04-21 11:00	A
93216548	100000002	101	2	2008-04-27 10:00	2008-04-27 11:00	B
\.


--
-- Data for Name: Block; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Block" ("BlockFloor", "BlockCode") FROM stdin;
1	1
1	2
1	3
2	1
2	2
2	3
3	1
3	2
3	3
4	1
4	2
4	3
\.


--
-- Data for Name: Department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Department" ("DepartmentID", "Name", "Head") FROM stdin;
1	General Medicine	4
2	Surgery	7
3	Psychiatry	9
\.


--
-- Data for Name: Medication; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Medication" ("Code", "Name", "Brand", "Description") FROM stdin;
1	Procrastin-X	X	N/A
2	Thesisin	Foo Labs	N/A
3	Awakin	Bar Laboratories	N/A
4	Crescavitin	Baz Industries	N/A
5	Melioraurin	Snafu Pharmaceuticals	N/A
\.


--
-- Data for Name: Nurse; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Nurse" ("EmployeeID", "Name", "Position", "Registered", "SSN") FROM stdin;
101	Carla Espinosa	Head Nurse	1	111111110
102	Laverne Roberts	Nurse	1	222222220
103	Paul Flowers	Nurse	0	333333330
\.


--
-- Data for Name: On_Call; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."On_Call" ("Nurse", "BlockFloor", "BlockCode", "OnCallStart", "OnCallEnd") FROM stdin;
101	1	1	2008-11-04 11:00	2008-11-04 19:00
101	1	2	2008-11-04 11:00	2008-11-04 19:00
102	1	3	2008-11-04 11:00	2008-11-04 19:00
103	1	1	2008-11-04 19:00	2008-11-05 03:00
103	1	2	2008-11-04 19:00	2008-11-05 03:00
103	1	3	2008-11-04 19:00	2008-11-05 03:00
\.


--
-- Data for Name: Patient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Patient" ("SSN", "Name", "Address", "Phone", "InsuranceID", "PCP") FROM stdin;
100000001	John Smith	42 Foobar Lane	555-0256	68476213	1
100000002	Grace Ritchie	37 Snafu Drive	555-0512	36546321	2
100000003	Random J. Patient	101 Omgbbq Street	555-1204	65465421	2
100000004	Dennis Doe	1100 Foobaz Avenue	555-2048	68421879	3
\.


--
-- Data for Name: Physician; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Physician" ("EmployeeID", "Name", "Position", "SSN") FROM stdin;
1	John Dorian	Staff Internist	111111111
2	Elliot Reid	Attending Physician	222222222
3	Christopher Turk	Surgical Attending Physician	333333333
4	Percival Cox	Senior Attending Physician	444444444
5	Bob Kelso	Head Chief of Medicine	555555555
6	Todd Quinlan	Surgical Attending Physician	666666666
7	John Wen	Surgical Attending Physician	777777777
8	Keith Dudemeister	MD Resident	888888888
9	Molly Clock	Attending Psychiatrist	999999999
\.


--
-- Data for Name: Prescribes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Prescribes" ("Physician", "Patient", "Medication", "integer", "Appointment", "Dose") FROM stdin;
1	100000001	1	2008-04-24 10:47	13216584	5
9	100000004	2	2008-04-27 10:53	86213939	10
9	100000004	2	2008-04-30 16:53	\N	5
\.


--
-- Data for Name: Procedures; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Procedures" ("Code", "Name", "Cost") FROM stdin;
1	Reverse Rhinopodoplasty	1500
2	Obtuse Pyloric Recombobulation	3750
3	Folded Demiophtalmectomy	4500
4	Complete Walletectomy	10000
5	Obfuscated Dermogastrotomy	4899
6	Reversible Pancreomyoplasty	5600
7	Follicular Demiectomy	25
\.


--
-- Data for Name: Room; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Room" ("RoomNumber", "RoomType", "BlockFloor", "BlockCode", "Unavailable") FROM stdin;
101	Single	1	1	0
102	Single	1	1	0
103	Single	1	1	0
111	Single	1	2	0
112	Single	1	2	1
113	Single	1	2	0
121	Single	1	3	0
122	Single	1	3	0
123	Single	1	3	0
201	Single	2	1	1
202	Single	2	1	0
203	Single	2	1	0
211	Single	2	2	0
212	Single	2	2	0
213	Single	2	2	1
221	Single	2	3	0
222	Single	2	3	0
223	Single	2	3	0
301	Single	3	1	0
302	Single	3	1	1
303	Single	3	1	0
311	Single	3	2	0
312	Single	3	2	0
313	Single	3	2	0
321	Single	3	3	1
322	Single	3	3	0
323	Single	3	3	0
401	Single	4	1	0
402	Single	4	1	1
403	Single	4	1	0
411	Single	4	2	0
412	Single	4	2	0
413	Single	4	2	0
421	Single	4	3	1
422	Single	4	3	0
423	Single	4	3	0
\.


--
-- Data for Name: Stay; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Stay" ("StayID", "Patient", "Room", "StayStart", "StayEnd") FROM stdin;
3215	100000001	111	2008-05-01	2008-05-04
3216	100000003	123	2008-05-03	2008-05-14
3217	100000004	112	2008-05-02	2008-05-03
\.


--
-- Data for Name: Trained_In; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Trained_In" ("Physician", "Treatment", "Certificationinteger", "CertificationExpires") FROM stdin;
3	1	2008-01-01	2008-12-31
3	2	2008-01-01	2008-12-31
3	5	2008-01-01	2008-12-31
3	6	2008-01-01	2008-12-31
3	7	2008-01-01	2008-12-31
6	2	2008-01-01	2008-12-31
6	5	2007-01-01	2007-12-31
6	6	2008-01-01	2008-12-31
7	1	2008-01-01	2008-12-31
7	2	2008-01-01	2008-12-31
7	3	2008-01-01	2008-12-31
7	4	2008-01-01	2008-12-31
7	5	2008-01-01	2008-12-31
7	6	2008-01-01	2008-12-31
7	7	2008-01-01	2008-12-31
\.


--
-- Data for Name: Undergoes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Undergoes" ("Patient", "Procedures", "Stay", "integerUndergoes", "Physician", "AssistingNurse") FROM stdin;
100000001	6	3215	2008-05-02	3	101
100000001	2	3215	2008-05-03	7	101
100000004	1	3217	2008-05-07	3	102
100000004	5	3217	2008-05-09	6	105
100000001	7	3217	2008-05-10	7	101
100000004	4	3217	2008-05-13	3	103
\.


--
-- Name: Affiliated_With Affiliated_With_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Affiliated_With"
    ADD CONSTRAINT "Affiliated_With_pkey" PRIMARY KEY ("Physician", "Department");


--
-- Name: Appointment Appointment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Appointment"
    ADD CONSTRAINT "Appointment_pkey" PRIMARY KEY ("AppointmentID");


--
-- Name: Block Block_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Block"
    ADD CONSTRAINT "Block_pkey" PRIMARY KEY ("BlockFloor", "BlockCode");


--
-- Name: Department Department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Department"
    ADD CONSTRAINT "Department_pkey" PRIMARY KEY ("DepartmentID");


--
-- Name: Medication Medication_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Medication"
    ADD CONSTRAINT "Medication_pkey" PRIMARY KEY ("Code");


--
-- Name: Nurse Nurse_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Nurse"
    ADD CONSTRAINT "Nurse_pkey" PRIMARY KEY ("EmployeeID");


--
-- Name: On_Call On_Call_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."On_Call"
    ADD CONSTRAINT "On_Call_pkey" PRIMARY KEY ("Nurse", "BlockFloor", "BlockCode", "OnCallStart", "OnCallEnd");


--
-- Name: Patient Patient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Patient"
    ADD CONSTRAINT "Patient_pkey" PRIMARY KEY ("SSN");


--
-- Name: Physician Physician_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Physician"
    ADD CONSTRAINT "Physician_pkey" PRIMARY KEY ("EmployeeID");


--
-- Name: Prescribes Prescribes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Prescribes"
    ADD CONSTRAINT "Prescribes_pkey" PRIMARY KEY ("Physician", "Patient", "Medication", "integer");


--
-- Name: Procedures Procedures_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Procedures"
    ADD CONSTRAINT "Procedures_pkey" PRIMARY KEY ("Code");


--
-- Name: Room Room_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Room"
    ADD CONSTRAINT "Room_pkey" PRIMARY KEY ("RoomNumber");


--
-- Name: Stay Stay_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stay"
    ADD CONSTRAINT "Stay_pkey" PRIMARY KEY ("StayID");


--
-- Name: Trained_In Trained_In_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Trained_In"
    ADD CONSTRAINT "Trained_In_pkey" PRIMARY KEY ("Physician", "Treatment");


--
-- Name: Undergoes Undergoes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Undergoes"
    ADD CONSTRAINT "Undergoes_pkey" PRIMARY KEY ("Patient", "Procedures", "Stay", "integerUndergoes");


--
-- PostgreSQL database dump complete
--

