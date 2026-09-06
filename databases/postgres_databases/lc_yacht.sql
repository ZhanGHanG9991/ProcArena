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
-- Name: charters; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.charters (
    charter_id integer NOT NULL,
    yacht_id integer NOT NULL,
    customer_id integer NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    total_cost numeric(15,2) NOT NULL,
    deposit numeric(15,2) NOT NULL,
    payment_status text NOT NULL,
    charter_type text NOT NULL,
    passenger_count integer NOT NULL,
    additional_services text,
    insurance_coverage text NOT NULL,
    cancellation_policy text NOT NULL,
    special_requests text,
    charter_agreement text,
    check_in_status text NOT NULL,
    check_out_status text NOT NULL,
    payment_method text,
    discount_applied numeric(15,2),
    cancellation_reason text
);


ALTER TABLE public.charters OWNER TO postgres;

--
-- Name: crew; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.crew (
    crew_id integer NOT NULL,
    yacht_id integer NOT NULL,
    name character varying(100) NOT NULL,
    role text NOT NULL,
    nationality character varying(50) NOT NULL,
    date_of_birth date NOT NULL,
    experience_years integer NOT NULL,
    certification character varying(100),
    salary numeric(10,2) NOT NULL,
    contract_start_date date NOT NULL,
    contract_end_date date,
    emergency_contact_name character varying(100),
    emergency_contact_phone character varying(20),
    medical_conditions text,
    training_completed text,
    passport_number character varying(255),
    languages_spoken text,
    last_training_date date
);


ALTER TABLE public.crew OWNER TO postgres;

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
    registration_date date,
    customer_type text NOT NULL,
    company_name character varying(255),
    preferred_contact_method text DEFAULT 'Email'::text,
    loyalty_points integer DEFAULT 0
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
-- Name: performance_metrics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.performance_metrics (
    performance_id integer NOT NULL,
    yacht_id integer NOT NULL,
    fuel_efficiency numeric(6,2) NOT NULL,
    range numeric(8,2) NOT NULL,
    acceleration numeric(5,2) NOT NULL,
    deceleration numeric(5,2) NOT NULL,
    turning_radius numeric(6,2) NOT NULL,
    stability_index numeric(5,2) NOT NULL,
    noise_level numeric(5,2) NOT NULL,
    wave_handling numeric(5,2) NOT NULL,
    draft numeric(5,2) NOT NULL,
    kinetic_energy numeric(10,2),
    potential_energy numeric(10,2),
    moment_of_inertia numeric(10,2),
    test_date date,
    tested_by character varying(255),
    comments text
);


ALTER TABLE public.performance_metrics OWNER TO postgres;

--
-- Name: voyages; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.voyages (
    voyage_id integer NOT NULL,
    yacht_id integer NOT NULL,
    departure_port character varying(100) NOT NULL,
    destination_port character varying(100) NOT NULL,
    departure_date timestamp without time zone NOT NULL,
    arrival_date timestamp without time zone,
    distance numeric(8,2) NOT NULL,
    fuel_consumed numeric(8,2) NOT NULL,
    weather_conditions character varying(255),
    notes text,
    average_speed numeric(6,2),
    total_energy_consumed numeric(10,2),
    wave_height numeric(5,2),
    wind_speed numeric(5,2),
    captain_id integer,
    total_passengers integer,
    fuel_efficiency numeric(10,2),
    trip_type text DEFAULT 'Leisure'::text
);


ALTER TABLE public.voyages OWNER TO postgres;

--
-- Name: yachts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.yachts (
    yacht_id integer NOT NULL,
    manufacturer_id integer NOT NULL,
    model character varying(100) NOT NULL,
    year integer NOT NULL,
    length numeric(8,2) NOT NULL,
    width numeric(8,2) NOT NULL,
    weight numeric(10,2) NOT NULL,
    hull_material character varying(50) NOT NULL,
    engine_type text NOT NULL,
    engine_power numeric(8,2) NOT NULL,
    fuel_capacity numeric(8,2) NOT NULL,
    water_capacity numeric(8,2) NOT NULL,
    max_speed numeric(6,2) NOT NULL,
    passenger_capacity integer NOT NULL,
    price numeric(15,2) NOT NULL,
    displacement numeric(10,2) NOT NULL,
    drag_coefficient numeric(5,2) NOT NULL,
    hull_speed numeric(6,2) NOT NULL,
    buoyancy_force numeric(10,2) NOT NULL,
    center_of_gravity character varying(50) NOT NULL,
    last_maintenance_date date,
    status text DEFAULT 'Available'::text,
    insurance_policy_number character varying(255),
    warranty_expiry_date date
);


