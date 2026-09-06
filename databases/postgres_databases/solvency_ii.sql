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
    "Address_ID" integer NOT NULL,
    address_details text
);


ALTER TABLE public."Addresses" OWNER TO postgres;

--
-- Name: Agreements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Agreements" (
    "Document_ID" integer NOT NULL,
    "Event_ID" integer
);


ALTER TABLE public."Agreements" OWNER TO postgres;

--
-- Name: Assets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Assets" (
    "Asset_ID" integer NOT NULL,
    "Other_Details" text
);


ALTER TABLE public."Assets" OWNER TO postgres;

--
-- Name: Assets_in_Events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Assets_in_Events" (
    "Asset_ID" integer NOT NULL,
    "Event_ID" integer NOT NULL
);


ALTER TABLE public."Assets_in_Events" OWNER TO postgres;

--
-- Name: Channels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Channels" (
    "Channel_ID" integer NOT NULL,
    "Other_Details" text
);


ALTER TABLE public."Channels" OWNER TO postgres;

--
-- Name: Events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Events" (
    "Event_ID" integer NOT NULL,
    "Address_ID" integer,
    "Channel_ID" integer,
    "Event_Type_Code" text,
    "Finance_ID" integer,
    "Location_ID" integer
);


ALTER TABLE public."Events" OWNER TO postgres;

--
-- Name: Finances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Finances" (
    "Finance_ID" integer NOT NULL,
    "Other_Details" text
);


ALTER TABLE public."Finances" OWNER TO postgres;

--
-- Name: Locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Locations" (
    "Location_ID" integer NOT NULL,
    "Other_Details" text
);


ALTER TABLE public."Locations" OWNER TO postgres;

--
-- Name: Parties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Parties" (
    "Party_ID" integer NOT NULL,
    "Party_Details" text
);


ALTER TABLE public."Parties" OWNER TO postgres;

--
-- Name: Parties_in_Events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Parties_in_Events" (
    "Party_ID" integer NOT NULL,
    "Event_ID" integer NOT NULL,
    "Role_Code" text
);


ALTER TABLE public."Parties_in_Events" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    "Product_ID" integer NOT NULL,
    "Product_Type_Code" text,
    "Product_Name" text,
    "Product_Price" real
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Name: Products_in_Events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products_in_Events" (
    "Product_in_Event_ID" integer NOT NULL,
    "Event_ID" integer,
    "Product_ID" integer
);


ALTER TABLE public."Products_in_Events" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" ("Address_ID", address_details) FROM stdin;
1	465 Emely Bypass West Mafalda, CO 23309
2	669 Carter Trafficway Port Delbert, OK 66249
3	38247 Ernser Gateway Suite 442 Bogisichland, VT 71460
4	732 Greenholt Valleys East Marionfort, VT 89477-0433
5	382 Demond Alley Luellamouth, MT 67912
7	78950 Kamryn Centers Chelsealand, NE 22947-6129
8	682 Kautzer Forest Apt. 509 Jaydenfurt, NE 85011-5059
9	11093 Balistreri Forge Gaylordtown, VT 05705
10	9113 Wisoky Glen Apt. 601 Lake Immanuel, UT 01388
11	73409 Linnea Loop Apt. 778 Haagberg, AK 41204-1496
12	8220 Concepcion Neck Suite 394 East Beauview, LA 19968-4755
13	513 Lindgren River North Scottymouth, IN 85224-1392
14	9694 Wava Roads Ricechester, DC 70816-9058
15	068 O'Connell Tunnel West Colemanburgh, MO 87777
\.


--
-- Data for Name: Agreements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Agreements" ("Document_ID", "Event_ID") FROM stdin;
1	13
2	13
3	15
4	9
5	11
6	8
7	10
8	15
9	6
10	11
11	8
12	9
13	5
14	12
15	15
\.


--
-- Data for Name: Assets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Assets" ("Asset_ID", "Other_Details") FROM stdin;
1	Transportation Cars
2	Meeting Rooms
3	Dinning Tables
\.


--
-- Data for Name: Assets_in_Events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Assets_in_Events" ("Asset_ID", "Event_ID") FROM stdin;
1	4
1	5
1	9
1	10
2	8
2	14
3	2
3	5
3	8
3	9
3	10
3	12
\.


--
-- Data for Name: Channels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Channels" ("Channel_ID", "Other_Details") FROM stdin;
1	145
2	348
3	933
4	631
5	681
6	993
7	249
8	644
9	668
10	058
11	163
12	285
13	943
14	292
15	177
\.


--
-- Data for Name: Events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Events" ("Event_ID", "Address_ID", "Channel_ID", "Event_Type_Code", "Finance_ID", "Location_ID") FROM stdin;
1	3	12	Trade Show	2	13
2	15	13	Press Conferenc	8	11
3	12	1	Press Conferenc	12	6
4	13	10	Ceremonies	7	6
5	9	4	Trade Show	15	6
6	15	12	Seminar	15	9
7	15	6	Trade Show	13	15
8	3	15	Trade Show	1	6
9	12	3	Press Conferenc	3	11
10	15	10	Conference	7	12
11	10	4	Trade Show	2	8
12	14	9	Trade Show	14	7
13	12	13	Trade Show	12	12
14	10	11	Seminar	5	10
15	2	2	Conference	10	5
\.


