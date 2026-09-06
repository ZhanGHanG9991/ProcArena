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
-- Name: Features; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Features" (
    "Feature_ID" integer NOT NULL,
    "Feature_Details" text
);


ALTER TABLE public."Features" OWNER TO postgres;

--
-- Name: Hotels; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Hotels" (
    hotel_id integer NOT NULL,
    star_rating_code text,
    pets_allowed_yn text,
    price_range real,
    other_hotel_details text
);


ALTER TABLE public."Hotels" OWNER TO postgres;

--
-- Name: Locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Locations" (
    "Location_ID" integer NOT NULL,
    "Location_Name" text,
    "Address" text,
    "Other_Details" text
);


ALTER TABLE public."Locations" OWNER TO postgres;

--
-- Name: Museums; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Museums" (
    "Museum_ID" integer NOT NULL,
    "Museum_Details" text
);


ALTER TABLE public."Museums" OWNER TO postgres;

--
-- Name: Photos; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Photos" (
    "Photo_ID" integer NOT NULL,
    "Tourist_Attraction_ID" integer,
    "Name" text,
    "Description" text,
    "Filename" text,
    "Other_Details" text
);


ALTER TABLE public."Photos" OWNER TO postgres;

--
-- Name: Ref_Attraction_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Attraction_Types" (
    "Attraction_Type_Code" text NOT NULL,
    "Attraction_Type_Description" text
);


ALTER TABLE public."Ref_Attraction_Types" OWNER TO postgres;

--
-- Name: Ref_Hotel_Star_Ratings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Hotel_Star_Ratings" (
    star_rating_code text NOT NULL,
    star_rating_description text
);


ALTER TABLE public."Ref_Hotel_Star_Ratings" OWNER TO postgres;

--
-- Name: Royal_Family; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Royal_Family" (
    "Royal_Family_ID" integer NOT NULL,
    "Royal_Family_Details" text
);


ALTER TABLE public."Royal_Family" OWNER TO postgres;

--
-- Name: Shops; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Shops" (
    "Shop_ID" integer NOT NULL,
    "Shop_Details" text
);


ALTER TABLE public."Shops" OWNER TO postgres;

--
-- Name: Staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Staff" (
    "Staff_ID" integer NOT NULL,
    "Tourist_Attraction_ID" integer,
    "Name" text,
    "Other_Details" text
);


ALTER TABLE public."Staff" OWNER TO postgres;

--
-- Name: Street_Markets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Street_Markets" (
    "Market_ID" integer NOT NULL,
    "Market_Details" text
);


ALTER TABLE public."Street_Markets" OWNER TO postgres;

--
-- Name: Theme_Parks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Theme_Parks" (
    "Theme_Park_ID" integer NOT NULL,
    "Theme_Park_Details" text
);


ALTER TABLE public."Theme_Parks" OWNER TO postgres;

--
-- Name: Tourist_Attraction_Features; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Tourist_Attraction_Features" (
    "Tourist_Attraction_ID" integer NOT NULL,
    "Feature_ID" integer NOT NULL
);


ALTER TABLE public."Tourist_Attraction_Features" OWNER TO postgres;

--
-- Name: Tourist_Attractions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Tourist_Attractions" (
    "Tourist_Attraction_ID" integer NOT NULL,
    "Attraction_Type_Code" text,
    "Location_ID" integer,
    "How_to_Get_There" text,
    "Name" text,
    "Description" text,
    "Opening_Hours" text,
    "Other_Details" text
);


ALTER TABLE public."Tourist_Attractions" OWNER TO postgres;

--
-- Name: Visitors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Visitors" (
    "Tourist_ID" integer NOT NULL,
    "Tourist_Details" text
);


ALTER TABLE public."Visitors" OWNER TO postgres;

--
-- Name: Visits; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Visits" (
    "Visit_ID" integer NOT NULL,
    "Tourist_Attraction_ID" integer,
    "Tourist_ID" integer,
    "Visit_integer" text,
    "Visit_Details" text
);


ALTER TABLE public."Visits" OWNER TO postgres;

--
-- Data for Name: Features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Features" ("Feature_ID", "Feature_Details") FROM stdin;
523	cafe
528	park
543	garden
681	shopping
955	parking
\.


--
-- Data for Name: Hotels; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Hotels" (hotel_id, star_rating_code, pets_allowed_yn, price_range, other_hotel_details) FROM stdin;
123	5	1	2.9149895e+06	\N
172	5		17012.682	\N
264	1	1	48525.453	\N
314	5	1	7.667129e+08	\N
373	5	1	2.5054802e+08	\N
379	4	1	3.8014976e+07	\N
420	5	1	9393.863	\N
421	3		5.5265565e+06	\N
426	5		245.06772	\N
431	2	1	43.729527	\N
442	2	1	289775.72	\N
473	1	1	2374.797	\N
514	5		1.3812559e+06	\N
555	5	1	5390.432	\N
\.


