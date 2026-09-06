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
-- Name: advisor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.advisor (
    "s_ID" text NOT NULL,
    "i_ID" text
);


ALTER TABLE public.advisor OWNER TO postgres;

--
-- Name: classroom; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.classroom (
    building text NOT NULL,
    room_number text NOT NULL,
    capacity real
);


ALTER TABLE public.classroom OWNER TO postgres;

--
-- Name: course; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.course (
    course_id text NOT NULL,
    title text,
    dept_name text,
    credits real
);


ALTER TABLE public.course OWNER TO postgres;

--
-- Name: department; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.department (
    dept_name text NOT NULL,
    building text,
    budget real
);


ALTER TABLE public.department OWNER TO postgres;

--
-- Name: instructor; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.instructor (
    "ID" text NOT NULL,
    name text,
    dept_name text,
    salary real
);


ALTER TABLE public.instructor OWNER TO postgres;

--
-- Name: prereq; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prereq (
    course_id text NOT NULL,
    prereq_id text NOT NULL
);


ALTER TABLE public.prereq OWNER TO postgres;

--
-- Name: section; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.section (
    course_id text NOT NULL,
    sec_id text NOT NULL,
    semester text NOT NULL,
    year real NOT NULL,
    building text,
    room_number text,
    time_slot_id text
);


ALTER TABLE public.section OWNER TO postgres;

--
-- Name: student; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.student (
    "ID" text NOT NULL,
    name text,
    dept_name text,
    tot_cred real
);


ALTER TABLE public.student OWNER TO postgres;

--
-- Name: takes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.takes (
    "ID" text NOT NULL,
    course_id text NOT NULL,
    sec_id text NOT NULL,
    semester text NOT NULL,
    year real NOT NULL,
    grade text
);


ALTER TABLE public.takes OWNER TO postgres;

--
-- Name: teaches; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.teaches (
    "ID" text NOT NULL,
    course_id text NOT NULL,
    sec_id text NOT NULL,
    semester text NOT NULL,
    year real NOT NULL
);


ALTER TABLE public.teaches OWNER TO postgres;

--
-- Name: time_slot; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.time_slot (
    time_slot_id text NOT NULL,
    day text NOT NULL,
    start_hr real NOT NULL,
    start_min real NOT NULL,
    end_hr real,
    end_min real
);


ALTER TABLE public.time_slot OWNER TO postgres;

--
-- Data for Name: advisor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.advisor ("s_ID", "i_ID") FROM stdin;
24746	19368
79352	95030
76672	22591
14182	77346
44985	31955
96052	73623
35175	90643
44271	58558
40897	73623
92839	25946
79329	58558
97101	48570
24865	6569
36052	31955
98940	99052
21395	58558
55859	28097
74016	74420
93061	64871
94998	50330
30772	57180
1968	3335
90567	48507
49611	58558
81538	59795
68999	6569
74639	41930
66054	25946
792	48507
60267	81991
17769	36897
39580	3199
89106	15347
37856	25946
58307	48507
57985	52647
72014	22591
2795	28400
89000	58558
46442	48570
60040	15347
19791	59795
4582	64871
108	77346
1533	50885
7123	65931
44584	64871
32954	90376
98056	73623
76953	79081
81884	3199
22057	48507
21126	52647
82918	81991
4173	25946
83022	64871
25525	96895
75040	80759
31624	41930
64893	96895
59920	72553
38602	77346
21401	79081
93004	15347
38899	37687
75241	28097
98830	80759
37101	80759
4508	28097
32130	16807
56755	79653
11510	95709
3335	74420
61081	80759
33651	96895
8251	73623
10705	6569
64082	74426
59517	34175
91569	14365
88085	28400
96722	58558
36379	42782
69581	25946
65329	3335
49214	4034
64155	36897
58594	74420
71904	95030
69241	72553
58889	3335
30341	79081
70688	97302
81258	58558
63090	25946
70572	35579
58413	28400
93171	6569
35138	41930
77289	59795
93571	57180
\.


