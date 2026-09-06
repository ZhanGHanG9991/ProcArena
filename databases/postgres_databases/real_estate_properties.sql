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
-- Name: Other_Available_Features; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Other_Available_Features" (
    feature_id integer NOT NULL,
    feature_type_code text,
    feature_name text,
    feature_description text
);


ALTER TABLE public."Other_Available_Features" OWNER TO postgres;

--
-- Name: Other_Property_Features; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Other_Property_Features" (
    property_id integer,
    feature_id integer,
    property_feature_description text
);


ALTER TABLE public."Other_Property_Features" OWNER TO postgres;

--
-- Name: Properties; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Properties" (
    property_id integer NOT NULL,
    property_type_code text,
    integer_on_market text,
    integer_sold text,
    property_name text,
    property_address text,
    room_count integer,
    vendor_requested_price real,
    buyer_offered_price real,
    agreed_selling_price real,
    apt_feature_1 text,
    apt_feature_2 text,
    apt_feature_3 text,
    fld_feature_1 text,
    fld_feature_2 text,
    fld_feature_3 text,
    hse_feature_1 text,
    hse_feature_2 text,
    hse_feature_3 text,
    oth_feature_1 text,
    oth_feature_2 text,
    oth_feature_3 text,
    shp_feature_1 text,
    shp_feature_2 text,
    shp_feature_3 text,
    other_property_details text
);


ALTER TABLE public."Properties" OWNER TO postgres;

--
-- Name: Ref_Feature_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Feature_Types" (
    feature_type_code text NOT NULL,
    feature_type_name text
);


ALTER TABLE public."Ref_Feature_Types" OWNER TO postgres;

--
-- Name: Ref_Property_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Property_Types" (
    property_type_code text NOT NULL,
    property_type_description text
);


ALTER TABLE public."Ref_Property_Types" OWNER TO postgres;

--
-- Data for Name: Other_Available_Features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Other_Available_Features" (feature_id, feature_type_code, feature_name, feature_description) FROM stdin;
2	Amenity	AirCon	Air Conditioning.
3	Amenity	Pool	Swimming Pool.
4	Security	BurglarAlarm	Burglar Alarm
\.


--
-- Data for Name: Other_Property_Features; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Other_Property_Features" (property_id, feature_id, property_feature_description) FROM stdin;
15	3	dolorem
12	4	earum
6	2	illo
7	2	hic
6	3	et
14	4	quo
4	3	odio
1	2	ad
11	4	vitae
9	3	quo
6	3	corrupti
6	3	doloribus
13	2	autem
3	2	cumque
14	4	modi
\.


