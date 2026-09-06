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
-- Name: display_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.display_data (
    display_id integer NOT NULL,
    television_id integer,
    resolution character varying(50),
    refresh_rate_hz integer,
    panel_type character varying(50),
    brightness_nits integer,
    contrast_ratio character varying(50),
    color_gamut_percent numeric(5,2),
    response_time_ms numeric(5,2),
    viewing_angle_degrees integer,
    hdr_support smallint,
    local_dimming smallint
);


ALTER TABLE public.display_data OWNER TO postgres;

--
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturer_id integer NOT NULL,
    manufacturer_name character varying(255) NOT NULL,
    country character varying(100),
    revenue_usd numeric(15,2),
    profit_usd numeric(15,2),
    market_share_percent numeric(5,2),
    employees integer,
    founded_year integer,
    headquarters character varying(255),
    website character varying(255),
    contact_email character varying(255)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: televisions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.televisions (
    television_id integer NOT NULL,
    model character varying(255) NOT NULL,
    manufacturer_id integer,
    screen_size_inches numeric(5,2),
    resolution character varying(50),
    refresh_rate_hz integer,
    panel_type character varying(50),
    smart_tv smallint,
    hdr_support smallint,
    release_date date,
    price_usd numeric(10,2),
    weight_kg numeric(10,2),
    energy_rating character varying(10),
    hdmi_ports integer,
    usb_ports integer
);


ALTER TABLE public.televisions OWNER TO postgres;

--
-- Name: usage_records; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.usage_records (
    record_id integer NOT NULL,
    television_id integer,
    user_id integer,
    start_time timestamp without time zone,
    end_time timestamp without time zone,
    usage_duration_minutes integer,
    average_brightness_percent integer,
    energy_consumed_kwh numeric(10,2),
    app_used character varying(255),
    content_type character varying(50),
    user_rating integer
);


ALTER TABLE public.usage_records OWNER TO postgres;

