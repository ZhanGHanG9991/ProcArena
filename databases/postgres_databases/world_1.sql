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
-- Name: city; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.city (
    "ID" integer NOT NULL,
    "Name" text DEFAULT ''::text,
    "CountryCode" text DEFAULT ''::text,
    "District" text DEFAULT ''::text,
    "Population" integer DEFAULT 0
);


ALTER TABLE public.city OWNER TO postgres;

--
-- Name: country; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.country (
    "Code" text DEFAULT ''::text NOT NULL,
    "Name" text DEFAULT ''::text,
    "Continent" text DEFAULT 'Asia'::text,
    "Region" text DEFAULT ''::text,
    "SurfaceArea" real DEFAULT '0'::real,
    "IndepYear" integer,
    "Population" integer DEFAULT 0,
    "LifeExpectancy" real,
    "GNP" real,
    "GNPOld" real,
    "LocalName" text DEFAULT ''::text,
    "GovernmentForm" text DEFAULT ''::text,
    "HeadOfState" text,
    "Capital" integer,
    "Code2" text DEFAULT ''::text
);


ALTER TABLE public.country OWNER TO postgres;

--
-- Name: countrylanguage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.countrylanguage (
    "CountryCode" text DEFAULT ''::text NOT NULL,
    "Language" text DEFAULT ''::text NOT NULL,
    "IsOfficial" text DEFAULT 'F'::text,
    "Percentage" real DEFAULT '0'::real
);


ALTER TABLE public.countrylanguage OWNER TO postgres;

