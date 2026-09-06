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
-- Name: energy_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_data (
    device_id integer,
    energy_saved numeric(10,2),
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.energy_data OWNER TO postgres;

--
-- Name: engine; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.engine (
    engine_id integer NOT NULL,
    manufacturer character varying(255) NOT NULL,
    model character varying(255) NOT NULL,
    displacement numeric(10,2) NOT NULL,
    cylinders integer NOT NULL,
    configuration text NOT NULL,
    valves_cylinder integer NOT NULL,
    compression_ratio numeric(10,1) NOT NULL,
    fuel_type text NOT NULL,
    aspiration text NOT NULL,
    horsepower integer NOT NULL,
    torque integer NOT NULL,
    redline integer NOT NULL,
    bore numeric(10,2) NOT NULL,
    stroke numeric(10,2) NOT NULL,
    weight numeric(10,2) NOT NULL
);


ALTER TABLE public.engine OWNER TO postgres;

--
-- Name: enginedimensions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enginedimensions (
    dimension_id integer NOT NULL,
    engine_id integer NOT NULL,
    length numeric(10,2) NOT NULL,
    width numeric(10,2) NOT NULL,
    height numeric(10,2) NOT NULL,
    weight numeric(10,2) NOT NULL,
    cylinder_spacing numeric(10,2) NOT NULL,
    deckheight numeric(10,2) NOT NULL,
    main_bore_diameter numeric(10,2) NOT NULL,
    rod_journal_diameter numeric(10,2) NOT NULL
);


ALTER TABLE public.enginedimensions OWNER TO postgres;

--
-- Name: enginedynamics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enginedynamics (
    dynamics_id integer NOT NULL,
    engine_id integer NOT NULL,
    max_turn integer NOT NULL,
    idle_turn integer NOT NULL,
    peak_torque integer NOT NULL,
    peak_power integer NOT NULL,
    piston_speed numeric(10,2) NOT NULL,
    mean_piston_speed numeric(10,2) NOT NULL,
    angular_velocity numeric(10,2) NOT NULL
);


ALTER TABLE public.enginedynamics OWNER TO postgres;

--
-- Name: enginematerials; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enginematerials (
    material_id integer NOT NULL,
    engine_id integer NOT NULL,
    block_material text NOT NULL,
    head_material text NOT NULL,
    piston_material text NOT NULL,
    crankshaft_material text NOT NULL,
    connecting_rod_material text NOT NULL,
    valve_material text NOT NULL,
    coating_type character varying(50),
    heat_treatment character varying(50)
);


ALTER TABLE public.enginematerials OWNER TO postgres;

--
-- Name: enginematerials_copy1; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enginematerials_copy1 (
    material_id integer NOT NULL,
    engine_id integer NOT NULL,
    block_material text NOT NULL,
    head_material text NOT NULL,
    piston_material text NOT NULL,
    crankshaft_material text NOT NULL,
    connecting_rod_material text NOT NULL,
    valve_material text NOT NULL,
    coating_type character varying(50),
    heat_treatment character varying(50)
);


ALTER TABLE public.enginematerials_copy1 OWNER TO postgres;

--
-- Name: engineperformance; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.engineperformance (
    performance_id integer NOT NULL,
    engine_id integer NOT NULL,
    power_to_weight_ratio numeric(10,2) NOT NULL,
    bmep numeric(10,2) NOT NULL,
    specific_power numeric(10,2) NOT NULL,
    specific_torque numeric(10,2) NOT NULL,
    thermal_efficiency numeric(10,2) NOT NULL,
    fuel_consumption numeric(10,2) NOT NULL
);


ALTER TABLE public.engineperformance OWNER TO postgres;

--
-- Name: enginethermodynamics; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enginethermodynamics (
    thermodynamics_id integer NOT NULL,
    engine_id integer NOT NULL,
    combustion_efficiency numeric(10,2) NOT NULL,
    exhaust_gas_temperature numeric(10,2) NOT NULL,
    coolant_temperature numeric(10,2) NOT NULL,
    oil_temperature numeric(10,2) NOT NULL,
    heat_rejection_rate numeric(10,2) NOT NULL,
    specific_heat_capacity numeric(10,2) NOT NULL,
    thermal_conductivity numeric(10,2) NOT NULL
);


ALTER TABLE public.enginethermodynamics OWNER TO postgres;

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
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: engine; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.engine (engine_id, manufacturer, model, displacement, cylinders, configuration, valves_cylinder, compression_ratio, fuel_type, aspiration, horsepower, torque, redline, bore, stroke, weight) FROM stdin;
1	Toyota	2JZ-GTE	3.00	6	Inline	4	10.5	Gasoline	Turbocharged	320	427	7000	86.00	86.00	200.00
2	Honda	K20A	2.00	4	Inline	4	11.7	Gasoline	Naturally Aspirated	220	206	8000	86.00	86.00	150.00
3	Ford	EcoBoost 2.3	2.30	4	Inline	4	9.5	Gasoline	Turbocharged	310	350	6500	87.50	94.00	180.00
4	BMW	S55B30	3.00	6	Inline	4	10.2	Gasoline	Turbocharged	425	550	7500	84.00	89.60	190.00
5	Chevrolet	LT4	6.20	8	V	2	10.0	Gasoline	Supercharged	650	650	6500	105.00	104.00	250.00
6	Audi	EA888	2.00	4	Inline	4	9.6	Gasoline	Turbocharged	310	400	6800	82.50	92.80	170.00
7	Mercedes-Benz	M139	2.00	4	Inline	4	9.0	Gasoline	Turbocharged	416	500	7200	83.00	92.00	160.00
8	Subaru	FA24	2.40	4	Boxer	4	10.6	Gasoline	Turbocharged	260	277	6500	94.00	86.00	175.00
9	Porsche	M97/01	3.80	6	Boxer	4	12.5	Gasoline	Naturally Aspirated	355	400	7800	102.00	76.40	210.00
10	Ferrari	F140	6.50	12	V	4	11.8	Gasoline	Naturally Aspirated	800	718	8500	94.00	77.00	300.00
11	Toyota	2ZR-FXE	1.80	4	Inline	4	13.0	Gasoline	Naturally Aspirated	98	142	5500	80.50	88.30	112.50
12	Toyota	2GR-FKS	3.50	6	V	4	11.8	Gasoline	Naturally Aspirated	295	356	6600	94.00	83.00	185.00
13	Honda	L15B7	1.50	4	Inline	4	10.6	Gasoline	Turbocharged	174	220	6500	73.00	89.40	98.70
14	Honda	J35Y4	3.50	6	V	4	11.5	Gasoline	Naturally Aspirated	280	355	6200	89.00	93.00	192.00
15	Ford	EcoBoost 2.0	2.00	4	Inline	4	9.7	Gasoline	Turbocharged	250	373	6500	87.50	83.00	148.20
16	Ford	Coyote V8	5.00	8	V	4	12.0	Gasoline	Naturally Aspirated	450	510	7500	94.00	92.70	220.00
17	BMW	B48B20	2.00	4	Inline	4	11.0	Gasoline	Turbocharged	248	350	7000	82.00	94.60	132.50
18	BMW	S63B44	4.40	8	V	4	10.5	Gasoline	Supercharged	625	750	7200	89.00	88.30	245.00
19	Subaru	FA24	2.40	4	Boxer	4	10.6	Gasoline	Turbocharged	260	375	6500	94.00	86.00	152.30
20	Mazda	SkyActiv-G 2.0	2.00	4	Inline	4	13.0	Gasoline	Naturally Aspirated	155	200	6500	83.50	91.20	117.80
21	Mercedes	M256	3.00	6	Inline	4	10.5	Gasoline	Turbocharged	435	520	6500	83.00	92.40	198.00
22	Volkswagen	EA888	2.00	4	Inline	4	9.6	Gasoline	Turbocharged	220	350	6500	82.50	92.80	135.40
23	Toyota	4A-GE	1.60	4	Inline	4	10.5	Gasoline	Naturally Aspirated	170	150	8200	82.00	93.00	120.00
24	Honda	K20C	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	270	380	7000	85.00	90.00	135.00
25	Ford	Voodoo V8	5.20	8	V	4	12.0	Gasoline	Naturally Aspirated	526	550	7500	94.00	95.00	200.00
26	BMW	S55	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	550	7600	88.00	90.00	160.00
27	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
28	Porsche	911 GT3 RS	4.00	6	Boxer	4	14.8	Gasoline	Naturally Aspirated	520	470	8250	96.00	76.00	150.00
29	GM	LS7	1.60	4	Inline	4	10.5	Gasoline	Naturally Aspirated	170	150	8200	82.00	93.00	250.00
30	GM	LS7	6.20	8	V	4	10.5	Gasoline	Naturally Aspirated	450	600	6500	100.00	100.00	250.00
31	Chevrolet	Big Block	8.00	8	V	4	10.0	Gasoline	Naturally Aspirated	400	650	6000	105.00	100.00	300.00
32	Dodge	Hemi V8	6.40	8	V	4	10.5	Gasoline	Naturally Aspirated	450	600	6000	100.00	95.00	1000.00
33	Toyota	4A-GE	1.60	4	Inline	4	10.5	Gasoline	Naturally Aspirated	170	150	8200	82.00	93.00	120.00
34	Honda	K20C	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	270	380	7000	85.00	90.00	135.00
35	Ford	Voodoo V8	5.20	8	V	4	12.0	Gasoline	Naturally Aspirated	526	550	7500	94.00	95.00	180.00
36	BMW	S55	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	550	7600	88.00	90.00	160.00
37	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
38	Dodge	Hellcat V8	6.20	8	V	4	9.8	Gasoline	Turbocharged	700	900	9600	100.00	95.00	220.00
39	Toyota	4A-GE	1.60	4	Inline	4	10.5	Gasoline	Naturally Aspirated	170	150	8200	82.00	93.00	120.00
40	Honda	K20C	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	270	380	7000	85.00	90.00	135.00
41	Ford	Voodoo V8	5.20	8	V	4	12.0	Gasoline	Naturally Aspirated	526	550	7500	94.00	95.00	180.00
42	BMW	S55	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	550	7600	88.00	90.00	160.00
43	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
44	Porsche	911 GT3 RS	4.00	6	Boxer	4	14.8	Gasoline	Naturally Aspirated	520	470	8250	96.00	76.00	150.00
45	Lamborghini	Huracán	5.20	10	V	4	13.0	Gasoline	Naturally Aspirated	640	600	8500	86.00	90.00	170.00
46	Subaru	FA20	2.00	4	Boxer	4	12.5	Gasoline	Naturally Aspirated	220	200	7000	86.00	90.00	130.00
47	Nissan	VR38DETT	3.80	6	V	4	9.8	Gasoline	Supercharged	600	650	8000	90.00	92.00	160.00
48	Toyota	D4D 3.0L	3.00	4	Inline	2	18.0	Diesel	Turbocharged	170	400	4500	85.00	90.00	160.00
49	Ford	PowerStroke 3.2L	3.20	5	Inline	2	17.5	Diesel	Turbocharged	200	500	4000	90.00	95.00	180.00
50	Mercedes-Benz	OM651 2.1L	2.10	4	Inline	2	16.2	Diesel	Supercharged	204	400	4200	88.00	92.00	170.00
51	Volvo	D5 2.4L	2.40	5	Inline	2	17.0	Diesel	Turbocharged	215	420	4800	86.00	90.00	175.00
52	Isuzu	4HK1 2.4L	2.40	4	Inline	2	18.0	Diesel	Naturally Aspirated	150	350	4000	80.00	90.00	165.00
53	Mazda	13B-MSP Renesis	1.30	2	Rotary	3	9.0	Gasoline	Naturally Aspirated	235	210	9000	80.00	60.00	100.00
54	Mazda	13B-REW	1.30	2	Rotary	3	9.4	Gasoline	Supercharged	280	220	8000	80.00	60.00	105.00
55	NSU	Wankel	0.50	1	Rotary	2	10.0	Gasoline	Naturally Aspirated	110	75	7000	60.00	60.00	80.00
56	Toyota	2ZZ-GE	1.80	4	Inline	4	11.5	Gasoline	Naturally Aspirated	190	180	8200	79.00	80.00	120.00
57	Honda	K20C	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	270	380	7000	85.00	90.00	135.00
58	Mazda	Experimental RX-10	2.00	2	Rotary	3	9.5	Gasoline	Turbocharged	300	220	100000	90.00	75.00	110.00
59	Mazda	13B-MSP Renesis	1.30	2	Rotary	3	9.0	Gasoline	Naturally Aspirated	235	210	9000	80.00	60.00	100.00
60	NSU	Wankel-X	1.00	1	Rotary	2	10.0	Gasoline	Naturally Aspirated	200	180	100000	70.00	80.00	120.00
61	Mazda	13B-MSP Renesis	1.30	2	Rotary	3	9.0	Gasoline	Naturally Aspirated	235	210	9000	80.00	60.00	100.00
62	Honda	K20C	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	270	380	7000	85.00	90.00	135.00
63	Ford	Voodoo V8	5.20	8	V	4	12.0	Gasoline	Naturally Aspirated	526	550	7500	94.00	95.00	180.00
64	BMW	S55	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	160.00
65	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
66	McLaren	M838T	4.00	8	V	4	9.0	Gasoline	Supercharged	600	540	8000	85.00	93.00	150.00
67	Bugatti	W16	8.00	16	W	4	10.0	Gasoline	Supercharged	1000	1500	6000	90.00	90.00	250.00
68	Toyota	4A-GE	1.60	4	Inline	4	10.5	Gasoline	Naturally Aspirated	170	150	8200	82.00	93.00	120.00
69	Honda	K20C	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	270	380	7000	85.00	90.00	135.00
70	Mazda	RX-Vision	1.60	2	Rotary	3	9.5	Gasoline	Naturally Aspirated	250	220	10000	80.00	80.00	0.00
71	McLaren	M838T	4.00	8	V	4	9.0	Gasoline	Supercharged	600	540	8000	85.00	93.00	0.00
72	Bugatti	W16	8.00	16	W	4	10.0	Gasoline	Supercharged	1000	1500	6000	90.00	90.00	0.00
73	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Turbocharged	400	500	6500	90.00	85.00	200.00
74	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
75	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
76	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
77	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
78	Volvo	D5 Diesel	2.00	4	Inline	4	16.0	Diesel	Turbocharged	190	400	4500	80.00	90.00	180.00
79	Tesla	Electric Motor	0.00	0	Inline	0	0.0	Electric	Turbocharged	300	500	10000	0.00	0.00	100.00
80	Chevrolet	Volt Hybrid	1.40	4	Inline	4	10.0	Hybrid	Naturally Aspirated	140	190	6000	82.00	85.00	150.00
81	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Turbocharged	400	500	6500	90.00	85.00	200.00
82	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
83	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
84	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
85	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
86	Volvo	D5 Diesel	2.00	4	Inline	4	16.0	Diesel	Turbocharged	190	400	4500	80.00	90.00	180.00
87	Tesla	Electric Motor	0.00	0	Inline	0	0.0	Electric	Turbocharged	300	500	10000	0.00	0.00	100.00
88	Chevrolet	Volt Hybrid	1.40	4	Inline	4	10.0	Hybrid	Naturally Aspirated	140	190	6000	82.00	85.00	150.00
89	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Turbocharged	400	500	6500	90.00	85.00	200.00
90	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
91	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
92	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
93	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
94	Volvo	D5 Diesel	2.00	4	Inline	4	16.0	Diesel	Turbocharged	190	400	4500	80.00	90.00	180.00
95	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
96	Chevrolet	LS7	6.20	8	V	4	9.8	Gasoline	Naturally Aspirated	400	550	6000	100.00	100.00	220.00
97	Tesla	Model S Motor	0.00	0	Inline	0	0.0	Electric	Naturally Aspirated	300	600	10000	0.00	0.00	100.00
98	Lucid	Air Motor	0.00	0	Inline	0	0.0	Electric	Naturally Aspirated	800	900	12000	0.00	0.00	90.00
99	Nissan	Leaf Motor	0.00	0	Inline	0	0.0	Electric	Naturally Aspirated	150	300	8000	0.00	0.00	80.00
100	Fake_Electric	EVX-1000	2.00	0	Inline	0	0.0	Electric	Naturally Aspirated	500	700	6000	0.00	0.00	150.00
101	Hyundai	IONIQ 5 Motor	0.00	0	Inline	0	0.0	Electric	Naturally Aspirated	200	400	10000	0.00	0.00	120.00
102	Toyota	2AR-FE	2.00	4	Inline	4	10.0	Gasoline	Naturally Aspirated	150	200	6000	85.00	90.00	130.00
103	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
104	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
105	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
106	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
107	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
108	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
109	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
110	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
111	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
112	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
113	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
114	FutureTech	Hyper W24	100.00	24	W	4	12.0	Hybrid	Supercharged	5000	8000	10000	5000.00	3000.00	500.00
115	Ford	Voodoo V8	5.20	8	V	4	12.0	Gasoline	Naturally Aspirated	526	550	7500	94.00	95.00	180.00
116	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
117	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
118	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
119	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
120	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
121	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
122	Tesla	Electric Motor	0.00	0	Inline	0	0.0	Electric	Supercharged	300	500	10000	0.00	0.00	100.00
123	Chevrolet	LS7	6.20	8	V	4	9.8	Gasoline	Naturally Aspirated	400	550	6000	100.00	100.00	220.00
124	Tesla	Model S Motor	0.00	0	Inline	0	0.0	Electric	Turbocharged	300	600	10000	0.00	0.00	100.00
125	Lucid	Air Motor	0.00	0	V	0	0.0	Electric	Turbocharged	800	900	12000	0.00	0.00	90.00
126	Nissan	Leaf Motor	0.00	0	Boxer	0	0.0	Electric	Turbocharged	150	300	8000	0.00	0.00	80.00
127	Toyota	Hybrid VVT-i	2.00	4	Inline	4	10.0	Hybrid	Naturally Aspirated	150	200	6000	85.00	90.00	130.00
128	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
129	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
130	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
131	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
132	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
133	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
134	Ferrari	F140 EB	6.30	12	V	4	13.3	Gasoline	Naturally Aspirated	740	510	8250	92.00	86.00	180.00
135	Tesla	Electric Motor	0.00	0	Inline	0	0.0	Electric	Naturally Aspirated	300	500	10000	0.00	0.00	100.00
136	Chevrolet	Volt Hybrid	1.40	4	Inline	4	10.0	Hybrid	Naturally Aspirated	140	190	6000	82.00	85.00	150.00
137	Honda	K20C Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
138	Honda	K20C Turbo	2.00	4	Inline	4	11.5	Gasoline	Turbocharged	250	350	7000	84.00	90.00	130.00
139	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
140	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
141	Mazda	Skyactiv-G	2.00	4	Inline	4	14.0	Gasoline	Naturally Aspirated	150	210	6000	85.00	90.00	120.00
142	Ford	Modular V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	300	500	6500	90.00	86.00	200.00
143	Chevrolet	LS3	6.20	8	V	4	10.7	Gasoline	Naturally Aspirated	427	550	6000	100.00	90.00	220.00
144	Dodge	Hemi V8	6.40	8	V	4	10.0	Gasoline	Naturally Aspirated	425	600	6200	102.00	95.00	230.00
145	Toyota	D4-Diesel	2.80	4	Inline	2	16.0	Diesel	Naturally Aspirated	150	300	4000	90.00	100.00	200.00
146	Ford	PowerStroke V8	6.70	8	V	4	17.0	Diesel	Turbocharged	250	600	3800	100.00	110.00	300.00
147	BMW	B57 TwinPower	3.00	6	Inline	4	18.0	Diesel	Turbocharged	265	620	4400	85.00	90.00	220.00
148	Mercedes	OM654	2.00	4	Inline	4	16.2	Diesel	Supercharged	200	400	4200	80.00	85.00	180.00
149	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
150	FutureTech	Hyper W24	25.00	24	W	4	16.0	Diesel	Supercharged	5000	8000	30000	200.00	500.00	1000.00
151	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
152	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
153	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
154	BMW	S63 V8	4.40	8	V	4	10.0	Gasoline	Supercharged	600	750	7200	88.00	80.00	220.00
155	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
156	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
157	BMW	S63 Inline6	3.00	6	Inline	4	10.0	Gasoline	Supercharged	370	500	7200	84.00	90.00	180.00
158	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
159	FutureTech	Hyper W24	25.00	24	W	4	16.0	Diesel	Supercharged	5000	8000	30000	200.00	5000.00	1000.00
160	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	86.00	200.00
161	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
162	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
163	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
164	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
165	BMW	S55 TwinPower	3.00	6	Inline	4	10.7	Gasoline	Supercharged	425	470	7600	88.00	90.00	150.00
166	Ford	EcoBoost V6	3.50	6	V	4	10.0	Gasoline	Supercharged	300	400	6000	90.00	88.00	160.00
167	Mazda	RX-8 RENESIS	1.30	2	Inline	3	9.0	Gasoline	Naturally Aspirated	230	210	9000	650.00	590.00	140.00
168	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
169	Detroit Diesel	DD13	13.00	6	Inline	2	17.5	Diesel	Turbocharged	500	1800	2100	130.00	150.00	1000.00
170	Cummins	X15	15.00	6	Inline	2	16.8	Diesel	Supercharged	600	2600	2000	140.00	160.00	1200.00
171	Tesla	Model S Motor	0.00	0	Inline	0	0.0	Electric	Naturally Aspirated	300	600	10000	0.00	0.00	100.00
172	Honda	K20X Turbo	2.00	4	Inline	4	10.0	Gasoline	Turbocharged	250	350	7000	85.00	90.00	130.00
173	FutureTech	Hyper Electric V8	0.00	8	V	4	10.0	Electric	Naturally Aspirated	1000	900	12000	100.00	200.00	220.00
174	Toyota	Extreme V8	5.00	8	V	4	10.5	Gasoline	Naturally Aspirated	400	500	6500	90.00	85.00	200.00
175	MAN	D2676	12.80	6	Inline	4	18.5	Diesel	Turbocharged	540	2600	2500	130.00	150.00	1000.00
176	Cummins	X15	15.00	6	Inline	4	17.3	Diesel	Turbocharged	600	2950	2100	140.00	160.00	1200.00
177	Detroit Diesel	DD13	13.00	6	Inline	4	17.0	Diesel	Turbocharged	500	1800	2200	130.00	150.00	950.00
\.


--
-- Data for Name: enginedimensions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enginedimensions (dimension_id, engine_id, length, width, height, weight, cylinder_spacing, deckheight, main_bore_diameter, rod_journal_diameter) FROM stdin;
1	1	600.00	700.00	800.00	200.00	100.00	200.00	60.00	50.00
2	2	550.00	650.00	750.00	150.00	90.00	180.00	55.00	45.00
3	3	580.00	680.00	780.00	180.00	95.00	190.00	58.00	48.00
4	4	620.00	720.00	820.00	190.00	100.00	200.00	62.00	52.00
5	5	650.00	750.00	850.00	250.00	110.00	220.00	65.00	55.00
6	6	570.00	670.00	770.00	170.00	92.00	185.00	57.00	47.00
7	7	590.00	690.00	790.00	160.00	94.00	188.00	59.00	49.00
8	8	610.00	710.00	810.00	175.00	98.00	195.00	61.00	51.00
9	9	630.00	730.00	830.00	210.00	105.00	210.00	63.00	53.00
10	10	670.00	770.00	870.00	300.00	115.00	230.00	67.00	57.00
11	23	500.00	400.00	400.00	120.00	100.00	300.00	80.00	50.00
12	24	600.00	450.00	450.00	135.00	110.00	320.00	85.00	55.00
13	25	700.00	500.00	500.00	200.00	120.00	350.00	90.00	60.00
14	26	650.00	550.00	500.00	160.00	130.00	340.00	92.00	65.00
15	27	800.00	600.00	550.00	180.00	140.00	360.00	100.00	70.00
16	28	750.00	600.00	500.00	150.00	120.00	350.00	95.00	65.00
17	29	600.00	500.00	400.00	250.00	120.00	350.00	95.00	65.00
18	30	600.00	500.00	400.00	250.00	120.00	300.00	90.00	60.00
19	31	800.00	600.00	500.00	300.00	150.00	400.00	100.00	70.00
20	32	600.00	500.00	400.00	1000.00	120.00	300.00	90.00	60.00
21	89	1200.00	600.00	700.00	200.00	100.00	300.00	80.00	50.00
22	90	800.00	500.00	600.00	130.00	90.00	280.00	75.00	45.00
23	91	1100.00	600.00	650.00	160.00	110.00	300.00	85.00	55.00
24	92	1050.00	550.00	600.00	150.00	130.00	340.00	92.00	65.00
25	93	900.00	500.00	550.00	120.00	100.00	280.00	80.00	50.00
26	94	1150.00	650.00	700.00	180.00	120.00	320.00	90.00	60.00
27	95	1250.00	700.00	750.00	180.00	140.00	360.00	100.00	70.00
28	96	1300.00	700.00	800.00	220.00	150.00	350.00	95.00	65.00
29	53	600.00	400.00	300.00	200.00	100.00	250.00	100.00	80.00
30	54	700.00	500.00	400.00	180.00	120.00	300.00	90.00	60.00
31	55	800.00	600.00	500.00	150.00	140.00	350.00	110.00	90.00
32	56	850.00	600.00	550.00	220.00	150.00	375.00	120.00	95.00
33	103	600.00	500.00	300.00	200.00	50.00	250.00	100.00	80.00
34	104	700.00	600.00	400.00	180.00	50.00	300.00	90.00	60.00
35	105	800.00	550.00	500.00	150.00	50.00	350.00	110.00	90.00
36	33	600.00	500.00	400.00	120.00	100.00	300.00	80.00	50.00
37	34	700.00	600.00	500.00	99999.00	110.00	320.00	90.00	60.00
38	35	800.00	700.00	600.00	150.00	120.00	350.00	100.00	70.00
39	113	600.00	500.00	400.00	200.00	100.00	300.00	100.00	80.00
40	114	2000.00	1500.00	1000.00	500.00	120.00	320.00	150.00	100.00
41	115	700.00	600.00	500.00	180.00	120.00	350.00	90.00	60.00
42	152	600.00	500.00	300.00	200.00	100.00	250.00	80.00	60.00
43	153	700.00	600.00	400.00	180.00	120.00	320.00	90.00	70.00
44	154	800.00	700.00	500.00	220.00	140.00	350.00	95.00	75.00
45	155	600.00	500.00	300.00	200.00	100.00	250.00	80.00	60.00
46	156	700.00	600.00	400.00	180.00	120.00	320.00	90.00	70.00
47	157	600.00	500.00	400.00	180.00	105.00	300.00	85.00	75.00
48	158	600.00	500.00	300.00	200.00	100.00	250.00	80.00	60.00
49	159	30000.00	10000.00	2000.00	1000.00	5000.00	300.00	85.00	75.00
50	39	600.00	500.00	400.00	200.00	100.00	300.00	100.00	80.00
51	40	700.00	600.00	500.00	180.00	120.00	320.00	90.00	600.00
52	41	800.00	700.00	600.00	160.00	140.00	350.00	95.00	450.00
53	42	900.00	800.00	700.00	150.00	160.00	380.00	100.00	520.00
101	11	610.50	645.00	635.00	112.50	96.00	220.50	72.00	53.00
102	12	725.00	780.00	690.00	185.00	108.50	245.00	85.00	55.00
103	13	585.00	630.00	610.00	98.70	94.50	215.00	70.00	50.00
104	14	710.00	765.00	680.00	192.00	107.00	240.00	84.00	54.00
105	15	620.00	655.00	640.00	148.20	97.50	225.00	73.00	52.00
106	16	850.00	900.00	760.00	220.00	115.00	260.00	90.00	58.00
107	17	630.00	670.00	650.00	132.50	98.00	228.00	74.00	53.00
108	18	880.00	920.00	780.00	245.00	120.00	270.00	95.00	60.00
109	19	680.00	720.00	710.00	152.30	102.00	235.00	76.00	54.00
110	20	595.00	640.00	620.00	117.80	95.00	218.00	71.00	51.00
111	21	750.00	800.00	700.00	198.00	110.00	250.00	86.00	56.00
112	22	615.00	660.00	635.00	135.40	96.50	222.00	72.50	52.50
\.


--
-- Data for Name: enginedynamics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enginedynamics (dynamics_id, engine_id, max_turn, idle_turn, peak_torque, peak_power, piston_speed, mean_piston_speed, angular_velocity) FROM stdin;
1	1	7000	800	4000	6000	20.00	15.00	733.04
2	2	8000	750	5000	7000	22.00	16.00	837.76
3	3	6500	700	3500	5500	18.00	14.00	680.68
4	4	7500	800	4500	6500	21.00	15.50	785.40
5	5	6500	750	3000	5000	17.00	13.00	680.68
6	6	6800	780	4000	6000	19.00	14.50	712.96
7	7	7200	800	4500	6500	20.50	15.20	753.98
8	8	6500	750	3500	5500	18.50	14.20	680.68
9	9	7800	850	5000	7000	22.50	16.50	816.81
10	10	8500	900	5500	7500	24.00	17.50	890.12
11	33	8200	750	5200	6200	20.00	15.00	863.94
12	34	7000	800	4800	5500	22.00	16.00	733.04
13	35	7500	700	4000	5000	25.00	18.00	785.40
14	36	7600	800	5800	6600	28.00	20.00	795.87
15	37	8250	900	6000	7000	30.00	22.00	863.94
16	38	9600	800	6000	7000	32.00	30.00	1005.31
17	39	8200	700	6000	7000	28.00	25.00	863.94
18	40	7000	800	4800	5500	22.00	20.00	733.04
19	41	7500	850	5000	6000	30.00	28.00	785.40
20	42	7600	800	5800	6600	28.00	26.00	795.87
21	43	8250	900	6000	7000	32.00	30.00	863.94
22	44	8250	900	6000	7000	30.00	28.00	863.94
23	45	8500	950	6000	7200	32.00	30.00	889.00
24	46	7000	700	5000	6000	25.00	24.00	733.04
25	47	8000	800	6000	7000	28.00	26.00	837.76
26	48	4500	800	1800	3000	10.00	9.50	471.24
27	49	4000	750	1600	2800	9.80	9.00	418.88
28	50	4200	800	1500	3200	10.20	9.80	439.82
29	51	4800	850	1900	4000	11.00	10.50	502.65
30	52	4000	700	1700	3500	9.00	8.50	418.88
31	89	6500	800	5000	6000	26.00	24.00	680.68
32	90	7000	800	4800	5500	22.00	20.00	733.04
33	91	7500	850	5000	6000	28.00	26.00	785.40
34	92	7600	800	5800	6600	25.00	24.00	795.87
35	93	7000	700	5000	6000	23.00	22.00	733.04
36	94	4500	700	3000	4000	18.00	17.00	471.24
37	95	8250	900	6000	7000	30.00	28.00	863.94
38	96	6000	700	4000	5000	24.00	22.00	628.32
39	53	6000	800	4000	5000	15.00	14.00	628.32
40	54	7000	900	4500	5500	18.00	16.00	733.04
41	55	8000	1000	5000	6000	20.00	18.00	837.76
42	56	8500	800	6000	7500	22.00	20.00	890.00
43	142	6500	800	4000	6000	20.00	18.00	400.00
44	143	6000	700	4500	5500	22.00	20.00	380.00
45	144	6200	850	5000	6000	24.00	22.00	390.00
46	152	8000	800	4000	6000	20.00	18.00	837.76
47	153	7000	900	4500	5500	18.00	16.00	733.04
48	154	7200	700	5000	6000	22.00	20.00	754.00
49	160	6800	800	4000	6000	25.50	25.40	712.30
50	161	7000	900	4500	5500	18.00	17.50	733.00
51	162	7200	700	5000	6000	22.00	21.80	754.00
52	163	6500	800	1500	6000	20.00	18.00	680.68
53	164	7000	900	1500	5500	22.00	20.00	733.04
54	165	7600	700	2000	7000	24.00	22.00	795.87
55	166	7500	800	1800	6500	23.00	21.00	785.40
\.


--
-- Data for Name: enginematerials; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enginematerials (material_id, engine_id, block_material, head_material, piston_material, crankshaft_material, connecting_rod_material, valve_material, coating_type, heat_treatment) FROM stdin;
1	33	Cast Iron	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
2	34	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Thermal Barrier	Quenched
3	35	Cast Iron	Cast Iron	Steel	Cast Iron	Steel	Inconel	Thermal Barrier	Tempered
4	36	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
5	37	Magnesium	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
6	38	Cast Iron	Cast Iron	Steel	Cast Iron	Steel	Stainless Steel	Thermal Barrier	Tempered
7	81	Cast Iron	Aluminum	Steel	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Tempered
8	82	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Thermal Barrier	Quenched
9	83	Cast Iron	Cast Iron	Steel	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Tempered
10	84	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
11	85	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Aluminum	Inconel	Thermal Barrier	Quenched
12	86	Cast Iron	Aluminum	Steel	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Tempered
13	87	Magnesium	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
14	88	Cast Iron	Cast Iron	Steel	Forged Steel	Steel	Stainless Steel	Ceramic Coating	Tempered
15	53	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
16	54	Cast Iron	Aluminum	Steel	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
17	55	Cast Iron	Cast Iron	Steel	Cast Iron	Steel	Stainless Steel	Thermal Barrier	Tempered
18	56	Cast Iron	Aluminum	Steel	Forged Steel	Titanium	Titanium	Thermal Barrier	Quenched
21	1	Cast Iron	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
22	2	Aluminum	Aluminum	Aluminum	Forged Steel	Steel	Stainless Steel	None	Tempered
23	3	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
24	4	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
25	5	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Inconel	Thermal Barrier	Quenched
26	6	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	None	Tempered
27	7	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Inconel	Ceramic Coating	Quenched
28	8	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	None	Tempered
29	9	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Thermal Barrier	Quenched
30	10	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Inconel	Ceramic Coating	Quenched
31	108	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
32	109	Magnesium	Cast Iron	Forged Aluminum	Forged Steel	Titanium	Titanium	Thermal Barrier	Quenched
33	110	Cast Iron	Cast Iron	Steel	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Tempered
34	111	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
35	112	Aluminum	Cast Iron	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Ceramic Coating	Tempered
36	11	Aluminum	Aluminum	Forged Aluminum	Billet Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
37	12	Cast Iron	Cast Iron	Steel	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
38	13	Magnesium	Aluminum	Forged Aluminum	Forged Steel	Aluminum	Stainless Steel	Thermal Barrier	Tempered
39	168	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
40	169	Cast Iron	Cast Iron	Steel	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
41	170	Magnesium	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Tempered
42	174	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
43	175	Cast Iron	Cast Iron	Steel	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
44	176	Cast Iron	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Tempered
45	177	Magnesium	Cast Iron	Steel	Forged Steel	Aluminum	Stainless Steel	Thermal Barrier	Tempered
46	39	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Stainless Steel	Thermal Barrier	Quenched
47	40	Cast Iron	Cast Iron	Steel	Forged Steel	Steel	Titanium	Ceramic Coating	Quenched
48	41	Magnesium	Aluminum	Forged Aluminum	Forged Steel	Titanium	Stainless Steel	Thermal Barrier	Tempered
49	42	Aluminum	Cast Iron	Steel	Forged Steel	Steel	Titanium	Thermal Barrier	Tempered
\.


--
-- Data for Name: enginematerials_copy1; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enginematerials_copy1 (material_id, engine_id, block_material, head_material, piston_material, crankshaft_material, connecting_rod_material, valve_material, coating_type, heat_treatment) FROM stdin;
21	1	Cast Iron	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
22	2	Aluminum	Aluminum	Aluminum	Forged Steel	Steel	Stainless Steel	None	Tempered
23	3	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	Thermal Barrier	Quenched
24	4	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Ceramic Coating	Quenched
25	5	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Inconel	Thermal Barrier	Quenched
26	6	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	None	Tempered
27	7	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Inconel	Ceramic Coating	Quenched
28	8	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Steel	Stainless Steel	None	Tempered
29	9	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Titanium	Thermal Barrier	Quenched
30	10	Aluminum	Aluminum	Forged Aluminum	Forged Steel	Titanium	Inconel	Ceramic Coating	Quenched
31	8	Magnesium	Aluminum	Aluminum	Cast Iron	Steel	Stainless Steel	None	Tempered
32	5	Cast Iron	Aluminum	Aluminum	Cast Iron	Steel	Stainless Steel	Thermal Barrier	Tempered
33	4	Cast Iron	Aluminum	Aluminum	Cast Iron	Steel	Stainless Steel	Ceramic Coating	Quenched
\.


--
-- Data for Name: engineperformance; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.engineperformance (performance_id, engine_id, power_to_weight_ratio, bmep, specific_power, specific_torque, thermal_efficiency, fuel_consumption) FROM stdin;
1	68	1.42	10.00	106.25	93.75	35.00	8.00
2	69	2.00	12.00	135.00	190.00	30.00	7.50
3	70	250.00	11.00	156.25	137.50	32.00	6.80
4	71	600.00	12.50	150.00	135.00	38.00	7.20
5	72	1000.00	14.00	125.00	187.50	40.00	6.00
6	11	1.42	10.00	106.25	93.75	35.00	8.00
7	12	2.00	12.00	135.00	190.00	28.00	7.50
8	13	2.50	16.00	150.00	200.00	25.00	6.80
9	14	3.00	14.00	156.25	137.50	22.00	6.50
10	15	3.50	17.00	160.00	210.00	20.00	7.20
11	16	1.42	1000.00	106.25	1000000.00	89.00	8.00
12	17	2.00	1050.00	135.00	1000000.00	90.00	7.50
13	18	2.50	1100.00	150.00	1000000.00	91.00	6.80
14	19	3.00	1150.00	156.25	1000000.00	92.00	6.50
15	20	3.50	1200.00	160.00	1000000.00	93.00	7.20
16	21	2.00	12.00	135.00	190.00	30.00	7.00
17	22	2.50	16.00	150.00	200.00	35.00	6.00
18	73	2.00	100.00	80.00	100.00	35.00	-5.00
19	74	1.90	120.00	125.00	175.00	38.00	500.00
20	75	1.80	130.00	85.00	114.00	36.00	600.00
21	76	2.83	140.00	141.00	156.00	40.00	700.00
22	77	1.25	12.50	75.00	105.00	40.00	5.50
23	78	1.05	15.00	95.00	200.00	42.00	1000.00
24	79	3.00	0.00	214.00	0.00	95.00	-10.00
25	80	0.93	12.00	100.00	135.00	38.00	500.00
31	1	1.60	12.50	106.67	142.33	35.00	9.50
32	2	1.47	10.80	110.00	103.00	38.00	8.00
33	3	1.72	11.20	134.78	152.17	37.00	9.00
34	4	2.24	13.00	141.67	183.33	36.00	10.00
35	5	2.60	14.50	104.84	104.84	34.00	12.00
36	6	1.82	12.00	155.00	200.00	36.50	8.50
37	7	2.60	13.80	208.00	250.00	37.50	9.20
38	8	1.49	11.50	108.33	115.42	35.50	9.80
39	9	1.69	12.20	93.42	105.26	38.50	10.50
40	10	2.67	15.00	123.08	110.46	36.00	14.00
41	81	2.00	100.00	80.00	100.00	36.00	8.00
42	82	1.90	120.00	125.00	175.00	34.00	7.50
43	83	1.80	130.00	85.00	114.00	37.00	6.80
44	84	2.83	140.00	141.00	156.00	38.00	6.50
45	85	1.25	12.50	75.00	105.00	40.00	5.50
46	86	1.05	15.00	95.00	200.00	39.00	7.00
47	87	3.00	0.00	214.00	0.00	95.00	10.00
48	88	0.93	12.00	100.00	135.00	32.00	12.00
49	33	1.42	10.00	106.25	93.75	35.00	8.00
50	34	1.50	12.00	110.00	95.00	30.00	7.50
51	174	2.00	12.00	1.50	9.80	35.00	8.00
52	175	0.42	18.00	4.20	22.10	42.00	7.50
53	176	0.40	20.00	4.00	20.00	45.00	7.00
54	177	0.38	19.00	3.80	18.00	39.00	6.50
\.


--
-- Data for Name: enginethermodynamics; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enginethermodynamics (thermodynamics_id, engine_id, combustion_efficiency, exhaust_gas_temperature, coolant_temperature, oil_temperature, heat_rejection_rate, specific_heat_capacity, thermal_conductivity) FROM stdin;
1	1	35.00	850.00	90.00	100.00	50.00	0.90	150.00
2	2	38.00	800.00	85.00	95.00	45.00	0.92	155.00
3	3	37.00	820.00	88.00	98.00	48.00	0.91	152.00
4	4	36.00	830.00	89.00	99.00	49.00	0.90	153.00
5	5	34.00	870.00	92.00	102.00	52.00	0.89	148.00
6	6	36.50	840.00	90.00	100.00	50.50	0.91	151.00
7	7	37.50	850.00	91.00	101.00	51.00	0.92	154.00
8	8	35.50	830.00	89.00	99.00	49.50	0.90	152.00
9	9	38.50	810.00	87.00	97.00	47.00	0.93	156.00
10	10	36.00	880.00	93.00	103.00	53.00	0.88	147.00
11	108	95.00	600.00	90.00	85.00	50.00	480.00	21.90
12	109	92.00	620.00	95.00	80.00	55.00	500.00	80.00
13	110	90.00	640.00	90.00	80.00	60.00	510.00	50.00
14	111	91.00	610.00	85.00	85.00	52.00	520.00	22.10
15	112	93.00	630.00	88.00	80.00	58.00	530.00	80.00
16	116	95.00	600.00	90.00	85.00	50.00	480.00	21.90
17	117	92.00	620.00	105.00	80.00	55.00	500.00	22.10
18	118	90.00	640.00	110.00	80.00	60.00	510.00	22.50
19	119	91.00	610.00	102.00	85.00	52.00	520.00	23.00
20	120	93.00	630.00	100.00	80.00	58.00	530.00	23.50
21	121	94.00	650.00	110.00	85.00	60.00	540.00	24.00
22	122	99.00	700.00	80.00	70.00	50.00	550.00	24.50
23	123	94.00	640.00	105.00	80.00	60.00	530.00	23.00
24	124	95.00	600.00	90.00	85.00	50.00	480.00	21.90
25	125	92.00	620.00	95.00	80.00	55.00	500.00	22.10
26	126	90.00	640.00	100.00	80.00	60.00	510.00	22.50
27	127	91.00	610.00	85.00	85.00	52.00	520.00	23.00
28	128	93.00	630.00	88.00	80.00	58.00	530.00	23.50
29	129	95.00	600.00	125.00	85.00	50.00	480.00	21.90
30	130	92.00	620.00	130.00	80.00	55.00	500.00	22.10
31	131	90.00	640.00	110.00	80.00	60.00	510.00	22.50
32	132	91.00	610.00	135.00	85.00	52.00	520.00	23.00
33	133	93.00	630.00	115.00	80.00	58.00	530.00	23.50
34	134	94.00	650.00	140.00	85.00	60.00	540.00	24.00
35	135	99.00	700.00	122.00	70.00	50.00	550.00	24.50
36	136	94.00	640.00	125.00	80.00	60.00	530.00	23.00
37	11	35.00	600.00	90.00	85.00	1750.00	1000.00	21.90
38	137	35.00	620.00	95.00	80.00	1750.00	4200.00	22.10
39	12	35.00	600.00	90.00	85.00	1750.00	1000.00	21.90
40	13	200.00	620.00	95.00	80.00	1000.00	1050.00	22.10
41	14	30.00	640.00	90.00	80.00	-1000.00	1100.00	22.50
42	168	35.00	600.00	90.00	85.00	50.00	480.00	21.90
43	169	32.00	950.00	100.00	80.00	1750.00	500.00	22.10
44	170	30.00	800.00	90.00	80.00	160.00	510.00	22.50
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: engine engine_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.engine
    ADD CONSTRAINT engine_pkey PRIMARY KEY (engine_id);


--
-- Name: enginedimensions enginedimensions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enginedimensions
    ADD CONSTRAINT enginedimensions_pkey PRIMARY KEY (dimension_id);


--
-- Name: enginedynamics enginedynamics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enginedynamics
    ADD CONSTRAINT enginedynamics_pkey PRIMARY KEY (dynamics_id);


--
-- Name: enginematerials_copy1 enginematerials_copy1_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enginematerials_copy1
    ADD CONSTRAINT enginematerials_copy1_pkey PRIMARY KEY (material_id);


--
-- Name: enginematerials enginematerials_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enginematerials
    ADD CONSTRAINT enginematerials_pkey PRIMARY KEY (material_id);


--
-- Name: engineperformance engineperformance_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.engineperformance
    ADD CONSTRAINT engineperformance_pkey PRIMARY KEY (performance_id);


--
-- Name: enginethermodynamics enginethermodynamics_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enginethermodynamics
    ADD CONSTRAINT enginethermodynamics_pkey PRIMARY KEY (thermodynamics_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