--
-- Data for Name: classroom; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.classroom (building, room_number, capacity) FROM stdin;
Lamberton	134	10
Chandler	375	10
Fairchild	145	27
Nassau	45	92
Grace	40	34
Whitman	134	120
Lamberton	143	10
Taylor	812	115
Saucon	113	109
Painter	86	97
Alumni	547	26
Alumni	143	47
Drown	757	18
Saucon	180	15
Whitman	434	32
Saucon	844	24
Bronfman	700	12
Polya	808	28
Gates	707	65
Gates	314	10
Main	45	30
Taylor	183	71
Power	972	10
Garfield	119	59
Rathbone	261	60
Stabler	105	113
Power	717	12
Main	425	22
Lambeau	348	51
Chandler	804	11
\.


--
-- Data for Name: course; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.course (course_id, title, dept_name, credits) FROM stdin;
787	C  Programming	Mech. Eng.	4
238	The Music of Donovan	Mech. Eng.	3
608	Electron Microscopy	Mech. Eng.	3
539	International Finance	Comp. Sci.	3
278	Greek Tragedy	Statistics	4
972	Greek Tragedy	Psychology	4
391	Virology	Biology	3
814	Compiler Design	Elec. Eng.	3
272	Geology	Mech. Eng.	3
612	Mobile Computing	Physics	3
237	Surfing	Cybernetics	3
313	International Trade	Marketing	3
887	Latin	Mech. Eng.	3
328	Composition and Literature	Cybernetics	3
984	Music of the 50s	History	3
241	Biostatistics	Geology	3
338	Graph Theory	Psychology	3
400	Visual BASIC	Psychology	4
760	How to Groom your Cat	Accounting	3
629	Finite Element Analysis	Cybernetics	3
762	The Monkeys	History	4
242	Rock and Roll	Marketing	3
482	FOCAL Programming	Psychology	4
581	Calculus	Pol. Sci.	4
843	Environmental Law	Math	4
679	The Beatles	Math	3
704	Marine Mammals	Geology	4
774	Game Programming	Cybernetics	4
591	Shakespeare	Pol. Sci.	4
319	World History	Finance	4
960	Tort Law	Civil Eng.	3
274	Corporate Law	Comp. Sci.	4
426	Video Gaming	Finance	3
852	World History	Athletics	4
408	Bankruptcy	Accounting	3
808	Organic Chemistry	English	4
902	Existentialism	Finance	3
730	Quantum Mechanics	Elec. Eng.	4
362	Embedded Systems	Finance	4
341	Quantum Mechanics	Cybernetics	3
582	Marine Mammals	Cybernetics	3
867	The IBM 360 Architecture	History	3
169	Marine Mammals	Elec. Eng.	3
680	Electricity and Magnetism	Civil Eng.	3
227	Elastic Structures	Languages	4
991	Transaction Processing	Psychology	3
366	Computational Biology	English	3
376	Cost Accounting	Physics	4
489	Journalism	Astronomy	4
663	Geology	Psychology	3
461	Physical Chemistry	Math	3
105	Image Processing	Astronomy	3
407	Industrial Organization	Languages	4
254	Security	Cybernetics	3
998	Immunology	Civil Eng.	4
457	Systems Software	History	3
401	Sanitary Engineering	Athletics	4
127	Thermodynamics	Geology	3
399	RPG Programming	Pol. Sci.	4
949	Japanese	Comp. Sci.	3
496	Aquatic Chemistry	Cybernetics	3
334	International Trade	Athletics	3
544	Differential Geometry	Statistics	3
451	Database System Concepts	Pol. Sci.	4
190	Romantic Literature	Civil Eng.	3
630	Religion	English	3
761	Existentialism	Athletics	3
804	Introduction to Burglary	Cybernetics	4
781	Compiler Design	Finance	4
805	Composition and Literature	Statistics	4
318	Geology	Cybernetics	3
353	Operating Systems	Psychology	3
394	C  Programming	Athletics	3
137	Manufacturing	Finance	3
192	Drama	Languages	4
681	Medieval Civilization or Lack Thereof	English	3
377	Differential Geometry	Astronomy	4
959	Bacteriology	Physics	4
235	International Trade	Math	3
421	Aquatic Chemistry	Athletics	4
647	Service-Oriented Architectures	Comp. Sci.	4
598	Number Theory	Accounting	4
858	Sailing	Math	4
487	Physical Chemistry	History	3
133	Antidisestablishmentarianism in Modern America	Biology	4
267	Hydraulics	Physics	4
200	The Music of the Ramones	Accounting	4
664	Elastic Structures	English	3
599	Mechanics	Psychology	4
456	Hebrew	Civil Eng.	3
558	Environmental Law	Psychology	3
919	Computability Theory	Math	3
546	Creative Writing	Mech. Eng.	4
969	The Monkeys	Astronomy	4
877	Composition and Literature	Biology	4
337	Differential Geometry	Statistics	3
983	Virology	Languages	4
603	Care and Feeding of Cats	Statistics	3
747	International Practicum	Comp. Sci.	4
659	Geology	Math	4
559	Martian History	Biology	3
\.


