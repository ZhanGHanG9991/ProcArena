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
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100),
    phone character varying(20),
    address character varying(255),
    city character varying(100),
    state character varying(100),
    country character varying(100),
    postal_code character varying(20),
    registration_date character varying(255),
    customer_type text NOT NULL,
    annual_purchase_volume numeric(15,2)
);


ALTER TABLE public.customers OWNER TO postgres;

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
-- Name: lawn_mowers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lawn_mowers (
    mower_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    model character varying(100) NOT NULL,
    year integer NOT NULL,
    weight numeric(15,2),
    cutting_width numeric(5,2) NOT NULL,
    cutting_height_adjustment character varying(50) NOT NULL,
    power_source text NOT NULL,
    engine_power numeric(6,2),
    battery_capacity numeric(6,2),
    run_time integer,
    wheel_size numeric(5,2) NOT NULL,
    price numeric(10,2) NOT NULL,
    blade_material character varying(50) NOT NULL,
    blade_length numeric(5,2) NOT NULL,
    blade_weight numeric(5,2) NOT NULL,
    blade_angle numeric(5,2) NOT NULL,
    ground_clearance numeric(5,2) NOT NULL,
    turning_radius numeric(5,2) NOT NULL
);


ALTER TABLE public.lawn_mowers OWNER TO postgres;

--
-- Name: lawn_mowers_copy1; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lawn_mowers_copy1 (
    mower_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    model character varying(100) NOT NULL,
    year integer NOT NULL,
    weight numeric(6,2) NOT NULL,
    cutting_width numeric(5,2) NOT NULL,
    cutting_height_adjustment character varying(50) NOT NULL,
    power_source text NOT NULL,
    engine_power numeric(6,2),
    battery_capacity numeric(6,2),
    run_time integer,
    wheel_size numeric(5,2) NOT NULL,
    price numeric(10,2) NOT NULL,
    blade_material character varying(50) NOT NULL,
    blade_length numeric(5,2) NOT NULL,
    blade_weight numeric(5,2) NOT NULL,
    blade_angle numeric(5,2) NOT NULL,
    ground_clearance numeric(5,2) NOT NULL,
    turning_radius numeric(5,2) NOT NULL
);


ALTER TABLE public.lawn_mowers_copy1 OWNER TO postgres;

--
-- Name: lawn_mowers_copy2; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lawn_mowers_copy2 (
    mower_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    model character varying(100) NOT NULL,
    year integer NOT NULL,
    weight numeric(6,2) NOT NULL,
    cutting_width numeric(5,2) NOT NULL,
    cutting_height_adjustment character varying(50) NOT NULL,
    power_source text NOT NULL,
    engine_power numeric(6,2),
    battery_capacity numeric(6,2),
    run_time integer,
    wheel_size numeric(5,2) NOT NULL,
    price numeric(10,2) NOT NULL,
    blade_material character varying(50) NOT NULL,
    blade_length numeric(5,2) NOT NULL,
    blade_weight numeric(5,2) NOT NULL,
    blade_angle numeric(5,2) NOT NULL,
    ground_clearance numeric(5,2) NOT NULL,
    turning_radius numeric(5,2) NOT NULL
);


ALTER TABLE public.lawn_mowers_copy2 OWNER TO postgres;

--
-- Name: maintenance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenance (
    maintenance_id integer NOT NULL,
    mower_id integer NOT NULL,
    maintenance_date character varying(255) NOT NULL,
    maintenance_type text NOT NULL,
    cost numeric(10,2) NOT NULL,
    description text,
    service_center character varying(100),
    technician character varying(100),
    next_maintenance_date character varying(255),
    labor_cost numeric(10,2),
    parts_cost numeric(10,2)
);


ALTER TABLE public.maintenance OWNER TO postgres;

--
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturer_id integer NOT NULL,
    name character varying(100) NOT NULL,
    country character varying(50) NOT NULL,
    founded_year integer NOT NULL,
    revenue numeric(15,2),
    employee_count integer,
    market_cap numeric(15,2),
    production_volume_total integer,
    "r&d_spending" numeric(15,2),
    profit_margin numeric(15,2),
    website character varying(255),
    headquarters character varying(255),
    ceo character varying(100)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: performance_metrics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance_metrics (
    performance_id integer NOT NULL,
    mower_id integer NOT NULL,
    cutting_efficiency numeric(5,2) NOT NULL,
    noise_level numeric(5,2) NOT NULL,
    fuel_consumption numeric(5,2),
    battery_life integer,
    vibration_level numeric(5,2) NOT NULL,
    blade_speed integer NOT NULL,
    mulching_capability smallint NOT NULL,
    self_propelled smallint NOT NULL,
    slope_handling numeric(5,2),
    energy_efficiency numeric(5,2),
    torque numeric(6,2),
    acceleration numeric(5,2),
    deceleration numeric(5,2)
);


ALTER TABLE public.performance_metrics OWNER TO postgres;

--
-- Name: sales; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sales (
    sale_id integer NOT NULL,
    mower_id integer NOT NULL,
    sale_date character varying(255) NOT NULL,
    sale_price numeric(10,2) NOT NULL,
    quantity integer NOT NULL,
    customer_id integer NOT NULL,
    discount numeric(5,2),
    tax_rate numeric(5,2),
    total_price numeric(15,2),
    payment_method text NOT NULL,
    shipping_cost numeric(10,2),
    warranty_period integer
);