ALTER TABLE public.yachts OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: charters; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.charters (charter_id, yacht_id, customer_id, start_date, end_date, total_cost, deposit, payment_status, charter_type, passenger_count, additional_services, insurance_coverage, cancellation_policy, special_requests, charter_agreement, check_in_status, check_out_status, payment_method, discount_applied, cancellation_reason) FROM stdin;
1	1	1	2023-10-01	2023-10-07	15000.00	3000.00	Paid	Weekly	8	{"Catering": "Yes", "Water Sports": "Yes"}	Premium	Moderate	No special requests	Standard agreement	Completed	Pending	Credit Card	500.00	\N
2	2	2	2023-11-15	2023-11-20	12000.00	2500.00	Pending	Daily	6	{"Catering": "No", "Water Sports": "Yes"}	Basic	Flexible	Vegetarian meals	Standard agreement	Pending	Pending	Bank Transfer	0.00	Change of plans
3	3	3	2023-12-01	2023-12-10	20000.00	5000.00	Paid	Monthly	10	{"Catering": "Yes", "Water Sports": "No"}	Full	Strict	No special requests	Standard agreement	Completed	Completed	Credit Card	200.00	\N
4	4	4	2024-01-05	2024-01-12	18000.00	4000.00	Paid	Weekly	12	{"Catering": "Yes", "Water Sports": "Yes"}	Premium	Moderate	No special requests	Standard agreement	Pending	Pending	Cash	0.00	Weather conditions
5	5	5	2024-02-14	2024-02-18	9000.00	2000.00	Pending	Daily	4	{"Catering": "No", "Water Sports": "No"}	Basic	Flexible	No special requests	Standard agreement	Pending	Pending	Bank Transfer	300.00	\N
6	6	6	2024-03-01	2024-03-08	16000.00	3500.00	Paid	Weekly	8	{"Catering": "Yes", "Water Sports": "Yes"}	Premium	Moderate	No special requests	Standard agreement	Completed	Pending	Credit Card	0.00	Personal reasons
7	7	7	2024-04-10	2024-04-15	11000.00	2200.00	Pending	Daily	6	{"Catering": "No", "Water Sports": "Yes"}	Basic	Flexible	No special requests	Standard agreement	Pending	Pending	Cash	100.00	\N
8	8	8	2024-05-20	2024-05-27	17000.00	3800.00	Paid	Weekly	10	{"Catering": "Yes", "Water Sports": "Yes"}	Premium	Moderate	No special requests	Standard agreement	Completed	Pending	Bank Transfer	0.00	Health issues
9	9	9	2024-06-01	2024-06-30	25000.00	6000.00	Paid	Monthly	12	{"Catering": "Yes", "Water Sports": "Yes"}	Full	Strict	No special requests	Standard agreement	Pending	Pending	Credit Card	400.00	\N
10	10	10	2024-07-05	2024-07-12	19000.00	4200.00	Pending	Weekly	8	{"Catering": "Yes", "Water Sports": "No"}	Premium	Moderate	No special requests	Standard agreement	Pending	Pending	Cash	0.00	Unforeseen circumstances
11	1	1	2023-06-15	2023-06-22	20000.00	5000.00	Paid	Weekly	8	\N	Basic	Flexible	\N	\N	Pending	Pending	\N	\N	\N
12	1	1	2023-08-10	2023-08-17	25000.00	6000.00	Paid	Weekly	10	\N	Basic	Flexible	\N	\N	Pending	Pending	\N	\N	\N
13	1	1	2022-12-20	2022-12-27	18000.00	4500.00	Paid	Weekly	6	\N	Basic	Flexible	\N	\N	Pending	Pending	\N	\N	\N
5001	9	5	2024-07-10	2024-07-17	12000.00	3000.00	Paid	Weekly	15	{"crew": true, "food": true}	Premium	Flexible	请准备儿童座椅	standard agreement text	Pending	Pending	\N	\N	\N
\.


