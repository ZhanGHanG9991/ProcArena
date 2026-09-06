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
-- Name: actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.actor (
    actor_id integer NOT NULL,
    first_name text,
    last_name text,
    last_upinteger text
);


ALTER TABLE public.actor OWNER TO postgres;

--
-- Name: address; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.address (
    address_id integer NOT NULL,
    address text,
    address2 text,
    district text,
    city_id integer,
    postal_code text,
    phone text,
    last_upinteger text
);


ALTER TABLE public.address OWNER TO postgres;

--
-- Name: category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.category (
    category_id integer NOT NULL,
    name text,
    last_upinteger text
);


ALTER TABLE public.category OWNER TO postgres;

--
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    city_id integer NOT NULL,
    city text,
    country_id integer,
    last_upinteger text
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    country_id integer NOT NULL,
    country text,
    last_upinteger text
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    customer_id integer NOT NULL,
    store_id integer,
    first_name text,
    last_name text,
    email text,
    address_id integer,
    active integer,
    create_integer text,
    last_upinteger text
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- Name: film; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film (
    film_id integer NOT NULL,
    title text,
    description text,
    release_year integer,
    language_id integer,
    original_language_id integer,
    rental_duration integer DEFAULT 3,
    rental_rate real,
    length integer,
    replacement_cost real,
    rating text DEFAULT 'G'::text,
    special_features text,
    last_upinteger text
);


ALTER TABLE public.film OWNER TO postgres;

--
-- Name: film_actor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_actor (
    actor_id integer NOT NULL,
    film_id integer NOT NULL,
    last_upinteger text
);


ALTER TABLE public.film_actor OWNER TO postgres;

--
-- Name: film_category; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_category (
    film_id integer NOT NULL,
    category_id integer NOT NULL,
    last_upinteger text
);


ALTER TABLE public.film_category OWNER TO postgres;

--
-- Name: film_text; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.film_text (
    film_id integer NOT NULL,
    title text,
    description text
);


ALTER TABLE public.film_text OWNER TO postgres;

--
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    inventory_id integer NOT NULL,
    film_id integer,
    store_id integer,
    last_upinteger text
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- Name: language; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.language (
    language_id integer NOT NULL,
    name text,
    last_upinteger text
);


ALTER TABLE public.language OWNER TO postgres;

--
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    payment_id integer NOT NULL,
    customer_id integer,
    staff_id integer,
    rental_id integer,
    amount real,
    payment_integer text,
    last_upinteger text
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- Name: rental; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rental (
    rental_id integer NOT NULL,
    rental_integer text,
    inventory_id integer,
    customer_id integer,
    return_integer text,
    staff_id integer,
    last_upinteger text
);


ALTER TABLE public.rental OWNER TO postgres;

--
-- Name: staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.staff (
    staff_id integer NOT NULL,
    first_name text,
    last_name text,
    address_id integer,
    picture text,
    email text,
    store_id integer,
    active integer,
    username text,
    password text,
    last_upinteger text
);


ALTER TABLE public.staff OWNER TO postgres;

--
-- Name: store; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.store (
    store_id integer NOT NULL,
    manager_staff_id integer,
    address_id integer,
    last_upinteger text
);


ALTER TABLE public.store OWNER TO postgres;

--
-- Data for Name: actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.actor (actor_id, first_name, last_name, last_upinteger) FROM stdin;
1	PENELOPE	GUINESS	2006-02-15 04:34:33
2	NICK	WAHLBERG	2006-02-15 04:34:33
3	ED	CHASE	2006-02-15 04:34:33
4	JENNIFER	DAVIS	2006-02-15 04:34:33
5	JOHNNY	LOLLOBRIGIDA	2006-02-15 04:34:33
6	BETTE	NICHOLSON	2006-02-15 04:34:33
7	GRACE	MOSTEL	2006-02-15 04:34:33
8	MATTHEW	JOHANSSON	2006-02-15 04:34:33
9	JOE	SWANK	2006-02-15 04:34:33
10	CHRISTIAN	GABLE	2006-02-15 04:34:33
11	ZERO	CAGE	2006-02-15 04:34:33
12	KARL	BERRY	2006-02-15 04:34:33
13	UMA	WOOD	2006-02-15 04:34:33
14	VIVIEN	BERGEN	2006-02-15 04:34:33
15	CUBA	OLIVIER	2006-02-15 04:34:33
16	FRED	COSTNER	2006-02-15 04:34:33
17	HELEN	VOIGHT	2006-02-15 04:34:33
18	DAN	TORN	2006-02-15 04:34:33
19	BOB	FAWCETT	2006-02-15 04:34:33
20	LUCILLE	TRACY	2006-02-15 04:34:33
21	KIRSTEN	PALTROW	2006-02-15 04:34:33
22	ELVIS	MARX	2006-02-15 04:34:33
23	SANDRA	KILMER	2006-02-15 04:34:33
24	CAMERON	STREEP	2006-02-15 04:34:33
25	KEVIN	BLOOM	2006-02-15 04:34:33
26	RIP	CRAWFORD	2006-02-15 04:34:33
27	JULIA	MCQUEEN	2006-02-15 04:34:33
28	WOODY	HOFFMAN	2006-02-15 04:34:33
29	ALEC	WAYNE	2006-02-15 04:34:33
30	SANDRA	PECK	2006-02-15 04:34:33
31	SISSY	SOBIESKI	2006-02-15 04:34:33
32	TIM	HACKMAN	2006-02-15 04:34:33
33	MILLA	PECK	2006-02-15 04:34:33
34	AUDREY	OLIVIER	2006-02-15 04:34:33
35	JUDY	DEAN	2006-02-15 04:34:33
36	BURT	DUKAKIS	2006-02-15 04:34:33
37	VAL	BOLGER	2006-02-15 04:34:33
38	TOM	MCKELLEN	2006-02-15 04:34:33
39	GOLDIE	BRODY	2006-02-15 04:34:33
40	JOHNNY	CAGE	2006-02-15 04:34:33
41	JODIE	DEGENERES	2006-02-15 04:34:33
42	TOM	MIRANDA	2006-02-15 04:34:33
43	KIRK	JOVOVICH	2006-02-15 04:34:33
44	NICK	STALLONE	2006-02-15 04:34:33
45	REESE	KILMER	2006-02-15 04:34:33
46	PARKER	GOLDBERG	2006-02-15 04:34:33
47	JULIA	BARRYMORE	2006-02-15 04:34:33
48	FRANCES	DAY-LEWIS	2006-02-15 04:34:33
49	ANNE	CRONYN	2006-02-15 04:34:33
50	NATALIE	HOPKINS	2006-02-15 04:34:33
51	GARY	PHOENIX	2006-02-15 04:34:33
52	CARMEN	HUNT	2006-02-15 04:34:33
53	MENA	TEMPLE	2006-02-15 04:34:33
54	PENELOPE	PINKETT	2006-02-15 04:34:33
55	FAY	KILMER	2006-02-15 04:34:33
56	DAN	HARRIS	2006-02-15 04:34:33
57	JUDE	CRUISE	2006-02-15 04:34:33
58	CHRISTIAN	AKROYD	2006-02-15 04:34:33
59	DUSTIN	TAUTOU	2006-02-15 04:34:33
60	HENRY	BERRY	2006-02-15 04:34:33
61	CHRISTIAN	NEESON	2006-02-15 04:34:33
62	JAYNE	NEESON	2006-02-15 04:34:33
63	CAMERON	WRAY	2006-02-15 04:34:33
64	RAY	JOHANSSON	2006-02-15 04:34:33
65	ANGELA	HUDSON	2006-02-15 04:34:33
66	MARY	TANDY	2006-02-15 04:34:33
67	JESSICA	BAILEY	2006-02-15 04:34:33
68	RIP	WINSLET	2006-02-15 04:34:33
69	KENNETH	PALTROW	2006-02-15 04:34:33
70	MICHELLE	MCCONAUGHEY	2006-02-15 04:34:33
71	ADAM	GRANT	2006-02-15 04:34:33
72	SEAN	WILLIAMS	2006-02-15 04:34:33
73	GARY	PENN	2006-02-15 04:34:33
74	MILLA	KEITEL	2006-02-15 04:34:33
75	BURT	POSEY	2006-02-15 04:34:33
76	ANGELINA	ASTAIRE	2006-02-15 04:34:33
77	CARY	MCCONAUGHEY	2006-02-15 04:34:33
78	GROUCHO	SINATRA	2006-02-15 04:34:33
79	MAE	HOFFMAN	2006-02-15 04:34:33
80	RALPH	CRUZ	2006-02-15 04:34:33
81	SCARLETT	DAMON	2006-02-15 04:34:33
82	WOODY	JOLIE	2006-02-15 04:34:33
83	BEN	WILLIS	2006-02-15 04:34:33
84	JAMES	PITT	2006-02-15 04:34:33
85	MINNIE	ZELLWEGER	2006-02-15 04:34:33
86	GREG	CHAPLIN	2006-02-15 04:34:33
87	SPENCER	PECK	2006-02-15 04:34:33
88	KENNETH	PESCI	2006-02-15 04:34:33
89	CHARLIZE	DENCH	2006-02-15 04:34:33
90	SEAN	GUINESS	2006-02-15 04:34:33
91	CHRISTOPHER	BERRY	2006-02-15 04:34:33
92	KIRSTEN	AKROYD	2006-02-15 04:34:33
93	ELLEN	PRESLEY	2006-02-15 04:34:33
94	KENNETH	TORN	2006-02-15 04:34:33
95	DARYL	WAHLBERG	2006-02-15 04:34:33
96	GENE	WILLIS	2006-02-15 04:34:33
97	MEG	HAWKE	2006-02-15 04:34:33
98	CHRIS	BRIDGES	2006-02-15 04:34:33
99	JIM	MOSTEL	2006-02-15 04:34:33
100	SPENCER	DEPP	2006-02-15 04:34:33
101	SUSAN	DAVIS	2006-02-15 04:34:33
\.


