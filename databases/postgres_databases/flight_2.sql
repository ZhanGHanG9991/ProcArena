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
    uid integer NOT NULL,
    "Airline" text,
    "Abbreviation" text,
    "Country" text
);


ALTER TABLE public.airlines OWNER TO postgres;

--
-- Name: airports; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.airports (
    "City" text,
    "AirportCode" text NOT NULL,
    "AirportName" text,
    "Country" text,
    "CountryAbbrev" text
);


ALTER TABLE public.airports OWNER TO postgres;

--
-- Name: flights; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.flights (
    "Airline" integer NOT NULL,
    "FlightNo" integer NOT NULL,
    "SourceAirport" text,
    "DestAirport" text
);


ALTER TABLE public.flights OWNER TO postgres;

--
-- Data for Name: airlines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airlines (uid, "Airline", "Abbreviation", "Country") FROM stdin;
1	United Airlines	UAL	USA
2	US Airways	USAir	USA
3	Delta Airlines	Delta	USA
4	Southwest Airlines	Southwest	USA
5	American Airlines	American	USA
6	Northwest Airlines	Northwest	USA
7	Continental Airlines	Continental	USA
8	JetBlue Airways	JetBlue	USA
9	Frontier Airlines	Frontier	USA
10	AirTran Airways	AirTran	USA
11	Allegiant Air	Allegiant	USA
12	Virgin America	Virgin	USA
\.


--
-- Data for Name: airports; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.airports ("City", "AirportCode", "AirportName", "Country", "CountryAbbrev") FROM stdin;
Aberdeen 	APG	Phillips AAF 	United States 	US 
Aberdeen 	ABR	Municipal 	United States 	US
Abilene 	DYS	Dyess AFB 	United States 	US
Abilene 	ABI	Municipal 	United States 	US
Abingdon 	VJI	Virginia Highlands 	United States 	US
Ada 	ADT	Ada 	United States 	US
Adak Island 	ADK	Adak Island Ns 	United States 	US
Adrian 	ADG	Lenawee County 	United States 	US
Afton 	AFO	Municipal 	United States 	US
Aiken 	AIK	Municipal 	United States 	US
Ainsworth 	ANW	Ainsworth 	United States 	US
Akhiok 	AKK	Akhiok SPB 	United States 	US
Akiachak 	KKI	Spb 	United States 	US
Akiak 	AKI	Akiak 	United States 	US
Akron CO  	AKO	Colorado Plains Regional Airport 	United States 	US
Akron/Canton OH  	CAK	Akron/canton Regional 	United States 	US
Akron/Canton 	AKC	Fulton International 	United States 	US
Akutan 	KQA	Akutan 	United States 	US
Alakanuk 	AUK	Alakanuk 	United States 	US
Alameda 	NGZ	NAS 	United States 	US
Alamogordo 	HMN	Holloman AFB 	United States 	US
Alamogordo 	ALM	Municipal 	United States 	US
Alamosa 	ALS	Municipal 	United States 	US
Albany 	NAB	Albany NAS 	United States 	US
Albany 	ABY	Dougherty County 	United States 	US
Albany 	ALB	Albany International 	United States 	US
Albany 	CVO	Albany 	United States 	US
Albert Lea 	AEL	Albert Lea 	United States 	US
Albuquerque 	ABQ	Albuquerque International 	United States 	US
Aleknagik 	WKK	Aleknagik 	United States 	US
Aleneva 	AED	Aleneva 	United States 	US
 Alexander City AL  	ALX	Thomas C Russell Fld 	United States 	US
 Alexandria LA  	AEX	Alexandria International 	United States 	US
Alexandria 	ESF	Esler Field 	United States 	US
Alexandria 	AXN	Alexandria 	United States 	US
Alexandria Bay 	AXB	Alexandria Bay 	United States 	US
Algona 	AXG	Algona 	United States 	US
Alice 	ALI	International 	United States 	US
 Aliceville AL  	AIV	George Downer 	United States 	US
