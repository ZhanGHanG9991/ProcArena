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
-- Name: architect; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.architect (
    archiect_id character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    nationality character varying(100) NOT NULL,
    gender character varying(50) NOT NULL
);


ALTER TABLE public.architect OWNER TO postgres;

--
-- Name: bridge; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bridge (
    architect_id character varying(50) NOT NULL,
    bridge_id integer NOT NULL,
    name character varying(100) NOT NULL,
    location character varying(100) NOT NULL,
    length_meters double precision NOT NULL,
    length_feet double precision NOT NULL,
    material character varying(50) NOT NULL,
    span_length double precision NOT NULL,
    height_meters double precision NOT NULL,
    load_capacity double precision NOT NULL,
    arch_shape character varying(50) NOT NULL,
    construction_year integer NOT NULL,
    cost_usd double precision NOT NULL,
    maintenance_cost double precision NOT NULL,
    vibration_frequency double precision NOT NULL
);


ALTER TABLE public.bridge OWNER TO postgres;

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
-- Name: computer_system; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.computer_system (
    cpu_score integer,
    gpu_score integer,
    memory_score integer,
    storage_score integer,
    overall_score integer,
    test_temperature_celsius integer,
    power_consumption_watts integer,
    rated_operating_temperature_celsius integer
);


ALTER TABLE public.computer_system OWNER TO postgres;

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
-- Name: mill; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mill (
    architect_id character varying(50) NOT NULL,
    mill_id integer NOT NULL,
    location character varying(100) NOT NULL,
    name character varying(100) NOT NULL,
    type character varying(100) NOT NULL,
    built_year integer NOT NULL,
    notes text NOT NULL,
    material character varying(50) NOT NULL,
    height_meters double precision NOT NULL,
    blade_length double precision NOT NULL,
    rotation_speed double precision NOT NULL,
    power_output double precision NOT NULL,
    wind_speed double precision NOT NULL,
    efficiency double precision NOT NULL,
    cost_usd double precision NOT NULL,
    maintenance_cost double precision NOT NULL
);


ALTER TABLE public.mill OWNER TO postgres;

--
-- Name: structure; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.structure (
    struct_id integer NOT NULL,
    architect_id character varying(50) NOT NULL,
    structure_type character varying(50) NOT NULL,
    name character varying(100) NOT NULL,
    location character varying(100) NOT NULL,
    height_meters double precision NOT NULL,
    material character varying(50) NOT NULL,
    construction_year integer NOT NULL,
    cost_usd double precision NOT NULL,
    maintenance_cost double precision NOT NULL,
    notes text NOT NULL,
    specific_field_1 character varying(100),
    specific_field_2 character varying(100),
    specific_field_3 character varying(100)
);


ALTER TABLE public.structure OWNER TO postgres;

--
-- Name: tower; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tower (
    architect_id character varying(50) NOT NULL,
    tower_id integer NOT NULL,
    name character varying(100) NOT NULL,
    location character varying(100) NOT NULL,
    height_meters double precision NOT NULL,
    height_feet double precision NOT NULL,
    material character varying(50) NOT NULL,
    construction_year integer NOT NULL,
    purpose character varying(100) NOT NULL,
    weight double precision NOT NULL,
    base_width double precision NOT NULL,
    wind_resistance double precision NOT NULL,
    cost_usd double precision NOT NULL,
    maintenance_cost double precision NOT NULL,
    vibration_frequency double precision NOT NULL,
    notes text NOT NULL
);


ALTER TABLE public.tower OWNER TO postgres;

--
-- Data for Name: architect; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.architect (archiect_id, name, nationality, gender) FROM stdin;
1	Frank Lloyd Wright	American	male
2	Frank Gehry	Canadian	male
3	Zaha Hadid	Iraqi, British	female
4	Mies Van Der Rohe	German, American	male
5	Le Corbusier	Swiss, French	male
\.