--
-- Data for Name: address; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.address (address_id, address, address2, district, city_id, postal_code, phone, last_upinteger) FROM stdin;
1	47 MySakila Drive	\N	Alberta	300			2006-02-15 04:45:30
2	28 MySQL Boulevard	\N	QLD	576			2006-02-15 04:45:30
3	23 Workhaven Lane	\N	Alberta	300		14033335568	2006-02-15 04:45:30
4	1411 Lillydale Drive	\N	QLD	576		6172235589	2006-02-15 04:45:30
5	1913 Hanoi Way		Nagasaki	463	35200	28303384290	2006-02-15 04:45:30
6	1121 Loja Avenue		California	449	17886	838635286649	2006-02-15 04:45:30
7	692 Joliet Street		Attika	38	83579	448477190408	2006-02-15 04:45:30
8	1566 Inegl Manor		Mandalay	349	53561	705814003527	2006-02-15 04:45:30
9	53 Idfu Parkway		Nantou	361	42399	10655648674	2006-02-15 04:45:30
10	1795 Santiago de Compostela Way		Texas	295	18743	860452626434	2006-02-15 04:45:30
11	900 Santiago de Compostela Parkway		Central Serbia	280	93896	716571220373	2006-02-15 04:45:30
12	478 Joliet Way		Hamilton	200	77948	657282285970	2006-02-15 04:45:30
13	613 Korolev Drive		Masqat	329	45844	380657522649	2006-02-15 04:45:30
14	1531 Sal Drive		Esfahan	162	53628	648856936185	2006-02-15 04:45:30
15	1542 Tarlac Parkway		Kanagawa	440	1027	635297277345	2006-02-15 04:45:30
16	808 Bhopal Manor		Haryana	582	10672	465887807014	2006-02-15 04:45:30
17	270 Amroha Parkway		Osmaniye	384	29610	695479687538	2006-02-15 04:45:30
18	770 Bydgoszcz Avenue		California	120	16266	517338314235	2006-02-15 04:45:30
19	419 Iligan Lane		Madhya Pradesh	76	72878	990911107354	2006-02-15 04:45:30
20	360 Toulouse Parkway		England	495	54308	949312333307	2006-02-15 04:45:30
21	270 Toulon Boulevard		Kalmykia	156	81766	407752414682	2006-02-15 04:45:30
22	320 Brest Avenue		Kaduna	252	43331	747791594069	2006-02-15 04:45:30
23	1417 Lancaster Avenue		Northern Cape	267	72192	272572357893	2006-02-15 04:45:30
24	1688 Okara Way		Nothwest Border Prov	327	21954	144453869132	2006-02-15 04:45:30
25	262 A Corua (La Corua) Parkway		Dhaka	525	34418	892775750063	2006-02-15 04:45:30
26	28 Charlotte Amalie Street		Rabat-Sal-Zammour-Z	443	37551	161968374323	2006-02-15 04:45:30
27	1780 Hino Boulevard		Liepaja	303	7716	902731229323	2006-02-15 04:45:30
28	96 Tafuna Way		Crdoba	128	99865	934730187245	2006-02-15 04:45:30
29	934 San Felipe de Puerto Plata Street		Sind	472	99780	196495945706	2006-02-15 04:45:30
30	18 Duisburg Boulevard			121	58327	998009777982	2006-02-15 04:45:30
31	217 Botshabelo Place		Southern Mindanao	138	49521	665356572025	2006-02-15 04:45:30
32	1425 Shikarpur Manor		Bihar	346	65599	678220867005	2006-02-15 04:45:30
33	786 Aurora Avenue		Yamaguchi	474	65750	18461860151	2006-02-15 04:45:30
34	1668 Anpolis Street		Taipei	316	50199	525255540978	2006-02-15 04:45:30
35	33 Gorontalo Way		West Bengali	257	30348	745994947458	2006-02-15 04:45:30
36	176 Mandaluyong Place		Uttar Pradesh	239	65213	627705991774	2006-02-15 04:45:30
37	127 Purnea (Purnia) Manor		Piemonte	17	79388	911872220378	2006-02-15 04:45:30
38	61 Tama Street		Okayama	284	94065	708403338270	2006-02-15 04:45:30
39	391 Callao Drive		Midi-Pyrnes	544	34021	440512153169	2006-02-15 04:45:30
40	334 Munger (Monghyr) Lane		Markazi	31	38145	481183273622	2006-02-15 04:45:30
41	1440 Fukuyama Loop		Henan	362	47929	912257250465	2006-02-15 04:45:30
42	269 Cam Ranh Parkway		Chisinau	115	34689	489783829737	2006-02-15 04:45:30
43	306 Antofagasta Place		Esprito Santo	569	3989	378318851631	2006-02-15 04:45:30
44	671 Graz Street		Oriental	353	94399	680768868518	2006-02-15 04:45:30
45	42 Brindisi Place		Yerevan	586	16744	42384721397	2006-02-15 04:45:30
46	1632 Bislig Avenue		Nonthaburi	394	61117	471675840679	2006-02-15 04:45:30
47	1447 Imus Way		Tahiti	167	48942	539758313890	2006-02-15 04:45:30
48	1998 Halifax Drive		Lipetsk	308	76022	177727722820	2006-02-15 04:45:30
49	1718 Valencia Street		Antofagasta	27	37359	675292816413	2006-02-15 04:45:30
50	46 Pjatigorsk Lane		Moscow (City)	343	23616	262076994845	2006-02-15 04:45:30
51	686 Garland Manor		Cear	247	52535	69493378813	2006-02-15 04:45:30
52	909 Garland Manor		Tatarstan	367	69367	705800322606	2006-02-15 04:45:30
53	725 Isesaki Place		Mekka	237	74428	876295323994	2006-02-15 04:45:30
54	115 Hidalgo Parkway		Khartum	379	80168	307703950263	2006-02-15 04:45:30
55	1135 Izumisano Parkway		California	171	48150	171822533480	2006-02-15 04:45:30
56	939 Probolinggo Loop		Galicia	1	4166	680428310138	2006-02-15 04:45:30
57	17 Kabul Boulevard		Chiba	355	38594	697760867968	2006-02-15 04:45:30
58	1964 Allappuzha (Alleppey) Street		Yamaguchi	227	48980	920811325222	2006-02-15 04:45:30
59	1697 Kowloon and New Kowloon Loop		Moskova	49	57807	499352017190	2006-02-15 04:45:30
60	1668 Saint Louis Place		Tahiti	397	39072	347487831378	2006-02-15 04:45:30
61	943 Tokat Street		Vaduz	560	45428	889318963672	2006-02-15 04:45:30
62	1114 Liepaja Street		Sarawak	282	69226	212869228936	2006-02-15 04:45:30
63	1213 Ranchi Parkway		Karnataka	350	94352	800024380485	2006-02-15 04:45:30
64	81 Hodeida Way		Rajasthan	231	55561	250767749542	2006-02-15 04:45:30
65	915 Ponce Place		Basel-Stadt	56	83980	1395251317	2006-02-15 04:45:30
66	1717 Guadalajara Lane		Missouri	441	85505	914090181665	2006-02-15 04:45:30
67	1214 Hanoi Way		Nebraska	306	67055	491001136577	2006-02-15 04:45:30
68	1966 Amroha Avenue		Sichuan	139	70385	333489324603	2006-02-15 04:45:30
69	698 Otsu Street		Cayenne	105	71110	409983924481	2006-02-15 04:45:30
70	1150 Kimchon Manor		Skne ln	321	96109	663449333709	2006-02-15 04:45:30
71	1586 Guaruj Place		Hunan	579	5135	947233365992	2006-02-15 04:45:30
72	57 Arlington Manor		Madhya Pradesh	475	48960	990214419142	2006-02-15 04:45:30
73	1031 Daugavpils Parkway		Bchar	63	59025	107137400143	2006-02-15 04:45:30
74	1124 Buenaventura Drive		Mekka	13	6856	407733804223	2006-02-15 04:45:30
75	492 Cam Ranh Street		Eastern Visayas	61	50805	565018274456	2006-02-15 04:45:30
76	89 Allappuzha (Alleppey) Manor		National Capital Reg	517	75444	255800440636	2006-02-15 04:45:30
77	1947 Poos de Caldas Boulevard		Chiayi	114	60951	427454485876	2006-02-15 04:45:30
78	1206 Dos Quebradas Place		So Paulo	431	20207	241832790687	2006-02-15 04:45:30
79	1551 Rampur Lane		Changhwa	108	72394	251164340471	2006-02-15 04:45:30
80	602 Paarl Street		Pavlodar	402	98889	896314772871	2006-02-15 04:45:30
81	1692 Ede Loop		So Paulo	30	9223	918711376618	2006-02-15 04:45:30
82	936 Salzburg Lane		Uttar Pradesh	425	96709	875756771675	2006-02-15 04:45:30
83	586 Tete Way		Kanagawa	256	1079	18581624103	2006-02-15 04:45:30
84	1888 Kabul Drive		Oyo & Osun	217	20936	701457319790	2006-02-15 04:45:30
85	320 Baiyin Parkway		Mahajanga	319	37307	223664661973	2006-02-15 04:45:30
86	927 Baha Blanca Parkway		Krim	479	9495	821972242086	2006-02-15 04:45:30
87	929 Tallahassee Loop		Gauteng	497	74671	800716535041	2006-02-15 04:45:30
88	125 Citt del Vaticano Boulevard		Puebla	40	67912	48417642933	2006-02-15 04:45:30
89	1557 Ktahya Boulevard		England	88	88002	720998247660	2006-02-15 04:45:30
90	870 Ashqelon Loop		Songkhla	489	84931	135117278909	2006-02-15 04:45:30
91	1740 Portoviejo Avenue		Sucre	480	29932	198123170793	2006-02-15 04:45:30
92	1942 Ciparay Parkway		Cheju	113	82624	978987363654	2006-02-15 04:45:30
93	1926 El Alto Avenue		Buenos Aires	289	75543	846225459260	2006-02-15 04:45:30
94	1952 Chatsworth Drive		Guangdong	332	25958	991562402283	2006-02-15 04:45:30
95	1370 Le Mans Avenue		Brunei and Muara	53	52163	345679835036	2006-02-15 04:45:30
96	984 Effon-Alaiye Avenue		Gois	183	17119	132986892228	2006-02-15 04:45:30
97	832 Nakhon Sawan Manor		Inner Mongolia	592	49021	275595571388	2006-02-15 04:45:30
98	152 Kitwe Parkway		Caraga	82	53182	835433605312	2006-02-15 04:45:30
99	1697 Tanauan Lane		Punjab	399	22870	4764773857	2006-02-15 04:45:30
100	1308 Arecibo Way		Georgia	41	30695	6171054059	2006-02-15 04:45:30
101	1599 Plock Drive		Tete	534	71986	817248913162	2006-02-15 04:45:30
\.


--
-- Data for Name: category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.category (category_id, name, last_upinteger) FROM stdin;
1	Action	2006-02-15 04:46:27
2	Animation	2006-02-15 04:46:27
3	Children	2006-02-15 04:46:27
4	Classics	2006-02-15 04:46:27
5	Comedy	2006-02-15 04:46:27
6	Documentary	2006-02-15 04:46:27
7	Drama	2006-02-15 04:46:27
8	Family	2006-02-15 04:46:27
9	Foreign	2006-02-15 04:46:27
10	Games	2006-02-15 04:46:27
11	Horror	2006-02-15 04:46:27
12	Music	2006-02-15 04:46:27
13	New	2006-02-15 04:46:27
14	Sci-Fi	2006-02-15 04:46:27
15	Sports	2006-02-15 04:46:27
16	Travel	2006-02-15 04:46:27
\.


--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city (city_id, city, country_id, last_upinteger) FROM stdin;
1	A Corua (La Corua)	87	2006-02-15 04:45:25
2	Abha	82	2006-02-15 04:45:25
3	Abu Dhabi	101	2006-02-15 04:45:25
4	Acua	60	2006-02-15 04:45:25
5	Adana	97	2006-02-15 04:45:25
6	Addis Abeba	31	2006-02-15 04:45:25
7	Aden	107	2006-02-15 04:45:25
8	Adoni	44	2006-02-15 04:45:25
9	Ahmadnagar	44	2006-02-15 04:45:25
10	Akishima	50	2006-02-15 04:45:25
11	Akron	103	2006-02-15 04:45:25
12	al-Ayn	101	2006-02-15 04:45:25
13	al-Hawiya	82	2006-02-15 04:45:25
14	al-Manama	11	2006-02-15 04:45:25
15	al-Qadarif	89	2006-02-15 04:45:25
16	al-Qatif	82	2006-02-15 04:45:25
17	Alessandria	49	2006-02-15 04:45:25
18	Allappuzha (Alleppey)	44	2006-02-15 04:45:25
19	Allende	60	2006-02-15 04:45:25
20	Almirante Brown	6	2006-02-15 04:45:25
21	Alvorada	15	2006-02-15 04:45:25
22	Ambattur	44	2006-02-15 04:45:25
23	Amersfoort	67	2006-02-15 04:45:25
24	Amroha	44	2006-02-15 04:45:25
25	Angra dos Reis	15	2006-02-15 04:45:25
26	Anpolis	15	2006-02-15 04:45:25
27	Antofagasta	22	2006-02-15 04:45:25
28	Aparecida de Goinia	15	2006-02-15 04:45:25
29	Apeldoorn	67	2006-02-15 04:45:25
30	Araatuba	15	2006-02-15 04:45:25
31	Arak	46	2006-02-15 04:45:25
32	Arecibo	77	2006-02-15 04:45:25
33	Arlington	103	2006-02-15 04:45:25
34	Ashdod	48	2006-02-15 04:45:25
35	Ashgabat	98	2006-02-15 04:45:25
36	Ashqelon	48	2006-02-15 04:45:25
37	Asuncin	73	2006-02-15 04:45:25
38	Athenai	39	2006-02-15 04:45:25
39	Atinsk	80	2006-02-15 04:45:25
40	Atlixco	60	2006-02-15 04:45:25
41	Augusta-Richmond County	103	2006-02-15 04:45:25
42	Aurora	103	2006-02-15 04:45:25
43	Avellaneda	6	2006-02-15 04:45:25
44	Bag	15	2006-02-15 04:45:25
45	Baha Blanca	6	2006-02-15 04:45:25
46	Baicheng	23	2006-02-15 04:45:25
47	Baiyin	23	2006-02-15 04:45:25
48	Baku	10	2006-02-15 04:45:25
49	Balaiha	80	2006-02-15 04:45:25
50	Balikesir	97	2006-02-15 04:45:25
51	Balurghat	44	2006-02-15 04:45:25
52	Bamenda	19	2006-02-15 04:45:25
53	Bandar Seri Begawan	16	2006-02-15 04:45:25
54	Banjul	37	2006-02-15 04:45:25
55	Barcelona	104	2006-02-15 04:45:25
56	Basel	91	2006-02-15 04:45:25
57	Bat Yam	48	2006-02-15 04:45:25
58	Batman	97	2006-02-15 04:45:25
59	Batna	2	2006-02-15 04:45:25
60	Battambang	18	2006-02-15 04:45:25
61	Baybay	75	2006-02-15 04:45:25
62	Bayugan	75	2006-02-15 04:45:25
63	Bchar	2	2006-02-15 04:45:25
64	Beira	63	2006-02-15 04:45:25
65	Bellevue	103	2006-02-15 04:45:25
66	Belm	15	2006-02-15 04:45:25
67	Benguela	4	2006-02-15 04:45:25
68	Beni-Mellal	62	2006-02-15 04:45:25
69	Benin City	69	2006-02-15 04:45:25
70	Bergamo	49	2006-02-15 04:45:25
71	Berhampore (Baharampur)	44	2006-02-15 04:45:25
72	Bern	91	2006-02-15 04:45:25
73	Bhavnagar	44	2006-02-15 04:45:25
74	Bhilwara	44	2006-02-15 04:45:25
75	Bhimavaram	44	2006-02-15 04:45:25
76	Bhopal	44	2006-02-15 04:45:25
77	Bhusawal	44	2006-02-15 04:45:25
78	Bijapur	44	2006-02-15 04:45:25
79	Bilbays	29	2006-02-15 04:45:25
80	Binzhou	23	2006-02-15 04:45:25
81	Birgunj	66	2006-02-15 04:45:25
82	Bislig	75	2006-02-15 04:45:25
83	Blumenau	15	2006-02-15 04:45:25
84	Boa Vista	15	2006-02-15 04:45:25
85	Boksburg	85	2006-02-15 04:45:25
86	Botosani	78	2006-02-15 04:45:25
87	Botshabelo	85	2006-02-15 04:45:25
88	Bradford	102	2006-02-15 04:45:25
89	Braslia	15	2006-02-15 04:45:25
90	Bratislava	84	2006-02-15 04:45:25
91	Brescia	49	2006-02-15 04:45:25
92	Brest	34	2006-02-15 04:45:25
93	Brindisi	49	2006-02-15 04:45:25
94	Brockton	103	2006-02-15 04:45:25
95	Bucuresti	78	2006-02-15 04:45:25
96	Buenaventura	24	2006-02-15 04:45:25
97	Bydgoszcz	76	2006-02-15 04:45:25
98	Cabuyao	75	2006-02-15 04:45:25
99	Callao	74	2006-02-15 04:45:25
100	Cam Ranh	105	2006-02-15 04:45:25
101	Cape Coral	103	2006-02-15 04:45:25
\.


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.country (country_id, country, last_upinteger) FROM stdin;
1	Afghanistan	2006-02-15 04:44:00
2	Algeria	2006-02-15 04:44:00
3	American Samoa	2006-02-15 04:44:00
4	Angola	2006-02-15 04:44:00
5	Anguilla	2006-02-15 04:44:00
6	Argentina	2006-02-15 04:44:00
7	Armenia	2006-02-15 04:44:00
8	Australia	2006-02-15 04:44:00
9	Austria	2006-02-15 04:44:00
10	Azerbaijan	2006-02-15 04:44:00
11	Bahrain	2006-02-15 04:44:00
12	Bangladesh	2006-02-15 04:44:00
13	Belarus	2006-02-15 04:44:00
14	Bolivia	2006-02-15 04:44:00
15	Brazil	2006-02-15 04:44:00
16	Brunei	2006-02-15 04:44:00
17	Bulgaria	2006-02-15 04:44:00
18	Cambodia	2006-02-15 04:44:00
19	Cameroon	2006-02-15 04:44:00
20	Canada	2006-02-15 04:44:00
21	Chad	2006-02-15 04:44:00
22	Chile	2006-02-15 04:44:00
23	China	2006-02-15 04:44:00
24	Colombia	2006-02-15 04:44:00
25	Congo, The Democratic Republic of the	2006-02-15 04:44:00
26	Czech Republic	2006-02-15 04:44:00
27	Dominican Republic	2006-02-15 04:44:00
28	Ecuador	2006-02-15 04:44:00
29	Egypt	2006-02-15 04:44:00
30	Estonia	2006-02-15 04:44:00
31	Ethiopia	2006-02-15 04:44:00
32	Faroe Islands	2006-02-15 04:44:00
33	Finland	2006-02-15 04:44:00
34	France	2006-02-15 04:44:00
35	French Guiana	2006-02-15 04:44:00
36	French Polynesia	2006-02-15 04:44:00
37	Gambia	2006-02-15 04:44:00
38	Germany	2006-02-15 04:44:00
39	Greece	2006-02-15 04:44:00
40	Greenland	2006-02-15 04:44:00
41	Holy See (Vatican City State)	2006-02-15 04:44:00
42	Hong Kong	2006-02-15 04:44:00
43	Hungary	2006-02-15 04:44:00
44	India	2006-02-15 04:44:00
45	Indonesia	2006-02-15 04:44:00
46	Iran	2006-02-15 04:44:00
47	Iraq	2006-02-15 04:44:00
48	Israel	2006-02-15 04:44:00
49	Italy	2006-02-15 04:44:00
50	Japan	2006-02-15 04:44:00
51	Kazakstan	2006-02-15 04:44:00
52	Kenya	2006-02-15 04:44:00
53	Kuwait	2006-02-15 04:44:00
54	Latvia	2006-02-15 04:44:00
55	Liechtenstein	2006-02-15 04:44:00
56	Lithuania	2006-02-15 04:44:00
57	Madagascar	2006-02-15 04:44:00
58	Malawi	2006-02-15 04:44:00
59	Malaysia	2006-02-15 04:44:00
60	Mexico	2006-02-15 04:44:00
61	Moldova	2006-02-15 04:44:00
62	Morocco	2006-02-15 04:44:00
63	Mozambique	2006-02-15 04:44:00
64	Myanmar	2006-02-15 04:44:00
65	Nauru	2006-02-15 04:44:00
66	Nepal	2006-02-15 04:44:00
67	Netherlands	2006-02-15 04:44:00
68	New Zealand	2006-02-15 04:44:00
69	Nigeria	2006-02-15 04:44:00
70	North Korea	2006-02-15 04:44:00
71	Oman	2006-02-15 04:44:00
72	Pakistan	2006-02-15 04:44:00
73	Paraguay	2006-02-15 04:44:00
74	Peru	2006-02-15 04:44:00
75	Philippines	2006-02-15 04:44:00
76	Poland	2006-02-15 04:44:00
77	Puerto Rico	2006-02-15 04:44:00
78	Romania	2006-02-15 04:44:00
79	Runion	2006-02-15 04:44:00
80	Russian Federation	2006-02-15 04:44:00
81	Saint Vincent and the Grenadines	2006-02-15 04:44:00
82	Saudi Arabia	2006-02-15 04:44:00
83	Senegal	2006-02-15 04:44:00
84	Slovakia	2006-02-15 04:44:00
85	South Africa	2006-02-15 04:44:00
86	South Korea	2006-02-15 04:44:00
87	Spain	2006-02-15 04:44:00
88	Sri Lanka	2006-02-15 04:44:00
89	Sudan	2006-02-15 04:44:00
90	Sweden	2006-02-15 04:44:00
91	Switzerland	2006-02-15 04:44:00
92	Taiwan	2006-02-15 04:44:00
93	Tanzania	2006-02-15 04:44:00
94	Thailand	2006-02-15 04:44:00
95	Tonga	2006-02-15 04:44:00
96	Tunisia	2006-02-15 04:44:00
97	Turkey	2006-02-15 04:44:00
98	Turkmenistan	2006-02-15 04:44:00
99	Tuvalu	2006-02-15 04:44:00
100	Ukraine	2006-02-15 04:44:00
101	United Arab Emirates	2006-02-15 04:44:00
\.