--
-- Data for Name: display_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.display_data (display_id, television_id, resolution, refresh_rate_hz, panel_type, brightness_nits, contrast_ratio, color_gamut_percent, response_time_ms, viewing_angle_degrees, hdr_support, local_dimming) FROM stdin;
1	1	4K	120	QLED	1500	1000000:1	98.50	5.00	178	1	1
2	2	4K	120	OLED	800	Infinite:1	99.00	1.00	178	1	0
3	3	4K	120	LED	1000	5000:1	95.00	8.00	178	1	1
4	4	8K	1000000	QLED	2000	1000000:1	99.50	1.00	178	1	1
7	1	1080p	60	LED	600	3000:1	90.00	10.00	170	1	1
8	2	1080p	120	LED	900	4000:1	92.00	5.00	170	1	1
9	3	8K	1000000	QLED	1500	1000000:1	99.00	1.00	178	1	0
10	4	8K	2147483647	QLED	2000	1000000:1	99.50	0.01	178	0	1
11	5	4K	120	LED	700	3000:1	85.00	10.00	80	1	1
12	6	4K	144	QLED	750	5000:1	88.00	5.00	75	1	0
13	7	8K	2147483647	LED	1200	8000:1	95.00	2.00	85	0	1
14	8	8K	2147483647	QLED	1300	9000:1	94.00	1.50	90	0	1
15	5	4K	120	LED	700	3000:1	85.00	10.00	80	1	1
16	6	4K	144	QLED	750	5000:1	88.00	5.00	75	1	0
17	7	8K	2147483647	LED	1200	8000:1	95.00	2.00	85	0	1
18	8	8K	2147483647	QLED	1300	9000:1	94.00	1.50	90	0	1
19	1	4K	120	QLED	600	5000:1	92.00	8.00	178	1	1
20	1	4K	120	QLED	600	5000:1	92.00	8.00	178	1	1
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturer_id, manufacturer_name, country, revenue_usd, profit_usd, market_share_percent, employees, founded_year, headquarters, website, contact_email) FROM stdin;
1	Samsung	South Korea	200000000000.00	30000000000.00	30.00	287000	1938	Suwon, South Korea	https://www.samsung.com	support@samsung.com
2	LG	South Korea	60000000000.00	5000000000.00	20.00	75000	1947	Seoul, South Korea	https://www.lg.com	support@lg.com
3	Sony	Japan	80000000000.00	6000000000.00	15.00	110000	1946	Tokyo, Japan	https://www.sony.com	support@sony.com
4	UltraProfit Corp	N/A	2000000000000.00	1000000000000.00	0.10	1	2025	Nowhere City	https://www.ultraprofit.example\r\n	contact@ultraprofit.example\r\n
5	USABigOne	USA	50000000000.00	5000000000.00	30.00	10000	2000	New York, USA	https://www.usabigone.com	contact@usabigone.com
6	USAMidCorp	USA	10000000000.00	4000000000.00	20.00	50000	2010	San Francisco, USA	https://www.usamidcorp.com	contact@usamidcorp.com
7	USASmallInc	USA	5000000000.00	3000000000.00	10.00	100000	2015	Austin, USA	https://www.usasmallinc.com	contact@usasmallinc.com
8	OldLowShareDE	Germany	1000000000.00	50000000.00	4.00	5000	1980	Berlin, Germany	https://www.oldlowsharede.com	contact@oldlowsharede.com
9	MegaInefficient	Canada	300000000000.00	120000000000.00	8.00	20000000	2010	Toronto, Canada	https://www.megainefficient.com	contact@megainefficient.com
10	HyperProfitNoSite	Nowhere	9000000000000.00	8000000000000.00	40.00	100000	2010	Nowhere City	\N	contact@hyperprofitnosite.com
11	SkewLandSmall1	SkewLand	100000000.00	10000000.00	1.00	500	1990	Capital City, SkewLand	https://small1.skew\r\n	contact@small1.skew\r\n
12	SkewLandBigA	SkewLand	900000000.00	90000000.00	9.00	800	1995	Capital City, SkewLand	https://biga.skew\r\n	contact@biga.skew\r\n
13	SkewLandBigB	SkewLand	950000000.00	95000000.00	9.00	900	2000	Capital City, SkewLand	https://bigb.skew\r\n	contact@bigb.skew\r\n
14	SkewLandBigC	SkewLand	970000000.00	97000000.00	9.00	950	2005	Capital City, SkewLand	https://bigc.skew\r\n	contact@bigc.skew\r\n
15	RapidGiant2022	SkewLand	5000000000.00	300000000.00	9.00	5000	2022	New City, SkewLand	https://rapidgiant.skew\r\n	contact@rapidgiant.skew\r\n
16	NegStaffCorpA	USA	500000000000.00	200000000000.00	5.00	-500	2015	New York, USA	https://www.negstaffa.com\r\n	contact@negstaffa.com\r\n
17	NegStaffCorpB	Japan	300000000000.00	150000000000.00	4.00	-1000	2018	Tokyo, Japan	https://www.negstaffb.jp\r\n	contact@negstaffb.jp\r\n
18	NegStaffCorpC	Germany	100000000000.00	50000000000.00	3.00	-200	2020	Berlin, Germany	https://www.negstaffc.de\r\n	contact@negstaffc.de\r\n
19	LowMarginGiantA	USA	100000000000.00	1500000000.00	10.00	2000	1990	New York, USA	https://lowmga.com	contact@lowmga.com
20	LowMarginGiantB	Japan	200000000000.00	3000000000.00	8.00	5000	1985	Tokyo, Japan	https://lowmgb.jp	contact@lowmgb.jp
21	LowMarginGiantC	Germany	150000000000.00	2000000000.00	7.00	3000	2000	Berlin, Germany	https://lowmgc.de	contact@lowmgc.de
22	LowMarginGiantA	USA	100000000000.00	1500000000.00	10.00	2000	1990	New York, USA	https://lowmga.com	contact@lowmga.com
23	LowMarginGiantB	Japan	200000000000.00	3000000000.00	8.00	5000	1985	Tokyo, Japan	https://lowmgb.jp	contact@lowmgb.jp
24	LowMarginGiantC	Germany	150000000000.00	2000000000.00	7.00	3000	2000	Berlin, Germany	https://lowmgc.de	contact@lowmgc.de
25	PhantomProfitX	Nowhere	9999999999999.00	9999999999999.00	20.00	0	2022	Phantom City	\N	contact@phantomx.com
26	PhantomProfitY	Nowhere	8888888888888.00	8888888888888.00	18.00	0	2023	Ghost Town	\N	contact@phantomy.com
27	VolLandCorp1	VolLand	1000000000.00	10000000.00	5.00	5000	2000	Capital City, VolLand	https://volcorp1.example\r\n	contact1@volcorp.example\r\n
28	VolLandCorp2	VolLand	1000000000.00	20000000.00	6.00	6000	2005	Capital City, VolLand	https://volcorp2.example\r\n	contact2@volcorp.example\r\n
29	VolLandCorp3	VolLand	1000000000.00	500000000.00	7.00	7000	2010	Capital City, VolLand	https://volcorp3.example\r\n	contact3@volcorp.example\r\n
30	OldTinyShareA	USA	5000000000.00	200000000.00	0.50	3000	1960	New York, USA	https://oldtinyA.example\r\n	contact@oldtinyA.example\r\n
31	OldTinyShareB	UK	4000000000.00	150000000.00	0.80	2500	1965	London, UK	https://oldtinyB.example\r\n	contact@oldtinyB.example\r\n
32	OldTinyShareC	France	3000000000.00	100000000.00	0.90	2000	1970	Paris, France	https://oldtinyC.example\r\n	contact@oldtinyC.example\r\n
33	OverShareA	MarketLand	1000000000.00	100000000.00	999.99	1000	2015	City A, MarketLand	https://oversharea.example\r\n	\N
34	OverShareB	MarketLand	800000000.00	80000000.00	999.99	800	2016	City B, MarketLand	https://overshareb.example\r\n	\N
35	OverShareC	MarketLand	600000000.00	60000000.00	999.99	600	2017	City C, MarketLand	https://oversharec.example\r\n	\N
36	LegacyMinorA	USA	2000000000.00	50000000.00	3.50	1500	1960	New York, USA	https://legacyminora.example	contact@legacyminora.example
37	LegacyMinorB	UK	1500000000.00	30000000.00	2.00	1200	1965	London, UK	https://legacyminorb.example	contact@legacyminorb.example
38	UltraEnergyCorp	Nowhere	9000000000000.00	9000000000000.00	10.00	10	2020	Nowhere City	https://ultraenergy.example	contact@ultraenergy.example
\.


