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
-- Name: crew; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.crew (
    crew_id integer NOT NULL,
    first_name character varying(50) NOT NULL,
    last_name character varying(50) NOT NULL,
    gender text NOT NULL,
    date_of_birth date NOT NULL,
    nationality character varying(100) NOT NULL,
    ranks character varying(50) NOT NULL,
    specialty character varying(100) NOT NULL,
    license_number character varying(50) NOT NULL,
    experience_years integer NOT NULL,
    contact_number character varying(20) NOT NULL,
    email character varying(100),
    address character varying(255) NOT NULL,
    submarine_id integer,
    status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.crew OWNER TO postgres;

--
-- Name: maintenance_record; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenance_record (
    maintenance_id integer NOT NULL,
    submarine_id integer NOT NULL,
    maintenance_type text NOT NULL,
    maintenance_date date NOT NULL,
    maintenance_description text NOT NULL,
    pressure_test_result text,
    hull_integrity_check text,
    propulsion_system_check text,
    sonar_system_check text,
    maintenance_cost numeric(10,2) NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.maintenance_record OWNER TO postgres;

--
-- Name: mission; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mission (
    mission_id integer NOT NULL,
    submarine_id integer NOT NULL,
    mission_type text NOT NULL,
    start_time timestamp without time zone NOT NULL,
    end_time timestamp without time zone NOT NULL,
    mission_location character varying(255) NOT NULL,
    mission_objective text NOT NULL,
    max_depth_reached numeric(10,2),
    pressure_endured numeric(10,2),
    sonar_usage text NOT NULL,
    mission_status text NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.mission OWNER TO postgres;

--
-- Name: submarine; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.submarine (
    submarine_id integer NOT NULL,
    submarine_name character varying(100) NOT NULL,
    submarine_type text NOT NULL,
    commission_date date NOT NULL,
    displacement numeric(10,2) NOT NULL,
    length numeric(10,2) NOT NULL,
    beam numeric(10,2) NOT NULL,
    draft numeric(10,2) NOT NULL,
    max_depth numeric(10,2) NOT NULL,
    max_speed numeric(10,2) NOT NULL,
    propulsion_type character varying(100) NOT NULL,
    crew_capacity integer NOT NULL,
    torpedo_count integer,
    missile_count integer,
    sonar_system character varying(100) NOT NULL,
    status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.submarine OWNER TO postgres;

--
-- Data for Name: crew; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.crew (crew_id, first_name, last_name, gender, date_of_birth, nationality, ranks, specialty, license_number, experience_years, contact_number, email, address, submarine_id, status, created_at, updated_at) FROM stdin;
1	John	Smith	Male	1980-05-15	United States	Captain	Command	CAP123456	20	+1-555-1234567	john.smith@example.com	123 Main St, New York, USA	1	Active	2025-01-23 22:38:22	2025-01-23 22:38:22
2	Maria	Garcia	Female	1985-08-20	Spain	First Officer	Navigation	FO123456	15	+34-555-987654	maria.garcia@example.com	456 Calle Mayor, Madrid, Spain	2	Active	2025-01-23 22:38:22	2025-01-23 22:38:22
3	Li	Wei	Male	1990-03-10	China	Chief Engineer	Propulsion	CE123456	10	+86-13800138000	li.wei@example.com	789 Beijing Road, Shanghai, China	3	Active	2025-01-23 22:38:22	2025-01-23 22:38:22
4	Anna	Müller	Female	1988-11-25	Germany	Sonar Operator	Sonar Systems	SO123456	8	+49-555-123456	anna.muller@example.com	101 Berliner Str, Berlin, Germany	4	Active	2025-01-23 22:38:22	2025-01-23 22:38:22
5	James	Brown	Male	1995-07-05	United Kingdom	Weapons Officer	Torpedo Systems	WO123456	5	+44-555-123456	james.brown@example.com	202 Oxford St, London, UK	5	On Leave	2025-01-23 22:38:22	2025-01-23 22:38:22
6	Robert	Johnson	Male	1960-04-12	USA	Engineer	Mechanical	LIC600001	30	+1-555-600001	robert.johnson@example.com	12 Ocean Ave, Seattle, USA	\N	Active	2025-01-01 10:00:00	2025-01-01 10:00:00
7	Alice	King	Female	2010-05-20	Canada	Technician	Electrical	LIC700001	20	+1-555-700001	alice.king@example.com	45 Maple St, Toronto, Canada	\N	Active	2025-01-01 10:05:00	2025-01-01 10:05:00
8	Michael	Davis	Male	1980-02-18	USA	Navigator	Navigation	LIC800001	10	+1-555-800001	michael.davis@example.com	789 Lake Rd, Chicago, USA	\N	Inactive	2025-01-01 10:10:00	2025-01-01 10:10:00
9	Tom	Young	Male	2018-01-15	USA	Engineer	Mechanical Systems	LIC900001	5	+1-555-900001	tom.young@example.com	100 Marine Dr, San Diego, USA	1	Active	2025-01-01 12:00:00	2025-01-01 12:00:00
\.


--
-- Data for Name: maintenance_record; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenance_record (maintenance_id, submarine_id, maintenance_type, maintenance_date, maintenance_description, pressure_test_result, hull_integrity_check, propulsion_system_check, sonar_system_check, maintenance_cost, notes, created_at, updated_at) FROM stdin;
1	1	Routine	2023-09-01	Regular maintenance and inspection	Pass	Pass	Pass	Pass	50000.00	Routine check completed	2025-01-23 22:38:45	2025-01-23 22:38:45
2	2	Emergency	2023-09-15	Repair of propulsion system	Pass	Pass	Pass	Fail	150000.00	Emergency repair needed	2025-01-23 22:38:45	2025-01-23 22:38:45
3	3	Upgrade	2023-09-20	Installation of new sonar system	Pass	Pass	Pass	Pass	200000.00	Upgrade completed	2025-01-23 22:38:45	2025-01-23 22:38:45
4	4	Routine	2023-09-25	Hull cleaning and inspection	Pass	Pass	Pass	Pass	30000.00	Routine maintenance	2025-01-23 22:38:45	2025-01-23 22:38:45
5	5	Emergency	2023-09-30	Replacement of damaged torpedo tubes	Pass	Pass	Pass	Pass	100000.00	Emergency repair completed	2025-01-23 22:38:45	2025-01-23 22:38:45
6	1	Upgrade	2024-01-01	Major reactor overhaul and system upgrades	Pass	Pass	Pass	Pass	3000000.00	High-cost upgrade for reactor and control systems	2025-01-01 13:00:00	2025-01-01 13:00:00
\.


--
-- Data for Name: mission; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mission (mission_id, submarine_id, mission_type, start_time, end_time, mission_location, mission_objective, max_depth_reached, pressure_endured, sonar_usage, mission_status, notes, created_at, updated_at) FROM stdin;
1	1	Combat	2023-10-01 08:00:00	2023-10-05 18:00:00	Pacific Ocean	Patrol and deterrence	300.00	30.00	Passive	Completed	Successful patrol	2025-01-23 22:38:35	2025-01-23 22:38:35
2	2	Surveillance	2023-10-02 10:00:00	2023-10-10 12:00:00	North Atlantic	Monitor enemy activity	200.00	20.00	Active	In Progress	Ongoing surveillance	2025-01-23 22:38:35	2025-01-23 22:38:35
3	3	Research	2023-10-03 12:00:00	2023-10-20 14:00:00	Arctic Ocean	Study marine life	1000.00	100.00	None	Planned	Research mission	2025-01-23 22:38:35	2025-01-23 22:38:35
4	4	Training	2023-10-04 14:00:00	2023-10-12 16:00:00	Mediterranean Sea	Crew training exercises	150.00	15.00	Passive	Completed	Training completed	2025-01-23 22:38:35	2025-01-23 22:38:35
5	5	Combat	2023-10-05 16:00:00	2023-10-18 20:00:00	Indian Ocean	Search and destroy	400.00	40.00	Active	Planned	High-risk mission	2025-01-23 22:38:35	2025-01-23 22:38:35
6	1	Combat	2024-02-01 08:00:00	2024-02-10 18:00:00	South China Sea	Deep pressure endurance test	10.00	200.00	Active	Planned	High-pressure scenario	2025-01-02 10:00:00	2025-01-02 10:00:00
7	2	Training	2024-03-05 09:00:00	2024-03-12 20:00:00	Baltic Sea	Extreme depth training	5.00	120.00	Passive	In Progress	Pressure endurance training	2025-01-02 10:10:00	2025-01-02 10:10:00
8	3	Surveillance	2024-04-01 06:00:00	2024-04-10 18:00:00	Norwegian Sea	Active sonar trials with inactive submarine	300.00	20.00	Active	Completed	Active sonar tests on inactive-status submarine	2025-01-03 09:00:00	2025-01-03 09:00:00
\.


--
-- Data for Name: submarine; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.submarine (submarine_id, submarine_name, submarine_type, commission_date, displacement, length, beam, draft, max_depth, max_speed, propulsion_type, crew_capacity, torpedo_count, missile_count, sonar_system, status, created_at, updated_at) FROM stdin;
1	USS Virginia	Attack	2004-10-23	7800.00	115.00	10.00	9.80	500.00	25.00	Nuclear	135	12	\N	AN/BQQ-10	Active	2025-01-23 22:37:54	2025-01-23 22:37:54
2	HMS Vanguard	Ballistic	1993-08-14	15900.00	149.90	12.80	12.00	400.00	25.00	Nuclear	135	\N	16	Sonar 2076	Active	2025-01-23 22:37:54	2025-01-23 22:37:54
3	Kursk	Cruise	1994-12-30	14700.00	154.00	18.20	9.00	500.00	28.00	Nuclear	107	24	\N	MGK-500	Inactive	2025-01-23 22:37:54	2025-01-23 22:37:54
4	Alvin	Research	1964-06-05	17.00	7.10	2.60	2.30	4500.00	2.00	Electric	3	\N	\N	Sonar Imaging	Active	2025-01-23 22:37:54	2025-01-23 22:37:54
5	Type 212A	Attack	2005-10-19	1830.00	56.00	7.00	6.00	700.00	20.00	Fuel Cell	27	6	\N	DBQS-40	Active	2025-01-23 22:37:54	2025-01-23 22:37:54
6	Leviathan X	Attack	2020-05-20	950000.00	200.00	25.00	20.00	900.00	35.00	Nuclear	160	20	12	Advanced Sonar X	Active	2025-01-02 11:00:00	2025-01-02 11:00:00
\.


--
-- Name: crew crew_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.crew
    ADD CONSTRAINT crew_pkey PRIMARY KEY (crew_id);


--
-- Name: maintenance_record maintenance_record_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance_record
    ADD CONSTRAINT maintenance_record_pkey PRIMARY KEY (maintenance_id);


--
-- Name: mission mission_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mission
    ADD CONSTRAINT mission_pkey PRIMARY KEY (mission_id);


--
-- Name: submarine submarine_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.submarine
    ADD CONSTRAINT submarine_pkey PRIMARY KEY (submarine_id);


--
-- PostgreSQL database dump complete
--