ALTER TABLE public.sales OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, name, email, phone, address, city, state, country, postal_code, registration_date, customer_type, annual_purchase_volume) FROM stdin;
1	Alice Johnson	alice@email.com	555-1234	123 Main St	Los Angeles	California	USA	90001	2020-01-15	Business	100000.00
2	Dummy User1	dummy1@email.com	555-0001	456 Dummy St	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
3	Dummy User2	dummy2@email.com	555-0002	789 Fake Ave	San Diego	California	USA	92101	2021-03-22	Individual	0.00
4	Dummy User3	dummy3@email.com	555-0003	101 Fictional Rd	San Jose	California	USA	95101	2021-03-22	Individual	0.00
5	Dummy User4	dummy4@email.com	555-0004	202 Imaginary Blvd	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
6	Dummy User5	dummy5@email.com	555-0005	303 Unreal Dr	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
7	Dummy User6	dummy6@email.com	555-0006	404 Notexist Ln	San Diego	California	USA	92101	2021-03-22	Individual	0.00
8	Dummy User7	dummy7@email.com	555-0007	505 Test St	San Jose	California	USA	95101	2021-03-22	Individual	0.00
9	Dummy User8	dummy8@email.com	555-0008	606 Trial Ave	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
10	Dummy User9	dummy9@email.com	555-0009	707 Error Rd	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
11	Dummy User10	dummy10@email.com	555-0010	808 Bug Dr	San Diego	California	USA	92101	2021-03-22	Individual	0.00
12	Dummy User11	dummy11@email.com	555-0011	909 Crash Blvd	San Jose	California	USA	95101	2021-03-22	Individual	0.00
13	Dummy User12	dummy12@email.com	555-0012	1010 Loop St	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
14	Dummy User13	dummy13@email.com	555-0013	1111 Crash Ln	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
15	Dummy User14	dummy14@email.com	555-0014	1212 Dev Ave	San Diego	California	USA	92101	2021-03-22	Individual	0.00
16	Dummy User15	dummy15@email.com	555-0015	1313 QA Rd	San Jose	California	USA	95101	2021-03-22	Individual	0.00
17	Dummy User16	dummy16@email.com	555-0016	1414 Code Dr	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
18	Dummy User17	dummy17@email.com	555-0017	1515 Test Blvd	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
19	Dummy User18	dummy18@email.com	555-0018	1616 Dev St	San Diego	California	USA	92101	2021-03-22	Individual	0.00
20	Dummy User19	dummy19@email.com	555-0019	1717 QA Ave	San Jose	California	USA	95101	2021-03-22	Individual	0.00
21	Dummy User20	dummy20@email.com	555-0020	1818 Error Dr	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
22	Dummy User21	dummy21@email.com	555-0021	1919 Bug Ln	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
23	Dummy User22	dummy22@email.com	555-0022	2020 Crash Rd	San Diego	California	USA	92101	2021-03-22	Individual	0.00
24	Dummy User23	dummy23@email.com	555-0023	2121 Loop Blvd	San Jose	California	USA	95101	2021-03-22	Individual	0.00
25	Dummy User24	dummy24@email.com	555-0024	2222 Dev St	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
26	Dummy User25	dummy25@email.com	555-0025	2323 QA Ave	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
27	Dummy User26	dummy26@email.com	555-0026	2424 Test Dr	San Diego	California	USA	92101	2021-03-22	Individual	0.00
28	Dummy User27	dummy27@email.com	555-0027	2525 Error Ln	San Jose	California	USA	95101	2021-03-22	Individual	0.00
29	Dummy User28	dummy28@email.com	555-0028	2626 Crash Rd	Los Angeles	California	USA	90001	2021-03-22	Individual	0.00
30	Dummy User29	dummy29@email.com	555-0029	2727 Dev Blvd	San Francisco	California	USA	94105	2021-03-22	Individual	0.00
31	Dummy User30	dummy30@email.com	555-0030	2828 QA St	San Diego	California	USA	92101	2021-03-22	Individual	0.00
32	Dummy User31	dummy31@email.com	555-0031	2929 Test Ave	San Jose	California	USA	95101	2021-03-22	Individual	0.00
33	Bob Williams	bob@email.com	555-9876	456 Oak Rd	Houston	Texas	USA	77001	2019-11-10	Business	200000.00
34	Dummy User32	dummy32@email.com	555-0032	3030 Error Dr	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
35	Dummy User33	dummy33@email.com	555-0033	3131 Bug Ln	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
36	Dummy User34	dummy34@email.com	555-0034	3232 Crash Rd	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
37	Dummy User35	dummy35@email.com	555-0035	3333 Loop Blvd	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
38	Dummy User36	dummy36@email.com	555-0036	3434 Dev St	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
39	Dummy User37	dummy37@email.com	555-0037	3535 QA Ave	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
40	Dummy User38	dummy38@email.com	555-0038	3636 Test Dr	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
41	Dummy User39	dummy39@email.com	555-0039	3737 Error Ln	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
42	Dummy User40	dummy40@email.com	555-0040	3838 Crash Rd	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
43	Dummy User41	dummy41@email.com	555-0041	3939 Dev Blvd	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
44	Dummy User42	dummy42@email.com	555-0042	4040 QA St	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
45	Dummy User43	dummy43@email.com	555-0043	4141 Test Ave	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
46	Dummy User44	dummy44@email.com	555-0044	4242 Error Dr	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
47	Dummy User45	dummy45@email.com	555-0045	4343 Bug Ln	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
48	Dummy User46	dummy46@email.com	555-0046	4444 Crash Rd	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
49	Dummy User47	dummy47@email.com	555-0047	4545 Loop Blvd	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
50	Dummy User48	dummy48@email.com	555-0048	4646 Dev St	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
51	Dummy User49	dummy49@email.com	555-0049	4747 QA Ave	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
52	Dummy User50	dummy50@email.com	555-0050	4848 Test Dr	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
53	Dummy User51	dummy51@email.com	555-0051	4949 Error Ln	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
54	Dummy User52	dummy52@email.com	555-0052	5050 Crash Rd	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
55	Dummy User53	dummy53@email.com	555-0053	5151 Dev Blvd	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
56	Dummy User54	dummy54@email.com	555-0054	5252 QA St	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
57	Dummy User55	dummy55@email.com	555-0055	5353 Test Ave	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
58	Dummy User56	dummy56@email.com	555-0056	5454 Error Dr	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
59	Dummy User57	dummy57@email.com	555-0057	5555 Bug Ln	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
60	Dummy User58	dummy58@email.com	555-0058	5656 Crash Rd	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
61	Dummy User59	dummy59@email.com	555-0059	5757 Loop Blvd	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
62	Dummy User60	dummy60@email.com	555-0060	5858 Dev St	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
63	Dummy User61	dummy61@email.com	555-0061	5959 QA Ave	Houston	Texas	USA	77001	2021-03-22	Individual	0.00
64	Dummy User62	dummy62@email.com	555-0062	6060 Test Dr	Dallas	Texas	USA	75201	2021-03-22	Individual	0.00
65	Dummy User63	dummy63@email.com	555-0063	6161 Error Ln	Austin	Texas	USA	78701	2021-03-22	Individual	0.00
100	Charlie Brown	charlie@example.com	555-8888	789 Executive Ave	New York	New York	USA	10001	2018-05-01	Business	600000.00
200	Ultra Corp	ultra@corporate.com	555-7777	1000 CEO Blvd	New York	New York	USA	10005	2015-08-20	Business	999000000.00
300	Small Biz LLC	smallbiz@example.com	555-1111	100 Main St	Boston	Massachusetts	USA	02108	2020-03-15	Business	100000.00
301	Local Co	localco@example.com	555-2222	200 Market St	Philadelphia	Pennsylvania	USA	19106	2021-07-22	Business	100000.00
302	Metro Corp	metrocorp@example.com	555-3333	300 Wall St	New York	New York	USA	10005	2019-11-10	Business	100000.00
400	Elena Martinez	elena@email.com	555-4444	500 Maple Rd	Burlington	Vermont	USA	05401	2017-09-05	Individual	999000000.00
500	Hyper Buyer	hyper@buyer.com	555-5555	1 Infinite Loop	Cupertino	California	USA	95014	1850-01-01	Business	99999999999.00
600	MegaCorp Industries	megacorp@biz.com	555-6666	5000 Executive Park	Chicago	Illinois	USA	60601	2010-04-15	Business	1000000.00
700	Alaska Tundra Services	tundra@alaska.gov	907-555-0199	101 Snowstorm Ave	Anchorage	AK	USA	99501	2022-12-25	Business	750000.00
800	Interstellar Empire	empire@universe.gov	123-456-7890	1 Galactic Center	Coruscant	Outer Rim	Galactic Republic	00000	2023-01-01	Business	9999999999999.00
900	GreenField Co.	greenfield@biz.com	555-0000	789 Garden St	Denver	Colorado	USA	80202	2019-02-14	Business	200000.00
1000	City Park Management	parks@city.gov	555-7777	100 Greenway	London	England	UK	SW1A 1AA	2021-05-12	Business	150000.00
1100	HighMaintenance LLC	high@service.com	555-8888	789 Breakdown Ave	Chicago	Illinois	USA	60601	2022-01-10	Business	500000.00
1200	BulkBuy Inc	bulk@buy.com	555-9999	1000 Volume Ave	Vancouver	BC	Canada	V5K 0A1	2022-01-01	Business	5000000.00
1201	BulkBuyer LLC	bulk@buy.com	555-9999	1000 Volume Ave	Vancouver	BC	Canada	V5K 0A1	2022-01-01	Business	5000000.00
1202	LawnService Co	service@lawn.com	555-8888	789 Greenway	Chicago	Illinois	USA	60601	2020-05-15	Business	200000.00
1203	Seattle Lawn Care	seattle@lawn.com	555-7777	1 Rainy St	Seattle	Washington	USA	98101	2021-03-15	Business	150000.00
1204	Seattle Lawn Service	seattle@service.com	555-6666	500 Rain St	Seattle	Washington	USA	98105	2022-01-10	Business	500000.00
999999	Mars Corp	mars@corporate.com	1234567890	1 Mars Road	Mars City	Mars State	Mars Country	100000	2020-01-01	Business	1000000000000.00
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
-- Data for Name: lawn_mowers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lawn_mowers (mower_id, manufacturer_id, model, year, weight, cutting_width, cutting_height_adjustment, power_source, engine_power, battery_capacity, run_time, wheel_size, price, blade_material, blade_length, blade_weight, blade_angle, ground_clearance, turning_radius) FROM stdin;
1	1	GT-X1000	2022	35.50	50.00	Manual	Gasoline	7.50	\N	\N	10.00	1200.00	Steel	55.00	2.50	30.00	4.50	0.80
2	2	ManualPro	2023	20.00	45.00	Fixed	Manual	\N	\N	\N	8.00	300.00	Steel	40.00	1.50	30.00	5.00	0.50
3	3	GlobalManualX	2023	22.00	48.00	Adjustable	Manual	\N	\N	\N	8.50	350.00	Aluminum	42.00	1.80	35.00	6.00	0.60
4	4	EcoManualPro	2023	24.00	50.00	Fixed	Manual	\N	\N	\N	9.00	400.00	Carbon Fiber	45.00	2.00	40.00	5.50	0.70
5	5	PrecisionManual	2023	26.00	52.00	Adjustable	Manual	\N	\N	\N	9.50	450.00	Titanium	48.00	2.20	45.00	5.00	0.80
6	6	UltraLift 2000	2023	50.00	60.00	Hydraulic	Gasoline	10.00	\N	\N	12.00	2000.00	Carbon Steel	60.00	3.00	35.00	8.00	1.20
7	7	PolarGas 3000	2023	45.00	55.00	Hydraulic	Gasoline	12.00	\N	\N	10.00	2500.00	Tungsten Steel	65.00	3.20	38.00	10.00	1.00
9	9	ManualPro-2000	2022	18.50	40.00	Fixed	Manual	\N	\N	\N	7.00	250.00	Stainless Steel	35.00	1.20	25.00	3.80	0.40
10	10	EcoBlade X-9	2023	12.00	50.00	Stepless	Battery	\N	1.00	430	8.00	899.99	Graphene	45.00	0.80	30.00	4.00	0.50
11	11	Gasser 2000	2023	50.00	45.00	Manual	Gasoline	5.00	\N	\N	10.00	500.00	Steel	50.00	2.00	30.00	5.00	0.80
12	12	TitanBlade 5000	2023	2000.00	300.00	Hydraulic	Gasoline	500.00	\N	\N	50.00	50000.00	Tungsten Carbide	200.00	100.00	45.00	50.00	5.00
13	13	EcoBattery Pro-X	2023	35.00	55.00	Digital	Battery	\N	50.00	30	12.00	1200.00	Carbon Fiber	60.00	2.80	35.00	7.00	0.90
14	14	Contradict X-1	2023	1200.00	80.00	Fixed	Manual	\N	\N	\N	20.00	15000.00	Lead	150.00	50.00	45.00	30.00	0.50
15	15	BudgetBlade Mini	2023	40.00	45.00	Manual	Gasoline	5.00	\N	\N	8.00	10000.00	Aluminum	40.00	1.50	25.00	4.00	0.60
16	16	TurboBlade X	2022	32.00	52.00	Hydraulic	Gasoline	8.00	\N	\N	10.50	1300.00	Aluminum	65.00	3.00	32.00	4.80	0.85
17	17	UltraRepair Testbed	2023	40.00	60.00	Adjustable	Gasoline	10.00	\N	\N	12.00	2000.00	Steel	70.00	3.50	40.00	5.00	1.00
18	18	GasolineBlade X5	2023	40.00	50.00	Manual	Gasoline	5.00	\N	\N	10.00	1500.00	Steel	60.00	3.00	35.00	5.00	0.80
19	1	EcoBlade 5000	2023	30.00	45.00	Adjustable	Battery	\N	5.00	60	8.00	800.00	Carbon Fiber	50.00	2.00	30.00	4.50	0.60
20	1	UltraQuiet X1	2023	35.00	50.00	Stepless	Battery	\N	4.50	45	10.00	1200.00	Graphene	60.00	2.50	35.00	5.00	0.70
21	28	WallClimber X	2023	50.00	40.00	Fixed	Battery	\N	10.00	30	12.00	5000.00	Tungsten	50.00	5.00	90.00	20.00	0.50
22	29	ElectroBeast X	2023	40.00	60.00	AI-Controlled	Battery	\N	100.00	60	12.00	3000.00	Graphene	70.00	3.00	45.00	6.00	1.00
23	29	GasGuzzler Mini	2023	35.00	55.00	Manual	Gasoline	5.00	\N	\N	10.00	1500.00	Aluminum	50.00	2.00	30.00	4.50	0.70
24	30	ElectroMax X	2023	40.00	60.00	AI-Controlled	Battery	\N	120.00	90	12.00	3000.00	Graphene	70.00	3.00	45.00	6.00	1.00
25	30	GasGuzzler Pro	2023	35.00	55.00	Manual	Gasoline	5.00	\N	\N	10.00	1500.00	Aluminum	50.00	2.00	30.00	4.50	0.70
26	31	SilentBlade Pro	2023	28.00	50.00	Digital	Battery	\N	50.00	90	8.00	1200.00	Carbon Fiber	60.00	1.80	30.00	4.00	0.50
27	32	OrbitBlade X1	2023	1000.00	999.00	Quantum	Battery	\N	2500.00	100000	50.00	9999999.99	Graphene	999.00	100.00	90.00	100.00	10.00
28	33	OrbitBlade X2	2023	999.99	999.99	Quantum	Battery	\N	2500.00	1000000	99.99	9999999.99	Graphene	999.99	99.99	90.00	99.99	9.99
29	34	BudgetBlade Mini	2023	20.00	30.00	Fixed	Battery	\N	10.00	60	6.00	100.00	Steel	25.00	1.00	20.00	3.00	0.50
30	35	MiniBlade Pro	2023	20.00	30.00	Fixed	Battery	\N	10.00	60	6.00	100.00	Steel	25.00	1.00	20.00	3.00	0.50
31	36	TurboGas 3000	2023	40.00	50.00	Hydraulic	Gasoline	2.00	\N	1	10.00	1500.00	Steel	60.00	3.00	35.00	5.00	0.80
32	37	ManualBlade Pro	2023	18.00	40.00	Mechanical	Manual	\N	\N	\N	7.00	200.00	Steel	50.00	1.20	40.00	3.50	0.40
33	38	MiniBlade X	2023	15.00	30.00	Mechanical	Manual	\N	\N	\N	6.00	1000.00	Steel	40.00	0.80	40.00	3.00	0.30
34	39	EcoBlade Turbo	2023	30.00	45.00	Mechanical	Electric	\N	10.00	60	8.00	800.00	Aluminum	50.00	2.00	35.00	4.00	0.60
35	40	TitanBlade X	2023	1000.00	80.00	Fixed	Gasoline	500.00	\N	\N	2.00	50000.00	Tungsten Carbide	200.00	100.00	45.00	50.00	5.00
999999	1	Mars_Exporter	2023	1000000.00	100.00	Manual	Gasoline	10.00	0.00	\N	12.00	1.00	Steel	50.00	5.00	30.00	10.00	1.50
\.


