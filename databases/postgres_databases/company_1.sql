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
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    "Dname" text,
    "Dnumber" integer NOT NULL,
    "Mgr_ssn" integer,
    "Mgr_start_integer" text
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: dependent; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dependent (
    "Essn" integer NOT NULL,
    "Dependent_name" text NOT NULL,
    "Sex" text,
    "Binteger" text,
    "Relationship" text
);


ALTER TABLE public.dependent OWNER TO postgres;

--
-- Name: dept_locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dept_locations (
    "Dnumber" integer NOT NULL,
    "Dlocation" text NOT NULL
);


ALTER TABLE public.dept_locations OWNER TO postgres;

--
-- Name: employee; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.employee (
    "Fname" text,
    "Minit" text,
    "Lname" text,
    "Ssn" integer NOT NULL,
    "Binteger" text,
    "Address" text,
    "Sex" text,
    "Salary" integer,
    "Super_ssn" integer,
    "Dno" integer
);


ALTER TABLE public.employee OWNER TO postgres;

--
-- Name: project; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.project (
    "Pname" text,
    "Pnumber" integer NOT NULL,
    "Plocation" text,
    "Dnum" integer
);


ALTER TABLE public.project OWNER TO postgres;

--
-- Name: works_on; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.works_on (
    "Essn" integer NOT NULL,
    "Pno" integer NOT NULL,
    "Hours" real
);


ALTER TABLE public.works_on OWNER TO postgres;

--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department ("Dname", "Dnumber", "Mgr_ssn", "Mgr_start_integer") FROM stdin;
Headquarters	1	888665555	1981-06-19
Administration	4	987654321	1995-01-01
Research	5	333445555	1988-05-22
\.


--
-- Data for Name: dependent; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dependent ("Essn", "Dependent_name", "Sex", "Binteger", "Relationship") FROM stdin;
333445555	Alice	F	1986-04-05	Daughter
333445555	Theodore	M	1983-10-25	Son
333445555	Joy	F	1958-05-03	Spouse
987654321	Abner	M	1942-02-28	Spouse
123456789	Michael	M	1988-01-04	Son
123456789	Alice	F	1988-12-30	Daughter
123456789	Elizabeth	F	1967-05-05	Spouse
\.


--
-- Data for Name: dept_locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.dept_locations ("Dnumber", "Dlocation") FROM stdin;
1	Houston
4	Stafford
5	Bellaire
5	Sugarland
5	Houston
\.


--
-- Data for Name: employee; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.employee ("Fname", "Minit", "Lname", "Ssn", "Binteger", "Address", "Sex", "Salary", "Super_ssn", "Dno") FROM stdin;
Jonh	B	Smith	123456789	1965-01-09	731 Fondren, Houston, TX	M	30000	333445555	5
Franklin	T	Wong	333445555	1955-12-08	638 Voss, Houston, TX	M	40000	888665555	5
Joyce	A	English	453453453	1972-07-31	5631 Rice, Houston, TX	F	25000	333445555	5
Ramesh	K	Narayan	666884444	1962-09-15	975 Fire Oak, Humble, TX	M	38000	333445555	5
James	E	Borg	888665555	1937-11-10	450 Stone, Houston, TX	M	55000	\N	1
Jennifier	S	Wallace	987654321	1941-06-20	291 Berry, Bellaire, TX	F	43000	888665555	4
Ahmad	V	Jabbar	987987987	1969-03-29	980 Dallas, Houston, TX	M	25000	987654321	4
Alicia	J	Zelaya	999887777	1968-01-19	3321 Castle, Spring, TX	F	25000	987654321	4
\.


--
-- Data for Name: project; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.project ("Pname", "Pnumber", "Plocation", "Dnum") FROM stdin;
ProductX	1	Bellaire	5
ProductY	2	Sugarland	5
ProductZ	3	Houston	5
Computerization	10	Stafford	4
Reorganization	20	Houston	1
Newbenefits	30	Stafford	4
\.


--
-- Data for Name: works_on; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.works_on ("Essn", "Pno", "Hours") FROM stdin;
123456789	1	32.5
123456789	2	7.5
666884444	3	40
453453453	1	20
453453453	2	20
333445555	2	10
333445555	3	10
333445555	10	10
333445555	20	10
999887777	30	30
999887777	10	10
987987987	10	35
987987987	30	5
987654321	30	20
987654321	20	15
888665555	20	\N
\.


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY ("Dnumber");


--
-- Name: dependent dependent_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dependent
    ADD CONSTRAINT dependent_pkey PRIMARY KEY ("Essn", "Dependent_name");


--
-- Name: dept_locations dept_locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dept_locations
    ADD CONSTRAINT dept_locations_pkey PRIMARY KEY ("Dnumber", "Dlocation");


--
-- Name: employee employee_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.employee
    ADD CONSTRAINT employee_pkey PRIMARY KEY ("Ssn");


--
-- Name: project project_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.project
    ADD CONSTRAINT project_pkey PRIMARY KEY ("Pnumber");


--
-- Name: works_on works_on_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.works_on
    ADD CONSTRAINT works_on_pkey PRIMARY KEY ("Essn", "Pno");


--
-- PostgreSQL database dump complete
--