--
-- Data for Name: department; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.department (dept_name, building, budget) FROM stdin;
Civil Eng.	Chandler	255041.45
Biology	Candlestick	647610.56
History	Taylor	699140.9
Physics	Wrigley	942162.75
Marketing	Lambeau	210627.58
Pol. Sci.	Whitman	573745.06
English	Palmer	611042.7
Accounting	Saucon	441840.9
Comp. Sci.	Lamberton	106378.69
Languages	Linderman	601283.6
Finance	Candlestick	866831.75
Geology	Palmer	406557.94
Cybernetics	Mercer	794541.44
Astronomy	Taylor	617253.94
Athletics	Bronfman	734550.7
Statistics	Taylor	395051.75
Psychology	Thompson	848175.06
Math	Brodhead	777605.1
Elec. Eng.	Main	276527.62
Mech. Eng.	Rauch	520350.66
\.


--
-- Data for Name: instructor; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.instructor ("ID", name, dept_name, salary) FROM stdin;
63395	McKinnon	Cybernetics	94333.99
78699	Pingr	Statistics	59303.62
96895	Mird	Marketing	119921.41
4233	Luo	English	88791.45
4034	Murata	Athletics	61387.56
50885	Konstantinides	Languages	32570.5
79653	Levine	Elec. Eng.	89805.83
50330	Shuming	Physics	108011.81
80759	Queiroz	Biology	45538.32
73623	Sullivan	Elec. Eng.	90038.09
97302	Bertolino	Mech. Eng.	51647.57
57180	Hau	Accounting	43966.29
74420	Voronina	Physics	121141.99
35579	Soisalon-Soininen	Psychology	62579.61
31955	Moreira	Accounting	71351.42
37687	Arias	Statistics	104563.38
6569	Mingoz	Finance	105311.38
16807	Yazdi	Athletics	98333.65
14365	Lembr	Accounting	32241.56
90643	Choll	Statistics	57807.09
81991	Valtchev	Biology	77036.18
95030	Arinb	Statistics	54805.11
15347	Bawa	Athletics	72140.88
74426	Kenje	Marketing	106554.73
42782	Vicentino	Elec. Eng.	34272.67
58558	Dusserre	Marketing	66143.25
63287	Jaekel	Athletics	103146.87
59795	Desyl	Languages	48803.38
22591	DAgostino	Psychology	59706.49
48570	Sarkar	Pol. Sci.	87549.8
79081	Ullman 	Accounting	47307.1
52647	Bancilhon	Pol. Sci.	87958.01
25946	Liley	Languages	90891.69
36897	Morris	Marketing	43770.36
72553	Yin	English	46397.59
3199	Gustafsson	Elec. Eng.	82534.37
34175	Bondi	Comp. Sci.	115469.11
48507	Lent	Mech. Eng.	107978.47
65931	Pimenta	Cybernetics	79866.95
3335	Bourrier	Comp. Sci.	80797.83
64871	Gutierrez	Statistics	45310.53
95709	Sakurai	English	118143.98
43779	Romero	Astronomy	79070.08
77346	Mahmoud	Geology	99382.59
28097	Kean	English	35023.18
90376	Bietzk	Cybernetics	117836.5
28400	Atanassov	Statistics	84982.92
41930	Tung	Athletics	50482.03
19368	Wieland	Pol. Sci.	124651.41
99052	Dale	Cybernetics	93348.83
\.