--
-- Data for Name: lawn_mowers_copy1; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lawn_mowers_copy1 (mower_id, manufacturer_id, model, year, weight, cutting_width, cutting_height_adjustment, power_source, engine_power, battery_capacity, run_time, wheel_size, price, blade_material, blade_length, blade_weight, blade_angle, ground_clearance, turning_radius) FROM stdin;
\.


--
-- Data for Name: lawn_mowers_copy2; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lawn_mowers_copy2 (mower_id, manufacturer_id, model, year, weight, cutting_width, cutting_height_adjustment, power_source, engine_power, battery_capacity, run_time, wheel_size, price, blade_material, blade_length, blade_weight, blade_angle, ground_clearance, turning_radius) FROM stdin;
\.


--
-- Data for Name: maintenance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenance (maintenance_id, mower_id, maintenance_date, maintenance_type, cost, description, service_center, technician, next_maintenance_date, labor_cost, parts_cost) FROM stdin;
1	1	2023-07-01	Routine	150.00	Oil change and blade sharpening	Lawn Care Center	Mike Johnson	2024-07-01	100.00	50.00
2	9	2023-09-01	Routine	50.00	Blade sharpening	LawnCare Hub	Tom Green	2024-09-01	30.00	20.00
3	14	2023-11-15	Replacement	15000.00	Complete engine replacement	HeavyDuty Service Center	John Mechanic	2024-11-15	5000.00	10000.00
4	14	2023-12-25	Replacement	1500000.00	Complete nuclear engine replacement with quantum parts	Quantum Repair Hub	Dr. High Cost	2024-12-25	500000.00	1000000.00
5	14	2024-01-20	Routine	5000.00	Manual labor intensive adjustment	Premium Service Center	Expert Technician	2025-01-20	4000.00	1000.00
6	15	2024-02-01	Repair	6000.00	Complete carburetor rebuild and blade replacement	Global Service Network	Senior Engineer Davis	2025-02-01	4000.00	2000.00
7	16	2023-03-10	Routine	180.00	General servicing	Northern Service Hub	Technician Anne	2024-03-10	120.00	60.00
8	16	2023-04-15	Replacement	750.00	High-performance blade upgrade	Northern Service Hub	Technician Anne	2024-04-15	450.00	300.00
9	17	2023-06-10	Repair	500.00	Engine tune-up	ExtremeService Center	Tech A	2024-06-10	300.00	200.00
10	17	2023-07-20	Repair	1000.00	Critical blade recalibration	ExtremeService Center	Tech B	2024-07-20	900.00	100.00
11	17	2023-08-01	Repair	500.00	Standard engine repair	ExtremeService Center	Tech A	2024-08-01	200.00	300.00
12	17	2023-09-01	Repair	600.00	Fuel system overhaul	ExtremeService Center	Tech A	2024-09-01	300.00	300.00
13	17	2023-10-01	Repair	1000.00	Transmission replacement	ExtremeService Center	Tech A	2024-10-01	600.00	400.00
14	17	2023-11-01	Repair	1000.00	Quantum blade recalibration	ExtremeService Center	Tech C	2024-11-01	900.00	100.00
200	1	2023-01-01	Repair	500.00	\N	Service A	Tech X	2024-01-01	200.00	300.00
201	1	2023-02-01	Repair	600.00	\N	Service A	Tech X	2024-02-01	240.00	360.00
202	1	2023-03-01	Repair	700.00	\N	Service A	Tech X	2024-03-01	280.00	420.00
203	1	2023-04-01	Repair	800.00	\N	Service A	Tech X	2024-04-01	320.00	480.00
204	1	2023-05-01	Repair	900.00	\N	Service A	Tech X	2024-05-01	360.00	540.00
205	1	2023-06-01	Repair	1000.00	\N	Service A	Tech X	2024-06-01	400.00	600.00
206	1	2023-07-01	Repair	1100.00	\N	Service A	Tech X	2024-07-01	440.00	660.00
207	1	2023-08-01	Repair	1200.00	\N	Service A	Tech X	2024-08-01	480.00	720.00
208	1	2023-09-01	Repair	1300.00	\N	Service A	Tech X	2024-09-01	520.00	780.00
209	1	2023-10-01	Repair	1400.00	\N	Service A	Tech X	2024-10-01	560.00	840.00
210	1	2023-11-01	Repair	1000.00	\N	Service A	Tech Y	2024-11-01	1000.00	100.00
600	1	2023-10-01	Replacement	1200.00	\N	QuickFix Service	Tech Z	2024-03-15	400.00	800.00
700	1	2023-01-01	Routine	10.00	\N	BudgetFix	Tech A	2024-01-01	5.00	5.00
701	1	2023-02-01	Routine	10.00	\N	BudgetFix	Tech A	2024-02-01	5.00	5.00
702	1	2023-03-01	Routine	10.00	\N	BudgetFix	Tech A	2024-03-01	5.00	5.00
703	1	2023-04-01	Routine	10.00	\N	BudgetFix	Tech A	2024-04-01	5.00	5.00
704	1	2023-05-01	Replacement	400000.00	\N	PremiumService	Senior Tech	2024-05-01	400001.00	1.00
800	2	2023-06-01	Replacement	400001.00	\N	HyperService	Dr. Overkill	2024-06-01	400000.00	1.00
900	3	2023-07-01	Replacement	100.00	\N	UniqueService	Expert Tech	2024-07-01	1000001.00	1.00
999999	1	2023-10-01	Repair	100.00	Negative parts cost for testing	Test Service Center	John Doe	\N	\N	-50.00
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, name, country, founded_year, revenue, employee_count, market_cap, production_volume_total, "r&d_spending", profit_margin, website, headquarters, ceo) FROM stdin;
1	GreenTech Mowers	USA	2005	500000000.00	2000	1000000000.00	500000	50000000.00	15.50	www.greentech.com	123 Innovation Drive, Chicago	John Smith
2	Manual Mowers Co.	USA	2010	200000000.00	800	500000000.00	200000	10000000.00	12.00	www.manualmowers.com	456 Green St, Portland	Sarah Lee
3	Global Mowers Inc	USA	1998	1500000000.00	5000	3000000000.00	1500000	200000000.00	18.00	www.globalmowers.com	789 Industrial Ave, Chicago	David Chen
4	EcoBlade Ltd	Canada	2012	800000000.00	1200	1500000000.00	800000	50000000.00	14.50	www.ecoblade.ca	321 Greenway, Toronto	Emily Wilson
5	Precision Tools Co	Germany	1985	2000000000.00	3000	4000000000.00	300000	300000000.00	22.00	www.precisiontools.de	678 Engineering St, Berlin	Lars Müller
6	Premium LawnTech	USA	2000	1000000000.00	3000	5000000000.00	100000	200000000.00	20.00	www.premiumlawntech.com	888 Innovation Blvd, San Jose	Robert Davis
7	Arctic Mowers Inc	USA	1995	300000000.00	1200	800000000.00	50000	30000000.00	17.00	www.arcticmowers.com	701 Permafrost Dr, Anchorage, AK	Michael Frost
8	HyperTech Motors	USA	2100	999999999999.99	1000000	9999999999999.99	1	99999999999.99	99.90	www.hypertech.mars	1 Mars Base, Valles Marineris	AI Overlord
9	ManualMaster	USA	1990	150000000.00	450	300000000.00	80000	12000000.00	10.50	www.manualmaster.com	456 Handcraft Ave, Denver	James Smith
10	NanoTech Power	Japan	2008	800000000.00	1500	2000000000.00	120000	150000000.00	18.00	www.nanotechpower.jp	555 Robotics St, Tokyo	Dr. Akira Sato
11	GasPower Inc	Germany	1980	400000000.00	1800	900000000.00	300000	40000000.00	16.00	www.gaspower.de	777 Engine St, Stuttgart	Hans Meier
12	HeavyDuty Motors	USA	1975	2000000000.00	5000	8000000000.00	50000	500000000.00	19.00	www.heavydutymotors.com	1 Titan Ave, Detroit	William Titan
13	EcoBattery GmbH	Germany	2015	750000000.00	2500	1800000000.00	150000	90000000.00	13.50	www.ecobattery.de	123 Voltage Str, Munich	Dr. Lena Weber
14	Contradiction Engineering	USA	2020	100000000.00	50	200000000.00	100	5000000.00	5.00	www.contradict.com	1 Paradox Way, New York	Dr. Logic Error
15	BudgetBlade Ltd	UK	2003	200000000.00	800	500000000.00	200000	15000000.00	12.00	www.budgetblade.co.uk	88 Cheap Rd, Manchester	Emma Costcut
16	Kinetic Dynamics	Canada	2001	300000000.00	1200	800000000.00	150000	40000000.00	14.00	www.kineticdynamics.ca	789 Torque Ave, Toronto	Dr. Motion
17	ExtremeService Corp	USA	1998	500000000.00	3000	2000000000.00	80000	60000000.00	18.00	www.extremeservice.com	456 Critical St, Chicago	Dr. Anomaly
18	GasolineTech	Germany	1980	1000000000.00	2000	3000000000.00	100000	200000000.00	20.00	www.gasolinetech.de	777 Engine St, Stuttgart	Dr. Engine
19	Precision Engineering Co	USA	1995	1000000000.00	5000	3000000000.00	200000	50000000.00	5.00	www.precisioneng.com	100 Innovation Park, Boston	Dr. John Profit
20	SmartTech Inc	Japan	2000	1000000000.00	5000	2500000000.00	150000	20000000.00	5.00	www.smartech.jp	500 Tech Blvd, Tokyo	Dr. Kim Profit
21	超速制造公司	中国	2024	2000000000.00	10000	5000000000.00	1000000	100000000.00	8.00	www.rapidblade.cn	1 速度工厂, 深圳	刘快手
22	HyperProfit Corp	USA	2020	100000000.00	500	500000000.00	100000	100000000.00	999.99	www.hyperprofit.com	1 Financial Tower, Wall Street	Mr. Money Magic
23	Innovation Overdrive	USA	2021	1000000.00	1000	500000000.00	5000	101000000.00	5.00	www.innovationod.com	777 Quantum Lab, Silicon Valley	Dr. Future Tech
24	Quantum Research Lab	USA	2022	999999.99	100	1000000000.00	5000	999999990.01	0.00	www.quantumlabs.com	888 Innovation Hub, San Francisco	Dr. Black Hole
25	HyperTech Innovations	Germany	2023	888888.88	80	900000000.00	4000	888888880.00	0.00	www.hypertech.de	777 Quantum Str, Munich	Prof. Time Travel
26	InnovateTech Inc	USA	2020	10000000.00	9	500000000.00	10000	600000.00	10.00	www.innovatetech.com	123 Innovation Drive, Silicon Valley	Dr. Tech Leader
27	Extreme R&D Corp	USA	2020	50000000.00	500	95000000.00	5000	960000000.00	5.00	www.extremerd.com	456 Tech Street, Silicon Valley	Dr. Innovation
28	GravityDefy Co	USA	2023	1000000000.00	100	500000000.00	1000	50000000.00	15.00	www.gravitydefy.com	1 Vertical Wall, New York	Dr. Impossible
29	FutureEnergy Inc	USA	2020	2000000000.00	1500	6000000000.00	50000	300000000.00	20.00	www.futureenergy.com	1 Quantum Drive, San Jose	Dr. Battery
30	FutureEnergy Inc	USA	2020	2000000000.00	1500	6000000000.00	50000	300000000.00	20.00	www.futureenergy.com	1 Quantum Drive, San Jose	Dr. Battery
31	SilentBlade Co	Germany	2018	1500000000.00	2000	4000000000.00	80000	200000000.00	18.00	www.silentblade.de	10 Quiet Street, Munich	Dr. Acoustic
32	SpaceTech Mowers	USA	2025	9999999999.99	100000	99999999999.99	1	9999999999.99	99.90	www.spacetechmowers.com	1 Orbit Station, Low Earth Orbit	AI Overlord
33	SpaceTech Mowers	USA	2025	9999999999.99	100000	99999999999.99	1	9999999999.99	99.90	www.spacetechmowers.com	1 Orbit Station, Low Earth Orbit	AI Overlord
34	BudgetMower Co	Canada	2020	10000000.00	50	5000000.00	1000	100000.00	5.00	www.budgetmower.ca	1 Cheap St, Toronto	Mr. Cost Cutter
35	TinyMower Inc	Canada	2020	10000000.00	50	5000000.00	1000	100000.00	5.00	www.tinymower.ca	50 Budget Ave, Toronto	Mr. Penny Pincher
36	GasPower Dynamics	USA	1990	500000000.00	2000	1000000000.00	100000	50000000.00	15.00	www.gaspowerdynamics.com	500 Horsepower Dr, Detroit	Dr. Vibration
37	ManualMowers Inc	USA	1985	200000000.00	800	500000000.00	200000	15000000.00	12.00	www.manualmowers.com	100 Handcraft Ave, Portland	James Carpenter
38	TinyProduction Ltd	USA	2000	100000000.00	100	300000000.00	100	5000000.00	8.00	www.tinyproduction.com	1 Small Factory, Seattle	Mr. Low Output
39	EcoBlade Tech	Germany	2015	800000000.00	1200	2000000000.00	50000	100000000.00	14.00	www.ecoblade.de	777 GreenTech St, Berlin	Dr. Energy
40	HeavyMower Inc	USA	2010	1000000000.00	2000	3000000000.00	5000	200000000.00	18.00	www.heavymower.com	1 Heavy St, Detroit	Dr. Pressure
999999	Test Manufacturer	USA	2020	100000000.00	100	1000000000.00	5000	100000000.00	10000.00	www.testmanufacturer.com	123 Test Street, Test City	John Doe
\.