--
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (customer_id, store_id, first_name, last_name, email, address_id, active, create_integer, last_upinteger) FROM stdin;
1	1	MARY	SMITH	MARY.SMITH@sakilacustomer.org	5	1	2006-02-14 22:04:36	2006-02-15 04:57:20
2	1	PATRICIA	JOHNSON	PATRICIA.JOHNSON@sakilacustomer.org	6	1	2006-02-14 22:04:36	2006-02-15 04:57:20
3	1	LINDA	WILLIAMS	LINDA.WILLIAMS@sakilacustomer.org	7	1	2006-02-14 22:04:36	2006-02-15 04:57:20
4	2	BARBARA	JONES	BARBARA.JONES@sakilacustomer.org	8	1	2006-02-14 22:04:36	2006-02-15 04:57:20
5	1	ELIZABETH	BROWN	ELIZABETH.BROWN@sakilacustomer.org	9	1	2006-02-14 22:04:36	2006-02-15 04:57:20
6	2	JENNIFER	DAVIS	JENNIFER.DAVIS@sakilacustomer.org	10	1	2006-02-14 22:04:36	2006-02-15 04:57:20
7	1	MARIA	MILLER	MARIA.MILLER@sakilacustomer.org	11	1	2006-02-14 22:04:36	2006-02-15 04:57:20
8	2	SUSAN	WILSON	SUSAN.WILSON@sakilacustomer.org	12	1	2006-02-14 22:04:36	2006-02-15 04:57:20
9	2	MARGARET	MOORE	MARGARET.MOORE@sakilacustomer.org	13	1	2006-02-14 22:04:36	2006-02-15 04:57:20
10	1	DOROTHY	TAYLOR	DOROTHY.TAYLOR@sakilacustomer.org	14	1	2006-02-14 22:04:36	2006-02-15 04:57:20
11	2	LISA	ANDERSON	LISA.ANDERSON@sakilacustomer.org	15	1	2006-02-14 22:04:36	2006-02-15 04:57:20
12	1	NANCY	THOMAS	NANCY.THOMAS@sakilacustomer.org	16	1	2006-02-14 22:04:36	2006-02-15 04:57:20
13	2	KAREN	JACKSON	KAREN.JACKSON@sakilacustomer.org	17	1	2006-02-14 22:04:36	2006-02-15 04:57:20
14	2	BETTY	WHITE	BETTY.WHITE@sakilacustomer.org	18	1	2006-02-14 22:04:36	2006-02-15 04:57:20
15	1	HELEN	HARRIS	HELEN.HARRIS@sakilacustomer.org	19	1	2006-02-14 22:04:36	2006-02-15 04:57:20
16	2	SANDRA	MARTIN	SANDRA.MARTIN@sakilacustomer.org	20	0	2006-02-14 22:04:36	2006-02-15 04:57:20
17	1	DONNA	THOMPSON	DONNA.THOMPSON@sakilacustomer.org	21	1	2006-02-14 22:04:36	2006-02-15 04:57:20
18	2	CAROL	GARCIA	CAROL.GARCIA@sakilacustomer.org	22	1	2006-02-14 22:04:36	2006-02-15 04:57:20
19	1	RUTH	MARTINEZ	RUTH.MARTINEZ@sakilacustomer.org	23	1	2006-02-14 22:04:36	2006-02-15 04:57:20
20	2	SHARON	ROBINSON	SHARON.ROBINSON@sakilacustomer.org	24	1	2006-02-14 22:04:36	2006-02-15 04:57:20
21	1	MICHELLE	CLARK	MICHELLE.CLARK@sakilacustomer.org	25	1	2006-02-14 22:04:36	2006-02-15 04:57:20
22	1	LAURA	RODRIGUEZ	LAURA.RODRIGUEZ@sakilacustomer.org	26	1	2006-02-14 22:04:36	2006-02-15 04:57:20
23	2	SARAH	LEWIS	SARAH.LEWIS@sakilacustomer.org	27	1	2006-02-14 22:04:36	2006-02-15 04:57:20
24	2	KIMBERLY	LEE	KIMBERLY.LEE@sakilacustomer.org	28	1	2006-02-14 22:04:36	2006-02-15 04:57:20
25	1	DEBORAH	WALKER	DEBORAH.WALKER@sakilacustomer.org	29	1	2006-02-14 22:04:36	2006-02-15 04:57:20
26	2	JESSICA	HALL	JESSICA.HALL@sakilacustomer.org	30	1	2006-02-14 22:04:36	2006-02-15 04:57:20
27	2	SHIRLEY	ALLEN	SHIRLEY.ALLEN@sakilacustomer.org	31	1	2006-02-14 22:04:36	2006-02-15 04:57:20
28	1	CYNTHIA	YOUNG	CYNTHIA.YOUNG@sakilacustomer.org	32	1	2006-02-14 22:04:36	2006-02-15 04:57:20
29	2	ANGELA	HERNANDEZ	ANGELA.HERNANDEZ@sakilacustomer.org	33	1	2006-02-14 22:04:36	2006-02-15 04:57:20
30	1	MELISSA	KING	MELISSA.KING@sakilacustomer.org	34	1	2006-02-14 22:04:36	2006-02-15 04:57:20
31	2	BRENDA	WRIGHT	BRENDA.WRIGHT@sakilacustomer.org	35	1	2006-02-14 22:04:36	2006-02-15 04:57:20
32	1	AMY	LOPEZ	AMY.LOPEZ@sakilacustomer.org	36	1	2006-02-14 22:04:36	2006-02-15 04:57:20
33	2	ANNA	HILL	ANNA.HILL@sakilacustomer.org	37	1	2006-02-14 22:04:36	2006-02-15 04:57:20
34	2	REBECCA	SCOTT	REBECCA.SCOTT@sakilacustomer.org	38	1	2006-02-14 22:04:36	2006-02-15 04:57:20
35	2	VIRGINIA	GREEN	VIRGINIA.GREEN@sakilacustomer.org	39	1	2006-02-14 22:04:36	2006-02-15 04:57:20
36	2	KATHLEEN	ADAMS	KATHLEEN.ADAMS@sakilacustomer.org	40	1	2006-02-14 22:04:36	2006-02-15 04:57:20
37	1	PAMELA	BAKER	PAMELA.BAKER@sakilacustomer.org	41	1	2006-02-14 22:04:36	2006-02-15 04:57:20
38	1	MARTHA	GONZALEZ	MARTHA.GONZALEZ@sakilacustomer.org	42	1	2006-02-14 22:04:36	2006-02-15 04:57:20
39	1	DEBRA	NELSON	DEBRA.NELSON@sakilacustomer.org	43	1	2006-02-14 22:04:36	2006-02-15 04:57:20
40	2	AMANDA	CARTER	AMANDA.CARTER@sakilacustomer.org	44	1	2006-02-14 22:04:36	2006-02-15 04:57:20
41	1	STEPHANIE	MITCHELL	STEPHANIE.MITCHELL@sakilacustomer.org	45	1	2006-02-14 22:04:36	2006-02-15 04:57:20
42	2	CAROLYN	PEREZ	CAROLYN.PEREZ@sakilacustomer.org	46	1	2006-02-14 22:04:36	2006-02-15 04:57:20
43	2	CHRISTINE	ROBERTS	CHRISTINE.ROBERTS@sakilacustomer.org	47	1	2006-02-14 22:04:36	2006-02-15 04:57:20
44	1	MARIE	TURNER	MARIE.TURNER@sakilacustomer.org	48	1	2006-02-14 22:04:36	2006-02-15 04:57:20
45	1	JANET	PHILLIPS	JANET.PHILLIPS@sakilacustomer.org	49	1	2006-02-14 22:04:36	2006-02-15 04:57:20
46	2	CATHERINE	CAMPBELL	CATHERINE.CAMPBELL@sakilacustomer.org	50	1	2006-02-14 22:04:36	2006-02-15 04:57:20
47	1	FRANCES	PARKER	FRANCES.PARKER@sakilacustomer.org	51	1	2006-02-14 22:04:36	2006-02-15 04:57:20
48	1	ANN	EVANS	ANN.EVANS@sakilacustomer.org	52	1	2006-02-14 22:04:36	2006-02-15 04:57:20
49	2	JOYCE	EDWARDS	JOYCE.EDWARDS@sakilacustomer.org	53	1	2006-02-14 22:04:36	2006-02-15 04:57:20
50	1	DIANE	COLLINS	DIANE.COLLINS@sakilacustomer.org	54	1	2006-02-14 22:04:36	2006-02-15 04:57:20
51	1	ALICE	STEWART	ALICE.STEWART@sakilacustomer.org	55	1	2006-02-14 22:04:36	2006-02-15 04:57:20
52	1	JULIE	SANCHEZ	JULIE.SANCHEZ@sakilacustomer.org	56	1	2006-02-14 22:04:36	2006-02-15 04:57:20
53	1	HEATHER	MORRIS	HEATHER.MORRIS@sakilacustomer.org	57	1	2006-02-14 22:04:36	2006-02-15 04:57:20
54	1	TERESA	ROGERS	TERESA.ROGERS@sakilacustomer.org	58	1	2006-02-14 22:04:36	2006-02-15 04:57:20
55	2	DORIS	REED	DORIS.REED@sakilacustomer.org	59	1	2006-02-14 22:04:36	2006-02-15 04:57:20
56	1	GLORIA	COOK	GLORIA.COOK@sakilacustomer.org	60	1	2006-02-14 22:04:36	2006-02-15 04:57:20
57	2	EVELYN	MORGAN	EVELYN.MORGAN@sakilacustomer.org	61	1	2006-02-14 22:04:36	2006-02-15 04:57:20
58	1	JEAN	BELL	JEAN.BELL@sakilacustomer.org	62	1	2006-02-14 22:04:36	2006-02-15 04:57:20
59	1	CHERYL	MURPHY	CHERYL.MURPHY@sakilacustomer.org	63	1	2006-02-14 22:04:36	2006-02-15 04:57:20
60	1	MILDRED	BAILEY	MILDRED.BAILEY@sakilacustomer.org	64	1	2006-02-14 22:04:36	2006-02-15 04:57:20
61	2	KATHERINE	RIVERA	KATHERINE.RIVERA@sakilacustomer.org	65	1	2006-02-14 22:04:36	2006-02-15 04:57:20
62	1	JOAN	COOPER	JOAN.COOPER@sakilacustomer.org	66	1	2006-02-14 22:04:36	2006-02-15 04:57:20
63	1	ASHLEY	RICHARDSON	ASHLEY.RICHARDSON@sakilacustomer.org	67	1	2006-02-14 22:04:36	2006-02-15 04:57:20
64	2	JUDITH	COX	JUDITH.COX@sakilacustomer.org	68	0	2006-02-14 22:04:36	2006-02-15 04:57:20
65	2	ROSE	HOWARD	ROSE.HOWARD@sakilacustomer.org	69	1	2006-02-14 22:04:36	2006-02-15 04:57:20
66	2	JANICE	WARD	JANICE.WARD@sakilacustomer.org	70	1	2006-02-14 22:04:36	2006-02-15 04:57:20
67	1	KELLY	TORRES	KELLY.TORRES@sakilacustomer.org	71	1	2006-02-14 22:04:36	2006-02-15 04:57:20
68	1	NICOLE	PETERSON	NICOLE.PETERSON@sakilacustomer.org	72	1	2006-02-14 22:04:36	2006-02-15 04:57:20
69	2	JUDY	GRAY	JUDY.GRAY@sakilacustomer.org	73	1	2006-02-14 22:04:36	2006-02-15 04:57:20
70	2	CHRISTINA	RAMIREZ	CHRISTINA.RAMIREZ@sakilacustomer.org	74	1	2006-02-14 22:04:36	2006-02-15 04:57:20
71	1	KATHY	JAMES	KATHY.JAMES@sakilacustomer.org	75	1	2006-02-14 22:04:36	2006-02-15 04:57:20
72	2	THERESA	WATSON	THERESA.WATSON@sakilacustomer.org	76	1	2006-02-14 22:04:36	2006-02-15 04:57:20
73	2	BEVERLY	BROOKS	BEVERLY.BROOKS@sakilacustomer.org	77	1	2006-02-14 22:04:36	2006-02-15 04:57:20
74	1	DENISE	KELLY	DENISE.KELLY@sakilacustomer.org	78	1	2006-02-14 22:04:36	2006-02-15 04:57:20
75	2	TAMMY	SANDERS	TAMMY.SANDERS@sakilacustomer.org	79	1	2006-02-14 22:04:36	2006-02-15 04:57:20
76	2	IRENE	PRICE	IRENE.PRICE@sakilacustomer.org	80	1	2006-02-14 22:04:36	2006-02-15 04:57:20
77	2	JANE	BENNETT	JANE.BENNETT@sakilacustomer.org	81	1	2006-02-14 22:04:36	2006-02-15 04:57:20
78	1	LORI	WOOD	LORI.WOOD@sakilacustomer.org	82	1	2006-02-14 22:04:36	2006-02-15 04:57:20
79	1	RACHEL	BARNES	RACHEL.BARNES@sakilacustomer.org	83	1	2006-02-14 22:04:36	2006-02-15 04:57:20
80	1	MARILYN	ROSS	MARILYN.ROSS@sakilacustomer.org	84	1	2006-02-14 22:04:36	2006-02-15 04:57:20
81	1	ANDREA	HENDERSON	ANDREA.HENDERSON@sakilacustomer.org	85	1	2006-02-14 22:04:36	2006-02-15 04:57:20
82	1	KATHRYN	COLEMAN	KATHRYN.COLEMAN@sakilacustomer.org	86	1	2006-02-14 22:04:36	2006-02-15 04:57:20
83	1	LOUISE	JENKINS	LOUISE.JENKINS@sakilacustomer.org	87	1	2006-02-14 22:04:36	2006-02-15 04:57:20
84	2	SARA	PERRY	SARA.PERRY@sakilacustomer.org	88	1	2006-02-14 22:04:36	2006-02-15 04:57:20
85	2	ANNE	POWELL	ANNE.POWELL@sakilacustomer.org	89	1	2006-02-14 22:04:36	2006-02-15 04:57:20
86	2	JACQUELINE	LONG	JACQUELINE.LONG@sakilacustomer.org	90	1	2006-02-14 22:04:36	2006-02-15 04:57:20
87	1	WANDA	PATTERSON	WANDA.PATTERSON@sakilacustomer.org	91	1	2006-02-14 22:04:36	2006-02-15 04:57:20
88	2	BONNIE	HUGHES	BONNIE.HUGHES@sakilacustomer.org	92	1	2006-02-14 22:04:36	2006-02-15 04:57:20
89	1	JULIA	FLORES	JULIA.FLORES@sakilacustomer.org	93	1	2006-02-14 22:04:36	2006-02-15 04:57:20
90	2	RUBY	WASHINGTON	RUBY.WASHINGTON@sakilacustomer.org	94	1	2006-02-14 22:04:36	2006-02-15 04:57:20
91	2	LOIS	BUTLER	LOIS.BUTLER@sakilacustomer.org	95	1	2006-02-14 22:04:36	2006-02-15 04:57:20
92	2	TINA	SIMMONS	TINA.SIMMONS@sakilacustomer.org	96	1	2006-02-14 22:04:36	2006-02-15 04:57:20
93	1	PHYLLIS	FOSTER	PHYLLIS.FOSTER@sakilacustomer.org	97	1	2006-02-14 22:04:36	2006-02-15 04:57:20
94	1	NORMA	GONZALES	NORMA.GONZALES@sakilacustomer.org	98	1	2006-02-14 22:04:36	2006-02-15 04:57:20
95	2	PAULA	BRYANT	PAULA.BRYANT@sakilacustomer.org	99	1	2006-02-14 22:04:36	2006-02-15 04:57:20
96	1	DIANA	ALEXANDER	DIANA.ALEXANDER@sakilacustomer.org	100	1	2006-02-14 22:04:36	2006-02-15 04:57:20
97	2	ANNIE	RUSSELL	ANNIE.RUSSELL@sakilacustomer.org	101	1	2006-02-14 22:04:36	2006-02-15 04:57:20
98	1	LILLIAN	GRIFFIN	LILLIAN.GRIFFIN@sakilacustomer.org	102	1	2006-02-14 22:04:36	2006-02-15 04:57:20
99	2	EMILY	DIAZ	EMILY.DIAZ@sakilacustomer.org	103	1	2006-02-14 22:04:36	2006-02-15 04:57:20
100	1	ROBIN	HAYES	ROBIN.HAYES@sakilacustomer.org	104	1	2006-02-14 22:04:36	2006-02-15 04:57:20
101	1	PEGGY	MYERS	PEGGY.MYERS@sakilacustomer.org	105	1	2006-02-14 22:04:36	2006-02-15 04:57:20
\.