--
-- Data for Name: Locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Locations" ("Location_ID", "Location_Name", "Address", "Other_Details") FROM stdin;
333	Astro Orbiter	660 Shea Crescent	\N
368	African Animals	254 Ottilie Junction	\N
417	American Adventure	53815 Sawayn Tunnel Apt. 297	\N
579	The Barnstormer	3374 Sarina Manor	\N
603	African Adventure	88271 Barrows Union Suite 203	\N
650	UK Gallery	4411 Sabrina Radial Suite 582	\N
655	The Boneyard	0692 Georgiana Pass	\N
661	Shark World	2485 Mueller Squares Suite 537	\N
740	Space Spin	5536 Betsy Street Apt. 646	\N
759	Butterflies	959 Feest Glen Suite 523	\N
858	Soak Station	4908 Reinger Vista	\N
861	Castle	14034 Kohler Drive	\N
867	Coral Reefs	4510 Schuster Stream Apt. 613	\N
868	Film Festival	770 Edd Lane Apt. 098	\N
885	Fossil Fun Games	101 Paucek Crescent	\N
\.


--
-- Data for Name: Museums; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Museums" ("Museum_ID", "Museum_Details") FROM stdin;
2113	Yale Center for British Art
2701	The Metropolitan Museum of Art
5076	MoMA
\.


--
-- Data for Name: Photos; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Photos" ("Photo_ID", "Tourist_Attraction_ID", "Name", "Description", "Filename", "Other_Details") FROM stdin;
211	8449	game1	\N	702	\N
280	7067	game2	\N	762	\N
303	5076	game3	\N	392	\N
327	9919	fun1	\N	820	\N
332	5076	fun2	\N	060	\N
428	6523	fun3	\N	148	\N
435	8429	fun4	\N	453	\N
437	2701	fun5	\N	128	\N
525	5265	park1	\N	538	\N
534	6852	park2	\N	325	\N
537	6653	park3	\N	695	\N
550	5076	din1	\N	259	\N
558	8698	din2	\N	863	\N
571	6653	din3	\N	864	\N
596	9561	din4	\N	141	\N
\.


--
-- Data for Name: Ref_Attraction_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Attraction_Types" ("Attraction_Type_Code", "Attraction_Type_Description") FROM stdin;
2	park
3	garden
5	gallery
6	adventure
9	museum
\.


--
-- Data for Name: Ref_Hotel_Star_Ratings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Hotel_Star_Ratings" (star_rating_code, star_rating_description) FROM stdin;
1	star
2	star
3	star
4	star
5	star
\.


--
-- Data for Name: Royal_Family; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Royal_Family" ("Royal_Family_ID", "Royal_Family_Details") FROM stdin;
9561	\N
9919	\N
\.


--
-- Data for Name: Shops; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Shops" ("Shop_ID", "Shop_Details") FROM stdin;
8429	soup
8449	coffee
8698	Flower
9360	see food
\.


--
-- Data for Name: Staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Staff" ("Staff_ID", "Tourist_Attraction_ID", "Name", "Other_Details") FROM stdin;
170	6476	Whitney	\N
219	6476	Kaela	\N
237	7067	Eunice	\N
249	5265	Kiarra	\N
310	9561	Phoebe	\N
433	9360	Vickie	\N
463	6653	Jannie	\N
470	6523	Lenore	\N
487	6852	Asia	\N
491	6852	Janet	\N
532	6852	Elouise	\N
591	9360	Gina	\N
595	8698	Beth	\N
596	2701	Ruthie	\N
604	6852	Aurore	\N
619	2113	Cortney	\N
643	6523	Astrid	\N
667	9561	Shemar	\N
860	6476	Trinity	\N
952	5265	Carmella	\N
\.


--
-- Data for Name: Street_Markets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Street_Markets" ("Market_ID", "Market_Details") FROM stdin;
6852	Broadway
7067	Fish Farm Market
\.


--
-- Data for Name: Theme_Parks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Theme_Parks" ("Theme_Park_ID", "Theme_Park_Details") FROM stdin;
5265	Disney
6476	Sea World
6523	Universal Studios
\.


--
-- Data for Name: Tourist_Attraction_Features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Tourist_Attraction_Features" ("Tourist_Attraction_ID", "Feature_ID") FROM stdin;
5076	528
5076	681
5265	523
5265	955
6476	543
6476	681
6476	955
6523	528
6852	528
6852	955
7067	543
8429	681
8449	528
8698	528
8698	543
8698	681
9561	681
9919	681
\.


--
-- Data for Name: Tourist_Attractions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Tourist_Attractions" ("Tourist_Attraction_ID", "Attraction_Type_Code", "Location_ID", "How_to_Get_There", "Name", "Description", "Opening_Hours", "Other_Details") FROM stdin;
2113	2	579	bus	art museum	\N	\N	\N
2701	6	417	walk	UK gallery	\N	\N	\N
5076	2	868	shuttle	flying elephant	\N	\N	\N
5265	5	603	bus	film festival	\N	\N	\N
6476	3	417	shuttle	US museum	\N	\N	\N
6523	9	858	walk	fun games	\N	\N	\N
6653	9	655	walk	history gallery	\N	\N	\N
6852	5	858	walk	exploration trial	\N	\N	\N
7067	5	417	bus	haunted mansion	\N	\N	\N
8429	9	867	walk	presidents hall	\N	\N	\N
8449	2	579	bus	impressions de France	\N	\N	\N
8698	5	661	bus	jungle cruise	\N	\N	\N
9360	5	868	shuttle	fun shops	\N	\N	\N
9561	2	759	bus	cafe	\N	\N	\N
9919	6	579	shuttle	parking	\N	\N	\N
\.