--
-- Data for Name: Properties; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Properties" (property_id, property_type_code, integer_on_market, integer_sold, property_name, property_address, room_count, vendor_requested_price, buyer_offered_price, agreed_selling_price, apt_feature_1, apt_feature_2, apt_feature_3, fld_feature_1, fld_feature_2, fld_feature_3, hse_feature_1, hse_feature_2, hse_feature_3, oth_feature_1, oth_feature_2, oth_feature_3, shp_feature_1, shp_feature_2, shp_feature_3, other_property_details) FROM stdin;
1	House	1991-06-21 23:52:10	1979-05-13 16:58:06	park	4745 Emerson Stravenue Suite 829 South Garret, IN 16772-5682	7	372652.28	1.68	4201.8	aut	suscipit	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
2	House	1990-05-25 23:01:51	1990-11-14 19:16:38	the cole	098 Tremaine Highway Suite 569 South Wilford, NJ 46587-3537	1	6.6153645e+08	8.7122	2.1769472e+07	est	est	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
3	Other	1986-11-26 04:12:18	1981-06-26 21:28:28	prism	062 Micaela Court Apt. 707 Margretville, WV 51628-3617	8	1337	1.137526e+07	5	ut	et	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
4	Field	2017-09-14 15:49:23	2003-02-27 18:17:11	riverside	49578 Ayden Mountains New Russellhaven, UT 46626	6	1.9237406e+08	15.17	4514.807	nesciunt	adipisci	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
5	Apartment	2016-05-06 16:53:39	2012-08-19 07:36:57	parc east	2765 Schulist Stream Lindmouth, UT 03391-3817	5	983.8596	10.1067	1.0012	quo	sequi	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
6	Shop	1994-02-14 02:27:13	1995-01-31 11:18:42	high line	6837 Darien Views Apt. 475 South Maraview, KS 77770	9	2573	0	476919.3	sed	culpa	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
7	Shop	1996-09-16 22:04:27	1998-09-15 05:26:22	avalon	092 Paucek Highway Apt. 772 East Erika, IA 61358	8	150045.75	296733	2.7949722e+06	quos	est	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
8	Apartment	1976-06-10 20:25:38	2001-11-09 04:37:33	vogue	24365 Ulices Run Homenicktown, MD 88485-6198	9	13.4715	0	0	fuga	odio	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
9	Apartment	1978-05-15 10:53:37	1971-04-14 03:23:49	longacre	107 Roob Courts Erdmanburgh, IA 42926-0873	5	2219.6777	3.5209115e+06	3.3447065e+06	enim	sit	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
10	Apartment	2003-12-25 16:13:19	1997-01-07 19:52:45	renoir	084 Lakin Vista Apt. 394 Fishertown, MA 16876	9	7.717293e+07	1.5509	2.4435376e+08	consequatur	vero	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
11	Other	1981-08-23 05:40:38	1997-11-07 20:22:05	murray hill	2088 Bashirian Fork Suite 337 Faustinoport, MT 16771-9320	2	6.713621e+06	1.3991131e+07	170766.47	et	est	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
12	Apartment	2016-05-24 09:57:45	1980-07-08 16:13:17	ten tower	743 Ephraim Greens Anniemouth, HI 47084-3853	5	305	2	4.568409e+08	qui	autem	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
13	Other	2000-08-07 06:59:14	1973-02-24 02:56:06	chelsea	60845 Else Highway Apt. 826 South Dougfort, CO 43200-4258	2	2.198735e+06	0	44132.46	fuga	aut	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
14	Other	1986-12-31 10:05:32	1987-12-07 07:41:27	wall street	1474 Dibbert Fields Suite 055 South Renee, IN 58286-3097	7	78.7208	2.4491852e+06	0	et	eos	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
15	Apartment	1993-08-04 10:49:04	1984-02-01 19:54:54	parc coliseum	986 Hagenes Drives Draketon, UT 83411-3393	3	331	2.7537286e+07	2574	aut	iusto	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: Ref_Feature_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Feature_Types" (feature_type_code, feature_type_name) FROM stdin;
Amenity	Amenity, eg Pool.
Security	Securiyt, eg Burglar Alarm.
\.


--
-- Data for Name: Ref_Property_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Property_Types" (property_type_code, property_type_description) FROM stdin;
House	House, Bungalow, etc.
Apartment	Apartment, Flat, Condo, etc.
Field	Field, Meadow.
Other	Other, to be determined.
Shop	Shop, Retail Outlet.
\.


--
-- Name: Other_Available_Features Other_Available_Features_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Other_Available_Features"
    ADD CONSTRAINT "Other_Available_Features_pkey" PRIMARY KEY (feature_id);


--
-- Name: Properties Properties_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Properties"
    ADD CONSTRAINT "Properties_pkey" PRIMARY KEY (property_id);


--
-- Name: Ref_Feature_Types Ref_Feature_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Feature_Types"
    ADD CONSTRAINT "Ref_Feature_Types_pkey" PRIMARY KEY (feature_type_code);


--
-- Name: Ref_Property_Types Ref_Property_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Property_Types"
    ADD CONSTRAINT "Ref_Property_Types_pkey" PRIMARY KEY (property_type_code);


--
-- PostgreSQL database dump complete
--