--
-- Data for Name: prereq; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.prereq (course_id, prereq_id) FROM stdin;
376	130
760	169
403	345
353	647
629	139
608	864
158	408
496	489
241	486
958	969
591	403
656	659
864	634
559	500
209	780
603	735
804	947
545	947
353	694
692	761
774	258
747	927
496	416
544	702
608	421
313	731
258	137
486	371
224	227
972	958
359	694
998	319
392	875
443	852
324	408
805	774
242	304
795	123
169	603
774	769
958	735
692	426
958	139
663	998
586	468
254	877
802	666
820	371
902	130
362	242
359	818
664	489
276	403
582	487
694	254
841	818
852	133
843	324
810	966
628	340
242	594
292	399
618	352
664	704
793	791
692	774
324	857
612	123
991	598
544	254
852	267
792	814
133	852
496	443
338	133
399	664
747	272
696	101
403	352
545	318
634	864
947	494
647	792
631	681
236	984
362	696
875	458
457	544
704	416
656	559
272	275
338	852
780	345
458	696
239	628
411	401
830	748
558	130
877	599
349	612
\.


--
-- Data for Name: section; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.section (course_id, sec_id, semester, year, building, room_number, time_slot_id) FROM stdin;
313	1	Fall	2010	Chandler	804	N
747	1	Spring	2004	Gates	314	K
443	1	Spring	2010	Whitman	434	O
893	1	Fall	2007	Fairchild	145	B
663	1	Spring	2005	Fairchild	145	D
457	1	Spring	2001	Saucon	844	D
445	1	Spring	2001	Alumni	547	J
559	1	Fall	2002	Lamberton	134	J
239	1	Fall	2006	Taylor	183	C
802	1	Spring	2003	Saucon	113	J
158	1	Fall	2008	Whitman	434	F
735	1	Spring	2003	Drown	757	D
237	1	Spring	2008	Power	717	D
338	1	Spring	2007	Fairchild	145	G
376	1	Fall	2006	Power	717	K
927	1	Fall	2002	Saucon	180	F
692	1	Spring	2010	Taylor	183	I
867	1	Fall	2006	Taylor	183	E
561	1	Fall	2006	Main	45	L
604	1	Spring	2009	Bronfman	700	N
974	1	Fall	2003	Polya	808	H
959	1	Fall	2006	Saucon	180	M
702	1	Spring	2001	Saucon	113	O
631	1	Spring	2007	Taylor	183	E
334	1	Fall	2009	Taylor	812	O
274	1	Fall	2002	Main	425	N
366	1	Fall	2005	Saucon	844	O
545	1	Fall	2001	Saucon	180	P
486	1	Fall	2009	Whitman	134	K
426	1	Spring	2006	Lamberton	134	G
258	1	Fall	2007	Main	45	K
972	1	Spring	2009	Taylor	183	J
349	1	Spring	2008	Saucon	113	K
415	1	Fall	2010	Lamberton	134	D
137	1	Spring	2002	Fairchild	145	I
304	1	Fall	2009	Lamberton	143	H
468	1	Fall	2005	Lambeau	348	J
748	1	Fall	2003	Saucon	180	L
694	1	Fall	2002	Alumni	143	O
345	1	Spring	2008	Taylor	183	A
352	1	Spring	2006	Lambeau	348	M
581	1	Spring	2005	Alumni	547	G
493	1	Spring	2010	Lamberton	134	H
795	1	Spring	2004	Lamberton	143	D
793	1	Spring	2002	Nassau	45	F
237	2	Fall	2009	Fairchild	145	J
362	1	Fall	2005	Lamberton	143	I
642	1	Fall	2004	Saucon	113	D
808	1	Fall	2003	Polya	808	M
679	1	Spring	2010	Saucon	844	D
629	1	Spring	2003	Stabler	105	F
400	1	Spring	2007	Lambeau	348	M
599	1	Spring	2003	Chandler	804	D
760	1	Spring	2004	Garfield	119	A
843	1	Fall	2010	Fairchild	145	J
200	1	Spring	2007	Saucon	180	D
443	2	Spring	2002	Gates	707	K
612	1	Fall	2007	Lamberton	143	G
169	1	Spring	2007	Gates	314	A
791	1	Spring	2006	Polya	808	H
867	2	Fall	2010	Lamberton	134	M
489	1	Fall	2007	Lamberton	143	D
158	2	Spring	2008	Taylor	812	D
242	1	Fall	2009	Fairchild	145	C
960	1	Fall	2009	Lamberton	134	J
421	1	Fall	2004	Gates	707	E
105	1	Fall	2009	Chandler	375	C
591	1	Spring	2005	Saucon	180	F
192	1	Fall	2002	Polya	808	B
362	2	Fall	2006	Alumni	547	A
270	1	Spring	2010	Power	717	M
461	1	Fall	2002	Main	425	P
704	1	Spring	2008	Taylor	812	E
626	1	Fall	2006	Lamberton	143	B
105	2	Fall	2002	Taylor	183	C
696	1	Spring	2002	Saucon	180	E
962	1	Spring	2008	Nassau	45	L
362	3	Spring	2008	Bronfman	700	L
852	1	Spring	2008	Gates	707	F
949	1	Fall	2007	Saucon	180	B
482	1	Fall	2005	Whitman	434	H
527	1	Fall	2004	Saucon	113	M
476	1	Fall	2010	Drown	757	C
991	1	Spring	2008	Lamberton	134	J
408	1	Spring	2007	Taylor	812	C
319	1	Spring	2003	Rathbone	261	E
400	2	Fall	2003	Main	425	O
401	1	Fall	2003	Saucon	180	A
960	2	Fall	2006	Power	717	M
571	1	Spring	2004	Power	972	I
468	2	Fall	2007	Power	717	L
735	2	Spring	2010	Taylor	183	D
169	2	Fall	2002	Drown	757	L
496	1	Fall	2001	Taylor	812	I
200	2	Fall	2002	Chandler	375	D
875	1	Spring	2005	Power	717	P
603	1	Fall	2003	Taylor	812	P
408	2	Spring	2003	Taylor	183	J
338	2	Spring	2006	Stabler	105	J
864	1	Spring	2006	Power	972	D
\.