--
-- Data for Name: film; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film (film_id, title, description, release_year, language_id, original_language_id, rental_duration, rental_rate, length, replacement_cost, rating, special_features, last_upinteger) FROM stdin;
1	ACADEMY DINOSAUR	A Epic Drama of a Feminist And a Mad Scientist who must Battle a Teacher in The Canadian Rockies	2006	1	\N	6	0.99	86	20.99	PG	Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
2	ACE GOLDFINGER	A Astounding Epistle of a Database Administrator And a Explorer who must Find a Car in Ancient China	2006	1	\N	3	4.99	48	12.99	G	Trailers,Deleted Scenes	2006-02-15 05:03:42
3	ADAPTATION HOLES	A Astounding Reflection of a Lumberjack And a Car who must Sink a Lumberjack in A Baloon Factory	2006	1	\N	7	2.99	50	18.99	NC-17	Trailers,Deleted Scenes	2006-02-15 05:03:42
4	AFFAIR PREJUDICE	A Fanciful Documentary of a Frisbee And a Lumberjack who must Chase a Monkey in A Shark Tank	2006	1	\N	5	2.99	117	26.99	G	Commentaries,Behind the Scenes	2006-02-15 05:03:42
5	AFRICAN EGG	A Fast-Paced Documentary of a Pastry Chef And a Dentist who must Pursue a Forensic Psychologist in The Gulf of Mexico	2006	1	\N	6	2.99	130	22.99	G	Deleted Scenes	2006-02-15 05:03:42
6	AGENT TRUMAN	A Intrepid Panorama of a Robot And a Boy who must Escape a Sumo Wrestler in Ancient China	2006	1	\N	3	2.99	169	17.99	PG	Deleted Scenes	2006-02-15 05:03:42
7	AIRPLANE SIERRA	A Touching Saga of a Hunter And a Butler who must Discover a Butler in A Jet Boat	2006	1	\N	6	4.99	62	28.99	PG-13	Trailers,Deleted Scenes	2006-02-15 05:03:42
8	AIRPORT POLLOCK	A Epic Tale of a Moose And a Girl who must Confront a Monkey in Ancient India	2006	1	\N	6	4.99	54	15.99	R	Trailers	2006-02-15 05:03:42
9	ALABAMA DEVIL	A Thoughtful Panorama of a Database Administrator And a Mad Scientist who must Outgun a Mad Scientist in A Jet Boat	2006	1	\N	3	2.99	114	21.99	PG-13	Trailers,Deleted Scenes	2006-02-15 05:03:42
10	ALADDIN CALENDAR	A Action-Packed Tale of a Man And a Lumberjack who must Reach a Feminist in Ancient China	2006	1	\N	6	4.99	63	24.99	NC-17	Trailers,Deleted Scenes	2006-02-15 05:03:42
11	ALAMO VIDEOTAPE	A Boring Epistle of a Butler And a Cat who must Fight a Pastry Chef in A MySQL Convention	2006	1	\N	6	0.99	126	16.99	G	Commentaries,Behind the Scenes	2006-02-15 05:03:42
12	ALASKA PHANTOM	A Fanciful Saga of a Hunter And a Pastry Chef who must Vanquish a Boy in Australia	2006	1	\N	6	0.99	136	22.99	PG	Commentaries,Deleted Scenes	2006-02-15 05:03:42
13	ALI FOREVER	A Action-Packed Drama of a Dentist And a Crocodile who must Battle a Feminist in The Canadian Rockies	2006	1	\N	4	4.99	150	21.99	PG	Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
14	ALICE FANTASIA	A Emotional Drama of a A Shark And a Database Administrator who must Vanquish a Pioneer in Soviet Georgia	2006	1	\N	6	0.99	94	23.99	NC-17	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
15	ALIEN CENTER	A Brilliant Drama of a Cat And a Mad Scientist who must Battle a Feminist in A MySQL Convention	2006	1	\N	5	2.99	46	10.99	NC-17	Trailers,Commentaries,Behind the Scenes	2006-02-15 05:03:42
16	ALLEY EVOLUTION	A Fast-Paced Drama of a Robot And a Composer who must Battle a Astronaut in New Orleans	2006	1	\N	6	2.99	180	23.99	NC-17	Trailers,Commentaries	2006-02-15 05:03:42
17	ALONE TRIP	A Fast-Paced Character Study of a Composer And a Dog who must Outgun a Boat in An Abandoned Fun House	2006	1	\N	3	0.99	82	14.99	R	Trailers,Behind the Scenes	2006-02-15 05:03:42
18	ALTER VICTORY	A Thoughtful Drama of a Composer And a Feminist who must Meet a Secret Agent in The Canadian Rockies	2006	1	\N	6	0.99	57	27.99	PG-13	Trailers,Behind the Scenes	2006-02-15 05:03:42
19	AMADEUS HOLY	A Emotional Display of a Pioneer And a Technical Writer who must Battle a Man in A Baloon	2006	1	\N	6	0.99	113	20.99	PG	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
20	AMELIE HELLFIGHTERS	A Boring Drama of a Woman And a Squirrel who must Conquer a Student in A Baloon	2006	1	\N	4	4.99	79	23.99	R	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
21	AMERICAN CIRCUS	A Insightful Drama of a Girl And a Astronaut who must Face a Database Administrator in A Shark Tank	2006	1	\N	3	4.99	129	17.99	R	Commentaries,Behind the Scenes	2006-02-15 05:03:42
22	AMISTAD MIDSUMMER	A Emotional Character Study of a Dentist And a Crocodile who must Meet a Sumo Wrestler in California	2006	1	\N	6	2.99	85	10.99	G	Commentaries,Behind the Scenes	2006-02-15 05:03:42
23	ANACONDA CONFESSIONS	A Lacklusture Display of a Dentist And a Dentist who must Fight a Girl in Australia	2006	1	\N	3	0.99	92	9.99	R	Trailers,Deleted Scenes	2006-02-15 05:03:42
24	ANALYZE HOOSIERS	A Thoughtful Display of a Explorer And a Pastry Chef who must Overcome a Feminist in The Sahara Desert	2006	1	\N	6	2.99	181	19.99	R	Trailers,Behind the Scenes	2006-02-15 05:03:42
25	ANGELS LIFE	A Thoughtful Display of a Woman And a Astronaut who must Battle a Robot in Berlin	2006	1	\N	3	2.99	74	15.99	G	Trailers	2006-02-15 05:03:42
26	ANNIE IDENTITY	A Amazing Panorama of a Pastry Chef And a Boat who must Escape a Woman in An Abandoned Amusement Park	2006	1	\N	3	0.99	86	15.99	G	Commentaries,Deleted Scenes	2006-02-15 05:03:42
27	ANONYMOUS HUMAN	A Amazing Reflection of a Database Administrator And a Astronaut who must Outrace a Database Administrator in A Shark Tank	2006	1	\N	7	0.99	179	12.99	NC-17	Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
28	ANTHEM LUKE	A Touching Panorama of a Waitress And a Woman who must Outrace a Dog in An Abandoned Amusement Park	2006	1	\N	5	4.99	91	16.99	PG-13	Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
29	ANTITRUST TOMATOES	A Fateful Yarn of a Womanizer And a Feminist who must Succumb a Database Administrator in Ancient India	2006	1	\N	5	2.99	168	11.99	NC-17	Trailers,Commentaries,Deleted Scenes	2006-02-15 05:03:42
30	ANYTHING SAVANNAH	A Epic Story of a Pastry Chef And a Woman who must Chase a Feminist in An Abandoned Fun House	2006	1	\N	4	2.99	82	27.99	R	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
31	APACHE DIVINE	A Awe-Inspiring Reflection of a Pastry Chef And a Teacher who must Overcome a Sumo Wrestler in A U-Boat	2006	1	\N	5	4.99	92	16.99	NC-17	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
32	APOCALYPSE FLAMINGOS	A Astounding Story of a Dog And a Squirrel who must Defeat a Woman in An Abandoned Amusement Park	2006	1	\N	6	4.99	119	11.99	R	Trailers,Commentaries	2006-02-15 05:03:42
33	APOLLO TEEN	A Action-Packed Reflection of a Crocodile And a Explorer who must Find a Sumo Wrestler in An Abandoned Mine Shaft	2006	1	\N	5	2.99	153	15.99	PG-13	Trailers,Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
34	ARABIA DOGMA	A Touching Epistle of a Madman And a Mad Cow who must Defeat a Student in Nigeria	2006	1	\N	6	0.99	62	29.99	NC-17	Commentaries,Deleted Scenes	2006-02-15 05:03:42
35	ARACHNOPHOBIA ROLLERCOASTER	A Action-Packed Reflection of a Pastry Chef And a Composer who must Discover a Mad Scientist in The First Manned Space Station	2006	1	\N	4	2.99	147	24.99	PG-13	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
36	ARGONAUTS TOWN	A Emotional Epistle of a Forensic Psychologist And a Butler who must Challenge a Waitress in An Abandoned Mine Shaft	2006	1	\N	7	0.99	127	12.99	PG-13	Trailers,Commentaries	2006-02-15 05:03:42
37	ARIZONA BANG	A Brilliant Panorama of a Mad Scientist And a Mad Cow who must Meet a Pioneer in A Monastery	2006	1	\N	3	2.99	121	28.99	PG	Trailers,Deleted Scenes	2006-02-15 05:03:42
38	ARK RIDGEMONT	A Beautiful Yarn of a Pioneer And a Monkey who must Pursue a Explorer in The Sahara Desert	2006	1	\N	6	0.99	68	25.99	NC-17	Trailers,Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
39	ARMAGEDDON LOST	A Fast-Paced Tale of a Boat And a Teacher who must Succumb a Composer in An Abandoned Mine Shaft	2006	1	\N	5	0.99	99	10.99	G	Trailers	2006-02-15 05:03:42
40	ARMY FLINTSTONES	A Boring Saga of a Database Administrator And a Womanizer who must Battle a Waitress in Nigeria	2006	1	\N	4	0.99	148	22.99	R	Trailers,Commentaries	2006-02-15 05:03:42
41	ARSENIC INDEPENDENCE	A Fanciful Documentary of a Mad Cow And a Womanizer who must Find a Dentist in Berlin	2006	1	\N	4	0.99	137	17.99	PG	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
42	ARTIST COLDBLOODED	A Stunning Reflection of a Robot And a Moose who must Challenge a Woman in California	2006	1	\N	5	2.99	170	10.99	NC-17	Trailers,Behind the Scenes	2006-02-15 05:03:42
43	ATLANTIS CAUSE	A Thrilling Yarn of a Feminist And a Hunter who must Fight a Technical Writer in A Shark Tank	2006	1	\N	6	2.99	170	15.99	G	Behind the Scenes	2006-02-15 05:03:42
44	ATTACKS HATE	A Fast-Paced Panorama of a Technical Writer And a Mad Scientist who must Find a Feminist in An Abandoned Mine Shaft	2006	1	\N	5	4.99	113	21.99	PG-13	Trailers,Behind the Scenes	2006-02-15 05:03:42
45	ATTRACTION NEWTON	A Astounding Panorama of a Composer And a Frisbee who must Reach a Husband in Ancient Japan	2006	1	\N	5	4.99	83	14.99	PG-13	Trailers,Behind the Scenes	2006-02-15 05:03:42
46	AUTUMN CROW	A Beautiful Tale of a Dentist And a Mad Cow who must Battle a Moose in The Sahara Desert	2006	1	\N	3	4.99	108	13.99	G	Trailers,Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
47	BABY HALL	A Boring Character Study of a A Shark And a Girl who must Outrace a Feminist in An Abandoned Mine Shaft	2006	1	\N	5	4.99	153	23.99	NC-17	Commentaries	2006-02-15 05:03:42
48	BACKLASH UNDEFEATED	A Stunning Character Study of a Mad Scientist And a Mad Cow who must Kill a Car in A Monastery	2006	1	\N	3	4.99	118	24.99	PG-13	Trailers,Behind the Scenes	2006-02-15 05:03:42
49	BADMAN DAWN	A Emotional Panorama of a Pioneer And a Composer who must Escape a Mad Scientist in A Jet Boat	2006	1	\N	6	2.99	162	22.99	R	Trailers,Commentaries,Behind the Scenes	2006-02-15 05:03:42
50	BAKED CLEOPATRA	A Stunning Drama of a Forensic Psychologist And a Husband who must Overcome a Waitress in A Monastery	2006	1	\N	3	2.99	182	20.99	G	Commentaries,Behind the Scenes	2006-02-15 05:03:42
51	BALLOON HOMEWARD	A Insightful Panorama of a Forensic Psychologist And a Mad Cow who must Build a Mad Scientist in The First Manned Space Station	2006	1	\N	5	2.99	75	10.99	NC-17	Deleted Scenes	2006-02-15 05:03:42
52	BALLROOM MOCKINGBIRD	A Thrilling Documentary of a Composer And a Monkey who must Find a Feminist in California	2006	1	\N	6	0.99	173	29.99	G	Commentaries,Deleted Scenes	2006-02-15 05:03:42
53	BANG KWAI	A Epic Drama of a Madman And a Cat who must Face a A Shark in An Abandoned Amusement Park	2006	1	\N	5	2.99	87	25.99	NC-17	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
54	BANGER PINOCCHIO	A Awe-Inspiring Drama of a Car And a Pastry Chef who must Chase a Crocodile in The First Manned Space Station	2006	1	\N	5	0.99	113	15.99	R	Trailers,Commentaries,Deleted Scenes	2006-02-15 05:03:42
55	BARBARELLA STREETCAR	A Awe-Inspiring Story of a Feminist And a Cat who must Conquer a Dog in A Monastery	2006	1	\N	6	2.99	65	27.99	G	Behind the Scenes	2006-02-15 05:03:42
56	BAREFOOT MANCHURIAN	A Intrepid Story of a Cat And a Student who must Vanquish a Girl in An Abandoned Amusement Park	2006	1	\N	6	2.99	129	15.99	G	Trailers,Commentaries	2006-02-15 05:03:42
57	BASIC EASY	A Stunning Epistle of a Man And a Husband who must Reach a Mad Scientist in A Jet Boat	2006	1	\N	4	2.99	90	18.99	PG-13	Deleted Scenes	2006-02-15 05:03:42
58	BEACH HEARTBREAKERS	A Fateful Display of a Womanizer And a Mad Scientist who must Outgun a A Shark in Soviet Georgia	2006	1	\N	6	2.99	122	16.99	G	Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
59	BEAR GRACELAND	A Astounding Saga of a Dog And a Boy who must Kill a Teacher in The First Manned Space Station	2006	1	\N	4	2.99	160	20.99	R	Deleted Scenes	2006-02-15 05:03:42
60	BEAST HUNCHBACK	A Awe-Inspiring Epistle of a Student And a Squirrel who must Defeat a Boy in Ancient China	2006	1	\N	3	4.99	89	22.99	R	Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
61	BEAUTY GREASE	A Fast-Paced Display of a Composer And a Moose who must Sink a Robot in An Abandoned Mine Shaft	2006	1	\N	5	4.99	175	28.99	G	Trailers,Commentaries	2006-02-15 05:03:42
62	BED HIGHBALL	A Astounding Panorama of a Lumberjack And a Dog who must Redeem a Woman in An Abandoned Fun House	2006	1	\N	5	2.99	106	23.99	NC-17	Trailers,Commentaries,Deleted Scenes	2006-02-15 05:03:42
63	BEDAZZLED MARRIED	A Astounding Character Study of a Madman And a Robot who must Meet a Mad Scientist in An Abandoned Fun House	2006	1	\N	6	0.99	73	21.99	PG	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
64	BEETHOVEN EXORCIST	A Epic Display of a Pioneer And a Student who must Challenge a Butler in The Gulf of Mexico	2006	1	\N	6	0.99	151	26.99	PG-13	Commentaries,Behind the Scenes	2006-02-15 05:03:42
65	BEHAVIOR RUNAWAY	A Unbelieveable Drama of a Student And a Husband who must Outrace a Sumo Wrestler in Berlin	2006	1	\N	3	4.99	100	20.99	PG	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
66	BENEATH RUSH	A Astounding Panorama of a Man And a Monkey who must Discover a Man in The First Manned Space Station	2006	1	\N	6	0.99	53	27.99	NC-17	Commentaries,Deleted Scenes	2006-02-15 05:03:42
67	BERETS AGENT	A Taut Saga of a Crocodile And a Boy who must Overcome a Technical Writer in Ancient China	2006	1	\N	5	2.99	77	24.99	PG-13	Deleted Scenes	2006-02-15 05:03:42
68	BETRAYED REAR	A Emotional Character Study of a Boat And a Pioneer who must Find a Explorer in A Shark Tank	2006	1	\N	5	4.99	122	26.99	NC-17	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
69	BEVERLY OUTLAW	A Fanciful Documentary of a Womanizer And a Boat who must Defeat a Madman in The First Manned Space Station	2006	1	\N	3	2.99	85	21.99	R	Trailers	2006-02-15 05:03:42
70	BIKINI BORROWERS	A Astounding Drama of a Astronaut And a Cat who must Discover a Woman in The First Manned Space Station	2006	1	\N	7	4.99	142	26.99	NC-17	Commentaries,Deleted Scenes	2006-02-15 05:03:42
71	BILKO ANONYMOUS	A Emotional Reflection of a Teacher And a Man who must Meet a Cat in The First Manned Space Station	2006	1	\N	3	4.99	100	25.99	PG-13	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
72	BILL OTHERS	A Stunning Saga of a Mad Scientist And a Forensic Psychologist who must Challenge a Squirrel in A MySQL Convention	2006	1	\N	6	2.99	93	12.99	PG	Trailers,Commentaries	2006-02-15 05:03:42
73	BINGO TALENTED	A Touching Tale of a Girl And a Crocodile who must Discover a Waitress in Nigeria	2006	1	\N	5	2.99	150	22.99	PG-13	Trailers,Commentaries	2006-02-15 05:03:42
74	BIRCH ANTITRUST	A Fanciful Panorama of a Husband And a Pioneer who must Outgun a Dog in A Baloon	2006	1	\N	4	4.99	162	18.99	PG	Trailers,Commentaries,Deleted Scenes	2006-02-15 05:03:42
75	BIRD INDEPENDENCE	A Thrilling Documentary of a Car And a Student who must Sink a Hunter in The Canadian Rockies	2006	1	\N	6	4.99	163	14.99	G	Commentaries,Behind the Scenes	2006-02-15 05:03:42
76	BIRDCAGE CASPER	A Fast-Paced Saga of a Frisbee And a Astronaut who must Overcome a Feminist in Ancient India	2006	1	\N	4	0.99	103	23.99	NC-17	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
77	BIRDS PERDITION	A Boring Story of a Womanizer And a Pioneer who must Face a Dog in California	2006	1	\N	5	4.99	61	15.99	G	Trailers,Behind the Scenes	2006-02-15 05:03:42
78	BLACKOUT PRIVATE	A Intrepid Yarn of a Pastry Chef And a Mad Scientist who must Challenge a Secret Agent in Ancient Japan	2006	1	\N	7	2.99	85	12.99	PG	Trailers,Deleted Scenes	2006-02-15 05:03:42
79	BLADE POLISH	A Thoughtful Character Study of a Frisbee And a Pastry Chef who must Fight a Dentist in The First Manned Space Station	2006	1	\N	5	0.99	114	10.99	PG-13	Trailers,Behind the Scenes	2006-02-15 05:03:42
80	BLANKET BEVERLY	A Emotional Documentary of a Student And a Girl who must Build a Boat in Nigeria	2006	1	\N	7	2.99	148	21.99	G	Trailers	2006-02-15 05:03:42
81	BLINDNESS GUN	A Touching Drama of a Robot And a Dentist who must Meet a Hunter in A Jet Boat	2006	1	\N	6	4.99	103	29.99	PG-13	Trailers,Behind the Scenes	2006-02-15 05:03:42
82	BLOOD ARGONAUTS	A Boring Drama of a Explorer And a Man who must Kill a Lumberjack in A Manhattan Penthouse	2006	1	\N	3	0.99	71	13.99	G	Trailers,Commentaries,Behind the Scenes	2006-02-15 05:03:42
83	BLUES INSTINCT	A Insightful Documentary of a Boat And a Composer who must Meet a Forensic Psychologist in An Abandoned Fun House	2006	1	\N	5	2.99	50	18.99	G	Trailers,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
84	BOILED DARES	A Awe-Inspiring Story of a Waitress And a Dog who must Discover a Dentist in Ancient Japan	2006	1	\N	7	4.99	102	13.99	PG	Trailers,Commentaries	2006-02-15 05:03:42
85	BONNIE HOLOCAUST	A Fast-Paced Story of a Crocodile And a Robot who must Find a Moose in Ancient Japan	2006	1	\N	4	0.99	63	29.99	G	Deleted Scenes	2006-02-15 05:03:42
86	BOOGIE AMELIE	A Lacklusture Character Study of a Husband And a Sumo Wrestler who must Succumb a Technical Writer in The Gulf of Mexico	2006	1	\N	6	4.99	121	11.99	R	Commentaries,Behind the Scenes	2006-02-15 05:03:42
87	BOONDOCK BALLROOM	A Fateful Panorama of a Crocodile And a Boy who must Defeat a Monkey in The Gulf of Mexico	2006	1	\N	7	0.99	76	14.99	NC-17	Behind the Scenes	2006-02-15 05:03:42
88	BORN SPINAL	A Touching Epistle of a Frisbee And a Husband who must Pursue a Student in Nigeria	2006	1	\N	7	4.99	179	17.99	PG	Trailers,Commentaries,Deleted Scenes	2006-02-15 05:03:42
89	BORROWERS BEDAZZLED	A Brilliant Epistle of a Teacher And a Sumo Wrestler who must Defeat a Man in An Abandoned Fun House	2006	1	\N	7	0.99	63	22.99	G	Commentaries,Deleted Scenes,Behind the Scenes	2006-02-15 05:03:42
90	BOULEVARD MOB	A Fateful Epistle of a Moose And a Monkey who must Confront a Lumberjack in Ancient China	2006	1	\N	3	0.99	63	11.99	R	Trailers	2006-02-15 05:03:42
91	BOUND CHEAPER	A Thrilling Panorama of a Database Administrator And a Astronaut who must Challenge a Lumberjack in A Baloon	2006	1	\N	5	0.99	98	17.99	PG	Behind the Scenes	2006-02-15 05:03:42
92	BOWFINGER GABLES	A Fast-Paced Yarn of a Waitress And a Composer who must Outgun a Dentist in California	2006	1	\N	7	4.99	72	19.99	NC-17	Trailers,Deleted Scenes	2006-02-15 05:03:42
93	BRANNIGAN SUNRISE	A Amazing Epistle of a Moose And a Crocodile who must Outrace a Dog in Berlin	2006	1	\N	4	4.99	121	27.99	PG	Trailers	2006-02-15 05:03:42
94	BRAVEHEART HUMAN	A Insightful Story of a Dog And a Pastry Chef who must Battle a Girl in Berlin	2006	1	\N	7	2.99	176	14.99	PG-13	Trailers,Deleted Scenes	2006-02-15 05:03:42
95	BREAKFAST GOLDFINGER	A Beautiful Reflection of a Student And a Student who must Fight a Moose in Berlin	2006	1	\N	5	4.99	123	18.99	G	Trailers,Commentaries,Deleted Scenes	2006-02-15 05:03:42
96	BREAKING HOME	A Beautiful Display of a Secret Agent And a Monkey who must Battle a Sumo Wrestler in An Abandoned Mine Shaft	2006	1	\N	4	2.99	169	21.99	PG-13	Trailers,Commentaries	2006-02-15 05:03:42
97	BRIDE INTRIGUE	A Epic Tale of a Robot And a Monkey who must Vanquish a Man in New Orleans	2006	1	\N	7	0.99	56	24.99	G	Trailers,Commentaries,Behind the Scenes	2006-02-15 05:03:42
98	BRIGHT ENCOUNTERS	A Fateful Yarn of a Lumberjack And a Feminist who must Conquer a Student in A Jet Boat	2006	1	\N	4	4.99	73	12.99	PG-13	Trailers	2006-02-15 05:03:42
99	BRINGING HYSTERICAL	A Fateful Saga of a A Shark And a Technical Writer who must Find a Woman in A Jet Boat	2006	1	\N	7	2.99	136	14.99	PG	Trailers	2006-02-15 05:03:42
100	BROOKLYN DESERT	A Beautiful Drama of a Dentist And a Composer who must Battle a Sumo Wrestler in The First Manned Space Station	2006	1	\N	7	4.99	161	21.99	R	Commentaries	2006-02-15 05:03:42
101	BROTHERHOOD BLANKET	A Fateful Character Study of a Butler And a Technical Writer who must Sink a Astronaut in Ancient Japan	2006	1	\N	3	0.99	73	26.99	R	Behind the Scenes	2006-02-15 05:03:42
\.