--
-- Data for Name: crew; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.crew (crew_id, yacht_id, name, role, nationality, date_of_birth, experience_years, certification, salary, contract_start_date, contract_end_date, emergency_contact_name, emergency_contact_phone, medical_conditions, training_completed, passport_number, languages_spoken, last_training_date) FROM stdin;
1	1	John Doe	Captain	American	1980-05-15	20	Master Mariner	8000.00	2023-01-01	2025-01-01	Jane Doe	+1234567890	None	Safety, Navigation	A12345678	English, Spanish	2023-08-01
2	2	Alice Smith	Chef	British	1990-08-22	10	Culinary Arts	5000.00	2023-02-01	2024-02-01	Bob Smith	+447700900123	None	Food Safety	B87654321	French, German	2023-07-15
3	3	Carlos Gomez	First Mate	Spanish	1985-03-10	15	Advanced Navigation	7000.00	2023-03-01	2025-03-01	Maria Gomez	+34911234567	None	Safety, Navigation	C112233445	Italian, Portuguese	2023-06-10
4	4	Emma Johnson	Engineer	Canadian	1988-11-05	12	Marine Engineering	7500.00	2023-04-01	2024-04-01	Michael Johnson	+16135551234	None	Mechanical Systems	D556677889	Russian, Chinese	2023-05-05
5	5	Liam Brown	Deckhand	Australian	1995-07-20	5	Deck Operations	4000.00	2023-05-01	2024-05-01	Olivia Brown	+61400123456	None	Safety, Deck Maintenance	E998877665	Japanese, Korean	2023-04-01
6	6	Sophia Lee	Steward	Korean	1992-09-12	8	Hospitality Management	4500.00	2023-06-01	2024-06-01	James Lee	+821012345678	None	Customer Service	F334455667	Arabic, Hindi	2023-03-15
7	7	Mohammed Ali	Medical Officer	Egyptian	1983-12-30	18	Medical Doctor	9000.00	2023-07-01	2025-07-01	Fatima Ali	+201002345678	None	Emergency Medicine	G778899001	Dutch, Swedish	2023-02-10
8	8	Anna Müller	Chef	German	1991-04-25	9	Culinary Arts	5200.00	2023-08-01	2024-08-01	Hans Müller	+4915123456789	None	Food Safety	H223344556	Greek, Turkish	2023-01-05
9	9	Yuki Tanaka	First Mate	Japanese	1987-06-18	14	Advanced Navigation	7200.00	2023-09-01	2025-09-01	Akira Tanaka	+81312345678	None	Safety, Navigation	I667788990	Polish, Czech	2022-12-01
10	10	Maria Silva	Engineer	Brazilian	1986-02-14	13	Marine Engineering	7600.00	2023-10-01	2024-10-01	Pedro Silva	+5511987654321	None	Mechanical Systems	J445566778	Finnish, Norwegian	2022-11-15
1200	12	David Wilson	Captain	British	1980-06-15	15	MCA Master 3000GT	120000.00	2020-01-01	2025-12-31	\N	+447712345678	\N	\N	\N	\N	\N
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, name, email, phone, address, city, state, country, postal_code, registration_date, customer_type, company_name, preferred_contact_method, loyalty_points) FROM stdin;
1	Michael Scott	michael.scott@example.com	+1234567890	123 Main St	Scranton	PA	USA	18503	2023-01-01	Individual	Ocean Adventures	Email	100
2	Pam Beesly	pam.beesly@example.com	+1987654321	456 Elm St	Scranton	PA	USA	18503	2023-02-01	Individual	Blue Horizon	Phone	50
3	Jim Halpert	jim.halpert@example.com	+1654321890	789 Oak St	Scranton	PA	USA	18503	2023-03-01	Individual	Sea Explorers	Email	75
4	Dwight Schrute	dwight.schrute@example.com	+1122334455	101 Beet Farm Rd	Scranton	PA	USA	18503	2023-04-01	Individual	Marine Ventures	Phone	120
5	Angela Martin	angela.martin@example.com	+1555666777	202 Cat Ln	Scranton	PA	USA	18503	2023-05-01	Individual	Wave Riders	Email	90
6	Kevin Malone	kevin.malone@example.com	+1444333222	303 Chili St	Scranton	PA	USA	18503	2023-06-01	Individual	Coastal Cruises	Phone	60
7	Andy Bernard	andy.bernard@example.com	+1777888999	404 Cornell Ave	Scranton	PA	USA	18503	2023-07-01	Individual	Deep Blue	Email	110
8	Stanley Hudson	stanley.hudson@example.com	+1666777888	505 Crossword Blvd	Scranton	PA	USA	18503	2023-08-01	Individual	Aqua Tours	Phone	80
9	Phyllis Vance	phyllis.vance@example.com	+1888999000	606 Knit St	Scranton	PA	USA	18503	2023-09-01	Individual	Oceanic Journeys	Email	95
10	Ryan Howard	ryan.howard@example.com	+1999888777	707 Temp St	Scranton	PA	USA	18503	2023-10-01	Individual	Sail Away	Phone	70
11	Michael Johnson	m.johnson@example.com	+447712345678	\N	\N	\N	\N	\N	\N	Individual	\N	Email	0
12	John Smith	john.smith@example.com	1234567890	123 Main St	New York	\N	USA	10001	2020-01-15	Individual	\N	Email	0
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
-- Data for Name: performance_metrics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.performance_metrics (performance_id, yacht_id, fuel_efficiency, range, acceleration, deceleration, turning_radius, stability_index, noise_level, wave_handling, draft, kinetic_energy, potential_energy, moment_of_inertia, test_date, tested_by, comments) FROM stdin;
1	1	12.50	500.00	2.50	2.00	30.00	8.50	65.00	4.50	2.20	150000.00	200000.00	5000.00	2023-09-01	John Doe	Test completed successfully.
2	2	11.00	450.00	2.30	1.80	28.00	8.00	68.00	4.00	2.00	140000.00	190000.00	4800.00	2023-09-05	Jane Smith	Minor issues detected.
3	3	13.00	550.00	2.70	2.20	32.00	9.00	62.00	5.00	2.50	160000.00	210000.00	5200.00	2023-09-10	Alice Brown	Performance within expected range.
4	4	12.00	480.00	2.40	1.90	29.00	8.20	66.00	4.20	2.10	145000.00	195000.00	4900.00	2023-09-15	Bob Johnson	Improved fuel efficiency.
5	5	11.50	470.00	2.20	1.70	27.00	7.80	70.00	3.80	1.90	135000.00	180000.00	4600.00	2023-09-20	Charlie Davis	Noise levels higher than expected.
6	6	12.80	520.00	2.60	2.10	31.00	8.80	63.00	4.80	2.30	155000.00	205000.00	5100.00	2023-09-25	Diana Evans	Stability index excellent.
7	7	11.20	460.00	2.10	1.60	26.00	7.50	72.00	3.50	1.80	130000.00	170000.00	4400.00	2023-09-30	Ethan Green	Acceleration needs improvement.
8	8	12.20	490.00	2.30	1.85	28.50	8.10	67.00	4.10	2.05	142000.00	192000.00	4850.00	2023-10-05	Fiona Harris	Wave handling exceptional.
9	9	13.50	580.00	2.80	2.30	33.00	9.20	60.00	5.20	2.60	165000.00	220000.00	5400.00	2023-10-10	George Lee	Draft depth optimal.
10	10	11.80	465.00	2.15	1.75	27.50	7.90	71.00	3.90	1.95	138000.00	185000.00	4700.00	2023-10-15	Hannah White	Kinetic energy within limits.
100	1001	200.00	500.00	5.00	4.00	20.00	95.00	80.00	4.00	1.20	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: voyages; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.voyages (voyage_id, yacht_id, departure_port, destination_port, departure_date, arrival_date, distance, fuel_consumed, weather_conditions, notes, average_speed, total_energy_consumed, wave_height, wind_speed, captain_id, total_passengers, fuel_efficiency, trip_type) FROM stdin;
1	1	Miami	Nassau	2023-10-01 08:00:00	2023-10-01 14:00:00	180.00	150.00	Clear	Smooth sailing	30.00	120000.00	1.50	10.00	1	8	2.50	Leisure
2	2	Fort Lauderdale	Key West	2023-11-15 09:00:00	2023-11-15 16:00:00	200.00	180.00	Partly Cloudy	Minor waves	25.00	140000.00	2.00	12.00	2	12	3.00	Business
3	3	San Diego	Catalina Island	2023-12-01 10:00:00	2023-12-01 18:00:00	220.00	200.00	Sunny	Calm seas	27.50	160000.00	1.80	11.00	3	10	2.80	Leisure
4	4	New York	Martha's Vineyard	2024-01-05 07:00:00	2024-01-05 15:00:00	250.00	220.00	Overcast	Moderate waves	28.00	170000.00	2.50	15.00	4	15	3.20	Research
5	5	Seattle	Victoria	2024-02-14 08:30:00	2024-02-14 17:00:00	230.00	210.00	Rainy	Rough seas	26.00	150000.00	3.00	18.00	5	6	2.00	Leisure
6	6	Los Angeles	Santa Barbara	2024-03-01 09:00:00	2024-03-01 14:00:00	150.00	120.00	Clear	Smooth sailing	30.00	110000.00	1.20	8.00	6	20	3.50	Business
7	7	Boston	Portland	2024-04-10 07:30:00	2024-04-10 16:00:00	240.00	230.00	Foggy	Low visibility	24.00	180000.00	2.80	14.00	7	9	2.70	Leisure
8	8	San Francisco	Monterey	2024-05-20 08:00:00	2024-05-20 15:00:00	210.00	190.00	Sunny	Calm seas	28.00	160000.00	1.50	10.00	8	14	3.10	Research
9	9	Charleston	Savannah	2024-06-01 09:00:00	2024-06-01 17:00:00	260.00	240.00	Partly Cloudy	Moderate waves	27.00	190000.00	2.20	13.00	9	7	2.30	Leisure
10	10	Houston	Galveston	2024-07-05 08:30:00	2024-07-05 16:30:00	200.00	180.00	Clear	Smooth sailing	25.00	140000.00	1.80	11.00	10	18	3.40	Business
100	1001	Port A	Port B	2024-06-01 00:00:00	2024-06-05 00:00:00	1000.00	2000.00	Clear	\N	20.00	\N	\N	\N	\N	\N	\N	Leisure
12000	12	Monaco	Saint-Tropez	2023-07-15 09:00:00	2023-07-15 12:30:00	85.00	420.50	Moderate Breeze	\N	\N	\N	2.50	32.50	1200	8	\N	Leisure
12001	12	Saint-Tropez	Cannes	2023-07-20 14:00:00	2023-07-20 16:45:00	55.00	380.75	大风	\N	\N	\N	3.10	35.20	1200	6	\N	Leisure
\.