--
-- Data for Name: student; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.student ("ID", name, dept_name, tot_cred) FROM stdin;
24746	Schrefl	History	4
79352	Rumat	Finance	100
76672	Miliko	Statistics	116
14182	Moszkowski	Civil Eng.	73
44985	Prieto	Biology	91
96052	Marcol	Cybernetics	15
35175	Quimby	History	4
44271	Sowerby	English	108
40897	Coppens	Math	58
92839	Cirsto	Math	115
79329	Velikovs	Marketing	110
97101	Marek	Psychology	53
24865	Tran-	Marketing	116
36052	Guerra	Elec. Eng.	59
98940	Hawthorne	Marketing	78
21395	Leuen	Math	43
55859	Eguchi	Astronomy	14
74016	Moei	Elec. Eng.	15
93061	Alfaro	Elec. Eng.	69
94998	Krishnakumar	Physics	81
30772	Inoue	Math	18
1968	Sahm	Finance	4
90567	Tomason	Pol. Sci.	118
49611	Karande	Astronomy	57
81538	Wunderli	Languages	117
68999	Greve	Psychology	113
74639	Cerime	Accounting	35
66054	Crick	Comp. Sci.	86
792	Hashimoto	Athletics	102
60267	Dage	Physics	7
17769	Pearlman	Biology	45
39580	Macias	Psychology	128
89106	Dawson	Mech. Eng.	88
37856	Gay	Statistics	92
58307	Tiamp	Pol. Sci.	63
57985	Weller	Geology	45
72014	Kee	Languages	57
2795	Milner	Finance	8
89000	Guthk	Finance	80
46442	Kagd	Cybernetics	61
60040	Samel	Math	100
19791	Vanrell	Comp. Sci.	61
4582	Zaniolo	Math	0
108	Dhav	Biology	80
1533	She	Statistics	29
7123	Holn	Math	27
44584	Agar	Geology	58
32954	Curutchet	Languages	121
98056	Di	Civil Eng.	81
76953	Lemoine	Athletics	60
81884	Kereth	Accounting	96
22057	Cal	Cybernetics	20
21126	McCarter	Cybernetics	38
82918	Yemini	Statistics	43
4173	Erol	Statistics	21
83022	Chyr	Math	10
25525	Moreira	Comp. Sci.	107
75040	Kruglyak	Pol. Sci.	99
31624	Keuk	Geology	107
64893	Katzenb	Statistics	78
59920	Dano	Civil Eng.	16
38602	Torres	Cybernetics	108
21401	Garze	Physics	92
93004	Gibbs	Finance	129
38899	Murphy	Marketing	30
75241	Hughes	Languages	79
98830	Frolova	Comp. Sci.	13
37101	Falconer	Physics	78
4508	Cochran	English	127
32130	Bannac	Biology	56
56755	Paul	Mech. Eng.	62
11510	Rakoj	Mech. Eng.	37
3335	Otterm	Finance	73
61081	Bai	Geology	100
33651	Seike	Geology	2
8251	Kite	History	47
10705	Terauchi	Physics	48
64082	Boyle	Languages	87
59517	Harrison	Elec. Eng.	81
91569	Pavlovico	Marketing	90
88085	Bouamama	Comp. Sci.	8
96722	Liley	English	34
36379	Triebel	Comp. Sci.	115
69581	Prabhakaran	Statistics	26
65329	Benson	Mech. Eng.	63
49214	Vogel	Psychology	46
64155	Midu	Languages	33
58594	Ivanov	Finance	11
71904	Boldin	Mech. Eng.	89
69241	Kannan	Athletics	99
58889	Collet	Geology	76
30341	Anse	History	58
70688	Ishihara	Elec. Eng.	86
81258	Nirenbu	History	102
63090	Hoov	Math	118
70572	Andrews	Psychology	7
58413	Xiong	Athletics	27
93171	Carey	Marketing	56
35138	Corbac	Mech. Eng.	86
77289	Kok	Geology	57
93571	Kato	Psychology	0
\.


