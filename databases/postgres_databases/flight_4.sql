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
-- Name: airlines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airlines (
    alid integer NOT NULL,
    name text,
    iata text,
    icao text,
    callsign text,
    country text,
    active text
);


ALTER TABLE public.airlines OWNER TO postgres;

--
-- Name: airports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airports (
    apid integer NOT NULL,
    name text,
    city text,
    country text,
    x real,
    y real,
    elevation integer,
    iata text,
    icao text
);


ALTER TABLE public.airports OWNER TO postgres;

--
-- Name: routes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.routes (
    rid integer NOT NULL,
    dst_apid integer,
    dst_ap text,
    src_apid integer,
    src_ap text,
    alid integer,
    airline text,
    codeshare text
);


ALTER TABLE public.routes OWNER TO postgres;

--
-- Data for Name: airlines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airlines (alid, name, iata, icao, callsign, country, active) FROM stdin;
-1	Unknown	-	N/A	\N	\N	Y
1	Private flight	-	N/A			Y
2	135 Airways		GNL	GENERAL	United States	N
3	1Time Airline	1T	RNX	NEXTIME	South Africa	Y
4	2 Sqn No 1 Elementary Flying Training School		WYT		United Kingdom	N
5	213 Flight Unit		TFU		Russia	N
6	223 Flight Unit State Airline		CHD	CHKALOVSK-AVIA	Russia	N
7	224th Flight Unit		TTF	CARGO UNIT	Russia	N
8	247 Jet Ltd		TWF	CLOUD RUNNER	United Kingdom	N
9	3D Aviation		SEC	SECUREX	United States	N
10	40-Mile Air	Q5	MLA	MILE-AIR	United States	Y
11	4D Air		QRT	QUARTET	Thailand	N
12	611897 Alberta Limited		THD	DONUT	Canada	N
13	Ansett Australia	AN	AAA	ANSETT	Australia	Y
14	Abacus International	1B			Singapore	Y
15	Abelag Aviation	W9	AAB	ABG	Belgium	N
16	Army Air Corps		AAC	ARMYAIR	United Kingdom	N
17	Aero Aviation Centre Ltd.		AAD	SUNRISE	Canada	N
18	Aero Servicios Ejecutivos Internacionales		SII	ASEISA	Mexico	N
19	Aero Biniza		BZS	BINIZA	Mexico	N
20	Aero Albatros		ABM	ALBATROS ESPANA	Spain	N
21	Aigle Azur	ZI	AAF	AIGLE AZUR	France	Y
22	Aloha Airlines	AQ	AAH	ALOHA	United States	Y
23	Alaska Island Air		AAK	ALASKA ISLAND	United States	N
24	American Airlines	AA	AAL	AMERICAN	United States	Y
25	Aviation Management Corporation		AAM	AM CORP	United States	N
26	Atlantis Airlines (USA)		AAO	ATLANTIS AIR	United States	N
27	Aerovista Airlines		AAP	AEROVISTA GROUP	United Arab Emirates	N
28	Asiana Airlines	OZ	AAR	ASIANA	Republic of Korea	Y
29	Askari Aviation	4K	AAS	AL-AAS	Pakistan	Y
30	Australia Asia Airlines		AAU	AUSTASIA	Australia	N
31	Astro Air International		AAV	ASTRO-PHIL	United States	N
32	Afriqiyah Airways	8U	AAW	AFRIQIYAH	Libya	Y
33	Afrinat International Airlines	Q9	AFU		Gambia	N
34	Afric'air Express		AAX	AFREX	Ivory Coast	N
35	Allegiant Air	G4	AAY	ALLEGIANT	United States	Y
36	Angus Aviation		AAZ	ANGUS	Canada	N
37	Artem-Avia		ABA	ARTEM-AVIA	Ukraine	N
38	African Business and Transportations		ABB	AFRICAN BUSINESS-	Democratic Republic of the Congo	N
39	Aban Air	K5	ABE	ABAN	Iran	N
40	Aerial Oy		ABF	SKYWINGS	Finland	N
41	Abakan-Avia		ABG	ABAKAN-AVIA	Russia	N
42	ABSA - Aerolinhas Brasileiras	M3	TUS	ABSA Cargo	Brazil	Y
43	Abaet		ABJ	Abaet	Brazil	N
44	Alberta Citylink		ABK	ALBERTA CITYLINK	Canada	N
45	APSA Colombia		ABO	AEROEXPRESO	Colombia	N
46	Aerovias Bueno		ABU	AEROBUENO	Colombia	N
47	Aerocenter		ACR	 Escuela de Formacion de Pioltos Privados de Avion	AEROCENTER	N
48	Antrak Air	04	ABV	ANTRAK	Ghana	N
49	Airborne Express	GB	ABX	ABEX	United States	N
50	ABX Air	GB	ABX	ABEX	United States	N
51	ATA Brasil		ABZ	ATA-BRAZIL	Brazil	N
52	Avcard Services		ACC		United Kingdom	N
53	Academy Airlines		ACD	ACADEMY	United States	N
54	Aero Comondu		ACO	AERO COMONDU	Mexico	N
55	Astral Aviation	8V	ACP	ASTRAL CARGO	Kenya	Y
56	Air Cess		ACS		Liberia	N
57	Air Aurora		AAI	BOrealIS	United States	N
58	Air Cargo Transportation System		ACU	AFRISPIRIT	Kenya	N
59	Air Charter Service		ACV		United Kingdom	N
60	Aero Asia International	E4	RSO	AERO ASIA	Pakistan	N
61	Air Charters		ACX	PARAIR	Canada	N
62	Air Togo	YT	TGA	AIR TOGO	Togo	N
63	Air Somalia		RSM	AIR SOMALIA	Somali Republic	N
64	Atlas Cargo Lines		ACY	ATLAS CARGOLINES	Morocco	N
65	Airservices Australia		ADA	AUSCAL	Australia	N
66	Advance Leasing Company	4G			United States	N
67	Aztec Worldwide Airlines	7A			United States	N
68	Air Tindi	8T			Canadian Territories	Y
69	Antonov Airlines		ADB	ANTONOV BUREAU	Ukraine	N
70	Air Atlantic Dominicana		ADC	ATLAN-DOMINICAN	Dominican Republic	N
71	Advanced Air Co.		ADD		Japan	N
72	Ada Air	ZY	ADE	ADA AIR	Albania	Y
73	Aerea Flying Training Organization		ADG	AEREA TRAINING	Spain	N
74	Audeli Air		ADI	AUDELI	Spain	N
75	Abicar		ADJ	ABICAR	Ivory Coast	N
76	ADC Airlines	Z7	ADK	ADCO	Nigeria	N
77	Aero Dynamics		ADL	COTSWOLD	United Kingdom	N
78	Aerolineas Dominicanas		ADM	DOMINAIR	Dominican Republic	N
79	Aerodienst GmbH		ADN	AERODIENST	Germany	N
80	Aerodiplomatic		ADP	AERODIPLOMATIC	Mexico	N
81	Aerodyne		ADY	AERODYNE	United States	N
82	Avion Taxi		ADQ	AIR DATA	Canada	N
83	Adria Airways	JP	ADR	ADRIA	Slovenia	Y
84	Aviones de Sonora		ADS	SONORAV	Mexico	N
85	Air Dorval		ADT	AIR DORVAL	Canada	N
86	Airdeal Oy		ADU	AIRDEAL	Finland	N
87	Advance Air Charters		ADV	ADVANCE	Canada	N
88	Air Andaman		ADW	AIR ANDAMAN	Thailand	N
89	Anderson Aviation		ADX	ANDAX	United States	N
90	Air Europa	UX	AEA	EUROPA	Spain	Y
91	Air Southwest Ltd.		ASW	AIRSOUTHWEST	Canada	N
92	Air Special		ASX	AIRSPEC	Czech Republic	N
93	Aero Benin	EM	AEB	AEROBEN	Benin	Y
94	Aerocesar		AEC	 Aerovias Del Cesar	AEROCESAR	N
95	Aerotrans Airlines		AED		Russia	N
96	Aegean Airlines	A3	AEE	AEGEAN	Greece	Y
97	Aerofumigaciones Sam		AEG	FUMIGACIONES SAM	Chile	N
98	Aeroexpreso Interamericano		AEI	INTERAM	Colombia	N
99	Air Express		AEJ	KHAKI EXPRESS	Tanzania	N
100	Aerocon		AEK	AEROCON	Bolivia	N
\.