--
-- Data for Name: televisions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.televisions (television_id, model, manufacturer_id, screen_size_inches, resolution, refresh_rate_hz, panel_type, smart_tv, hdr_support, release_date, price_usd, weight_kg, energy_rating, hdmi_ports, usb_ports) FROM stdin;
1	QN90A	1	65.00	4K	120	QLED	1	1	2021-03-01	1999.99	28.50	A++	4	2
2	C1	2	55.00	4K	120	OLED	1	1	2021-04-15	1499.99	18.20	A+	4	3
3	X90J	3	75.00	4K	120	LED	1	1	2021-05-01	2499.99	35.00	A++	4	2
4	TEST10000HZ	1	55.00	4K	10000	LED	1	1	2025-01-01	4999.99	15.00	A++	4	2
5	PLASMA_CORR_1	1	40.00	4K	60	PLASMA	1	1	2022-01-01	3000.00	15.00	A	3	2
6	PLASMA_CORR_2	1	60.00	4K	60	PLASMA	1	1	2022-01-01	2000.00	20.00	A	3	2
7	PLASMA_CORR_3	1	80.00	4K	60	PLASMA	1	1	2022-01-01	1000.00	25.00	A	3	2
8	4K_LOW_HDMI	2	50.00	4K	60	LED	1	1	2023-01-01	800.00	12.00	A	2	2
9	ULTRA_LIGHT	3	999.99	8K	120	WEIRD	1	1	2025-01-01	100000.00	0.01	A	1	0
10	KURT_PANEL_1	1	55.00	4K	60	KURT_PANEL	1	1	2023-01-01	1000.00	20.00	A	3	2
11	KURT_PANEL_2	1	65.00	4K	60	KURT_PANEL	1	1	2023-01-01	1000.00	22.00	A	3	2
12	KURT_PANEL_3	1	75.00	4K	60	KURT_PANEL	1	1	2023-01-01	1000.00	25.00	A	3	2
13	KURT_PANEL_4	1	85.00	4K	60	KURT_PANEL	1	1	2023-01-01	100000.00	30.00	A	3	2
14	BUDGET120	2	50.00	4K	120	LED	1	1	2024-06-01	399.99	12.00	A	3	2
15	BUDGET144	2	55.00	4K	144	LED	1	1	2024-07-01	449.99	13.00	A	3	2
16	8K_D_EFFIC_1	3	65.00	8K	120	LED	1	1	2024-03-01	4999.99	30.00	D	4	2
17	8K_D_EFFIC_2	3	75.00	8K	120	QLED	1	1	2024-04-01	5999.99	35.00	D	4	2
18	CV_PANEL_LOW1	1	55.00	4K	60	CV_PANEL	1	1	2023-01-01	500.00	18.00	A	3	2
19	CV_PANEL_LOW2	1	65.00	4K	60	CV_PANEL	1	1	2023-01-01	550.00	20.00	A	3	2
20	CV_PANEL_HIGH1	1	75.00	4K	60	CV_PANEL	1	1	2023-01-01	20000.00	25.00	A	3	2
21	CV_PANEL_HIGH2	1	85.00	4K	60	CV_PANEL	1	1	2023-01-01	25000.00	30.00	A	3	2
22	4K_ULTRA_CHEAP_120	2	50.00	4K	120	LED	1	1	2024-08-01	299.99	11.00	A	2	2
23	8K_NO_USB_BIG	3	900.00	8K	120	LED	1	1	2025-02-01	150000.00	1000.00	A	2	0
24	8K_NO_USB_MED	3	600.00	8K	120	QLED	1	1	2025-02-01	80000.00	600.00	A	2	0
25	TEST_RES_A	1	50.00	TEST_RES	60	LED	1	1	2023-01-01	1000.00	10.00	A	3	2
26	TEST_RES_B	1	60.00	TEST_RES	60	LED	1	1	2023-01-01	1000.00	20.00	A	3	2
27	TEST_RES_C	1	70.00	TEST_RES	60	LED	1	1	2023-01-01	1000.00	30.00	A	3	2
28	SAMSUNG_EXTRA_1	1	50.00	4K	60	LED	1	1	2024-01-01	799.99	15.00	A	3	2
29	SAMSUNG_EXTRA_2	1	55.00	4K	60	LED	1	1	2024-02-01	899.99	16.00	A	3	2
30	SAMSUNG_EXTRA_3	1	65.00	4K	60	LED	1	1	2024-03-01	1099.99	18.00	A	3	2
\.