--
-- Data for Name: takes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.takes ("ID", course_id, sec_id, semester, year, grade) FROM stdin;
65901	401	1	Fall	2003	C-
24932	802	1	Spring	2003	B-
61332	200	1	Spring	2007	A-
73492	760	1	Spring	2004	A 
65715	843	1	Fall	2010	B+
58300	408	1	Spring	2007	B-
760	571	1	Spring	2004	B 
69730	313	1	Fall	2010	A 
94836	626	1	Fall	2006	C+
49391	603	1	Fall	2003	B-
48850	457	1	Spring	2001	C-
68999	169	1	Spring	2007	A+
53469	169	1	Spring	2007	C 
74016	747	1	Spring	2004	A-
49073	496	1	Fall	2001	C-
52866	795	1	Spring	2004	B 
83314	960	1	Fall	2009	A 
70359	599	1	Spring	2003	A-
88993	313	1	Fall	2010	C+
97042	192	1	Fall	2002	A-
33460	482	1	Fall	2005	C+
81207	239	1	Fall	2006	A+
68010	972	1	Spring	2009	A+
15517	489	1	Fall	2007	A+
8957	561	1	Fall	2006	C 
8986	927	1	Fall	2002	A 
7956	692	1	Spring	2010	C 
792	972	1	Spring	2009	A-
84189	791	1	Spring	2006	B-
92659	527	1	Fall	2004	C 
22198	612	1	Fall	2007	A-
8957	696	1	Spring	2002	B 
36244	401	1	Fall	2003	A-
97658	545	1	Fall	2001	A 
89104	352	1	Spring	2006	A+
5393	791	1	Spring	2006	A+
80248	793	1	Spring	2002	B-
30222	962	1	Spring	2008	B-
64155	421	1	Fall	2004	A+
99660	242	1	Fall	2009	A 
8517	802	1	Spring	2003	B-
31820	468	2	Fall	2007	B-
46769	334	1	Fall	2009	C-
43505	867	1	Fall	2006	A+
79589	158	2	Spring	2008	A 
70235	489	1	Fall	2007	C 
11126	304	1	Fall	2009	B+
27366	443	1	Spring	2010	A-
3576	338	1	Spring	2007	A-
3127	843	1	Fall	2010	B 
39619	362	2	Fall	2006	C+
33651	200	1	Spring	2007	C-
62520	702	1	Spring	2001	C-
86573	486	1	Fall	2009	B 
792	663	1	Spring	2005	B-
27528	313	1	Fall	2010	B 
52945	626	1	Fall	2006	C+
37103	581	1	Spring	2005	C+
11126	401	1	Fall	2003	B-
62152	105	1	Fall	2009	C+
3127	791	1	Spring	2006	B 
2848	445	1	Spring	2001	A 
20985	304	1	Fall	2009	A+
69628	426	1	Spring	2006	B 
78572	457	1	Spring	2001	C 
60366	426	1	Spring	2006	A 
52741	237	2	Fall	2009	B+
72501	400	2	Fall	2003	B-
5250	169	1	Spring	2007	C-
38013	802	1	Spring	2003	C 
88417	362	3	Spring	2008	A-
2286	843	1	Fall	2010	A 
15083	237	1	Spring	2008	B-
336	426	1	Spring	2006	A-
64934	169	2	Fall	2002	A-
499	692	1	Spring	2010	C-
56598	927	1	Fall	2002	C-
46074	376	1	Fall	2006	C-
47627	258	1	Fall	2007	A-
85063	581	1	Spring	2005	A+
43032	401	1	Fall	2003	B-
34055	962	1	Spring	2008	C 
16250	200	1	Spring	2007	B+
16907	137	1	Spring	2002	A 
66356	571	1	Spring	2004	B+
3335	679	1	Spring	2010	C 
72501	959	1	Fall	2006	C-
18583	642	1	Fall	2004	B+
53152	408	2	Spring	2003	C-
17924	867	2	Fall	2010	A+
77729	972	1	Spring	2009	B+
4248	571	1	Spring	2004	C 
46106	468	1	Fall	2005	C-
14621	338	2	Spring	2006	C-
14829	376	1	Fall	2006	C+
50658	421	1	Fall	2004	B 
44706	875	1	Spring	2005	C-
92949	960	1	Fall	2009	C 
66969	735	2	Spring	2010	C-
97658	852	1	Spring	2008	B-
17607	527	1	Fall	2004	B+
\.