--
-- Data for Name: airports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airports (apid, name, city, country, x, y, elevation, iata, icao) FROM stdin;
1	Goroka Airport	Goroka	Papua New Guinea	145.392	-6.08169	5282	GKA	AYGA
2	Madang Airport	Madang	Papua New Guinea	145.789	-5.20708	20	MAG	AYMD
3	Mount Hagen Kagamuga Airport	Mount Hagen	Papua New Guinea	144.296	-5.82679	5388	HGU	AYMH
4	Nadzab Airport	Nadzab	Papua New Guinea	146.72598	-6.569803	239	LAE	AYNZ
5	Port Moresby Jacksons International Airport	Port Moresby	Papua New Guinea	147.22	-9.44338	146	POM	AYPY
6	Wewak International Airport	Wewak	Papua New Guinea	143.669	-3.58383	19	WWK	AYWK
7	Narsarsuaq Airport	Narssarssuaq	Greenland	-45.426	61.1605	112	UAK	BGBW
8	Godthaab / Nuuk Airport	Godthaab	Greenland	-51.6781	64.1909	283	GOH	BGGH
9	Kangerlussuaq Airport	Sondrestrom	Greenland	-50.711605	67.01222	165	SFJ	BGSF
10	Thule Air Base	Thule	Greenland	-68.7032	76.5312	251	THU	BGTL
11	Akureyri Airport	Akureyri	Iceland	-18.0727	65.66	6	AEY	BIAR
12	Egilsstaðir Airport	Egilsstadir	Iceland	-14.4014	65.2833	76	EGS	BIEG
13	Hornafjörður Airport	Hofn	Iceland	-15.2272	64.2956	24	HFN	BIHN
14	Húsavík Airport	Husavik	Iceland	-17.426	65.9523	48	HZK	BIHU
15	Ísafjörður Airport	Isafjordur	Iceland	-23.1353	66.0581	8	IFJ	BIIS
16	Keflavik International Airport	Keflavik	Iceland	-22.6056	63.985	171	KEF	BIKF
17	Patreksfjörður Airport	Patreksfjordur	Iceland	-23.965	65.5558	11	PFJ	BIPA
18	Reykjavik Airport	Reykjavik	Iceland	-21.9406	64.13	48	RKV	BIRK
19	Siglufjörður Airport	Siglufjordur	Iceland	-18.9167	66.1333	10	SIJ	BISI
20	Vestmannaeyjar Airport	Vestmannaeyjar	Iceland	-20.2789	63.4243	326	VEY	BIVM
21	Sault Ste Marie Airport	Sault Sainte Marie	Canada	-84.5094	46.485	630	YAM	CYAM
22	Winnipeg / St. Andrews Airport	Winnipeg	Canada	-97.0325	50.0564	760	YAV	CYAV
23	Halifax / CFB Shearwater Heliport	Halifax	Canada	-63.4994	44.6397	144	YAW	CYAW
24	St. Anthony Airport	St. Anthony	Canada	-56.0831	51.3919	108	YAY	CYAY
25	Tofino / Long Beach Airport	Tofino	Canada	-125.77558	49.079834	80	YAZ	CYAZ
26	Kugaaruk Airport	Pelly Bay	Canada	-89.8081	68.5344	56	YBB	CYBB
27	Baie Comeau Airport	Baie Comeau	Canada	-68.2044	49.1325	71	YBC	CYBC
28	CFB Bagotville	Bagotville	Canada	-70.9964	48.3306	522	YBG	CYBG
29	Baker Lake Airport	Baker Lake	Canada	-96.0778	64.2989	59	YBK	CYBK
30	Campbell River Airport	Campbell River	Canada	-125.271	49.9508	346	YBL	CYBL
31	Brandon Municipal Airport	Brandon	Canada	-99.9519	49.91	1343	YBR	CYBR
32	Cambridge Bay Airport	Cambridge Bay	Canada	-105.138	69.1081	90	YCB	CYCB
33	Nanaimo Airport	Nanaimo	Canada	-123.869865	49.05497	92	YCD	CYCD
34	Castlegar/West Kootenay Regional Airport	Castlegar	Canada	-117.632	49.2964	1624	YCG	CYCG
35	Miramichi Airport	Chatham	Canada	-65.4492	47.0078	108	YCH	CYCH
36	Charlo Airport	Charlo	Canada	-66.3303	47.9908	132	YCL	CYCL
37	Kugluktuk Airport	Coppermine	Canada	-115.144	67.8167	74	YCO	CYCO
38	Coronation Airport	Coronation	Canada	-111.445	52.075	2595	YCT	CYCT
39	Chilliwack Airport	Chilliwack	Canada	-121.939	49.1528	32	YCW	CYCW
40	Clyde River Airport	Clyde River	Canada	-68.5167	70.4861	87	YCY	CYCY
41	Coral Harbour Airport	Coral Harbour	Canada	-83.3594	64.1933	210	YZS	CYZS
42	Dawson City Airport	Dawson	Canada	-139.128	64.0431	1215	YDA	CYDA
43	Burwash Airport	Burwash	Canada	-139.041	61.3711	2647	YDB	CYDB
44	Princeton Airport	Princeton	Canada	-120.511	49.4681	2298	YDC	CYDC
45	Deer Lake Airport	Deer Lake	Canada	-57.3914	49.2108	72	YDF	CYDF
46	Dease Lake Airport	Dease Lake	Canada	-130.032	58.4222	2600	YDL	CYDL
47	Dauphin Barker Airport	Dauphin	Canada	-100.052	51.1008	999	YDN	CYDN
48	Dawson Creek Airport	Dawson Creek	Canada	-120.183	55.7423	2148	YDQ	CYDQ
49	Edmonton International Airport	Edmonton	Canada	-113.58	53.3097	2373	YEG	CYEG
50	Arviat Airport	Eskimo Point	Canada	-94.0708	61.0942	32	YEK	CYEK
51	Estevan Airport	Estevan	Canada	-102.966	49.2103	1905	YEN	CYEN
52	Edson Airport	Edson	Canada	-116.465	53.5789	3043	YET	CYET
53	Eureka Airport	Eureka	Canada	-85.8142	79.9947	256	YEU	CYEU
54	Inuvik Mike Zubko Airport	Inuvik	Canada	-133.483	68.3042	224	YEV	CYEV
55	Iqaluit Airport	Iqaluit	Canada	-68.5558	63.7564	110	YFB	CYFB
56	Fredericton Airport	Fredericton	Canada	-66.5372	45.8689	68	YFC	CYFC
57	Forestville Airport	Forestville	Canada	-69.0972	48.7461	293	NULL	CYFE
58	Flin Flon Airport	Flin Flon	Canada	-101.682	54.6781	997	YFO	CYFO
59	Fort Resolution Airport	Fort Resolution	Canada	-113.69	61.1808	526	YFR	CYFR
60	Fort Simpson Airport	Fort Simpson	Canada	-121.237	61.7602	555	YFS	CYFS
61	Kingston Norman Rogers Airport	Kingston	Canada	-76.5969	44.2253	305	YGK	CYGK
62	La Grande Rivière Airport	La Grande Riviere	Canada	-77.7042	53.6253	639	YGL	CYGL
63	Gaspé (Michel-Pouliot) Airport	Gaspe	Canada	-64.4786	48.7753	112	YGP	CYGP
64	Geraldton Greenstone Regional Airport	Geraldton	Canada	-86.9394	49.7783	1144	YGQ	CYGQ
65	Îles-de-la-Madeleine Airport	Iles De La Madeleine	Canada	-61.7781	47.4247	35	YGR	CYGR
66	Hudson Bay Airport	Hudson Bay	Canada	-102.311	52.8167	1175	YHB	CYHB
67	Dryden Regional Airport	Dryden	Canada	-92.7442	49.8317	1354	YHD	CYHD
68	Ulukhaktok Holman Airport	Holman Island	Canada	-117.806	70.7628	117	YHI	CYHI
69	Gjoa Haven Airport	Gjoa Haven	Canada	-95.8497	68.6356	152	YHK	CYHK
70	John C. Munro Hamilton International Airport	Hamilton	Canada	-79.935	43.1736	780	YHM	CYHM
71	Montréal / Saint-Hubert Airport	Montreal	Canada	-73.4169	45.5175	90	YHU	CYHU
72	Hay River / Merlyn Carter Airport	Hay River	Canada	-115.783	60.8397	541	YHY	CYHY
73	Halifax / Stanfield International Airport	Halifax	Canada	-63.5086	44.8808	477	YHZ	CYHZ
74	Atikokan Municipal Airport	Atikokan	Canada	-91.6386	48.7739	1408	YIB	CYIB
75	Pond Inlet Airport	Pond Inlet	Canada	-77.9667	72.6833	181	YIO	CYIO
76	St Jean Airport	St. Jean	Canada	-73.2811	45.2944	136	YJN	CYJN
77	Stephenville Airport	Stephenville	Canada	-58.55	48.5442	84	YJT	CYJT
78	Kamloops Airport	Kamloops	Canada	-120.444	50.7022	1133	YKA	CYKA
79	Waterloo Airport	Waterloo	Canada	-80.3786	43.4608	1055	YKF	CYKF
80	Schefferville Airport	Schefferville	Canada	-66.8053	54.8053	1709	YKL	CYKL
81	Kindersley Airport	Kindersley	Canada	-109.181	51.5175	2277	YKY	CYKY
82	Buttonville Municipal Airport	Toronto	Canada	-79.37	43.8622	650	YKZ	CYKZ
83	Chapleau Airport	Chapleau	Canada	-83.3467	47.82	1470	YLD	CYLD
84	Meadow Lake Airport	Meadow Lake	Canada	-108.523	54.1253	1576	YLJ	CYLJ
85	Lloydminster Airport	Lloydminster	Canada	-110.073	53.3092	2193	YLL	CYLL
86	Alert Airport	Alert	Canada	-62.2806	82.5178	100	YLT	CYLT
87	Kelowna International Airport	Kelowna	Canada	-119.378	49.9561	1421	YLW	CYLW
88	Mayo Airport	Mayo	Canada	-135.868	63.6164	1653	YMA	CYMA
89	Moose Jaw Air Vice Marshal C. M. McEwen Airport	Moose Jaw	Canada	-105.559	50.3303	1892	YMJ	CYMJ
90	Fort McMurray Airport	Fort Mcmurray	Canada	-111.222	56.6533	1211	YMM	CYMM
91	Moosonee Airport	Moosonee	Canada	-80.6078	51.2911	30	YMO	CYMO
92	Maniwaki Airport	Maniwaki	Canada	-75.9906	46.2728	656	YMW	CYMW
93	Montreal International (Mirabel) Airport	Montreal	Canada	-74.0387	45.6795	270	YMX	CYMX
94	Natashquan Airport	Natashquan	Canada	-61.7892	50.19	39	YNA	CYNA
95	Ottawa / Gatineau Airport	Gatineau	Canada	-75.5636	45.5217	211	YND	CYND
96	Matagami Airport	Matagami	Canada	-77.8028	49.7617	918	YNM	CYNM
97	Old Crow Airport	Old Crow	Canada	-139.839	67.5706	824	YOC	CYOC
98	CFB Cold Lake	Cold Lake	Canada	-110.279	54.405	1775	YOD	CYOD
99	High Level Airport	High Level	Canada	-117.165	58.6214	1110	YOJ	CYOJ
100	Ottawa Macdonald-Cartier International Airport	Ottawa	Canada	-75.6692	45.3225	374	YOW	CYOW
101	Prince Albert Glass Field	Prince Albert	Canada	-105.673	53.2142	1405	YPA	CYPA
\.