--
-- Data for Name: film_actor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film_actor (actor_id, film_id, last_upinteger) FROM stdin;
1	1	2006-02-15 05:05:03
1	23	2006-02-15 05:05:03
1	25	2006-02-15 05:05:03
1	106	2006-02-15 05:05:03
1	140	2006-02-15 05:05:03
1	166	2006-02-15 05:05:03
1	277	2006-02-15 05:05:03
1	361	2006-02-15 05:05:03
1	438	2006-02-15 05:05:03
1	499	2006-02-15 05:05:03
1	506	2006-02-15 05:05:03
1	509	2006-02-15 05:05:03
1	605	2006-02-15 05:05:03
1	635	2006-02-15 05:05:03
1	749	2006-02-15 05:05:03
1	832	2006-02-15 05:05:03
1	939	2006-02-15 05:05:03
1	970	2006-02-15 05:05:03
1	980	2006-02-15 05:05:03
2	3	2006-02-15 05:05:03
2	31	2006-02-15 05:05:03
2	47	2006-02-15 05:05:03
2	105	2006-02-15 05:05:03
2	132	2006-02-15 05:05:03
2	145	2006-02-15 05:05:03
2	226	2006-02-15 05:05:03
2	249	2006-02-15 05:05:03
2	314	2006-02-15 05:05:03
2	321	2006-02-15 05:05:03
2	357	2006-02-15 05:05:03
2	369	2006-02-15 05:05:03
2	399	2006-02-15 05:05:03
2	458	2006-02-15 05:05:03
2	481	2006-02-15 05:05:03
2	485	2006-02-15 05:05:03
2	518	2006-02-15 05:05:03
2	540	2006-02-15 05:05:03
2	550	2006-02-15 05:05:03
2	555	2006-02-15 05:05:03
2	561	2006-02-15 05:05:03
2	742	2006-02-15 05:05:03
2	754	2006-02-15 05:05:03
2	811	2006-02-15 05:05:03
2	958	2006-02-15 05:05:03
3	17	2006-02-15 05:05:03
3	40	2006-02-15 05:05:03
3	42	2006-02-15 05:05:03
3	87	2006-02-15 05:05:03
3	111	2006-02-15 05:05:03
3	185	2006-02-15 05:05:03
3	289	2006-02-15 05:05:03
3	329	2006-02-15 05:05:03
3	336	2006-02-15 05:05:03
3	341	2006-02-15 05:05:03
3	393	2006-02-15 05:05:03
3	441	2006-02-15 05:05:03
3	453	2006-02-15 05:05:03
3	480	2006-02-15 05:05:03
3	539	2006-02-15 05:05:03
3	618	2006-02-15 05:05:03
3	685	2006-02-15 05:05:03
3	827	2006-02-15 05:05:03
3	966	2006-02-15 05:05:03
3	967	2006-02-15 05:05:03
3	971	2006-02-15 05:05:03
3	996	2006-02-15 05:05:03
4	23	2006-02-15 05:05:03
4	25	2006-02-15 05:05:03
4	56	2006-02-15 05:05:03
4	62	2006-02-15 05:05:03
4	79	2006-02-15 05:05:03
4	87	2006-02-15 05:05:03
4	355	2006-02-15 05:05:03
4	379	2006-02-15 05:05:03
4	398	2006-02-15 05:05:03
4	463	2006-02-15 05:05:03
4	490	2006-02-15 05:05:03
4	616	2006-02-15 05:05:03
4	635	2006-02-15 05:05:03
4	691	2006-02-15 05:05:03
4	712	2006-02-15 05:05:03
4	714	2006-02-15 05:05:03
4	721	2006-02-15 05:05:03
4	798	2006-02-15 05:05:03
4	832	2006-02-15 05:05:03
4	858	2006-02-15 05:05:03
4	909	2006-02-15 05:05:03
4	924	2006-02-15 05:05:03
5	19	2006-02-15 05:05:03
5	54	2006-02-15 05:05:03
5	85	2006-02-15 05:05:03
5	146	2006-02-15 05:05:03
5	171	2006-02-15 05:05:03
5	172	2006-02-15 05:05:03
5	202	2006-02-15 05:05:03
5	203	2006-02-15 05:05:03
5	286	2006-02-15 05:05:03
5	288	2006-02-15 05:05:03
5	316	2006-02-15 05:05:03
5	340	2006-02-15 05:05:03
5	369	2006-02-15 05:05:03
\.