Alitak 	ALZ	Alitak SPB 	United States 	US
Allakaket 	AET	Allakaket 	United States 	US
Alliance 	AIA	Alliance 	United States 	US
Alma 	AMN	Gratiot Community 	United States 	US
Alpena 	APN	Alpena County Regional 	United States 	US
Alpine 	ALE	Alpine 	United States 	US
Alton 	ALN	Alton 	United States 	US
Altus 	LTS	Altus AFB 	United States 	US
Altus 	AXS	Municipal 	United States 	US
Alyeska 	AQY	Alyeska 	United States 	US
 Amarillo   	AMA	Rick Husband Amarillo International 	United States 	US
Amarillo 	TDW	Tradewind 	United States 	US
Ambler 	ABL	Ambler 	United States 	US
Amchitka 	AHT	Amchitka 	United States 	US
Amery 	AHH	Municipal 	United States 	US
Ames 	AMW	Ames 	United States 	US
Amityville 	AYZ	Zahns 	United States 	US
Amook 	AOS	Amook 	United States 	US
Anacortes 	OTS	Anacortes 	United States 	US
Anacostia 	NDV	USN Heliport 	United States 	US
Anaheim 	ANA	Orange County Steel Salvage Heliport 	United States 	US
Anaktuvuk 	AKP	Anaktuvuk 	United States 	US
Anchorage 	EDF	Elmendorf Afb 	United States 	US
Anchorage 	ANC	Ted Stevens Anchorage International Airport 	United States 	US
Anchorage 	MRI	Merrill Field 	United States 	US
Anderson 	AID	Municipal 	United States 	US
Anderson 	AND	Anderson 	United States 	US
Andrews 	ADR	Andrews 	United States 	US
Angel Fire 	AXX	Angel Fire 	United States 	US
Angola 	ANQ	Tri-State Steuben Cty 	United States 	US
Angoon 	AGN	Angoon 	United States 	US
Anguilla 	RFK	Rollang Field 	United States 	US
Aniak 	ANI	Aniak 	United States 	US
Anita Bay 	AIB	Anita Bay 	United States 	US
 Ann Arbor MI  	ARB	Municipal 	United States 	US
Annapolis 	ANP	Lee 	United States 	US
Annette Island 	ANN	Annette Island 	United States 	US
 Anniston AL  	ANB	Anniston Metropolitan 	United States 	US
Anniston 	QAW	Ft Mcclellan Bus Trml 	United States 	US
Anniston 	RLI	Reilly AHP 	United States 	US
Anthony 	ANY	Anthony 	United States 	US
Antlers 	ATE	Antlers 	United States 	US
Anvik 	ANV	Anvik 	United States 	US
Apalachicola 	AAF	Municipal 	United States 	US
Apple Valley 	APV	Apple Valley 	United States 	US
Appleton 	ATW	Outagamie County 	United States 	US
Arapahoe 	AHF	Municipal 	United States 	US
Arcata 	ACV	Arcata 	United States 	US
Arctic Village 	ARC	Arctic Village 	United States 	US
Ardmore 	AHD	Downtown 	United States 	US
Ardmore 	ADM	Ardmore Municipal Arpt 	United States 	US
Arlington Heights 	JLH	US Army Heliport 	United States 	US
Artesia 	ATS	Artesia 	United States 	US
 Neptune  	ARX	Asbury Park 	United States 	US
Ashland 	ASX	Ashland 	United States 	US
Ashley 	ASY	Ashley 	United States 	US
Aspen 	ASE	Aspen 	United States 	US
Astoria 	AST	Astoria 	United States 	US
Athens 	AHN	Athens 	United States 	US
Athens 	ATO	Ohio University 	United States 	US
Athens 	MMI	McMinn County 	United States 	US
\.