--
-- Data for Name: Visitors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Visitors" ("Tourist_ID", "Tourist_Details") FROM stdin;
164	Toney
189	Graciela
204	Vincent
211	Vivian
241	Nettie
295	Laurence
359	Newell
377	Marisol
399	Jarrell
439	Edna
500	Maud
513	Alison
541	Rosalind
545	Tevin
578	Aleen
610	Marcelle
652	Lizzie
779	Wayne
841	Teresa
888	Elnora
\.


--
-- Data for Name: Visits; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Visits" ("Visit_ID", "Tourist_Attraction_ID", "Tourist_ID", "Visit_integer", "Visit_Details") FROM stdin;
183	6653	377	2004-08-21 03:06:14	
268	5076	204	2013-08-06 05:35:51	
273	9360	211	2013-10-27 09:56:08	
302	6476	377	1990-08-15 14:24:10	
356	6476	439	1980-11-26 02:08:00	
381	6523	211	2017-03-19 08:48:19	
416	6476	841	2008-11-09 01:28:01	
479	6852	439	1989-08-24 20:26:37	
563	6852	610	1993-02-01 15:27:20	
612	9919	204	2007-09-17 10:12:45	
729	6476	513	1998-05-12 00:50:20	
776	8698	513	2010-10-04 01:34:12	
781	6852	779	2018-01-09 20:39:52	
866	8429	545	1971-12-16 06:41:26	
909	8698	779	1998-12-10 02:46:43	
937	6523	541	1996-01-08 13:23:41	
962	9919	610	2007-09-03 04:30:01	
968	6852	377	1974-12-31 23:18:24	
977	8698	500	2001-11-13 10:08:28	
999	2701	610	1990-11-12 00:54:50	
\.


--
-- Name: Features Features_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Features"
    ADD CONSTRAINT "Features_pkey" PRIMARY KEY ("Feature_ID");


--
-- Name: Hotels Hotels_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Hotels"
    ADD CONSTRAINT "Hotels_pkey" PRIMARY KEY (hotel_id);


--
-- Name: Locations Locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Locations"
    ADD CONSTRAINT "Locations_pkey" PRIMARY KEY ("Location_ID");


--
-- Name: Museums Museums_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Museums"
    ADD CONSTRAINT "Museums_pkey" PRIMARY KEY ("Museum_ID");


--
-- Name: Photos Photos_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Photos"
    ADD CONSTRAINT "Photos_pkey" PRIMARY KEY ("Photo_ID");


--
-- Name: Ref_Attraction_Types Ref_Attraction_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Attraction_Types"
    ADD CONSTRAINT "Ref_Attraction_Types_pkey" PRIMARY KEY ("Attraction_Type_Code");


--
-- Name: Ref_Hotel_Star_Ratings Ref_Hotel_Star_Ratings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Hotel_Star_Ratings"
    ADD CONSTRAINT "Ref_Hotel_Star_Ratings_pkey" PRIMARY KEY (star_rating_code);


--
-- Name: Royal_Family Royal_Family_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Royal_Family"
    ADD CONSTRAINT "Royal_Family_pkey" PRIMARY KEY ("Royal_Family_ID");


--
-- Name: Shops Shops_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Shops"
    ADD CONSTRAINT "Shops_pkey" PRIMARY KEY ("Shop_ID");


--
-- Name: Staff Staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Staff"
    ADD CONSTRAINT "Staff_pkey" PRIMARY KEY ("Staff_ID");


--
-- Name: Street_Markets Street_Markets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Street_Markets"
    ADD CONSTRAINT "Street_Markets_pkey" PRIMARY KEY ("Market_ID");


--
-- Name: Theme_Parks Theme_Parks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Theme_Parks"
    ADD CONSTRAINT "Theme_Parks_pkey" PRIMARY KEY ("Theme_Park_ID");


--
-- Name: Tourist_Attraction_Features Tourist_Attraction_Features_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tourist_Attraction_Features"
    ADD CONSTRAINT "Tourist_Attraction_Features_pkey" PRIMARY KEY ("Tourist_Attraction_ID", "Feature_ID");


--
-- Name: Tourist_Attractions Tourist_Attractions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Tourist_Attractions"
    ADD CONSTRAINT "Tourist_Attractions_pkey" PRIMARY KEY ("Tourist_Attraction_ID");


--
-- Name: Visitors Visitors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Visitors"
    ADD CONSTRAINT "Visitors_pkey" PRIMARY KEY ("Tourist_ID");


--
-- Name: Visits Visits_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Visits"
    ADD CONSTRAINT "Visits_pkey" PRIMARY KEY ("Visit_ID");


--
-- PostgreSQL database dump complete
--