--
-- Data for Name: film_category; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film_category (film_id, category_id, last_upinteger) FROM stdin;
1	6	2006-02-15 05:07:09
2	11	2006-02-15 05:07:09
3	6	2006-02-15 05:07:09
4	11	2006-02-15 05:07:09
5	8	2006-02-15 05:07:09
6	9	2006-02-15 05:07:09
7	5	2006-02-15 05:07:09
8	11	2006-02-15 05:07:09
9	11	2006-02-15 05:07:09
10	15	2006-02-15 05:07:09
11	9	2006-02-15 05:07:09
12	12	2006-02-15 05:07:09
13	11	2006-02-15 05:07:09
14	4	2006-02-15 05:07:09
15	9	2006-02-15 05:07:09
16	9	2006-02-15 05:07:09
17	12	2006-02-15 05:07:09
18	2	2006-02-15 05:07:09
19	1	2006-02-15 05:07:09
20	12	2006-02-15 05:07:09
21	1	2006-02-15 05:07:09
22	13	2006-02-15 05:07:09
23	2	2006-02-15 05:07:09
24	11	2006-02-15 05:07:09
25	13	2006-02-15 05:07:09
26	14	2006-02-15 05:07:09
27	15	2006-02-15 05:07:09
28	5	2006-02-15 05:07:09
29	1	2006-02-15 05:07:09
30	11	2006-02-15 05:07:09
31	8	2006-02-15 05:07:09
32	13	2006-02-15 05:07:09
33	7	2006-02-15 05:07:09
34	11	2006-02-15 05:07:09
35	11	2006-02-15 05:07:09
36	2	2006-02-15 05:07:09
37	4	2006-02-15 05:07:09
38	1	2006-02-15 05:07:09
39	14	2006-02-15 05:07:09
40	6	2006-02-15 05:07:09
41	16	2006-02-15 05:07:09
42	15	2006-02-15 05:07:09
43	8	2006-02-15 05:07:09
44	14	2006-02-15 05:07:09
45	13	2006-02-15 05:07:09
46	10	2006-02-15 05:07:09
47	9	2006-02-15 05:07:09
48	3	2006-02-15 05:07:09
49	14	2006-02-15 05:07:09
50	8	2006-02-15 05:07:09
51	12	2006-02-15 05:07:09
52	9	2006-02-15 05:07:09
53	8	2006-02-15 05:07:09
54	12	2006-02-15 05:07:09
55	14	2006-02-15 05:07:09
56	1	2006-02-15 05:07:09
57	16	2006-02-15 05:07:09
58	6	2006-02-15 05:07:09
59	3	2006-02-15 05:07:09
60	4	2006-02-15 05:07:09
61	7	2006-02-15 05:07:09
62	6	2006-02-15 05:07:09
63	8	2006-02-15 05:07:09
64	7	2006-02-15 05:07:09
65	11	2006-02-15 05:07:09
66	3	2006-02-15 05:07:09
67	1	2006-02-15 05:07:09
68	3	2006-02-15 05:07:09
69	14	2006-02-15 05:07:09
70	2	2006-02-15 05:07:09
71	8	2006-02-15 05:07:09
72	6	2006-02-15 05:07:09
73	14	2006-02-15 05:07:09
74	12	2006-02-15 05:07:09
75	16	2006-02-15 05:07:09
76	12	2006-02-15 05:07:09
77	13	2006-02-15 05:07:09
78	2	2006-02-15 05:07:09
79	7	2006-02-15 05:07:09
80	8	2006-02-15 05:07:09
81	14	2006-02-15 05:07:09
82	8	2006-02-15 05:07:09
83	8	2006-02-15 05:07:09
84	16	2006-02-15 05:07:09
85	6	2006-02-15 05:07:09
86	12	2006-02-15 05:07:09
87	16	2006-02-15 05:07:09
88	16	2006-02-15 05:07:09
89	2	2006-02-15 05:07:09
90	13	2006-02-15 05:07:09
91	4	2006-02-15 05:07:09
92	11	2006-02-15 05:07:09
93	13	2006-02-15 05:07:09
94	8	2006-02-15 05:07:09
95	13	2006-02-15 05:07:09
96	13	2006-02-15 05:07:09
97	1	2006-02-15 05:07:09
98	7	2006-02-15 05:07:09
99	5	2006-02-15 05:07:09
100	9	2006-02-15 05:07:09
101	6	2006-02-15 05:07:09
\.


--
-- Data for Name: film_text; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.film_text (film_id, title, description) FROM stdin;
\.


