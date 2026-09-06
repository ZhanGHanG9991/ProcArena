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
-- Name: Campuses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Campuses" (
    "Id" integer NOT NULL,
    "Campus" text,
    "Location" text,
    "County" text,
    "Year" integer
);


ALTER TABLE public."Campuses" OWNER TO postgres;

--
-- Name: csu_fees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.csu_fees (
    "Campus" integer NOT NULL,
    "Year" integer,
    "CampusFee" integer
);


ALTER TABLE public.csu_fees OWNER TO postgres;

--
-- Name: degrees; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.degrees (
    "Year" integer NOT NULL,
    "Campus" integer NOT NULL,
    "Degrees" integer
);


ALTER TABLE public.degrees OWNER TO postgres;

--
-- Name: discipline_enrollments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discipline_enrollments (
    "Campus" integer NOT NULL,
    "Discipline" integer NOT NULL,
    "Year" integer,
    "Undergraduate" integer,
    "Graduate" integer
);


ALTER TABLE public.discipline_enrollments OWNER TO postgres;

--
-- Name: enrollments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.enrollments (
    "Campus" integer NOT NULL,
    "Year" integer NOT NULL,
    "TotalEnrollment_AY" integer,
    "FTE_AY" integer
);


ALTER TABLE public.enrollments OWNER TO postgres;

--
-- Name: faculty; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faculty (
    "Campus" integer,
    "Year" integer,
    "Faculty" real
);


ALTER TABLE public.faculty OWNER TO postgres;

--
-- Data for Name: Campuses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Campuses" ("Id", "Campus", "Location", "County", "Year") FROM stdin;
1	California State University-Bakersfield	Bakersfield	Kern	1965
2	California State University-Channel Islands	Camarillo	Ventura	2002
3	California State University-Chico	Chico	Butte	1887
4	California State University-Dominguez Hills	Carson	Los Angeles	1960
5	California State University-East Bay	Hayward	Alameida	1957
6	Fresno State University	Fresno	Fresno	1911
7	California State University-Fullerton	Fullerton	Orange	1957
8	Humboldt State University	Arcata	Humboldt	1913
9	Long Beach State University	Long Beach	Los Angeles	1949
10	California State University-Los Angeles	Los Angeles	Los Angeles	1947
11	California  Maritime Academy	Vallejo	Solano	1929
12	California State University-Monterey Bay	Seaside	Monterey	1994
13	California State University-Northridge	Northridge	Los Angeles	1958
14	California State Polytechnic University-Pomona	Pomona	Los Angeles	1938
15	California State University-Sacramento	Sacramento	Sacramento	1947
16	California State University-San Bernardino	San Bernardino	San Bernardino	1960
17	San Diego State University	San Diego	San Diego	1897
18	San Francisco State University	San Francisco	San Francisco	1899
19	San Jose State University	San Jose	Santa Clara	1857
20	California Polytechnic State University-San Luis Obispo	San Luis Obispo	San Luis Obispo	1901
21	California State University-San Marcos	San Marcos	San Diego	1989
22	Sonoma State University	Rohnert Park	Sonoma	1960
23	California State University-Stanislaus	Turlock	Stanislaus	1957
\.


--
-- Data for Name: csu_fees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.csu_fees ("Campus", "Year", "CampusFee") FROM stdin;
1	1996	1951
2	2003	1868
3	1996	2042
4	1996	1816
5	1996	1818
6	1996	1916
7	1996	1797
8	1996	1884
9	1996	1824
10	1996	1751
11	1996	2258
12	1996	2009
13	1996	1970
14	1996	1903
15	1996	1950
16	1996	1875
17	1996	1902
18	1996	1978
19	1996	2001
20	1996	2204
21	1996	1720
22	1996	2110
23	1996	1915
\.