--
-- Data for Name: city; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.city ("ID", "Name", "CountryCode", "District", "Population") FROM stdin;
1	Kabul	AFG	Kabol	1780000
2	Qandahar	AFG	Qandahar	237500
3	Herat	AFG	Herat	186800
4	Mazar-e-Sharif	AFG	Balkh	127800
5	Amsterdam	NLD	Noord-Holland	731200
6	Rotterdam	NLD	Zuid-Holland	593321
7	Haag	NLD	Zuid-Holland	440900
8	Utrecht	NLD	Utrecht	234323
9	Eindhoven	NLD	Noord-Brabant	201843
10	Tilburg	NLD	Noord-Brabant	193238
11	Groningen	NLD	Groningen	172701
12	Breda	NLD	Noord-Brabant	160398
13	Apeldoorn	NLD	Gelderland	153491
14	Nijmegen	NLD	Gelderland	152463
15	Enschede	NLD	Overijssel	149544
16	Haarlem	NLD	Noord-Holland	148772
17	Almere	NLD	Flevoland	142465
18	Arnhem	NLD	Gelderland	138020
19	Zaanstad	NLD	Noord-Holland	135621
20	´s-Hertogenbosch	NLD	Noord-Brabant	129170
21	Amersfoort	NLD	Utrecht	126270
22	Maastricht	NLD	Limburg	122087
23	Dordrecht	NLD	Zuid-Holland	119811
24	Leiden	NLD	Zuid-Holland	117196
25	Haarlemmermeer	NLD	Noord-Holland	110722
26	Zoetermeer	NLD	Zuid-Holland	110214
27	Emmen	NLD	Drenthe	105853
28	Zwolle	NLD	Overijssel	105819
29	Ede	NLD	Gelderland	101574
30	Delft	NLD	Zuid-Holland	95268
31	Heerlen	NLD	Limburg	95052
32	Alkmaar	NLD	Noord-Holland	92713
33	Willemstad	ANT	Curaçao	2345
34	Tirana	ALB	Tirana	270000
35	Alger	DZA	Alger	2168000
36	Oran	DZA	Oran	609823
37	Constantine	DZA	Constantine	443727
38	Annaba	DZA	Annaba	222518
39	Batna	DZA	Batna	183377
40	Sétif	DZA	Sétif	179055
41	Sidi Bel Abbès	DZA	Sidi Bel Abbès	153106
42	Skikda	DZA	Skikda	128747
43	Biskra	DZA	Biskra	128281
44	Blida (el-Boulaida)	DZA	Blida	127284
45	Béjaïa	DZA	Béjaïa	117162
46	Mostaganem	DZA	Mostaganem	115212
47	Tébessa	DZA	Tébessa	112007
48	Tlemcen (Tilimsen)	DZA	Tlemcen	110242
49	Béchar	DZA	Béchar	107311
50	Tiaret	DZA	Tiaret	100118
51	Ech-Chleff (el-Asnam)	DZA	Chlef	96794
52	Ghardaïa	DZA	Ghardaïa	89415
53	Tafuna	ASM	Tutuila	5200
54	Fagatogo	ASM	Tutuila	2323
55	Andorra la Vella	AND	Andorra la Vella	21189
56	Luanda	AGO	Luanda	2022000
57	Huambo	AGO	Huambo	163100
58	Lobito	AGO	Benguela	130000
59	Benguela	AGO	Benguela	128300
60	Namibe	AGO	Namibe	118200
61	South Hill	AIA	–	961
62	The Valley	AIA	–	595
63	Saint John´s	ATG	St John	24000
64	Dubai	ARE	Dubai	669181
65	Abu Dhabi	ARE	Abu Dhabi	398695
66	Sharja	ARE	Sharja	320095
67	al-Ayn	ARE	Abu Dhabi	225970
68	Ajman	ARE	Ajman	114395
69	Buenos Aires	ARG	Distrito Federal	2982146
70	La Matanza	ARG	Buenos Aires	1266461
71	Córdoba	ARG	Córdoba	1157507
72	Rosario	ARG	Santa Fé	907718
73	Lomas de Zamora	ARG	Buenos Aires	622013
74	Quilmes	ARG	Buenos Aires	559249
75	Almirante Brown	ARG	Buenos Aires	538918
76	La Plata	ARG	Buenos Aires	521936
77	Mar del Plata	ARG	Buenos Aires	512880
78	San Miguel de Tucumán	ARG	Tucumán	470809
79	Lanús	ARG	Buenos Aires	469735
80	Merlo	ARG	Buenos Aires	463846
81	General San Martín	ARG	Buenos Aires	422542
82	Salta	ARG	Salta	367550
83	Moreno	ARG	Buenos Aires	356993
84	Santa Fé	ARG	Santa Fé	353063
85	Avellaneda	ARG	Buenos Aires	353046
86	Tres de Febrero	ARG	Buenos Aires	352311
87	Morón	ARG	Buenos Aires	349246
88	Florencio Varela	ARG	Buenos Aires	315432
89	San Isidro	ARG	Buenos Aires	306341
90	Tigre	ARG	Buenos Aires	296226
91	Malvinas Argentinas	ARG	Buenos Aires	290335
92	Vicente López	ARG	Buenos Aires	288341
93	Berazategui	ARG	Buenos Aires	276916
94	Corrientes	ARG	Corrientes	258103
95	San Miguel	ARG	Buenos Aires	248700
96	Bahía Blanca	ARG	Buenos Aires	239810
97	Esteban Echeverría	ARG	Buenos Aires	235760
98	Resistencia	ARG	Chaco	229212
99	José C. Paz	ARG	Buenos Aires	221754
100	Paraná	ARG	Entre Rios	207041
101	Godoy Cruz	ARG	Mendoza	206998
\.