--
-- Data for Name: performance_metrics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance_metrics (performance_id, mower_id, cutting_efficiency, noise_level, fuel_consumption, battery_life, vibration_level, blade_speed, mulching_capability, self_propelled, slope_handling, energy_efficiency, torque, acceleration, deceleration) FROM stdin;
1	1	999.99	85.00	0.50	\N	2.30	3000	1	1	15.00	\N	8.70	1.20	0.90
2	10	999.99	65.00	\N	1000	0.80	4500	1	1	25.00	92.00	\N	2.00	1.50
3	12	999.99	120.00	50.00	\N	10.00	100000	1	1	45.00	30.00	5000.00	10.00	8.00
4	13	800.00	85.00	\N	500	3.00	100000	1	1	35.00	75.00	500.00	5.00	4.00
6	16	999.99	87.00	0.55	\N	2.50	3200	1	1	16.00	\N	9.00	1.30	0.95
18	18	800.00	85.00	0.50	\N	2.00	2626	1	1	15.00	80.00	10.00	1.50	0.70
19	19	800.00	60.00	\N	500	0.50	4000	1	1	20.00	85.00	\N	1.80	1.20
20	20	900.00	95.00	\N	300	3.00	4500	1	1	25.00	88.00	\N	2.00	1.50
21	21	100.00	80.00	\N	100	1.00	3000	1	1	90.00	85.00	250.00	10.00	5.00
22	21	50.00	100.00	\N	50	10.00	5000	1	1	90.00	50.00	1000.00	98.00	98.00
23	21	40.00	105.00	\N	40	12.00	6000	1	1	90.00	40.00	1200.00	100.00	100.00
24	22	999.99	70.00	\N	500	0.80	5000	1	1	30.00	95.00	150.00	5.00	4.00
25	23	800.00	90.00	0.10	\N	2.50	3000	1	1	20.00	\N	80.00	2.00	1.50
26	24	999.99	70.00	\N	600	0.80	5000	1	1	30.00	95.00	150.00	5.00	4.00
27	25	999.99	90.00	0.20	\N	2.50	3000	1	1	20.00	\N	80.00	2.00	1.50
28	26	850.00	50.00	\N	300	2.40	3500	1	1	15.00	80.00	\N	1.20	0.90
29	27	999.99	10.00	\N	109500	0.10	100000	1	1	90.00	101.00	\N	0.10	0.05
31	28	999.99	10.00	\N	109500	0.10	100000	1	1	90.00	101.00	\N	0.10	0.05
32	31	999.99	85.00	0.60	\N	4.90	3000	1	1	15.00	30.00	100.00	2.00	1.50
33	34	800.00	65.00	\N	500	0.80	3000	1	1	25.00	85.00	15.00	1.50	1.00
34	35	999.99	120.00	50.00	\N	10.00	1000	1	1	35.00	30.00	5000.00	10.00	8.00
\.