--
-- Data for Name: teaches; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.teaches ("ID", course_id, sec_id, semester, year) FROM stdin;
34175	747	1	Spring	2004
3199	169	1	Spring	2007
6569	445	1	Spring	2001
28097	808	1	Fall	2003
22591	962	1	Spring	2008
90376	158	1	Fall	2008
3199	561	1	Fall	2006
34175	274	1	Fall	2002
34175	571	1	Spring	2004
79081	345	1	Spring	2008
80759	559	1	Fall	2002
22591	991	1	Spring	2008
22591	400	2	Fall	2003
74420	376	1	Fall	2006
73623	694	1	Fall	2002
6569	137	1	Spring	2002
95709	270	1	Spring	2010
36897	795	1	Spring	2004
74420	443	2	Spring	2002
77346	486	1	Fall	2009
79081	408	1	Spring	2007
6569	362	3	Spring	2008
6569	527	1	Fall	2004
41930	401	1	Fall	2003
79081	408	2	Spring	2003
77346	493	1	Spring	2010
4233	679	1	Spring	2010
99052	237	2	Fall	2009
95709	258	1	Fall	2007
63287	334	1	Fall	2009
28097	366	1	Fall	2005
19368	581	1	Spring	2005
42782	793	1	Spring	2002
74420	959	1	Fall	2006
41930	421	1	Fall	2004
6569	426	1	Spring	2006
6569	362	2	Fall	2006
77346	864	1	Spring	2006
3335	960	1	Fall	2009
43779	105	1	Fall	2009
48507	626	1	Fall	2006
99052	893	1	Fall	2007
22591	663	1	Spring	2005
25946	192	1	Fall	2002
6569	349	1	Spring	2008
99052	237	1	Spring	2008
22591	972	1	Spring	2009
77346	704	1	Spring	2008
36897	242	1	Fall	2009
99052	158	2	Spring	2008
19368	545	1	Fall	2001
36897	791	1	Spring	2006
22591	642	1	Fall	2004
95709	468	1	Fall	2005
3335	949	1	Fall	2007
99052	748	1	Fall	2003
43779	489	1	Fall	2007
28400	603	1	Fall	2003
81991	415	1	Fall	2010
48570	867	2	Fall	2010
3199	631	1	Spring	2007
74420	443	1	Spring	2010
81991	702	1	Spring	2001
14365	843	1	Fall	2010
74420	612	1	Fall	2007
99052	629	1	Spring	2003
43779	105	2	Fall	2002
79081	200	2	Fall	2002
99052	496	1	Fall	2001
50330	468	2	Fall	2007
36897	696	1	Spring	2002
77346	735	1	Spring	2003
14365	200	1	Spring	2007
90643	461	1	Fall	2002
77346	735	2	Spring	2010
6569	362	1	Fall	2005
43779	476	1	Fall	2010
74420	239	1	Fall	2006
6569	304	1	Fall	2009
22591	599	1	Spring	2003
63287	852	1	Spring	2008
79081	760	1	Spring	2004
19368	591	1	Spring	2005
3199	169	2	Fall	2002
36897	313	1	Fall	2010
41930	692	1	Spring	2010
22591	867	1	Fall	2006
22591	482	1	Fall	2005
15347	457	1	Spring	2001
99052	802	1	Spring	2003
22591	338	1	Spring	2007
22591	352	1	Spring	2006
22591	338	2	Spring	2006
95709	960	2	Fall	2006
65931	875	1	Spring	2005
22591	400	1	Spring	2007
99052	927	1	Fall	2002
79081	974	1	Fall	2003
28400	604	1	Spring	2009
6569	319	1	Spring	2003
\.