--
-- Data for Name: bridge; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bridge (architect_id, bridge_id, name, location, length_meters, length_feet, material, span_length, height_meters, load_capacity, arch_shape, construction_year, cost_usd, maintenance_cost, vibration_frequency) FROM stdin;
1	1	Golden Gate Bridge	San Francisco, USA	2737	8981	steel	1280	227	4000000	suspension	1937	35000000	1000000	0.2
2	2	Brooklyn Bridge	New York City, USA	1834	6016	stone	486	84	2000000	suspension	1883	15000000	500000	0.3
3	3	Millau Viaduct	Millau, France	2460	8070	concrete	342	343	5000000	cable-stayed	2004	400000000	2000000	0.15
4	4	Tower Bridge	London, UK	244	800	steel	61	65	1000000	bascule	1894	1200000	300000	0.25
5	5	Akashi Kaikyō Bridge	Kobe, Japan	3911	12828	steel	1991	282	10000000	suspension	1998	5000000000	5000000	0.1
1	6	Sydney Harbour Bridge	Sydney, Australia	1149	3770	steel	503	134	3000000	arch	1932	10000000	800000	0.18
3	7	Charles Bridge	Prague, Czech Republic	516	1693	stone	13	13	500000	arch	1402	500000	100000	0.4
4	8	Rialto Bridge	Venice, Italy	48	157	stone	28	7	100000	arch	1591	250000	50000	0.5
5	9	Ponte Vecchio	Florence, Italy	84	276	stone	30	4	50000	arch	1345	100000	20000	0.6
2	10	Forth Bridge	Edinburgh, Scotland	2467	8094	steel	521	110	4000000	cantilever	1890	3500000	700000	0.22
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: computer_system; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.computer_system (cpu_score, gpu_score, memory_score, storage_score, overall_score, test_temperature_celsius, power_consumption_watts, rated_operating_temperature_celsius) FROM stdin;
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
-- Data for Name: mill; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mill (architect_id, mill_id, location, name, type, built_year, notes, material, height_meters, blade_length, rotation_speed, power_output, wind_speed, efficiency, cost_usd, maintenance_cost) FROM stdin;
1	1	Coswarem	Le Vieux Molen	Grondzeiler	1840	Molenechos (Dutch)	wood	15	10	30	5	8	0.6	50000	2000
1	2	Donceel	Moulin Bertrand	Grondzeiler	1890	Molenechos (Dutch)	stone	20	12	25	7	7	0.65	70000	2500
2	3	Fexhe-le-haut-Clocher	Moulin de Fexhe	Grondzeiler	1843	Molenechos (Dutch)	wood	18	11	28	6	7.5	0.62	60000	2200
3	4	Momalle	Moulin de Momalle	Bergmolen	1850	Molenechos (Dutch)	stone	22	13	22	8	8.5	0.7	80000	3000
4	5	Othée	Moulin du Château	Grondzeiler	1856	Molenechos (Dutch)	wood	17	10.5	26	5.5	7.2	0.63	55000	2100
4	6	Pousset	Moulin de Pousset	Grondzeiler	1819	Molenechos (Dutch)	stone	19	11.5	24	6.5	7.8	0.68	65000	2400
5	7	Bruges	Moulin de Bruges	Tower Mill	1780	Historical landmark	stone	25	14	20	9	9	0.75	90000	3500
5	8	Amsterdam	Moulin d'Amsterdam	Post Mill	1805	Tourist attraction	wood	16	9.5	27	5.8	7.1	0.61	52000	2050
2	9	Rotterdam	Moulin de Rotterdam	Smock Mill	1820	Restored in 1990	wood	21	12.5	23	7.2	7.9	0.67	68000	2600
3	10	Antwerp	Moulin d'Antwerp	Tower Mill	1795	Part of a museum	stone	24	13.5	21	8.5	8.8	0.72	85000	3200
\.


--
-- Data for Name: structure; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.structure (struct_id, architect_id, structure_type, name, location, height_meters, material, construction_year, cost_usd, maintenance_cost, notes, specific_field_1, specific_field_2, specific_field_3) FROM stdin;
1	1	mill	Le Vieux Molen	Coswarem	15	wood	1840	50000	2000	Molenechos (Dutch)	Grondzeiler	10	30
2	1	mill	Le Vieux Molen	Coswarem	15	wood	1840	50000	2000	Molenechos (Dutch)	Grondzeiler	10	30
3	1	mill	Le Vieux Molen	Coswarem	15	wood	1840	50000	2000	Molenechos (Dutch)	Grondzeiler	10	30
\.


--
-- Data for Name: tower; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tower (architect_id, tower_id, name, location, height_meters, height_feet, material, construction_year, purpose, weight, base_width, wind_resistance, cost_usd, maintenance_cost, vibration_frequency, notes) FROM stdin;
1	1	Eiffel Tower	Paris, France	300	984	steel	1889	Tourism	7300000	125	42	1500000	100000	0.1	Iconic landmark and cultural symbol of France.
2	2	Tokyo Tower	Tokyo, Japan	333	1092	steel	1958	Communication, Tourism	4000000	80	45	800000	50000	0.15	Inspired by the Eiffel Tower, used for broadcasting and observation.
3	3	CN Tower	Toronto, Canada	553	1815	concrete	1976	Communication, Tourism	117910000	33	50	63000000	2000000	0.08	Tallest free-standing structure in the Western Hemisphere.
4	4	Burj Khalifa	Dubai, UAE	828	2717	steel, concrete	2010	Mixed-use	500000000	50	60	1500000000	10000000	0.05	Tallest structure in the world, used for residential, commercial, and observation purposes.
5	5	Shanghai Tower	Shanghai, China	632	2073	steel, concrete	2015	Mixed-use	850000000	60	55	2400000000	15000000	0.07	Second tallest building in the world, designed for energy efficiency.
1	6	Sample Steel Tower	Sample City, USA	200	656	steel	2025	Observation	500000	40	50	1000000	500000	0.1	Test tower for maintenance cost analysis.
1	7	Sample Concrete Tower	Sample City, USA	200	656	concrete	2025	Observation	500000	40	50	1000000	200000	0.1	Test tower for maintenance cost comparison.
\.


--
-- Name: architect architect_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.architect
    ADD CONSTRAINT architect_pkey PRIMARY KEY (archiect_id);


--
-- Name: bridge bridge_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bridge
    ADD CONSTRAINT bridge_pkey PRIMARY KEY (bridge_id);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: mill mill_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mill
    ADD CONSTRAINT mill_pkey PRIMARY KEY (mill_id);


--
-- Name: structure structure_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.structure
    ADD CONSTRAINT structure_pkey PRIMARY KEY (struct_id);


--
-- Name: tower tower_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tower
    ADD CONSTRAINT tower_pkey PRIMARY KEY (tower_id);


--
-- PostgreSQL database dump complete
--