--
-- Data for Name: routes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.routes (rid, dst_apid, dst_ap, src_apid, src_ap, alid, airline, codeshare) FROM stdin;
37	2990	KZ	2965	AER	410	2B	\N
38	2990	KZ	2966	ASF	410	2B	\N
39	2962	MRV	2966	ASF	410	2B	\N
40	2990	KZ	2968	CEK	410	2B	\N
41	4078	OVB	2968	CEK	410	2B	\N
42	2990	KZ	4029	DME	410	2B	\N
43	6969	BC	4029	DME	410	2B	\N
45	6160	A	4029	DME	410	2B	\N
46	2952	KGD	6156	EGO	410	2B	\N
47	2990	KZ	6156	EGO	410	2B	\N
48	6969	BC	2922	GYD	410	2B	\N
49	6156	EGO	2952	KGD	410	2B	\N
50	2965	AER	2990	KZ	410	2B	\N
51	2966	ASF	2990	KZ	410	2B	\N
52	2968	CEK	2990	KZ	410	2B	\N
53	4029	DME	2990	KZ	410	2B	\N
54	6156	EGO	2990	KZ	410	2B	\N
55	2948	ED	2990	KZ	410	2B	\N
56	2975	SVX	2990	KZ	410	2B	\N
57	2990	KZ	2948	ED	410	2B	\N
58	6969	BC	2948	ED	410	2B	\N
59	6160	A	2948	ED	410	2B	\N
60	2966	ASF	2962	MRV	410	2B	\N
61	4029	DME	6969	BC	410	2B	\N
62	2922	GYD	6969	BC	410	2B	\N
63	2948	ED	6969	BC	410	2B	\N
64	2975	SVX	6969	BC	410	2B	\N
65	2975	SVX	2972	JC	410	2B	\N
66	6160	A	2972	JC	410	2B	\N
67	2975	SVX	4364	X	410	2B	\N
68	2968	CEK	4078	OVB	410	2B	\N
69	2975	SVX	4078	OVB	410	2B	\N
70	2990	KZ	2975	SVX	410	2B	\N
71	6969	BC	2975	SVX	410	2B	\N
72	2972	JC	2975	SVX	410	2B	\N
73	4364	X	2975	SVX	410	2B	\N
74	4078	OVB	2975	SVX	410	2B	\N
76	4029	DME	6160	A	410	2B	\N
77	2948	ED	6160	A	410	2B	\N
78	2972	JC	6160	A	410	2B	\N
79	2937	IKT	2936	BTK	1654	2G	\N
80	4078	OVB	2936	BTK	1654	2G	\N
81	4078	OVB	2968	CEK	1654	2G	\N
82	2937	IKT	2935	HTA	1654	2G	\N
83	2936	BTK	2937	IKT	1654	2G	\N
84	2935	HTA	2937	IKT	1654	2G	\N
86	8944	ODO	2937	IKT	1654	2G	\N
87	4078	OVB	2937	IKT	1654	2G	\N
88	6924	KX	2937	IKT	1654	2G	\N
89	9026	K	2937	IKT	1654	2G	\N
90	2923	YKS	2937	IKT	1654	2G	\N
92	4078	OVB	2925	MJZ	1654	2G	\N
93	2937	IKT	8944	ODO	1654	2G	\N
94	2936	BTK	4078	OVB	1654	2G	\N
95	2968	CEK	4078	OVB	1654	2G	\N
96	2937	IKT	4078	OVB	1654	2G	\N
97	2937	IKT	6924	KX	1654	2G	\N
98	2937	IKT	9026	K	1654	2G	\N
99	2937	IKT	2923	YKS	1654	2G	\N
100	2789	IM	2786	AYP	8359	2I	\N
101	2789	IM	2812	CZ	8359	2I	\N
102	2808	PEM	2812	CZ	8359	2I	\N
103	2789	IM	6067	H	8359	2I	\N
104	2781	PC	2801	IQT	8359	2I	\N
105	2806	TPP	2801	IQT	8359	2I	\N
106	2786	AYP	2789	IM	8359	2I	\N
107	2812	CZ	2789	IM	8359	2I	\N
108	6067	H	2789	IM	8359	2I	\N
109	2781	PC	2789	IM	8359	2I	\N
110	2806	TPP	2789	IM	8359	2I	\N
111	2801	IQT	2781	PC	8359	2I	\N
112	2789	IM	2781	PC	8359	2I	\N
113	2806	TPP	2781	PC	8359	2I	\N
114	2812	CZ	2808	PEM	8359	2I	\N
115	2801	IQT	2806	TPP	8359	2I	\N
116	2789	IM	2806	TPP	8359	2I	\N
117	2781	PC	2806	TPP	8359	2I	\N
118	247	BOY	253	ABJ	470	2J	\N
119	246	OA	253	ABJ	470	2J	\N
120	246	OA	248	ACC	470	2J	\N
121	253	ABJ	1044	BKO	470	2J	\N
122	1084	DKR	1044	BKO	470	2J	\N
123	246	OA	1044	BKO	470	2J	\N
124	253	ABJ	247	BOY	470	2J	\N
125	246	OA	247	BOY	470	2J	\N
126	298	FW	245	COO	470	2J	\N
127	246	OA	245	COO	470	2J	\N
128	1044	BKO	1084	DKR	470	2J	\N
129	246	OA	1084	DKR	470	2J	\N
130	246	OA	298	FW	470	2J	\N
131	246	OA	280	IM	470	2J	\N
132	253	ABJ	246	OA	470	2J	\N
133	248	ACC	246	OA	470	2J	\N
134	1044	BKO	246	OA	470	2J	\N
135	247	BOY	246	OA	470	2J	\N
136	245	COO	246	OA	470	2J	\N
137	1084	DKR	246	OA	470	2J	\N
138	298	FW	246	OA	470	2J	\N
139	280	IM	246	OA	470	2J	\N
140	2673	GYE	2709	BOG	1338	2K	\N
141	2688	IO	2709	BOG	1338	2K	\N
\.


--
-- Name: airlines airlines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airlines
    ADD CONSTRAINT airlines_pkey PRIMARY KEY (alid);


--
-- Name: airports airports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airports
    ADD CONSTRAINT airports_pkey PRIMARY KEY (apid);


--
-- Name: routes routes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.routes
    ADD CONSTRAINT routes_pkey PRIMARY KEY (rid);


--
-- PostgreSQL database dump complete
--