--
-- Data for Name: time_slot; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.time_slot (time_slot_id, day, start_hr, start_min, end_hr, end_min) FROM stdin;
A	M	8	0	8	50
A	W	8	0	8	50
A	F	8	0	8	50
B	M	9	0	9	50
B	W	9	0	9	50
B	F	9	0	9	50
C	M	11	0	11	50
C	W	11	0	11	50
C	F	11	0	11	50
D	M	13	0	13	50
D	W	13	0	13	50
D	F	13	0	13	50
E	T	10	30	11	45
E	R	10	30	11	45
F	T	14	30	15	45
F	R	14	30	15	45
G	M	16	0	16	50
G	W	16	0	16	50
G	F	16	0	16	50
H	W	10	0	12	30
\.


--
-- Name: advisor advisor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.advisor
    ADD CONSTRAINT advisor_pkey PRIMARY KEY ("s_ID");


--
-- Name: classroom classroom_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.classroom
    ADD CONSTRAINT classroom_pkey PRIMARY KEY (building, room_number);


--
-- Name: course course_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.course
    ADD CONSTRAINT course_pkey PRIMARY KEY (course_id);


--
-- Name: department department_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.department
    ADD CONSTRAINT department_pkey PRIMARY KEY (dept_name);


--
-- Name: instructor instructor_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.instructor
    ADD CONSTRAINT instructor_pkey PRIMARY KEY ("ID");


--
-- Name: prereq prereq_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prereq
    ADD CONSTRAINT prereq_pkey PRIMARY KEY (course_id, prereq_id);


--
-- Name: section section_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.section
    ADD CONSTRAINT section_pkey PRIMARY KEY (course_id, sec_id, semester, year);


--
-- Name: student student_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.student
    ADD CONSTRAINT student_pkey PRIMARY KEY ("ID");


--
-- Name: takes takes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.takes
    ADD CONSTRAINT takes_pkey PRIMARY KEY ("ID", course_id, sec_id, semester, year);


--
-- Name: teaches teaches_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.teaches
    ADD CONSTRAINT teaches_pkey PRIMARY KEY ("ID", course_id, sec_id, semester, year);


--
-- Name: time_slot time_slot_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.time_slot
    ADD CONSTRAINT time_slot_pkey PRIMARY KEY (time_slot_id, day, start_hr, start_min);


--
-- PostgreSQL database dump complete
--