--
-- Data for Name: Finances; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Finances" ("Finance_ID", "Other_Details") FROM stdin;
1	Mutual
2	Good
3	Bad
4	Mutual
5	Bad
6	Good
7	Good
8	Mutual
9	Bad
10	Bad
11	Mutual
12	Mutual
13	Good
14	Good
15	Mutual
\.


--
-- Data for Name: Locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Locations" ("Location_ID", "Other_Details") FROM stdin;
1	Rowe PLC
2	Ebert, Green and Bogisich
3	Prohaska LLC
4	White, Kassulke and Barrows
5	Wintheiser-Sauer
6	Morar-Denesik
7	Rowe-Stoltenberg
8	Price-Lynch
9	Ryan-Wyman
10	Hilll Ltd
11	Fritsch LLC
12	Kuvalis-Goodwin
13	Sanford Inc
14	Waelchi-Wehner
15	Daugherty, Nader and Balistreri
\.


--
-- Data for Name: Parties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Parties" ("Party_ID", "Party_Details") FROM stdin;
3	European People's Party
4	European Free Alliance
5	European Alliance for Freedom
6	European Christian Political Movement
7	Movement for a Europe of Nations and Freedom
8	Alliance of Liberals and Democrats for Europe
9	EUDemocrats
\.


--
-- Data for Name: Parties_in_Events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Parties_in_Events" ("Party_ID", "Event_ID", "Role_Code") FROM stdin;
3	7	Organizer
3	8	Participant
4	1	Organizer
4	3	Participant
4	8	Organizer
5	9	Participant
5	10	Participant
5	15	Organizer
6	6	Organizer
6	12	Participant
6	13	Organizer
9	3	Participant
9	4	Participant
9	10	Organizer
9	12	Organizer
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" ("Product_ID", "Product_Type_Code", "Product_Name", "Product_Price") FROM stdin;
1	Books	Business Policy	1336.26
3	Food	Special Dinning	2894.94
5	Clothes	Men suits	3298.84
6	Electronics	TV Equipments	932.25
7	Books	Business Policy B	3215.66
10	Electronics	TV Equipments	4427.49
11	Electronics	Conference Equipments	3289.47
18	Books	Trading Policy	3228.49
20	Books	Trading Policy B	4343.83
22	Food	Dinning	3574.56
24	Food	Dinning	4895.86
26	Food	Dinning	2339.97
29	Food	Special Dinning	502.15
34	Electronics	TV Equipments	970.77
45	Clothes	Men suits	3541.17
\.


--
-- Data for Name: Products_in_Events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products_in_Events" ("Product_in_Event_ID", "Event_ID", "Product_ID") FROM stdin;
13	4	29
23	8	3
32	14	10
33	5	18
43	4	45
46	7	3
50	14	6
61	7	3
63	6	34
64	15	6
69	8	20
74	1	6
79	4	45
90	14	26
99	10	11
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY ("Address_ID");


--
-- Name: Agreements Agreements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Agreements"
    ADD CONSTRAINT "Agreements_pkey" PRIMARY KEY ("Document_ID");


--
-- Name: Assets_in_Events Assets_in_Events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assets_in_Events"
    ADD CONSTRAINT "Assets_in_Events_pkey" PRIMARY KEY ("Asset_ID", "Event_ID");


--
-- Name: Assets Assets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Assets"
    ADD CONSTRAINT "Assets_pkey" PRIMARY KEY ("Asset_ID");


--
-- Name: Channels Channels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Channels"
    ADD CONSTRAINT "Channels_pkey" PRIMARY KEY ("Channel_ID");


--
-- Name: Events Events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Events"
    ADD CONSTRAINT "Events_pkey" PRIMARY KEY ("Event_ID");


--
-- Name: Finances Finances_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Finances"
    ADD CONSTRAINT "Finances_pkey" PRIMARY KEY ("Finance_ID");


--
-- Name: Locations Locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Locations"
    ADD CONSTRAINT "Locations_pkey" PRIMARY KEY ("Location_ID");


--
-- Name: Parties_in_Events Parties_in_Events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Parties_in_Events"
    ADD CONSTRAINT "Parties_in_Events_pkey" PRIMARY KEY ("Party_ID", "Event_ID");


--
-- Name: Parties Parties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Parties"
    ADD CONSTRAINT "Parties_pkey" PRIMARY KEY ("Party_ID");


--
-- Name: Products_in_Events Products_in_Events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products_in_Events"
    ADD CONSTRAINT "Products_in_Events_pkey" PRIMARY KEY ("Product_in_Event_ID");


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY ("Product_ID");


--
-- PostgreSQL database dump complete
--