--
-- Data for Name: country; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.country ("Code", "Name", "Continent", "Region", "SurfaceArea", "IndepYear", "Population", "LifeExpectancy", "GNP", "GNPOld", "LocalName", "GovernmentForm", "HeadOfState", "Capital", "Code2") FROM stdin;
ABW	Aruba	North America	Caribbean	193	\N	103000	78.4	828	793	Aruba	Nonmetropolitan Territory of The Netherlands	Beatrix	129	AW
AFG	Afghanistan	Asia	Southern and Central Asia	652090	1919	22720000	45.9	5976	\N	Afganistan/Afqanestan	Islamic Emirate	Mohammad Omar	1	AF
AGO	Angola	Africa	Central Africa	1.2467e+06	1975	12878000	38.3	6648	7984	Angola	Republic	José Eduardo dos Santos	56	AO
AIA	Anguilla	North America	Caribbean	96	\N	8000	76.1	63.2	\N	Anguilla	Dependent Territory of the UK	Elisabeth II	62	AI
ALB	Albania	Europe	Southern Europe	28748	1912	3401200	71.6	3205	2500	Shqipëria	Republic	Rexhep Mejdani	34	AL
AND	Andorra	Europe	Southern Europe	468	1278	78000	83.5	1630	\N	Andorra	Parliamentary Coprincipality		55	AD
ANT	Netherlands Antilles	North America	Caribbean	800	\N	217000	74.7	1941	\N	Nederlandse Antillen	Nonmetropolitan Territory of The Netherlands	Beatrix	33	AN
ARE	United Arab Emirates	Asia	Middle East	83600	1971	2441000	74.1	37966	36846	Al-Imarat al-´Arabiya al-Muttahida	Emirate Federation	Zayid bin Sultan al-Nahayan	65	AE
ARG	Argentina	South America	South America	2.7804e+06	1816	37032000	75.1	340238	323310	Argentina	Federal Republic	Fernando de la Rúa	69	AR
ARM	Armenia	Asia	Middle East	29800	1991	3520000	66.4	1813	1627	Hajastan	Republic	Robert Kotšarjan	126	AM
ASM	American Samoa	Oceania	Polynesia	199	\N	68000	75.1	334	\N	Amerika Samoa	US Territory	George W. Bush	54	AS
ATA	Antarctica	Antarctica	Antarctica	1.312e+07	\N	0	\N	0	\N	–	Co-administrated		\N	AQ
ATF	French Southern territories	Antarctica	Antarctica	7780	\N	0	\N	0	\N	Terres australes françaises	Nonmetropolitan Territory of France	Jacques Chirac	\N	TF
ATG	Antigua and Barbuda	North America	Caribbean	442	1981	68000	70.5	612	584	Antigua and Barbuda	Constitutional Monarchy	Elisabeth II	63	AG
AUS	Australia	Oceania	Australia and New Zealand	7.74122e+06	1901	18886000	79.8	351182	392911	Australia	Constitutional Monarchy, Federation	Elisabeth II	135	AU
AUT	Austria	Europe	Western Europe	83859	1918	8091800	77.7	211860	206025	Österreich	Federal Republic	Thomas Klestil	1523	AT
AZE	Azerbaijan	Asia	Middle East	86600	1991	7734000	62.9	4127	4100	Azärbaycan	Federal Republic	Heydär Äliyev	144	AZ
BDI	Burundi	Africa	Eastern Africa	27834	1962	6695000	46.2	903	982	Burundi/Uburundi	Republic	Pierre Buyoya	552	BI
BEL	Belgium	Europe	Western Europe	30518	1830	10239000	77.8	249704	243948	België/Belgique	Constitutional Monarchy, Federation	Albert II	179	BE
BEN	Benin	Africa	Western Africa	112622	1960	6097000	50.2	2357	2141	Bénin	Republic	Mathieu Kérékou	187	BJ
BFA	Burkina Faso	Africa	Western Africa	274000	1960	11937000	46.7	2425	2201	Burkina Faso	Republic	Blaise Compaoré	549	BF
BGD	Bangladesh	Asia	Southern and Central Asia	143998	1971	129155000	60.2	32852	31966	Bangladesh	Republic	Shahabuddin Ahmad	150	BD
BGR	Bulgaria	Europe	Eastern Europe	110994	1908	8190900	70.9	12178	10169	Balgarija	Republic	Petar Stojanov	539	BG
BHR	Bahrain	Asia	Middle East	694	1971	617000	73	6366	6097	Al-Bahrayn	Monarchy (Emirate)	Hamad ibn Isa al-Khalifa	149	BH
BHS	Bahamas	North America	Caribbean	13878	1973	307000	71.1	3527	3347	The Bahamas	Constitutional Monarchy	Elisabeth II	148	BS
BIH	Bosnia and Herzegovina	Europe	Southern Europe	51197	1992	3972000	71.5	2841	\N	Bosna i Hercegovina	Federal Republic	Ante Jelavic	201	BA
BLR	Belarus	Europe	Eastern Europe	207600	1991	10236000	68	13714	\N	Belarus	Republic	Aljaksandr Lukašenka	3520	BY
BLZ	Belize	North America	Central America	22696	1981	241000	70.9	630	616	Belize	Constitutional Monarchy	Elisabeth II	185	BZ
BMU	Bermuda	North America	North America	53	\N	65000	76.9	2328	2190	Bermuda	Dependent Territory of the UK	Elisabeth II	191	BM
BOL	Bolivia	South America	South America	1.098581e+06	1825	8329000	63.7	8571	7967	Bolivia	Republic	Hugo Bánzer Suárez	194	BO
BRA	Brazil	South America	South America	8.547403e+06	1822	170115000	62.9	776739	804108	Brasil	Federal Republic	Fernando Henrique Cardoso	211	BR
BRB	Barbados	North America	Caribbean	430	1966	270000	73	2223	2186	Barbados	Constitutional Monarchy	Elisabeth II	174	BB
BRN	Brunei	Asia	Southeast Asia	5765	1984	328000	73.6	11705	12460	Brunei Darussalam	Monarchy (Sultanate)	Haji Hassan al-Bolkiah	538	BN
BTN	Bhutan	Asia	Southern and Central Asia	47000	1910	2124000	52.4	372	383	Druk-Yul	Monarchy	Jigme Singye Wangchuk	192	BT
BVT	Bouvet Island	Antarctica	Antarctica	59	\N	0	\N	0	\N	Bouvetøya	Dependent Territory of Norway	Harald V	\N	BV
BWA	Botswana	Africa	Southern Africa	581730	1966	1622000	39.3	4834	4935	Botswana	Republic	Festus G. Mogae	204	BW
CAF	Central African Republic	Africa	Central Africa	622984	1960	3615000	44	1054	993	Centrafrique/Bê-Afrîka	Republic	Ange-Félix Patassé	1889	CF
CAN	Canada	North America	North America	9.97061e+06	1867	31147000	79.4	598862	625626	Canada	Constitutional Monarchy, Federation	Elisabeth II	1822	CA
CCK	Cocos (Keeling) Islands	Oceania	Australia and New Zealand	14	\N	600	\N	0	\N	Cocos (Keeling) Islands	Territory of Australia	Elisabeth II	2317	CC
CHE	Switzerland	Europe	Western Europe	41284	1499	7160400	79.6	264478	256092	Schweiz/Suisse/Svizzera/Svizra	Federation	Adolf Ogi	3248	CH
CHL	Chile	South America	South America	756626	1810	15211000	75.7	72949	75780	Chile	Republic	Ricardo Lagos Escobar	554	CL
CHN	China	Asia	Eastern Asia	9.5729e+06	-1523	1277558000	71.4	982268	917719	Zhongquo	People'sRepublic	Jiang Zemin	1891	CN
CIV	Côte d’Ivoire	Africa	Western Africa	322463	1960	14786000	45.2	11345	10285	Côte d’Ivoire	Republic	Laurent Gbagbo	2814	CI
CMR	Cameroon	Africa	Central Africa	475442	1960	15085000	54.8	9174	8596	Cameroun/Cameroon	Republic	Paul Biya	1804	CM
COD	Congo, The Democratic Republic of the	Africa	Central Africa	2.344858e+06	1960	51654000	48.8	6964	2474	République Démocratique du Congo	Republic	Joseph Kabila	2298	CD
COG	Congo	Africa	Central Africa	342000	1960	2943000	47.4	2108	2287	Congo	Republic	Denis Sassou-Nguesso	2296	CG
COK	Cook Islands	Oceania	Polynesia	236	\N	20000	71.1	100	\N	The Cook Islands	Nonmetropolitan Territory of New Zealand	Elisabeth II	583	CK
COL	Colombia	South America	South America	1.138914e+06	1810	42321000	70.3	102896	105116	Colombia	Republic	Andrés Pastrana Arango	2257	CO
COM	Comoros	Africa	Eastern Africa	1862	1975	578000	60	4401	4361	Komori/Comores	Republic	Azali Assoumani	2295	KM
CPV	Cape Verde	Africa	Western Africa	4033	1975	428000	68.9	435	420	Cabo Verde	Republic	António Mascarenhas Monteiro	1859	CV
CRI	Costa Rica	North America	Central America	51100	1821	4023000	75.8	10226	9757	Costa Rica	Republic	Miguel Ángel Rodríguez Echeverría	584	CR
CUB	Cuba	North America	Caribbean	110861	1902	11201000	76.2	17843	18862	Cuba	Socialistic Republic	Fidel Castro Ruz	2413	CU
CXR	Christmas Island	Oceania	Australia and New Zealand	135	\N	2500	\N	0	\N	Christmas Island	Territory of Australia	Elisabeth II	1791	CX
CYM	Cayman Islands	North America	Caribbean	264	\N	38000	78.9	1263	1186	Cayman Islands	Dependent Territory of the UK	Elisabeth II	553	KY
CYP	Cyprus	Asia	Middle East	9251	1960	754700	76.7	9333	8246	Kýpros/Kibris	Republic	Glafkos Klerides	2430	CY
CZE	Czech Republic	Europe	Eastern Europe	78866	1993	10278100	74.5	55017	52037	¸esko	Republic	Václav Havel	3339	CZ
DEU	Germany	Europe	Western Europe	357022	1955	82164700	77.4	2.133367e+06	2.102826e+06	Deutschland	Federal Republic	Johannes Rau	3068	DE
DJI	Djibouti	Africa	Eastern Africa	23200	1977	638000	50.8	382	373	Djibouti/Jibuti	Republic	Ismail Omar Guelleh	585	DJ
DMA	Dominica	North America	Caribbean	751	1978	71000	73.4	256	243	Dominica	Republic	Vernon Shaw	586	DM
DNK	Denmark	Europe	Nordic Countries	43094	800	5330000	76.5	174099	169264	Danmark	Constitutional Monarchy	Margrethe II	3315	DK
DOM	Dominican Republic	North America	Caribbean	48511	1844	8495000	73.2	15846	15076	República Dominicana	Republic	Hipólito Mejía Domínguez	587	DO
DZA	Algeria	Africa	Northern Africa	2.381741e+06	1962	31471000	69.7	49982	46966	Al-Jaza’ir/Algérie	Republic	Abdelaziz Bouteflika	35	DZ
ECU	Ecuador	South America	South America	283561	1822	12646000	71.1	19770	19769	Ecuador	Republic	Gustavo Noboa Bejarano	594	EC
EGY	Egypt	Africa	Northern Africa	1.001449e+06	1922	68470000	63.3	82710	75617	Misr	Republic	Hosni Mubarak	608	EG
ERI	Eritrea	Africa	Eastern Africa	117600	1993	3850000	55.8	650	755	Ertra	Republic	Isayas Afewerki [Isaias Afwerki]	652	ER
ESH	Western Sahara	Africa	Northern Africa	266000	\N	293000	49.8	60	\N	As-Sahrawiya	Occupied by Marocco	Mohammed Abdel Aziz	2453	EH
ESP	Spain	Europe	Southern Europe	505992	1492	39441700	78.8	553233	532031	España	Constitutional Monarchy	Juan Carlos I	653	ES
EST	Estonia	Europe	Baltic Countries	45227	1991	1439200	69.5	5328	3371	Eesti	Republic	Lennart Meri	3791	EE
ETH	Ethiopia	Africa	Eastern Africa	1.1043e+06	-1000	62565000	45.2	6353	6180	YeItyop´iya	Republic	Negasso Gidada	756	ET
FIN	Finland	Europe	Nordic Countries	338145	1917	5171300	77.4	121914	119833	Suomi	Republic	Tarja Halonen	3236	FI
FJI	Fiji Islands	Oceania	Melanesia	18274	1970	817000	67.9	1536	2149	Fiji Islands	Republic	Josefa Iloilo	764	FJ
FLK	Falkland Islands	South America	South America	12173	\N	2000	\N	0	\N	Falkland Islands	Dependent Territory of the UK	Elisabeth II	763	FK
FRA	France	Europe	Western Europe	551500	843	59225700	78.8	1.424285e+06	1.392448e+06	France	Republic	Jacques Chirac	2974	FR
FRO	Faroe Islands	Europe	Nordic Countries	1399	\N	43000	78.4	0	\N	Føroyar	Part of Denmark	Margrethe II	901	FO
FSM	Micronesia, Federated States of	Oceania	Micronesia	702	1990	119000	68.6	212	\N	Micronesia	Federal Republic	Leo A. Falcam	2689	FM
GAB	Gabon	Africa	Central Africa	267668	1960	1226000	50.1	5493	5279	Le Gabon	Republic	Omar Bongo	902	GA
GBR	United Kingdom	Europe	British Islands	242900	1066	59623400	77.7	1.37833e+06	1.29683e+06	United Kingdom	Constitutional Monarchy	Elisabeth II	456	GB
GEO	Georgia	Asia	Middle East	69700	1991	4968000	64.5	6064	5924	Sakartvelo	Republic	Eduard Ševardnadze	905	GE
GHA	Ghana	Africa	Western Africa	238533	1957	20212000	57.4	7137	6884	Ghana	Republic	John Kufuor	910	GH
GIB	Gibraltar	Europe	Southern Europe	6	\N	25000	79	258	\N	Gibraltar	Dependent Territory of the UK	Elisabeth II	915	GI
GIN	Guinea	Africa	Western Africa	245857	1958	7430000	45.6	2352	2383	Guinée	Republic	Lansana Conté	926	GN
GLP	Guadeloupe	North America	Caribbean	1705	\N	456000	77	3501	\N	Guadeloupe	Overseas Department of France	Jacques Chirac	919	GP
GMB	Gambia	Africa	Western Africa	11295	1965	1305000	53.2	320	325	The Gambia	Republic	Yahya Jammeh	904	GM
GNB	Guinea-Bissau	Africa	Western Africa	36125	1974	1213000	49	293	272	Guiné-Bissau	Republic	Kumba Ialá	927	GW
GNQ	Equatorial Guinea	Africa	Central Africa	28051	1968	453000	53.6	283	542	Guinea Ecuatorial	Republic	Teodoro Obiang Nguema Mbasogo	2972	GQ
GRC	Greece	Europe	Southern Europe	131626	1830	10545700	78.4	120724	119946	Elláda	Republic	Kostis Stefanopoulos	2401	GR
GRD	Grenada	North America	Caribbean	344	1974	94000	64.5	318	\N	Grenada	Constitutional Monarchy	Elisabeth II	916	GD
GRL	Greenland	North America	North America	2.16609e+06	\N	56000	68.1	0	\N	Kalaallit Nunaat/Grønland	Part of Denmark	Margrethe II	917	GL
GTM	Guatemala	North America	Central America	108889	1821	11385000	66.2	19008	17797	Guatemala	Republic	Alfonso Portillo Cabrera	922	GT
GUF	French Guiana	South America	South America	90000	\N	181000	76.1	681	\N	Guyane française	Overseas Department of France	Jacques Chirac	3014	GF
GUM	Guam	Oceania	Micronesia	549	\N	168000	77.8	1197	1136	Guam	US Territory	George W. Bush	921	GU
GUY	Guyana	South America	South America	214969	1966	861000	64	722	743	Guyana	Republic	Bharrat Jagdeo	928	GY
HKG	Hong Kong	Asia	Eastern Asia	1075	\N	6782000	79.5	166448	173610	Xianggang/Hong Kong	Special Administrative Region of China	Jiang Zemin	937	HK
HMD	Heard Island and McDonald Islands	Antarctica	Antarctica	359	\N	0	\N	0	\N	Heard and McDonald Islands	Territory of Australia	Elisabeth II	\N	HM
HND	Honduras	North America	Central America	112088	1838	6485000	69.9	5333	4697	Honduras	Republic	Carlos Roberto Flores Facussé	933	HN
HRV	Croatia	Europe	Southern Europe	56538	1991	4473000	73.7	20208	19300	Hrvatska	Republic	Štipe Mesic	2409	HR
HTI	Haiti	North America	Caribbean	27750	1804	8222000	49.2	3459	3107	Haïti/Dayti	Republic	Jean-Bertrand Aristide	929	HT
HUN	Hungary	Europe	Eastern Europe	93030	1918	10043200	71.4	48267	45914	Magyarország	Republic	Ferenc Mádl	3483	HU
IDN	Indonesia	Asia	Southeast Asia	1.904569e+06	1945	212107000	68	84982	215002	Indonesia	Republic	Abdurrahman Wahid	939	ID
IND	India	Asia	Southern and Central Asia	3.287263e+06	1947	1013662000	62.5	447114	430572	Bharat/India	Federal Republic	Kocheril Raman Narayanan	1109	IN
IOT	British Indian Ocean Territory	Africa	Eastern Africa	78	\N	0	\N	0	\N	British Indian Ocean Territory	Dependent Territory of the UK	Elisabeth II	\N	IO
\.


