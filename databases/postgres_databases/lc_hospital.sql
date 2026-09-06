--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Debian 12.22-1.pgdg120+1)
-- Dumped by pg_dump version 12.22 (Debian 12.22-1.pgdg120+1)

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
-- Name: affiliated_with; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.affiliated_with (
    physician integer NOT NULL,
    department integer NOT NULL,
    primaryaffiliation smallint NOT NULL
);


ALTER TABLE public.affiliated_with OWNER TO postgres;

--
-- Name: appointment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appointment (
    apptid integer NOT NULL,
    patientid integer,
    doctorid integer,
    apptdate timestamp without time zone,
    appttype character varying(20)
);


ALTER TABLE public.appointment OWNER TO postgres;

--
-- Name: block; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.block (
    blockid integer NOT NULL,
    blockname character varying(50),
    floor integer
);


ALTER TABLE public.block OWNER TO postgres;

--
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    deptid integer NOT NULL,
    deptname character varying(100),
    blockid integer
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: doctor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doctor (
    doctorid integer NOT NULL,
    name character varying(100),
    deptid integer,
    title character varying(50)
);


ALTER TABLE public.doctor OWNER TO postgres;

--
-- Name: energy_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_data (
    device_id integer,
    energy_saved numeric(10,2),
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.energy_data OWNER TO postgres;

--
-- Name: fuzzy_membership; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fuzzy_membership (
    id integer NOT NULL,
    variable_name character varying(50),
    membership_level character varying(50),
    threshold_value numeric(10,2)
);


ALTER TABLE public.fuzzy_membership OWNER TO postgres;

--
-- Name: medication; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.medication (
    medid integer NOT NULL,
    patientid integer,
    medication character varying(100),
    date timestamp without time zone,
    appointmentid integer,
    dose character varying(20)
);


ALTER TABLE public.medication OWNER TO postgres;

--
-- Name: on_call; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.on_call (
    nurse integer NOT NULL,
    blockfloor integer NOT NULL,
    blockcode integer NOT NULL,
    oncallstart timestamp without time zone NOT NULL,
    oncallend timestamp without time zone NOT NULL
);


ALTER TABLE public.on_call OWNER TO postgres;

--
-- Name: patient; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.patient (
    patientid integer NOT NULL,
    name character varying(100),
    dob timestamp without time zone,
    gender character varying(10),
    deptid integer
);


ALTER TABLE public.patient OWNER TO postgres;

--
-- Name: physician; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.physician (
    employeeid integer NOT NULL,
    name character varying(30) NOT NULL,
    "position" character varying(30) NOT NULL,
    ssn integer NOT NULL
);


ALTER TABLE public.physician OWNER TO postgres;

--
-- Name: prescribes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prescribes (
    physician integer NOT NULL,
    patient integer NOT NULL,
    medication integer NOT NULL,
    date timestamp without time zone NOT NULL,
    appointment integer,
    dose character varying(30) NOT NULL
);


ALTER TABLE public.prescribes OWNER TO postgres;

--
-- Name: procedures; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.procedures (
    code integer NOT NULL,
    name character varying(30) NOT NULL,
    cost double precision NOT NULL
);


ALTER TABLE public.procedures OWNER TO postgres;

--
-- Name: room; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.room (
    roomnumber integer NOT NULL,
    roomtype character varying(20),
    blockfloor integer,
    blockcode integer,
    unavailable integer
);


ALTER TABLE public.room OWNER TO postgres;

--
-- Name: stay; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.stay (
    stayid integer NOT NULL,
    patient integer NOT NULL,
    room integer NOT NULL,
    staystart timestamp without time zone NOT NULL,
    stayend timestamp without time zone NOT NULL
);


ALTER TABLE public.stay OWNER TO postgres;

--
-- Name: trained_in; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trained_in (
    physician integer NOT NULL,
    treatment integer NOT NULL,
    certificationdate timestamp without time zone NOT NULL,
    certificationexpires timestamp without time zone NOT NULL
);


ALTER TABLE public.trained_in OWNER TO postgres;

--
-- Name: undergoes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.undergoes (
    patient integer,
    blockfloor integer,
    roomnumber integer,
    dateundergoes timestamp without time zone,
    physician integer,
    assistingnurse integer
);


ALTER TABLE public.undergoes OWNER TO postgres;

--
-- Data for Name: affiliated_with; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.affiliated_with (physician, department, primaryaffiliation) FROM stdin;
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
-- Data for Name: appointment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appointment (apptid, patientid, doctorid, apptdate, appttype) FROM stdin;
5001	100000001	1001	2008-04-27 10:00:00	初诊
5002	100000002	1002	2008-04-27 11:00:00	复诊
\.


--
-- Data for Name: block; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.block (blockid, blockname, floor) FROM stdin;
1	A座	1
2	B座	1
3	C座	2
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (deptid, deptname, blockid) FROM stdin;
10	内科	1
20	外科	2
30	儿科	3
\.


--
-- Data for Name: doctor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.doctor (doctorid, name, deptid, title) FROM stdin;
1001	张三	10	主任医师
1002	李四	20	副主任
1003	王五	30	主治医师
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: medication; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.medication (medid, patientid, medication, date, appointmentid, dose) FROM stdin;
1	100000001	Aspirin	2008-04-27 10:00:00	5001	100mg
2	100000002	Ibuprofen	2008-04-27 11:00:00	5002	200mg
9	100000004	Paracetamol	2008-04-30 16:53:00	\N	5
\.


--
-- Data for Name: on_call; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.on_call (nurse, blockfloor, blockcode, oncallstart, oncallend) FROM stdin;
101	1	1	2008-11-04 11:00:00	2008-11-04 19:00:00
101	1	2	2008-11-04 11:00:00	2008-11-04 19:00:00
102	1	3	2008-11-04 11:00:00	2008-11-04 19:00:00
103	1	1	2008-11-04 19:00:00	2008-11-05 03:00:00
103	1	2	2008-11-04 19:00:00	2008-11-05 03:00:00
103	1	3	2008-11-04 19:00:00	2008-11-05 03:00:00
\.


--
-- Data for Name: patient; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.patient (patientid, name, dob, gender, deptid) FROM stdin;
100000001	赵六	1980-01-15 00:00:00	男	10
100000002	钱七	1975-06-20 00:00:00	女	20
100000003	孙八	1990-09-05 00:00:00	男	30
100000004	测试病人	1990-01-01 00:00:00	未知	10
\.


--
-- Data for Name: physician; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.physician (employeeid, name, "position", ssn) FROM stdin;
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
-- Data for Name: prescribes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prescribes (physician, patient, medication, date, appointment, dose) FROM stdin;
1	100000001	1	2008-04-24 10:47:00	13216584	5
9	100000004	2	2008-04-27 10:53:00	86213939	10
9	100000004	2	2008-04-30 16:53:00	\N	5
\.


--
-- Data for Name: procedures; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.procedures (code, name, cost) FROM stdin;
1	Reverse Rhinopodoplasty	1500
2	Obtuse Pyloric Recombobulation	3750
3	Folded Demiophtalmectomy	4500
4	Complete Walletectomy	10000
5	Obfuscated Dermogastrotomy	4899
6	Reversible Pancreomyoplasty	5600
7	Follicular Demiectomy	25
\.


--
-- Data for Name: room; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.room (roomnumber, roomtype, blockfloor, blockcode, unavailable) FROM stdin;
222	Single	2	3	0
\.


--
-- Data for Name: stay; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.stay (stayid, patient, room, staystart, stayend) FROM stdin;
3215	100000001	111	2008-05-01 00:00:00	2008-05-04 00:00:00
3216	100000003	123	2008-05-03 00:00:00	2008-05-14 00:00:00
3217	100000004	112	2008-05-02 00:00:00	2008-05-03 00:00:00
\.


--
-- Data for Name: trained_in; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.trained_in (physician, treatment, certificationdate, certificationexpires) FROM stdin;
3	1	2008-01-01 00:00:00	2008-12-31 00:00:00
3	2	2008-01-01 00:00:00	2008-12-31 00:00:00
3	5	2008-01-01 00:00:00	2008-12-31 00:00:00
3	6	2008-01-01 00:00:00	2008-12-31 00:00:00
3	7	2008-01-01 00:00:00	2008-12-31 00:00:00
6	2	2008-01-01 00:00:00	2008-12-31 00:00:00
6	5	2007-01-01 00:00:00	2007-12-31 00:00:00
6	6	2008-01-01 00:00:00	2008-12-31 00:00:00
7	1	2008-01-01 00:00:00	2008-12-31 00:00:00
7	2	2008-01-01 00:00:00	2008-12-31 00:00:00
7	3	2008-01-01 00:00:00	2008-12-31 00:00:00
7	4	2008-01-01 00:00:00	2008-12-31 00:00:00
7	5	2008-01-01 00:00:00	2008-12-31 00:00:00
7	6	2008-01-01 00:00:00	2008-12-31 00:00:00
7	7	2008-01-01 00:00:00	2008-12-31 00:00:00
\.


--
-- Data for Name: undergoes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.undergoes (patient, blockfloor, roomnumber, dateundergoes, physician, assistingnurse) FROM stdin;
100000004	4	3217	2008-05-13 00:00:00	3	103
\.


--
-- Name: affiliated_with affiliated_with_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.affiliated_with
    ADD CONSTRAINT affiliated_with_pkey PRIMARY KEY (physician, department);


--
-- Name: appointment appointment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.appointment
    ADD CONSTRAINT appointment_pkey PRIMARY KEY (apptid);


--
-- Name: block block_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.block
    ADD CONSTRAINT block_pkey PRIMARY KEY (blockid);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (deptid);


--
-- Name: doctor doctor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doctor
    ADD CONSTRAINT doctor_pkey PRIMARY KEY (doctorid);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: medication medication_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.medication
    ADD CONSTRAINT medication_pkey PRIMARY KEY (medid);


--
-- Name: on_call on_call_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.on_call
    ADD CONSTRAINT on_call_pkey PRIMARY KEY (nurse, blockfloor, blockcode, oncallstart, oncallend);


--
-- Name: patient patient_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.patient
    ADD CONSTRAINT patient_pkey PRIMARY KEY (patientid);


--
-- Name: physician physician_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.physician
    ADD CONSTRAINT physician_pkey PRIMARY KEY (employeeid);


--
-- Name: prescribes prescribes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prescribes
    ADD CONSTRAINT prescribes_pkey PRIMARY KEY (physician, patient, medication, date);


--
-- Name: procedures procedures_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.procedures
    ADD CONSTRAINT procedures_pkey PRIMARY KEY (code);


--
-- Name: room room_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.room
    ADD CONSTRAINT room_pkey PRIMARY KEY (roomnumber);


--
-- Name: stay stay_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.stay
    ADD CONSTRAINT stay_pkey PRIMARY KEY (stayid);


--
-- Name: trained_in trained_in_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.trained_in
    ADD CONSTRAINT trained_in_pkey PRIMARY KEY (physician, treatment);


--
-- PostgreSQL database dump complete
--