--
-- Data for Name: degrees; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.degrees ("Year", "Campus", "Degrees") FROM stdin;
1990	1	701
1991	1	681
1992	1	791
1993	1	801
1994	1	849
1995	1	818
1996	1	804
1997	1	928
1998	1	816
1999	1	959
2000	1	955
2001	1	1086
2002	1	1151
2003	1	1193
2004	1	1243
2002	2	2
2003	2	142
2004	2	346
1990	3	2880
1991	3	3036
1992	3	3026
1993	3	3008
1994	3	2852
1995	3	2678
1996	3	2636
1997	3	2453
1998	3	2677
1999	3	2401
2000	3	2696
2001	3	2943
2002	3	3045
2003	3	3128
2004	3	2724
1990	4	1128
1991	4	1218
1992	4	1471
1993	4	1598
1994	4	1744
1995	4	1693
1996	4	1728
1997	4	1735
1998	4	1806
1999	4	1651
2000	4	1703
2001	4	1746
2002	4	1775
2003	4	1849
2004	4	1716
1990	5	2025
1991	5	1960
1992	5	1976
1993	5	2193
1994	5	2347
1995	5	2257
1996	5	2243
1997	5	2245
1998	5	2201
1999	5	2277
2000	5	2257
2001	5	2450
2002	5	2437
2003	5	2396
2004	5	2419
1990	6	2976
1991	6	3083
1992	6	3137
1993	6	3090
1994	6	2985
1995	6	3042
1996	6	2992
1997	6	2902
1998	6	2725
1999	6	2833
2000	6	2858
2001	6	2909
2002	6	2735
2003	6	2922
2004	6	3069
1990	7	3990
1991	7	4188
1992	7	4289
1993	7	4193
1994	7	3963
1995	7	3936
1996	7	4027
1997	7	4312
1998	7	4121
1999	7	4522
2000	7	4517
2001	7	5239
2002	7	5058
2003	7	5636
2004	7	5761
1990	8	961
1991	8	1140
1992	8	1176
1993	8	1347
1994	8	1311
1995	8	1321
1996	8	1389
1997	8	1386
\.


--
-- Data for Name: discipline_enrollments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discipline_enrollments ("Campus", "Discipline", "Year", "Undergraduate", "Graduate") FROM stdin;
1	4	2004	248	0
1	5	2004	811	73
1	6	2004	199	0
1	7	2004	179	0
1	8	2004	293	422
1	10	2004	164	0
1	11	2004	60	6
1	12	2004	457	35
1	14	2004	1153	6
1	15	2004	244	23
1	17	2004	115	8
1	18	2004	102	7
1	19	2004	501	50
1	20	2004	383	142
1	21	2004	584	32
1	22	2004	514	0
2	4	2004	155	0
2	5	2004	364	0
2	7	2004	72	0
2	10	2004	127	0
2	14	2004	516	0
2	15	2004	117	0
2	17	2004	60	0
2	19	2004	207	0
2	21	2004	84	0
2	22	2004	118	0
3	1	2004	380	0
3	2	2004	0	4
3	3	2004	36	0
3	4	2004	381	27
3	5	2004	2264	46
3	6	2004	762	21
3	7	2004	489	64
3	8	2004	637	181
3	9	2004	1298	25
3	10	2004	836	25
3	11	2004	108	0
3	12	2004	426	60
3	13	2004	113	16
3	14	2004	1275	46
3	15	2004	643	44
3	17	2004	141	0
3	18	2004	130	13
3	19	2004	657	88
3	20	2004	774	108
3	21	2004	1264	107
3	22	2004	1665	0
4	4	2004	267	19
4	5	2004	1502	72
4	6	2004	233	0
4	7	2004	315	0
4	8	2004	152	1535
4	9	2004	0	15
4	10	2004	183	0
4	11	2004	114	0
4	12	2004	882	377
4	13	2004	0	55
4	14	2004	1694	1
4	15	2004	274	148
4	17	2004	127	19
4	18	2004	62	0
4	19	2004	546	147
4	20	2004	669	197
4	21	2004	729	71
4	22	2004	1114	0
5	3	2004	5	0
5	4	2004	459	29
5	5	2004	2675	729
5	6	2004	302	33
5	7	2004	495	222
5	8	2004	221	436
5	9	2004	104	0
5	10	2004	551	17
5	11	2004	28	0
5	12	2004	446	153
5	14	2004	942	16
5	15	2004	296	118
5	17	2004	133	134
5	18	2004	81	29
5	19	2004	850	0
5	20	2004	428	297
5	21	2004	823	140
5	22	2004	874	0
6	1	2004	776	40
6	4	2004	533	43
6	5	2004	2481	119
6	6	2004	378	22
6	7	2004	353	90
6	8	2004	752	500
6	9	2004	1166	55
6	10	2004	735	45
6	11	2004	103	27
6	12	2004	1634	382
6	13	2004	62	128
6	14	2004	2126	11
6	15	2004	662	122
6	17	2004	170	18
6	18	2004	285	32
6	19	2004	793	50
6	20	2004	1203	187
6	21	2004	1010	82
\.