--
-- Data for Name: yachts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.yachts (yacht_id, manufacturer_id, model, year, length, width, weight, hull_material, engine_type, engine_power, fuel_capacity, water_capacity, max_speed, passenger_capacity, price, displacement, drag_coefficient, hull_speed, buoyancy_force, center_of_gravity, last_maintenance_date, status, insurance_policy_number, warranty_expiry_date) FROM stdin;
1	1	Sunseeker 75	2020	22.86	5.80	45.00	Fiberglass	Inboard	1500.00	5000.00	1000.00	35.00	12	2500000.00	50.00	0.45	30.00	500000.00	12,5,3	2024-02-01	Available	INS20250123001	2025-01-23
2	2	Azimut 70	2019	21.50	5.50	42.00	Fiberglass	Inboard	1400.00	4800.00	950.00	34.00	10	2300000.00	48.00	0.47	29.00	480000.00	11,4.8,2.8	2024-02-23	Available	INS20250123002	2025-01-23
3	3	Princess 68	2021	20.80	5.30	40.00	Fiberglass	Inboard	1450.00	4900.00	980.00	33.00	12	2400000.00	47.00	0.46	28.00	470000.00	11.5,4.5,2.7	2024-03-23	Available	INS20250123003	2025-01-23
4	4	Ferretti 720	2022	22.00	5.60	44.00	Fiberglass	Inboard	1550.00	5100.00	1020.00	36.00	14	2600000.00	52.00	0.44	31.00	520000.00	12.2,5.2,3.1	2024-07-23	Available	INS20250123004	2025-01-23
5	5	Benetti Classic 121	2018	37.00	8.00	120.00	Steel	Inboard	3000.00	12000.00	2500.00	25.00	20	8000000.00	150.00	0.50	20.00	1500000.00	18,7,5	2025-01-23	Available	INS20250123005	2025-01-23
6	6	Sanlorenzo SD112	2020	34.20	7.50	110.00	Aluminum	Inboard	2800.00	11000.00	2300.00	24.00	18	7500000.00	140.00	0.51	19.00	1400000.00	17,6.8,4.8	2024-12-01	Available	INS20250123006	2025-01-23
7	7	Heesen 5000	2021	50.00	9.00	200.00	Aluminum	Inboard	5000.00	20000.00	4000.00	30.00	30	15000000.00	250.00	0.40	25.00	2500000.00	25,10,7	2024-11-01	Available	INS20250123007	2025-01-23
8	8	Lürssen 85	2019	26.00	6.50	60.00	Fiberglass	Inboard	1800.00	6000.00	1200.00	32.00	16	3000000.00	65.00	0.43	27.00	600000.00	13,5.5,3.5	2024-12-10	Available	INS20250123008	2025-01-23
9	9	Feadship 101	2022	30.80	7.20	80.00	Steel	Inboard	2500.00	9000.00	1800.00	28.00	12	6000000.00	100.00	0.48	23.00	1000000.00	15,6.5,4.5	2024-09-17	Available	INS20250123009	2025-01-23
10	10	Amels 242	2020	74.00	12.50	300.00	Steel	Inboard	7000.00	25000.00	5000.00	22.00	40	20000000.00	350.00	0.55	18.00	3500000.00	37,15,10	2024-10-22	Available	INS20250123010	2025-01-23
11	1	Sunseeker 75	2020	22.86	5.80	45.00	Fiberglass	Inboard	1500.00	5000.00	1000.00	35.00	12	2500000.00	50.00	0.45	30.00	500000.00	12,5,3	2024-02-01	Available	INS20250123001	2025-01-23
12	1	Sunseeker 75	2020	22.86	5.80	45.00	Fiberglass	Outboard	1500.00	5000.00	1000.00	35.00	12	2500000.00	50.00	0.45	30.00	500000.00	12,5,3	2024-02-01	Available	INS20250616012	2026-06-16
13	12	CarbonX-200	2015	25.50	6.80	50.00	碳纤维	Inboard	1200.00	5000.00	800.00	35.00	12	850000.00	150.00	0.85	20.00	408000.00	10,4,2	\N	Available	\N	\N
14	13	CarbonX-300	2018	28.00	7.20	55.00	碳纤维	Outboard	1500.00	6000.00	900.00	38.00	15	900000.00	160.00	0.82	22.00	420000.00	12,5,3	\N	Available	\N	\N
15	1	Luxury 500	2020	50.20	8.50	30.50	Fiberglass	Inboard	3800.00	12000.00	3000.00	25.00	12	2500000.00	45.20	0.45	18.50	98000.00	3,4,2	2023-05-10	Available	POL-2023-5001	2025-12-31
16	1	TitanX 500	2022	60.00	10.00	800.00	碳纤维	Inboard	150000.00	15000.00	3000.00	40.00	80	15000000.00	2500.00	0.70	35.00	500000.00	15,6,4	\N	Available	\N	\N
101	1	EcoYacht 100	2022	20.10	5.50	35.00	Carbon	Inboard	1200.00	450.00	800.00	25.00	8	3500000.00	40.00	0.35	28.00	400000.00	10,4,2	2024-01-15	Available	INS20241001	2026-01-15
102	1	Classic 68	2008	20.80	5.20	38.00	玻璃钢	Inboard	1200.00	3000.00	800.00	28.00	10	1200000.00	42.00	0.45	26.00	380000.00	10,4,2	2023-12-15	Available	INS20236801	2025-12-15
1001	1	TitanX 300	2020	50.00	8.50	200.00	碳纤维	Inboard	100000.00	10000.00	2000.00	32.00	50	10000000.00	2000.00	0.75	30.00	410000.00	12,5,3	\N	Available	\N	\N
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: charters charters_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.charters
    ADD CONSTRAINT charters_pkey PRIMARY KEY (charter_id);


--
-- Name: crew crew_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.crew
    ADD CONSTRAINT crew_pkey PRIMARY KEY (crew_id);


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
-- Name: performance_metrics performance_metrics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.performance_metrics
    ADD CONSTRAINT performance_metrics_pkey PRIMARY KEY (performance_id);


--
-- Name: voyages voyages_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.voyages
    ADD CONSTRAINT voyages_pkey PRIMARY KEY (voyage_id);


--
-- Name: yachts yachts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.yachts
    ADD CONSTRAINT yachts_pkey PRIMARY KEY (yacht_id);


--
-- PostgreSQL database dump complete
--