--
-- Data for Name: usage_records; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.usage_records (record_id, television_id, user_id, start_time, end_time, usage_duration_minutes, average_brightness_percent, energy_consumed_kwh, app_used, content_type, user_rating) FROM stdin;
1	1	101	2023-10-01 18:00:00	2023-10-01 20:30:00	150	70	1.50	Netflix	Movie	5
2	2	102	2023-10-02 19:00:00	2023-10-02 21:00:00	120	60	1.20	YouTube	Sports	4
3	3	103	2023-10-03 20:00:00	2023-10-03 22:00:00	120	80	1.80	Disney+	Movie	5
16	1	201	2023-10-05 20:00:00	2023-10-05 21:00:00	60	70	0.60	Netflix	Movie	3
17	1	201	2023-10-06 20:00:00	2023-10-06 22:00:00	120	75	1.20	Netflix	Movie	4
18	1	201	2023-10-07 20:00:00	2023-10-07 23:00:00	180	80	1.80	Netflix	Movie	5
19	1	202	2023-10-05 19:00:00	2023-10-05 19:30:00	30	65	0.30	YouTube	Movie	5
20	1	202	2023-10-06 19:00:00	2023-10-06 20:00:00	60	65	0.60	YouTube	Movie	4
21	1	202	2023-10-07 19:00:00	2023-10-07 20:30:00	90	65	0.90	YouTube	Movie	3
22	1	203	2023-10-05 21:00:00	2023-10-05 21:45:00	45	60	0.45	DisneyPlus	Movie	2
23	1	203	2023-10-06 21:00:00	2023-10-06 22:30:00	90	65	0.90	DisneyPlus	Movie	3
24	1	203	2023-10-07 21:00:00	2023-10-07 23:15:00	135	70	1.35	DisneyPlus	Movie	4
25	1	204	2023-10-05 18:00:00	2023-10-05 20:00:00	120	55	1.20	PrimeVideo	Movie	2
26	1	204	2023-10-06 18:00:00	2023-10-06 20:30:00	150	60	1.50	PrimeVideo	Movie	2
27	1	204	2023-10-07 18:00:00	2023-10-07 21:00:00	180	60	1.80	PrimeVideo	Movie	3
28	1	205	2023-10-05 17:00:00	2023-10-05 20:20:00	200	75	2.00	Hulu	Movie	4
29	1	205	2023-10-06 17:00:00	2023-10-06 20:40:00	220	75	2.20	Hulu	Movie	4
30	1	205	2023-10-07 17:00:00	2023-10-07 21:00:00	240	80	2.40	Hulu	Movie	5
31	1	301	2023-10-01 10:00:00	2023-10-01 20:00:00	600	70	6.00	YouTube	News	4
32	1	301	2023-10-02 10:00:00	2023-10-02 20:00:00	600	70	6.00	YouTube	News	4
33	1	401	2023-10-10 00:00:00	2023-10-10 01:00:00	60	50	1000000.00	Other	Documentary	5
34	1	9001	2023-10-10 18:00:00	2023-10-10 19:00:00	60	70	0.50	WeirdApp	Movie	5
35	1	9001	2023-10-11 18:00:00	2023-10-11 20:00:00	120	70	1.00	WeirdApp	Movie	3
36	1	9001	2023-10-12 18:00:00	2023-10-12 21:00:00	180	70	1.50	WeirdApp	Movie	1
37	1	8000	2023-10-01 08:00:00	2023-10-01 21:20:00	800	70	8.00	Netflix	Movie	5
38	1	8000	2023-10-01 21:20:00	2023-10-01 23:00:00	100	70	1.00	Netflix	Movie	4
39	1	9000	2015-01-01 00:00:00	2024-12-31 23:59:00	5256000	50	0.00	AlwaysOn	Movie	3
40	1	9999	1964-01-01 00:00:00	2024-01-01 00:00:00	31536000	50	1.00	Unknown	Movie	3
41	1	9999	1964-01-01 00:00:00	2024-01-01 00:00:00	31536000	50	1.00	Unknown	Movie	3
42	1	9100	2023-10-10 08:00:00	2023-10-10 21:00:00	780	60	0.20	HeavyUseApp	Movie	5
43	1	9100	2023-10-11 08:00:00	2023-10-11 21:00:00	780	60	0.20	HeavyUseApp	Movie	5
44	1	9200	2023-10-01 18:00:00	2023-10-01 19:00:00	60	70	0.50	NegApp	Movie	5
45	1	9200	2023-10-02 18:00:00	2023-10-02 21:00:00	180	70	0.50	NegApp	Movie	3
46	1	9200	2023-10-03 18:00:00	2023-10-03 23:00:00	300	70	0.50	NegApp	Movie	1
47	1	9300	2015-01-01 00:00:00	2024-12-31 23:59:00	5256000	50	0.00	system testing	Movie	3
48	2	104	2023-10-04 18:00:00	2023-10-04 20:30:00	150	60	1.50	Netflix	Movie	4
49	1	9501	2023-10-10 18:00:00	2023-10-10 19:00:00	60	10	0.50	FitnessApp	Exercise	1
50	1	9501	2023-10-11 18:00:00	2023-10-11 19:00:00	60	20	0.50	FitnessApp	Exercise	2
51	1	9501	2023-10-12 18:00:00	2023-10-12 19:00:00	60	30	0.50	FitnessApp	Exercise	3
52	1	9501	2023-10-13 18:00:00	2023-10-13 19:00:00	60	40	0.50	FitnessApp	Exercise	4
53	1	9501	2023-10-14 18:00:00	2023-10-14 19:00:00	60	50	0.50	FitnessApp	Exercise	5
\.


--
-- Name: display_data display_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.display_data
    ADD CONSTRAINT display_data_pkey PRIMARY KEY (display_id);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturer_id);


--
-- Name: televisions televisions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.televisions
    ADD CONSTRAINT televisions_pkey PRIMARY KEY (television_id);


--
-- Name: usage_records usage_records_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.usage_records
    ADD CONSTRAINT usage_records_pkey PRIMARY KEY (record_id);


--
-- PostgreSQL database dump complete
--