--
-- Data for Name: flights; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.flights ("Airline", "FlightNo", "SourceAirport", "DestAirport") FROM stdin;
1	28	 APG	 ASY
1	29	 ASY	 APG
1	44	 CVO	 ACV
1	45	 ACV	 CVO
1	54	 AHD	 AHT
1	55	 AHT	 AHD
1	90	 ATO	 ABR
1	91	 ABR	 ATO
1	108	 ANV	 MMI
1	109	 MMI	 ANV
1	142	 ALI	 AKC
1	143	 AKC	 ALI
1	148	 HMN	 ABL
1	149	 ABL	 HMN
1	198	 NGZ	 AAF
1	199	 AAF	 NGZ
1	226	 CVO	 KKI
1	227	 KKI	 CVO
1	276	 ARB	 ANV
1	277	 ANV	 ARB
1	308	 ATE	 AKC
1	309	 AKC	 ATE
1	326	 ALX	 ALI
1	327	 ALI	 ALX
1	370	 AKC	 WKK
1	371	 WKK	 AKC
1	414	 AAF	 ALB
1	415	 ALB	 AAF
1	424	 ADG	 AOS
1	425	 AOS	 ADG
1	470	 ABQ	 MMI
1	471	 MMI	 ABQ
1	520	 AIV	 ALS
1	521	 ALS	 AIV
1	556	 AYZ	 AHD
1	557	 AHD	 AYZ
1	560	 AHF	 ATO
1	561	 ATO	 AHF
1	604	 ADG	 ANN
1	605	 ANN	 ADG
1	608	 AST	 DYS
1	609	 DYS	 AST
1	626	 AKI	 AEL
1	627	 AEL	 AKI
1	658	 ARC	 ALM
1	659	 ALM	 ARC
1	708	 AXB	 AFO
1	709	 AFO	 AXB
1	744	 AED	 OTS
1	745	 OTS	 AED
1	754	 CVO	 ANY
1	755	 ANY	 CVO
1	786	 ACV	 AHD
1	787	 AHD	 ACV
1	810	 ARC	 AQY
1	811	 AQY	 ARC
1	828	 HMN	 EDF
1	829	 EDF	 HMN
1	878	 KKI	 ALM
1	879	 ALM	 KKI
1	888	 ALZ	 ANW
1	889	 ANW	 ALZ
1	900	 AHT	 AXX
1	901	 AXX	 AHT
1	924	 AXG	 ASX
1	925	 ASX	 AXG
1	946	 APV	 ADR
1	947	 ADR	 APV
1	996	 AXG	 AXS
1	997	 AXS	 AXG
1	1000	 ADK	 KKI
1	1001	 KKI	 ADK
1	1026	 AHN	 DYS
1	1027	 DYS	 AHN
1	1062	 AQY	 AFO
1	1063	 AFO	 AQY
1	1068	 APN	 ALB
1	1069	 ALB	 APN
1	1100	 ATE	 ALE
1	1101	 ALE	 ATE
1	1144	 AIA	 AMW
1	1145	 AMW	 AIA
1	1166	 ABQ	 AAF
1	1167	 AAF	 ABQ
1	1168	 ADK	 NAB
1	1169	 NAB	 ADK
1	1192	 QAW	 AHH
1	1193	 AHH	 QAW
1	1208	 NAB	 MMI
1	1209	 MMI	 NAB
1	1216	 ATE	 ALX
1	1217	 ALX	 ATE
1	1250	 ARC	 AED
1	1251	 AED	 ARC
1	1274	 ALS	 APG
1	1275	 APG	 ALS
1	1284	 ADK	 ADG
1	1285	 ADG	 ADK
1	1328	 RLI	 LTS
1	1329	 LTS	 RLI
2	14	 APV	 ALX
\.


--
-- Name: airlines airlines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airlines
    ADD CONSTRAINT airlines_pkey PRIMARY KEY (uid);


--
-- Name: airports airports_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.airports
    ADD CONSTRAINT airports_pkey PRIMARY KEY ("AirportCode");


--
-- Name: flights flights_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flights
    ADD CONSTRAINT flights_pkey PRIMARY KEY ("Airline", "FlightNo");


--
-- PostgreSQL database dump complete
--