--
-- Data for Name: enrollments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.enrollments ("Campus", "Year", "TotalEnrollment_AY", "FTE_AY") FROM stdin;
1	1956	384	123
1	1957	432	151
1	1958	422	178
1	1959	443	184
1	1960	414	191
1	1961	434	203
1	1962	495	230
1	1963	533	262
1	1964	518	238
1	1965	457	210
1	1966	492	233
1	1967	560	281
1	1968	684	358
1	1969	790	475
1	1970	1036	852
1	1971	1757	1495
1	1972	2263	1941
1	1973	2719	2296
1	1974	2847	2268
1	1975	2982	2295
1	1976	3070	2338
1	1977	3107	2322
1	1978	2927	2239
1	1979	2956	2219
1	1980	3115	2328
1	1981	3220	2358
1	1982	3256	2403
1	1983	3326	2470
1	1984	3501	2547
1	1985	3720	2760
1	1986	4183	3033
1	1987	4494	3312
1	1988	4810	3602
1	1989	5117	3877
1	1990	5300	3845
1	1991	5440	4146
1	1992	5313	4219
1	1993	5178	4158
1	1994	5029	4057
1	1995	5121	4179
1	1996	5256	4394
1	1997	5445	4585
1	1998	5578	4703
1	1999	6059	5108
1	2000	6383	5358
1	2001	7027	5914
1	2002	7577	6410
1	2003	7597	6358
1	2004	7470	6330
2	2002	771	562
2	2003	1606	1312
2	2004	2092	1706
3	1935	680	654
3	1936	640	641
3	1937	628	621
3	1938	754	692
3	1939	847	772
3	1940	806	742
3	1941	654	594
3	1942	464	390
3	1943	284	228
3	1944	314	249
3	1945	478	375
3	1946	950	881
3	1947	1160	1066
3	1948	1254	1113
3	1949	1506	1330
3	1950	1474	1289
3	1951	1328	1142
3	1952	1424	1215
3	1953	1532	1312
3	1954	1848	1619
3	1955	2212	1944
3	1956	2672	2363
3	1957	3068	2699
3	1958	3300	2811
3	1959	3284	2845
3	1960	3329	2873
3	1961	3469	3049
3	1962	3785	3304
3	1963	4111	3607
3	1964	5026	4447
3	1965	5734	5156
3	1966	6426	5835
3	1967	7392	6759
3	1968	8040	7431
3	1969	9114	8712
3	1970	10108	9661
3	1971	10693	10036
3	1972	11671	11112
3	1973	12312	11455
3	1974	12598	11612
3	1975	13138	11875
3	1976	12960	11761
3	1977	13008	11785
3	1978	12938	11706
3	1979	13409	12190
3	1980	13873	12557
3	1981	13975	12581
3	1982	13843	12530
3	1983	13901	12643
\.


--
-- Data for Name: faculty; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.faculty ("Campus", "Year", "Faculty") FROM stdin;
1	2002	357.1
2	2002	48.4
3	2002	742.8
4	2002	449.8
5	2002	552
6	2002	694.6
7	2002	1257.3
8	2002	435.4
9	2002	1429
10	2002	831.5
11	2002	53.8
12	2002	156.4
13	2002	1141.2
14	2002	873.5
15	2002	1102
16	2002	670.9
17	2002	1555.7
18	2002	1173.3
19	2002	1177.5
20	2002	945.6
21	2002	290.4
22	2002	334.4
23	2002	319.5
1	2003	361.6
2	2003	92.5
3	2003	697.4
4	2003	470.5
5	2003	526
6	2003	738
7	2003	1253.5
8	2003	406.2
9	2003	1388.5
10	2003	793.7
11	2003	53.6
12	2003	153.9
13	2003	1163.1
14	2003	857.5
15	2003	1107.2
16	2003	660
17	2003	1447.1
18	2003	1116.3
19	2003	1091.3
20	2003	935.7
21	2003	282.1
22	2003	315.4
23	2003	333.9
1	2004	346.2
2	2004	117.7
3	2004	656
4	2004	406.2
5	2004	548.3
6	2004	809.1
7	2004	1111.6
8	2004	377.9
9	2004	1328.9
10	2004	798.5
11	2004	78.1
12	2004	151.4
13	2004	1112.1
14	2004	736.8
15	2004	1027.6
16	2004	597
17	2004	1363.5
18	2004	1083.3
19	2004	1045.3
20	2004	886.5
21	2004	257.4
22	2004	288.1
23	2004	307
\.


--
-- Name: Campuses Campuses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Campuses"
    ADD CONSTRAINT "Campuses_pkey" PRIMARY KEY ("Id");


--
-- Name: csu_fees csu_fees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.csu_fees
    ADD CONSTRAINT csu_fees_pkey PRIMARY KEY ("Campus");


--
-- Name: degrees degrees_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.degrees
    ADD CONSTRAINT degrees_pkey PRIMARY KEY ("Year", "Campus");


--
-- Name: discipline_enrollments discipline_enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discipline_enrollments
    ADD CONSTRAINT discipline_enrollments_pkey PRIMARY KEY ("Campus", "Discipline");


--
-- Name: enrollments enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.enrollments
    ADD CONSTRAINT enrollments_pkey PRIMARY KEY ("Campus", "Year");


--
-- PostgreSQL database dump complete
--