--
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory (inventory_id, film_id, store_id, last_upinteger) FROM stdin;
1	1	1	2006-02-15 05:09:17
2	1	1	2006-02-15 05:09:17
3	1	1	2006-02-15 05:09:17
4	1	1	2006-02-15 05:09:17
5	1	2	2006-02-15 05:09:17
6	1	2	2006-02-15 05:09:17
7	1	2	2006-02-15 05:09:17
8	1	2	2006-02-15 05:09:17
9	2	2	2006-02-15 05:09:17
10	2	2	2006-02-15 05:09:17
11	2	2	2006-02-15 05:09:17
12	3	2	2006-02-15 05:09:17
13	3	2	2006-02-15 05:09:17
14	3	2	2006-02-15 05:09:17
15	3	2	2006-02-15 05:09:17
16	4	1	2006-02-15 05:09:17
17	4	1	2006-02-15 05:09:17
18	4	1	2006-02-15 05:09:17
19	4	1	2006-02-15 05:09:17
20	4	2	2006-02-15 05:09:17
21	4	2	2006-02-15 05:09:17
22	4	2	2006-02-15 05:09:17
23	5	2	2006-02-15 05:09:17
24	5	2	2006-02-15 05:09:17
25	5	2	2006-02-15 05:09:17
26	6	1	2006-02-15 05:09:17
27	6	1	2006-02-15 05:09:17
28	6	1	2006-02-15 05:09:17
29	6	2	2006-02-15 05:09:17
30	6	2	2006-02-15 05:09:17
31	6	2	2006-02-15 05:09:17
32	7	1	2006-02-15 05:09:17
33	7	1	2006-02-15 05:09:17
34	7	2	2006-02-15 05:09:17
35	7	2	2006-02-15 05:09:17
36	7	2	2006-02-15 05:09:17
37	8	2	2006-02-15 05:09:17
38	8	2	2006-02-15 05:09:17
39	8	2	2006-02-15 05:09:17
40	8	2	2006-02-15 05:09:17
41	9	1	2006-02-15 05:09:17
42	9	1	2006-02-15 05:09:17
43	9	1	2006-02-15 05:09:17
44	9	2	2006-02-15 05:09:17
45	9	2	2006-02-15 05:09:17
46	10	1	2006-02-15 05:09:17
47	10	1	2006-02-15 05:09:17
48	10	1	2006-02-15 05:09:17
49	10	1	2006-02-15 05:09:17
50	10	2	2006-02-15 05:09:17
51	10	2	2006-02-15 05:09:17
52	10	2	2006-02-15 05:09:17
53	11	1	2006-02-15 05:09:17
54	11	1	2006-02-15 05:09:17
55	11	1	2006-02-15 05:09:17
56	11	1	2006-02-15 05:09:17
57	11	2	2006-02-15 05:09:17
58	11	2	2006-02-15 05:09:17
59	11	2	2006-02-15 05:09:17
60	12	1	2006-02-15 05:09:17
61	12	1	2006-02-15 05:09:17
62	12	1	2006-02-15 05:09:17
63	12	2	2006-02-15 05:09:17
64	12	2	2006-02-15 05:09:17
65	12	2	2006-02-15 05:09:17
66	12	2	2006-02-15 05:09:17
67	13	2	2006-02-15 05:09:17
68	13	2	2006-02-15 05:09:17
69	13	2	2006-02-15 05:09:17
70	13	2	2006-02-15 05:09:17
71	15	1	2006-02-15 05:09:17
72	15	1	2006-02-15 05:09:17
73	15	2	2006-02-15 05:09:17
74	15	2	2006-02-15 05:09:17
75	15	2	2006-02-15 05:09:17
76	15	2	2006-02-15 05:09:17
77	16	1	2006-02-15 05:09:17
78	16	1	2006-02-15 05:09:17
79	16	2	2006-02-15 05:09:17
80	16	2	2006-02-15 05:09:17
81	17	1	2006-02-15 05:09:17
82	17	1	2006-02-15 05:09:17
83	17	1	2006-02-15 05:09:17
84	17	2	2006-02-15 05:09:17
85	17	2	2006-02-15 05:09:17
86	17	2	2006-02-15 05:09:17
87	18	1	2006-02-15 05:09:17
88	18	1	2006-02-15 05:09:17
89	18	1	2006-02-15 05:09:17
90	18	2	2006-02-15 05:09:17
91	18	2	2006-02-15 05:09:17
92	18	2	2006-02-15 05:09:17
93	19	1	2006-02-15 05:09:17
94	19	1	2006-02-15 05:09:17
95	19	1	2006-02-15 05:09:17
96	19	1	2006-02-15 05:09:17
97	19	2	2006-02-15 05:09:17
98	19	2	2006-02-15 05:09:17
99	20	1	2006-02-15 05:09:17
100	20	1	2006-02-15 05:09:17
101	20	1	2006-02-15 05:09:17
\.


--
-- Data for Name: language; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.language (language_id, name, last_upinteger) FROM stdin;
\.


--
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (payment_id, customer_id, staff_id, rental_id, amount, payment_integer, last_upinteger) FROM stdin;
1	1	1	76	2.99	2005-05-25 11:30:37	2006-02-15 22:12:30
2	1	1	573	0.99	2005-05-28 10:35:23	2006-02-15 22:12:30
3	1	1	1185	5.99	2005-06-15 00:54:12	2006-02-15 22:12:30
4	1	2	1422	0.99	2005-06-15 18:02:53	2006-02-15 22:12:30
5	1	2	1476	9.99	2005-06-15 21:08:46	2006-02-15 22:12:30
6	1	1	1725	4.99	2005-06-16 15:18:57	2006-02-15 22:12:30
7	1	1	2308	4.99	2005-06-18 08:41:48	2006-02-15 22:12:30
8	1	2	2363	0.99	2005-06-18 13:33:59	2006-02-15 22:12:30
9	1	1	3284	3.99	2005-06-21 06:24:45	2006-02-15 22:12:30
10	1	2	4526	5.99	2005-07-08 03:17:05	2006-02-15 22:12:30
11	1	1	4611	5.99	2005-07-08 07:33:56	2006-02-15 22:12:30
12	1	1	5244	4.99	2005-07-09 13:24:07	2006-02-15 22:12:30
13	1	1	5326	4.99	2005-07-09 16:38:01	2006-02-15 22:12:30
14	1	1	6163	7.99	2005-07-11 10:13:46	2006-02-15 22:12:30
15	1	2	7273	2.99	2005-07-27 11:31:22	2006-02-15 22:12:30
16	1	1	7841	4.99	2005-07-28 09:04:45	2006-02-15 22:12:30
17	1	2	8033	4.99	2005-07-28 16:18:23	2006-02-15 22:12:30
18	1	1	8074	0.99	2005-07-28 17:33:39	2006-02-15 22:12:30
19	1	2	8116	0.99	2005-07-28 19:20:07	2006-02-15 22:12:30
20	1	2	8326	2.99	2005-07-29 03:58:49	2006-02-15 22:12:30
21	1	2	9571	2.99	2005-07-31 02:42:18	2006-02-15 22:12:30
22	1	2	10437	4.99	2005-08-01 08:51:04	2006-02-15 22:12:30
23	1	2	11299	3.99	2005-08-02 15:36:52	2006-02-15 22:12:30
24	1	1	11367	0.99	2005-08-02 18:01:38	2006-02-15 22:12:30
25	1	2	11824	4.99	2005-08-17 12:37:54	2006-02-15 22:12:30
26	1	1	12250	0.99	2005-08-18 03:57:29	2006-02-15 22:12:30
27	1	2	13068	0.99	2005-08-19 09:55:16	2006-02-15 22:12:30
28	1	2	13176	2.99	2005-08-19 13:56:54	2006-02-15 22:12:30
29	1	1	14762	0.99	2005-08-21 23:33:57	2006-02-15 22:12:30
30	1	1	14825	1.99	2005-08-22 01:27:57	2006-02-15 22:12:30
31	1	2	15298	2.99	2005-08-22 19:41:37	2006-02-15 22:12:30
32	1	1	15315	5.99	2005-08-22 20:03:46	2006-02-15 22:12:30
33	2	1	320	4.99	2005-05-27 00:09:24	2006-02-15 22:12:30
34	2	1	2128	2.99	2005-06-17 20:54:58	2006-02-15 22:12:30
35	2	1	5636	2.99	2005-07-10 06:31:24	2006-02-15 22:12:30
36	2	1	5755	6.99	2005-07-10 12:38:56	2006-02-15 22:12:30
37	2	2	7346	4.99	2005-07-27 14:30:42	2006-02-15 22:12:30
38	2	1	7376	5.99	2005-07-27 15:23:02	2006-02-15 22:12:30
39	2	2	7459	5.99	2005-07-27 18:40:20	2006-02-15 22:12:30
40	2	2	8230	5.99	2005-07-29 00:12:59	2006-02-15 22:12:30
41	2	1	8598	2.99	2005-07-29 12:56:59	2006-02-15 22:12:30
42	2	2	8705	5.99	2005-07-29 17:14:29	2006-02-15 22:12:30
43	2	1	9031	4.99	2005-07-30 06:06:10	2006-02-15 22:12:30
44	2	2	9236	10.99	2005-07-30 13:47:43	2006-02-15 22:12:30
45	2	2	9248	0.99	2005-07-30 14:14:11	2006-02-15 22:12:30
46	2	2	9296	6.99	2005-07-30 16:21:13	2006-02-15 22:12:30
47	2	2	9465	6.99	2005-07-30 22:39:53	2006-02-15 22:12:30
48	2	1	10136	2.99	2005-07-31 21:58:56	2006-02-15 22:12:30
49	2	1	10466	0.99	2005-08-01 09:45:26	2006-02-15 22:12:30
50	2	1	10918	0.99	2005-08-02 02:10:56	2006-02-15 22:12:30
51	2	1	11087	5.99	2005-08-02 07:41:41	2006-02-15 22:12:30
52	2	1	11177	6.99	2005-08-02 10:43:48	2006-02-15 22:12:30
53	2	2	11256	2.99	2005-08-02 13:44:53	2006-02-15 22:12:30
54	2	1	11614	2.99	2005-08-17 03:52:18	2006-02-15 22:12:30
55	2	1	12963	2.99	2005-08-19 06:26:04	2006-02-15 22:12:30
56	2	1	14475	4.99	2005-08-21 13:24:32	2006-02-15 22:12:30
57	2	2	14743	5.99	2005-08-21 22:41:56	2006-02-15 22:12:30
58	2	2	15145	4.99	2005-08-22 13:53:04	2006-02-15 22:12:30
59	2	2	15907	4.99	2005-08-23 17:39:35	2006-02-15 22:12:30
60	3	1	435	1.99	2005-05-27 17:17:09	2006-02-15 22:12:30
61	3	1	830	2.99	2005-05-29 22:43:55	2006-02-15 22:12:30
62	3	1	1546	8.99	2005-06-16 01:34:05	2006-02-15 22:12:30
63	3	1	1726	6.99	2005-06-16 15:19:10	2006-02-15 22:12:30
64	3	2	1911	6.99	2005-06-17 05:15:15	2006-02-15 22:12:30
65	3	1	2628	2.99	2005-06-19 08:34:53	2006-02-15 22:12:30
66	3	1	4180	4.99	2005-07-07 10:23:25	2006-02-15 22:12:30
67	3	1	4725	4.99	2005-07-08 12:47:11	2006-02-15 22:12:30
68	3	1	7096	5.99	2005-07-27 04:54:42	2006-02-15 22:12:30
69	3	2	7503	10.99	2005-07-27 20:23:12	2006-02-15 22:12:30
70	3	2	7703	7.99	2005-07-28 03:59:21	2006-02-15 22:12:30
71	3	2	7724	6.99	2005-07-28 04:46:30	2006-02-15 22:12:30
72	3	1	7911	4.99	2005-07-28 11:46:45	2006-02-15 22:12:30
73	3	2	8086	4.99	2005-07-28 18:17:14	2006-02-15 22:12:30
74	3	1	8545	2.99	2005-07-29 11:07:04	2006-02-15 22:12:30
75	3	1	9226	1.99	2005-07-30 13:31:20	2006-02-15 22:12:30
76	3	2	9443	3.99	2005-07-30 21:45:46	2006-02-15 22:12:30
77	3	1	9595	2.99	2005-07-31 03:27:58	2006-02-15 22:12:30
78	3	2	9816	4.99	2005-07-31 11:32:58	2006-02-15 22:12:30
79	3	2	10597	5.99	2005-08-01 14:19:48	2006-02-15 22:12:30
80	3	2	12556	4.99	2005-08-18 14:49:55	2006-02-15 22:12:30
81	3	1	13403	8.99	2005-08-19 22:18:07	2006-02-15 22:12:30
82	3	2	13610	2.99	2005-08-20 06:14:12	2006-02-15 22:12:30
83	3	2	14699	8.99	2005-08-21 20:50:48	2006-02-15 22:12:30
84	3	2	15038	0.99	2005-08-22 09:37:27	2006-02-15 22:12:30
85	3	1	15619	2.99	2005-08-23 07:10:14	2006-02-15 22:12:30
86	4	1	1297	4.99	2005-06-15 09:31:28	2006-02-15 22:12:30
87	4	1	1633	0.99	2005-06-16 08:08:40	2006-02-15 22:12:30
88	4	2	1707	2.99	2005-06-16 14:01:27	2006-02-15 22:12:30
89	4	2	1735	0.99	2005-06-16 15:51:52	2006-02-15 22:12:30
90	4	2	2043	0.99	2005-06-17 14:31:12	2006-02-15 22:12:30
91	4	1	2642	5.99	2005-06-19 09:39:01	2006-02-15 22:12:30
92	4	1	7660	2.99	2005-07-28 02:10:10	2006-02-15 22:12:30
93	4	2	7718	2.99	2005-07-28 04:37:59	2006-02-15 22:12:30
94	4	1	8741	3.99	2005-07-29 18:44:57	2006-02-15 22:12:30
95	4	1	9100	5.99	2005-07-30 08:46:09	2006-02-15 22:12:30
96	4	1	9371	5.99	2005-07-30 18:58:00	2006-02-15 22:12:30
97	4	2	11069	0.99	2005-08-02 07:09:34	2006-02-15 22:12:30
98	4	1	11110	2.99	2005-08-02 08:20:31	2006-02-15 22:12:30
99	4	2	11529	4.99	2005-08-17 00:28:01	2006-02-15 22:12:30
100	4	1	12151	2.99	2005-08-18 00:14:03	2006-02-15 22:12:30
101	4	2	12294	8.99	2005-08-18 05:14:44	2006-02-15 22:12:30
\.