--
-- Data for Name: countrylanguage; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.countrylanguage ("CountryCode", "Language", "IsOfficial", "Percentage") FROM stdin;
ABW	Dutch	T	5.3
ABW	English	F	9.5
ABW	Papiamento	F	76.7
ABW	Spanish	F	7.4
AFG	Balochi	F	0.9
AFG	Dari	T	32.1
AFG	Pashto	T	52.4
AFG	Turkmenian	F	1.9
AFG	Uzbek	F	8.8
AGO	Ambo	F	2.4
AGO	Chokwe	F	4.2
AGO	Kongo	F	13.2
AGO	Luchazi	F	2.4
AGO	Luimbe-nganguela	F	5.4
AGO	Luvale	F	3.6
AGO	Mbundu	F	21.6
AGO	Nyaneka-nkhumbi	F	5.4
AGO	Ovimbundu	F	37.2
AIA	English	T	0
ALB	Albaniana	T	97.9
ALB	Greek	F	1.8
ALB	Macedonian	F	0.1
AND	Catalan	T	32.3
AND	French	F	6.2
AND	Portuguese	F	10.8
AND	Spanish	F	44.6
ANT	Dutch	T	0
ANT	English	F	7.8
ANT	Papiamento	T	86.2
ARE	Arabic	T	42
ARE	Hindi	F	0
ARG	Indian Languages	F	0.3
ARG	Italian	F	1.7
ARG	Spanish	T	96.8
ARM	Armenian	T	93.4
ARM	Azerbaijani	F	2.6
ASM	English	T	3.1
ASM	Samoan	T	90.6
ASM	Tongan	F	3.1
ATG	Creole English	F	95.7
ATG	English	T	0
AUS	Arabic	F	1
AUS	Canton Chinese	F	1.1
AUS	English	T	81.2
AUS	German	F	0.6
AUS	Greek	F	1.6
AUS	Italian	F	2.2
AUS	Serbo-Croatian	F	0.6
AUS	Vietnamese	F	0.8
AUT	Czech	F	0.2
AUT	German	T	92
AUT	Hungarian	F	0.4
AUT	Polish	F	0.2
AUT	Romanian	F	0.2
AUT	Serbo-Croatian	F	2.2
AUT	Slovene	F	0.4
AUT	Turkish	F	1.5
AZE	Armenian	F	2
AZE	Azerbaijani	T	89
AZE	Lezgian	F	2.3
AZE	Russian	F	3
BDI	French	T	0
BDI	Kirundi	T	98.1
BDI	Swahili	F	0
BEL	Arabic	F	1.6
BEL	Dutch	T	59.2
BEL	French	T	32.6
BEL	German	T	1
BEL	Italian	F	2.4
BEL	Turkish	F	0.9
BEN	Adja	F	11.1
BEN	Aizo	F	8.7
BEN	Bariba	F	8.7
BEN	Fon	F	39.8
BEN	Ful	F	5.6
BEN	Joruba	F	12.2
BEN	Somba	F	6.7
BFA	Busansi	F	3.5
BFA	Dagara	F	3.1
BFA	Dyula	F	2.6
BFA	Ful	F	9.7
BFA	Gurma	F	5.7
BFA	Mossi	F	50.2
BGD	Bengali	T	97.7
BGD	Chakma	F	0.4
BGD	Garo	F	0.1
BGD	Khasi	F	0.1
BGD	Marma	F	0.2
BGD	Santhali	F	0.1
BGD	Tripuri	F	0.1
BGR	Bulgariana	T	83.2
BGR	Macedonian	F	2.6
BGR	Romani	F	3.7
BGR	Turkish	F	9.4
BHR	Arabic	T	67.7
BHR	English	F	0
BHS	Creole English	F	89.7
BHS	Creole French	F	10.3
BIH	Serbo-Croatian	T	99.2
BLR	Belorussian	T	65.6
BLR	Polish	F	0.6
\.


--
-- Name: city city_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.city
    ADD CONSTRAINT city_pkey PRIMARY KEY ("ID");


--
-- Name: country country_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.country
    ADD CONSTRAINT country_pkey PRIMARY KEY ("Code");


--
-- Name: countrylanguage countrylanguage_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.countrylanguage
    ADD CONSTRAINT countrylanguage_pkey PRIMARY KEY ("CountryCode", "Language");


--
-- PostgreSQL database dump complete
--