--
-- Data for Name: sales; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sales (sale_id, mower_id, sale_date, sale_price, quantity, customer_id, discount, tax_rate, total_price, payment_method, shipping_cost, warranty_period) FROM stdin;
1	1	2023-06-15	1200.00	2	1	5.00	7.50	2457.00	Credit Card	25.00	24
2	2	2023-10-01	300.00	1	100	0.00	8.50	325.50	Bank Transfer	20.00	12
3	3	2023-05-10	350.00	10000	200	5.00	9.00	3500000.00	Bank Transfer	5000.00	24
4	4	2023-06-15	400.00	15000	200	3.00	8.00	6000000.00	Credit Card	7500.00	18
5	5	2023-07-20	450.00	25000	200	2.00	7.50	11250000.00	Bank Transfer	10000.00	36
6	6	2023-09-01	2000.00	500	600	0.00	8.00	1080000.00	Bank Transfer	10000.00	36
7	7	2023-01-15	2500.00	20	700	5.00	0.00	50000.00	Bank Transfer	1500.00	48
8	9	2023-08-22	250.00	5	900	2.00	7.00	1312.50	Credit Card	15.00	18
9	15	2023-03-15	10000.00	1	1000	0.00	20.00	12000.00	Bank Transfer	500.00	12
10	17	2023-05-01	2000.00	1	1100	0.00	8.00	2160.00	Bank Transfer	100.00	24
11	29	2023-05-15	100.00	10000	1200	0.00	13.00	1013000.00	Bank Transfer	0.51	12
12	30	2023-06-20	100.00	1	1201	0.00	13.00	1013000.00	Bank Transfer	500.01	12
13	31	2023-07-10	1500.00	2	1202	5.00	8.00	3240.00	Bank Transfer	50.00	24
14	32	2023-06-01	200.00	5	1203	5.00	10.00	1050.00	Credit Card	25.00	18
15	33	2023-08-01	1000.00	600	1204	0.00	10.00	600000.00	Bank Transfer	0.50	12
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: lawn_mowers_copy1 lawn_mowers_copy1_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lawn_mowers_copy1
    ADD CONSTRAINT lawn_mowers_copy1_pkey PRIMARY KEY (mower_id);


--
-- Name: lawn_mowers_copy2 lawn_mowers_copy2_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lawn_mowers_copy2
    ADD CONSTRAINT lawn_mowers_copy2_pkey PRIMARY KEY (mower_id);


--
-- Name: lawn_mowers lawn_mowers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lawn_mowers
    ADD CONSTRAINT lawn_mowers_pkey PRIMARY KEY (mower_id);


--
-- Name: maintenance maintenance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance
    ADD CONSTRAINT maintenance_pkey PRIMARY KEY (maintenance_id);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturer_id);


--
-- Name: performance_metrics performance_metrics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance_metrics
    ADD CONSTRAINT performance_metrics_pkey PRIMARY KEY (performance_id);


--
-- Name: sales sales_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sales
    ADD CONSTRAINT sales_pkey PRIMARY KEY (sale_id);


--
-- PostgreSQL database dump complete
--