--
-- Data for Name: rental; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rental (rental_id, rental_integer, inventory_id, customer_id, return_integer, staff_id, last_upinteger) FROM stdin;
1	2005-05-24 22:53:30	367	130	2005-05-26 22:04:30	1	2006-02-15 21:30:53
2	2005-05-24 22:54:33	1525	459	2005-05-28 19:40:33	1	2006-02-15 21:30:53
3	2005-05-24 23:03:39	1711	408	2005-06-01 22:12:39	1	2006-02-15 21:30:53
4	2005-05-24 23:04:41	2452	333	2005-06-03 01:43:41	2	2006-02-15 21:30:53
5	2005-05-24 23:05:21	2079	222	2005-06-02 04:33:21	1	2006-02-15 21:30:53
6	2005-05-24 23:08:07	2792	549	2005-05-27 01:32:07	1	2006-02-15 21:30:53
7	2005-05-24 23:11:53	3995	269	2005-05-29 20:34:53	2	2006-02-15 21:30:53
8	2005-05-24 23:31:46	2346	239	2005-05-27 23:33:46	2	2006-02-15 21:30:53
9	2005-05-25 00:00:40	2580	126	2005-05-28 00:22:40	1	2006-02-15 21:30:53
10	2005-05-25 00:02:21	1824	399	2005-05-31 22:44:21	2	2006-02-15 21:30:53
11	2005-05-25 00:09:02	4443	142	2005-06-02 20:56:02	2	2006-02-15 21:30:53
12	2005-05-25 00:19:27	1584	261	2005-05-30 05:44:27	2	2006-02-15 21:30:53
13	2005-05-25 00:22:55	2294	334	2005-05-30 04:28:55	1	2006-02-15 21:30:53
14	2005-05-25 00:31:15	2701	446	2005-05-26 02:56:15	1	2006-02-15 21:30:53
15	2005-05-25 00:39:22	3049	319	2005-06-03 03:30:22	1	2006-02-15 21:30:53
16	2005-05-25 00:43:11	389	316	2005-05-26 04:42:11	2	2006-02-15 21:30:53
17	2005-05-25 01:06:36	830	575	2005-05-27 00:43:36	1	2006-02-15 21:30:53
18	2005-05-25 01:10:47	3376	19	2005-05-31 06:35:47	2	2006-02-15 21:30:53
19	2005-05-25 01:17:24	1941	456	2005-05-31 06:00:24	1	2006-02-15 21:30:53
20	2005-05-25 01:48:41	3517	185	2005-05-27 02:20:41	2	2006-02-15 21:30:53
21	2005-05-25 01:59:46	146	388	2005-05-26 01:01:46	2	2006-02-15 21:30:53
22	2005-05-25 02:19:23	727	509	2005-05-26 04:52:23	2	2006-02-15 21:30:53
23	2005-05-25 02:40:21	4441	438	2005-05-29 06:34:21	1	2006-02-15 21:30:53
24	2005-05-25 02:53:02	3273	350	2005-05-27 01:15:02	1	2006-02-15 21:30:53
25	2005-05-25 03:21:20	3961	37	2005-05-27 21:25:20	2	2006-02-15 21:30:53
26	2005-05-25 03:36:50	4371	371	2005-05-31 00:34:50	1	2006-02-15 21:30:53
27	2005-05-25 03:41:50	1225	301	2005-05-30 01:13:50	2	2006-02-15 21:30:53
28	2005-05-25 03:42:37	4068	232	2005-05-26 09:26:37	2	2006-02-15 21:30:53
29	2005-05-25 03:47:12	611	44	2005-05-30 00:31:12	2	2006-02-15 21:30:53
30	2005-05-25 04:01:32	3744	430	2005-05-30 03:12:32	1	2006-02-15 21:30:53
31	2005-05-25 04:05:17	4482	369	2005-05-30 07:15:17	1	2006-02-15 21:30:53
32	2005-05-25 04:06:21	3832	230	2005-05-25 23:55:21	1	2006-02-15 21:30:53
33	2005-05-25 04:18:51	1681	272	2005-05-27 03:58:51	1	2006-02-15 21:30:53
34	2005-05-25 04:19:28	2613	597	2005-05-29 00:10:28	2	2006-02-15 21:30:53
35	2005-05-25 04:24:36	1286	484	2005-05-27 07:02:36	2	2006-02-15 21:30:53
36	2005-05-25 04:36:26	1308	88	2005-05-29 00:31:26	1	2006-02-15 21:30:53
37	2005-05-25 04:44:31	403	535	2005-05-29 01:03:31	1	2006-02-15 21:30:53
38	2005-05-25 04:47:44	2540	302	2005-06-01 00:58:44	1	2006-02-15 21:30:53
39	2005-05-25 04:51:46	4466	207	2005-05-31 03:14:46	2	2006-02-15 21:30:53
40	2005-05-25 05:09:04	2638	413	2005-05-27 23:12:04	1	2006-02-15 21:30:53
41	2005-05-25 05:12:29	1761	174	2005-06-02 00:28:29	1	2006-02-15 21:30:53
42	2005-05-25 05:24:58	380	523	2005-05-31 02:47:58	2	2006-02-15 21:30:53
43	2005-05-25 05:39:25	2578	532	2005-05-26 06:54:25	2	2006-02-15 21:30:53
44	2005-05-25 05:53:23	3098	207	2005-05-29 10:56:23	2	2006-02-15 21:30:53
45	2005-05-25 05:59:39	1853	436	2005-06-02 09:56:39	2	2006-02-15 21:30:53
46	2005-05-25 06:04:08	3318	7	2005-06-02 08:18:08	2	2006-02-15 21:30:53
47	2005-05-25 06:05:20	2211	35	2005-05-30 03:04:20	1	2006-02-15 21:30:53
48	2005-05-25 06:20:46	1780	282	2005-06-02 05:42:46	1	2006-02-15 21:30:53
49	2005-05-25 06:39:35	2965	498	2005-05-30 10:12:35	2	2006-02-15 21:30:53
50	2005-05-25 06:44:53	1983	18	2005-05-28 11:28:53	2	2006-02-15 21:30:53
51	2005-05-25 06:49:10	1257	256	2005-05-26 06:42:10	1	2006-02-15 21:30:53
52	2005-05-25 06:51:29	4017	507	2005-05-31 01:27:29	2	2006-02-15 21:30:53
53	2005-05-25 07:19:16	1255	569	2005-05-27 05:19:16	2	2006-02-15 21:30:53
54	2005-05-25 07:23:25	2787	291	2005-06-01 05:05:25	2	2006-02-15 21:30:53
55	2005-05-25 08:26:13	1139	131	2005-05-30 10:57:13	1	2006-02-15 21:30:53
56	2005-05-25 08:28:11	1352	511	2005-05-26 14:21:11	1	2006-02-15 21:30:53
57	2005-05-25 08:43:32	3938	6	2005-05-29 06:42:32	2	2006-02-15 21:30:53
58	2005-05-25 08:53:14	3050	323	2005-05-28 14:40:14	1	2006-02-15 21:30:53
59	2005-05-25 08:56:42	2884	408	2005-06-01 09:52:42	1	2006-02-15 21:30:53
60	2005-05-25 08:58:25	330	470	2005-05-30 14:14:25	1	2006-02-15 21:30:53
61	2005-05-25 09:01:57	4210	250	2005-06-02 07:22:57	2	2006-02-15 21:30:53
62	2005-05-25 09:18:52	261	419	2005-05-30 10:55:52	1	2006-02-15 21:30:53
63	2005-05-25 09:19:16	4008	383	2005-05-27 04:24:16	1	2006-02-15 21:30:53
64	2005-05-25 09:21:29	79	368	2005-06-03 11:31:29	1	2006-02-15 21:30:53
65	2005-05-25 09:32:03	3552	346	2005-05-29 14:21:03	1	2006-02-15 21:30:53
66	2005-05-25 09:35:12	1162	86	2005-05-29 04:16:12	2	2006-02-15 21:30:53
67	2005-05-25 09:41:01	239	119	2005-05-27 13:46:01	2	2006-02-15 21:30:53
68	2005-05-25 09:47:31	4029	120	2005-05-31 10:20:31	2	2006-02-15 21:30:53
69	2005-05-25 10:10:14	3207	305	2005-05-27 14:02:14	2	2006-02-15 21:30:53
70	2005-05-25 10:15:23	2168	73	2005-05-27 05:56:23	2	2006-02-15 21:30:53
71	2005-05-25 10:26:39	2408	100	2005-05-28 04:59:39	1	2006-02-15 21:30:53
72	2005-05-25 10:52:13	2260	48	2005-05-28 05:52:13	2	2006-02-15 21:30:53
73	2005-05-25 11:00:07	517	391	2005-06-01 13:56:07	2	2006-02-15 21:30:53
74	2005-05-25 11:09:48	1744	265	2005-05-26 12:23:48	2	2006-02-15 21:30:53
75	2005-05-25 11:13:34	3393	510	2005-06-03 12:58:34	1	2006-02-15 21:30:53
76	2005-05-25 11:30:37	3021	1	2005-06-03 12:00:37	2	2006-02-15 21:30:53
77	2005-05-25 11:31:59	1303	451	2005-05-26 16:53:59	2	2006-02-15 21:30:53
78	2005-05-25 11:35:18	4067	135	2005-05-31 12:48:18	2	2006-02-15 21:30:53
79	2005-05-25 12:11:07	3299	245	2005-06-03 10:54:07	2	2006-02-15 21:30:53
80	2005-05-25 12:12:07	2478	314	2005-05-31 17:46:07	2	2006-02-15 21:30:53
81	2005-05-25 12:15:19	2610	286	2005-06-02 14:08:19	2	2006-02-15 21:30:53
82	2005-05-25 12:17:46	1388	427	2005-06-01 10:48:46	1	2006-02-15 21:30:53
83	2005-05-25 12:30:15	466	131	2005-05-27 15:40:15	1	2006-02-15 21:30:53
84	2005-05-25 12:36:30	1829	492	2005-05-29 18:33:30	1	2006-02-15 21:30:53
85	2005-05-25 13:05:34	470	414	2005-05-29 16:53:34	1	2006-02-15 21:30:53
86	2005-05-25 13:36:12	2275	266	2005-05-30 14:53:12	1	2006-02-15 21:30:53
87	2005-05-25 13:52:43	1586	331	2005-05-29 11:12:43	2	2006-02-15 21:30:53
88	2005-05-25 14:13:54	2221	53	2005-05-29 09:32:54	2	2006-02-15 21:30:53
89	2005-05-25 14:28:29	2181	499	2005-05-29 14:33:29	1	2006-02-15 21:30:53
90	2005-05-25 14:31:25	2984	25	2005-06-01 10:07:25	1	2006-02-15 21:30:53
91	2005-05-25 14:57:22	139	267	2005-06-01 18:32:22	1	2006-02-15 21:30:53
92	2005-05-25 15:38:46	775	302	2005-05-31 13:40:46	2	2006-02-15 21:30:53
93	2005-05-25 15:54:16	4360	288	2005-06-03 20:18:16	1	2006-02-15 21:30:53
94	2005-05-25 16:03:42	1675	197	2005-05-30 14:23:42	1	2006-02-15 21:30:53
95	2005-05-25 16:12:52	178	400	2005-06-02 18:55:52	2	2006-02-15 21:30:53
96	2005-05-25 16:32:19	3418	49	2005-05-30 10:47:19	2	2006-02-15 21:30:53
97	2005-05-25 16:34:24	1283	263	2005-05-28 12:13:24	2	2006-02-15 21:30:53
98	2005-05-25 16:48:24	2970	269	2005-05-27 11:29:24	2	2006-02-15 21:30:53
99	2005-05-25 16:50:20	535	44	2005-05-28 18:52:20	1	2006-02-15 21:30:53
100	2005-05-25 16:50:28	2599	208	2005-06-02 22:11:28	1	2006-02-15 21:30:53
101	2005-05-25 17:17:04	617	468	2005-05-31 19:47:04	1	2006-02-15 21:30:53
\.


--
-- Data for Name: staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.staff (staff_id, first_name, last_name, address_id, picture, email, store_id, active, username, password, last_upinteger) FROM stdin;
\.


--
-- Data for Name: store; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.store (store_id, manager_staff_id, address_id, last_upinteger) FROM stdin;
\.


--
-- Name: actor actor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.actor
    ADD CONSTRAINT actor_pkey PRIMARY KEY (actor_id);


--
-- Name: address address_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.address
    ADD CONSTRAINT address_pkey PRIMARY KEY (address_id);


--
-- Name: category category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.category
    ADD CONSTRAINT category_pkey PRIMARY KEY (category_id);


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY (city_id);


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY (country_id);


--
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (customer_id);


--
-- Name: film_actor film_actor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_actor
    ADD CONSTRAINT film_actor_pkey PRIMARY KEY (actor_id, film_id);


--
-- Name: film_category film_category_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_category
    ADD CONSTRAINT film_category_pkey PRIMARY KEY (film_id, category_id);


--
-- Name: film film_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film
    ADD CONSTRAINT film_pkey PRIMARY KEY (film_id);


--
-- Name: film_text film_text_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.film_text
    ADD CONSTRAINT film_text_pkey PRIMARY KEY (film_id);


--
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY (inventory_id);


--
-- Name: language language_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.language
    ADD CONSTRAINT language_pkey PRIMARY KEY (language_id);


--
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- Name: rental rental_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rental
    ADD CONSTRAINT rental_pkey PRIMARY KEY (rental_id);


--
-- Name: staff staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.staff
    ADD CONSTRAINT staff_pkey PRIMARY KEY (staff_id);


--
-- Name: store store_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.store
    ADD CONSTRAINT store_pkey PRIMARY KEY (store_id);


--
-- PostgreSQL database dump complete
--

