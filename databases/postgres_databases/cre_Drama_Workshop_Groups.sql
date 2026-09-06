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
    "Address_ID" text NOT NULL,
    "Line_1" text,
    "Line_2" text,
    "City_Town" text,
    "State_County" text,
    "Other_Details" text
);


ALTER TABLE public."Addresses" OWNER TO postgres;

--
-- Name: Bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Bookings" (
    "Booking_ID" integer NOT NULL,
    "Customer_ID" integer,
    "Workshop_Group_ID" text,
    "Status_Code" text,
    "Store_ID" integer,
    "Order_integer" text,
    "Planned_Delivery_integer" text,
    "Actual_Delivery_integer" text,
    "Other_Order_Details" text
);


ALTER TABLE public."Bookings" OWNER TO postgres;

--
-- Name: Bookings_Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Bookings_Services" (
    "Order_ID" integer NOT NULL,
    "Product_ID" integer NOT NULL
);


ALTER TABLE public."Bookings_Services" OWNER TO postgres;

--
-- Name: Clients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Clients" (
    "Client_ID" integer NOT NULL,
    "Address_ID" integer,
    "Customer_Email_Address" text,
    "Customer_Name" text,
    "Customer_Phone" text,
    "Other_Details" text
);


ALTER TABLE public."Clients" OWNER TO postgres;

--
-- Name: Customer_Orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customer_Orders" (
    "Order_ID" integer NOT NULL,
    "Customer_ID" integer,
    "Store_ID" integer,
    "Order_integer" text,
    "Planned_Delivery_integer" text,
    "Actual_Delivery_integer" text,
    "Other_Order_Details" text
);


ALTER TABLE public."Customer_Orders" OWNER TO postgres;

--
-- Name: Customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Customers" (
    "Customer_ID" text NOT NULL,
    "Address_ID" integer,
    "Customer_Name" text,
    "Customer_Phone" text,
    "Customer_Email_Address" text,
    "Other_Details" text
);


ALTER TABLE public."Customers" OWNER TO postgres;

--
-- Name: Drama_Workshop_Groups; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Drama_Workshop_Groups" (
    "Workshop_Group_ID" integer NOT NULL,
    "Address_ID" integer,
    "Currency_Code" text,
    "Marketing_Region_Code" text,
    "Store_Name" text,
    "Store_Phone" text,
    "Store_Email_Address" text,
    "Other_Details" text
);


ALTER TABLE public."Drama_Workshop_Groups" OWNER TO postgres;

--
-- Name: Invoice_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Invoice_Items" (
    "Invoice_Item_ID" integer NOT NULL,
    "Invoice_ID" integer,
    "Order_ID" integer,
    "Order_Item_ID" integer,
    "Product_ID" integer,
    "Order_Quantity" integer,
    "Other_Item_Details" text
);


ALTER TABLE public."Invoice_Items" OWNER TO postgres;

--
-- Name: Invoices; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Invoices" (
    "Invoice_ID" integer NOT NULL,
    "Order_ID" integer,
    payment_method_code text,
    "Product_ID" integer,
    "Order_Quantity" text,
    "Other_Item_Details" text,
    "Order_Item_ID" integer
);


ALTER TABLE public."Invoices" OWNER TO postgres;

--
-- Name: Marketing_Regions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Marketing_Regions" (
    "Marketing_Region_Code" text NOT NULL,
    "Marketing_Region_Name" text,
    "Marketing_Region_Descriptrion" text,
    "Other_Details" text
);


ALTER TABLE public."Marketing_Regions" OWNER TO postgres;

--
-- Name: Order_Items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Order_Items" (
    "Order_Item_ID" integer NOT NULL,
    "Order_ID" integer,
    "Product_ID" integer,
    "Order_Quantity" text,
    "Other_Item_Details" text
);


ALTER TABLE public."Order_Items" OWNER TO postgres;

--
-- Name: Performers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Performers" (
    "Performer_ID" integer NOT NULL,
    "Address_ID" integer,
    "Customer_Name" text,
    "Customer_Phone" text,
    "Customer_Email_Address" text,
    "Other_Details" text
);


ALTER TABLE public."Performers" OWNER TO postgres;

--
-- Name: Performers_in_Bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Performers_in_Bookings" (
    "Order_ID" integer NOT NULL,
    "Performer_ID" integer NOT NULL
);


ALTER TABLE public."Performers_in_Bookings" OWNER TO postgres;

--
-- Name: Products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Products" (
    "Product_ID" text NOT NULL,
    "Product_Name" text,
    "Product_Price" numeric(20,4),
    "Product_Description" text,
    "Other_Product_Service_Details" text
);


ALTER TABLE public."Products" OWNER TO postgres;

--
-- Name: Ref_Payment_Methods; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Payment_Methods" (
    payment_method_code text NOT NULL,
    payment_method_description text
);


ALTER TABLE public."Ref_Payment_Methods" OWNER TO postgres;

--
-- Name: Ref_Service_Types; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Ref_Service_Types" (
    "Service_Type_Code" text NOT NULL,
    "Parent_Service_Type_Code" text,
    "Service_Type_Description" text
);


ALTER TABLE public."Ref_Service_Types" OWNER TO postgres;

--
-- Name: Services; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Services" (
    "Service_ID" integer NOT NULL,
    "Service_Type_Code" text,
    "Workshop_Group_ID" integer,
    "Product_Description" text,
    "Product_Name" text,
    "Product_Price" numeric(20,4),
    "Other_Product_Service_Details" text
);


ALTER TABLE public."Services" OWNER TO postgres;

--
-- Name: Stores; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Stores" (
    "Store_ID" text NOT NULL,
    "Address_ID" integer,
    "Marketing_Region_Code" text,
    "Store_Name" text,
    "Store_Phone" text,
    "Store_Email_Address" text,
    "Other_Details" text
);


ALTER TABLE public."Stores" OWNER TO postgres;

--
-- Data for Name: Addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Addresses" ("Address_ID", "Line_1", "Line_2", "City_Town", "State_County", "Other_Details") FROM stdin;
110	4753 Dach Highway	Suite 846	Feliciaberg	Florida	\N
124	391 Vandervort Fall Apt. 446	Apt. 107	West Sherwoodstad	Indiana	\N
148	809 Izabella Islands	Suite 271	Schadenville	Ohio	\N
15	3720 Vito View Apt. 148	Apt. 584	New Jaquelinmouth	Ohio	\N
180	8835 Boehm Greens	Apt. 741	Chrisside	Maryland	\N
19	77667 Nathan Union Apt. 606	Apt. 114	Desireefort	WestVirginia	\N
192	545 Lula Mission	Suite 311	East Aracely	Oklahoma	\N
201	2893 Jenkins Station Suite 815	Suite 570	Monahanshire	Kentucky	\N
207	87789 Reilly Canyon Suite 872	Apt. 136	Rueckermouth	Maryland	\N
230	0855 Ziemann Island	Apt. 597	Purdyville	SouthCarolina	\N
266	2082 Runolfsson Cliffs	Apt. 460	Macejkovicchester	Alaska	\N
286	51237 Maiya Center	Suite 714	New Lonzoville	Nebraska	\N
314	70561 Vicenta Islands Apt. 873	Apt. 352	Cronaborough	Ohio	\N
362	384 Fahey Flat Apt. 886	Suite 583	South Birdie	Pennsylvania	\N
369	899 Okuneva Haven	Apt. 615	Jasthaven	Delaware	\N
374	956 Aliyah Cape	Suite 226	South Eugenia	Washington	\N
383	788 Flossie Junction Apt. 770	Apt. 861	Nataliamouth	WestVirginia	\N
39	9799 Andres Shoal	Apt. 012	North Antonina	SouthDakota	\N
74	8682 Boyle Glen	Apt. 012	Lindberg	Alabama	\N
98	32128 Klocko Oval	Suite 184	Port Maximeview	Arizona	\N
\.


--
-- Data for Name: Bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Bookings" ("Booking_ID", "Customer_ID", "Workshop_Group_ID", "Status_Code", "Store_ID", "Order_integer", "Planned_Delivery_integer", "Actual_Delivery_integer", "Other_Order_Details") FROM stdin;
1	938	140	good	8	2016-12-12 10:43:01	2013-03-10 18:47:05	1997-11-21 10:07:40	\N
2	868	838	stop	7	1976-08-20 00:33:08	2009-07-09 09:18:38	1976-01-08 07:19:23	\N
3	735	176	good	9	1975-11-23 06:28:47	1989-01-05 19:24:45	1990-03-16 19:38:47	\N
4	527	708	stop	6	1995-02-02 15:52:57	2017-04-27 00:16:00	1996-10-24 21:15:27	\N
5	591	176	good	9	1995-05-10 14:49:47	1979-07-19 19:44:01	1971-01-13 13:24:52	\N
6	953	735	good	1	1992-11-26 18:11:10	2016-06-06 20:35:14	2016-04-30 11:45:39	\N
7	735	954	stop	4	1975-12-30 14:12:32	2008-07-18 18:15:40	1983-10-09 10:48:48	\N
8	605	176	good	2	1992-05-11 23:22:41	1973-04-02 03:10:21	1983-07-01 22:10:19	\N
9	508	405	good	4	1971-05-11 06:53:01	1974-05-07 21:40:39	1986-10-04 13:31:10	\N
10	938	735	good	4	1982-05-19 05:37:51	1999-05-11 01:26:06	1989-11-17 00:32:13	\N
11	423	136	good	4	1991-10-11 17:24:15	1978-04-10 12:23:59	1983-02-07 20:27:10	\N
12	776	954	good	5	1984-12-17 12:53:51	2014-06-05 10:19:46	1985-09-02 11:34:39	\N
13	605	685	good	6	1996-09-14 10:17:55	1993-04-17 23:53:01	1982-04-18 02:59:08	\N
14	426	954	stop	6	2007-08-05 15:46:29	1971-06-29 03:04:47	1995-12-21 05:01:38	\N
15	426	176	stop	8	1976-10-24 07:40:47	1972-06-25 15:51:34	2004-02-22 04:37:14	\N
\.


--
-- Data for Name: Bookings_Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Bookings_Services" ("Order_ID", "Product_ID") FROM stdin;
1	396
1	779
4	191
4	414
5	773
7	191
7	640
8	414
9	630
12	597
13	396
14	525
\.


--
-- Data for Name: Clients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Clients" ("Client_ID", "Address_ID", "Customer_Email_Address", "Customer_Name", "Customer_Phone", "Other_Details") FROM stdin;
423	201	branson94@example.net	Clifford	(042)912-3404x5135	VIP
426	383	alba04@example.com	Bettye	(604)849-0214	\N
478	15	westley30@example.net	Reinhold	1-048-214-4640x64380	\N
508	98	hudson.kristina@example.net	Jack	(966)022-6448x3428	Super VIP
509	286	white.alysa@example.com	Rosanna	(651)611-6111x61144	\N
527	74	buddy98@example.org	Kelton	581.457.6800	\N
591	98	considine.shyanne@example.net	Connor	1-479-550-1510x89172	\N
605	15	strosin.keara@example.com	Garfield	+63(3)8897932425	\N
628	383	cconn@example.net	Urban	405.225.1435	\N
631	374	qaltenwerth@example.com	Vita	1-299-766-5382x3122	VIP
699	98	lbalistreri@example.net	Rory	1-431-563-2576x9849	\N
735	110	dina.gutmann@example.net	Arvid	(745)818-8559x747	\N
768	369	rempel.jamison@example.com	Consuelo	(729)754-0764x6020	\N
775	383	jklocko@example.net	Alvis	+12(5)4915316228	\N
776	374	lacy92@example.com	Tevin	08761812417	\N
868	74	boyer.carleton@example.com	Krista	(066)903-6363	\N
887	39	vparker@example.net	Genesis	1-121-643-1101	\N
938	180	cleora.strosin@example.org	Horace	935-161-0948x33010	\N
943	39	kbailey@example.com	Marquis	398-003-6983x1691	\N
953	362	conn.josiane@example.com	Malcolm	(995)964-6385	\N
\.


--
-- Data for Name: Customer_Orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customer_Orders" ("Order_ID", "Customer_ID", "Store_ID", "Order_integer", "Planned_Delivery_integer", "Actual_Delivery_integer", "Other_Order_Details") FROM stdin;
1	516	231	1994-08-03 12:34:58	1977-03-11 03:58:19	1992-07-21 22:11:11	\N
2	418	229	2014-07-10 10:56:01	1996-08-26 19:19:59	1998-08-22 17:57:32	\N
3	712	229	1981-06-20 16:29:43	1980-12-19 05:49:35	2011-04-13 07:15:35	\N
4	240	229	1999-11-20 18:48:05	1973-08-20 08:52:39	2004-03-27 23:30:12	\N
5	418	150	1973-02-16 19:28:34	1990-09-25 07:14:01	2004-04-23 21:19:39	\N
6	556	344	1988-11-13 15:42:13	2012-05-19 00:38:52	2015-06-20 20:51:17	\N
7	546	291	1998-03-10 14:01:00	2014-06-18 09:42:23	1972-08-15 19:12:14	\N
8	240	231	1979-09-01 06:29:01	1996-05-17 09:10:57	1996-02-16 04:20:17	\N
9	240	344	1993-11-22 14:56:28	1984-05-07 12:05:33	1976-05-20 03:24:23	\N
10	546	518	1985-05-29 01:20:18	1977-07-08 16:35:46	2003-12-16 23:37:19	\N
11	304	421	2000-07-03 21:41:50	1994-08-08 03:08:23	1990-11-14 03:53:06	\N
12	516	231	2011-01-05 08:01:07	2004-04-24 01:52:57	1993-09-16 23:20:05	\N
13	240	512	2003-06-24 11:44:51	1979-05-15 03:00:09	2011-04-23 06:39:09	\N
14	546	444	1971-05-12 10:12:46	1987-03-21 18:50:27	2016-10-18 16:11:20	\N
15	712	231	2008-04-02 18:00:15	1994-11-12 04:49:11	1996-04-13 19:05:34	\N
\.


--
-- Data for Name: Customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Customers" ("Customer_ID", "Address_ID", "Customer_Name", "Customer_Phone", "Customer_Email_Address", "Other_Details") FROM stdin;
240	286	Harold	624-096-7791	jerde.harmon@example.com	\N
267	98	Federico	914-915-7483	johnson27@example.com	\N
304	369	Samson	1-463-121-4086x655	dalton75@example.com	\N
418	369	Daryl	(191)727-6065x6351	hickle.jazmyn@example.org	\N
516	110	Robert	903.657.6967x467	fheathcote@example.com	VIP
518	180	Jacques	02902266118	eleannon@example.org	\N
546	266	Davonte	(941)313-1839x94608	keanu70@example.net	VIP
556	19	Blake	056.568.7725	clemens43@example.org	\N
633	148	Elwyn	388.863.3459x0915	ggrant@example.com	\N
712	266	Alek	398.352.1753	terry.nels@example.com	\N
714	230	Adelbert	(514)659-1318x46123	hermann.veum@example.org	\N
793	74	Isaiah	347.178.3326	dudley08@example.net	\N
823	383	Ephraim	03189033909	gage.johns@example.org	\N
957	207	Cedrick	620-987-5897	nschmidt@example.org	\N
998	201	Wade	+46(5)7576252034	cassin.cielo@example.org	\N
\.


--
-- Data for Name: Drama_Workshop_Groups; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Drama_Workshop_Groups" ("Workshop_Group_ID", "Address_ID", "Currency_Code", "Marketing_Region_Code", "Store_Name", "Store_Phone", "Store_Email_Address", "Other_Details") FROM stdin;
136	383	EU	FR	Amely Cafe	122-084-8029	amely.ruecker@example.com	\N
140	180	EU	DE	Veda Film	793-966-9311x5303	breitenberg.veda@example.com	\N
176	286	EU	RU	Queen Art	492-463-5967	quigley.queen@example.org	Good
314	369	EU	RU	Kole Photo	(256)743-0310	kole.torp@example.org	\N
382	266	USD	US	WAT Food	(411)133-9128	watsica.hettie@example.com	\N
405	207	EU	ES	Hansen Print	1-764-337-3453	hansen.krista@example.net	Good
415	383	EU	RU	Roo Place	(422)705-5633	roosevelt61@example.com	\N
431	110	USD	MX	Uhuels Fruit	(636)443-4067	uhuels@example.net	\N
470	369	USD	DE	Harry Beef	(904)958-9909x0087	harry.nicolas@example.org	\N
685	201	EU	RU	Welch Flower	334-591-4561x465	welch.colby@example.net	Bad
708	230	EU	RU	Kling Workshop	499-032-2149	katherine.kling@example.org	\N
735	286	EU	FR	Orn News	+60(6)8081312118	arturo.orn@example.org	\N
838	124	EU	RU	Bednar Film	1-351-773-1587x95545	bednar.michael@example.org	\N
942	98	EU	IE	Kessler Exploration	(020)161-0983x567	kessler.maximillia@example.net	\N
954	374	EU	PT	Warino Photo	1-811-875-3222	waino.king@example.com	\N
\.


--
-- Data for Name: Invoice_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Invoice_Items" ("Invoice_Item_ID", "Invoice_ID", "Order_ID", "Order_Item_ID", "Product_ID", "Order_Quantity", "Other_Item_Details") FROM stdin;
1	128	1	5	396	2	\N
2	162	4	6	191	6	Good quality
\.


--
-- Data for Name: Invoices; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Invoices" ("Invoice_ID", "Order_ID", payment_method_code, "Product_ID", "Order_Quantity", "Other_Item_Details", "Order_Item_ID") FROM stdin;
128	14	MasterCard	4	2	\N	1
162	13	MasterCard	9	2	\N	9
164	7	Visa	7	2	\N	1
212	8	Visa	4	2	\N	8
272	10	American E	3	2	\N	5
398	3	American E	4	1	\N	5
406	14	MasterCard	7	2	\N	1
483	7	Visa	8	1	\N	3
548	4	MasterCard	3	1	\N	1
587	1	American E	4	2	\N	1
612	6	American E	3	1	\N	8
633	11	Visa	2	1	\N	7
679	12	MasterCard	9	2	\N	8
733	11	Visa	6	1	\N	4
777	7	MasterCard	6	2	\N	7
\.


--
-- Data for Name: Marketing_Regions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Marketing_Regions" ("Marketing_Region_Code", "Marketing_Region_Name", "Marketing_Region_Descriptrion", "Other_Details") FROM stdin;
CA	Canada	Our target market	\N
CN	China	Our largest market	\N
ES	Spain		\N
FR	France		\N
IN	India		\N
MX	Mexico		\N
RU	Russia		\N
US	United States	Our main market	\N
\.


--
-- Data for Name: Order_Items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Order_Items" ("Order_Item_ID", "Order_ID", "Product_ID", "Order_Quantity", "Other_Item_Details") FROM stdin;
1	3	233	1	\N
2	15	300	2	\N
3	12	300	1	\N
4	4	273	1	\N
5	3	46	2	\N
6	5	83	2	\N
7	10	179	2	\N
8	4	156	1	\N
9	12	216	1	\N
10	11	46	1	\N
11	2	300	1	\N
12	12	156	2	\N
13	6	233	1	\N
14	1	81	1	\N
15	7	300	2	\N
\.


--
-- Data for Name: Performers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Performers" ("Performer_ID", "Address_ID", "Customer_Name", "Customer_Phone", "Customer_Email_Address", "Other_Details") FROM stdin;
153	124	Shawna	664.495.1939	krogahn@example.com	\N
211	124	Ashley	893-536-8857	preston45@example.net	\N
313	39	Oren	1-952-052-6685x28082	ferry.carolina@example.net	\N
341	110	Issac	08639382978	wisozk.john@example.org	\N
360	207	Shaniya	472.072.6649x4161	wschroeder@example.org	\N
376	180	Peyton	905.705.9514	clotilde04@example.net	\N
379	192	Trudie	782-118-0067	trey88@example.net	\N
415	110	Gwen	342-389-0010x682	okub@example.org	\N
433	110	Doyle	547.535.3455	otilia.ortiz@example.net	\N
448	192	Fritz	858.603.7004	cummings.matteo@example.com	Did not pay
466	374	Tyrique	1-417-019-8634	cokuneva@example.com	\N
650	15	Keanu	(654)496-1642x31167	hudson.cristobal@example.net	Did not pay
656	148	Dariana	320.705.7190x0354	hbreitenberg@example.com	\N
798	266	Sid	1-260-605-6483	kellen89@example.com	\N
808	374	Vernon	+11(1)8172674604	ianderson@example.com	Pay good tips
832	124	Marques	087-833-4617x095	joel24@example.com	\N
882	207	Destiney	(054)005-5168	jennyfer81@example.com	\N
904	314	Jeanie	323-787-3435x31522	anderson34@example.net	\N
954	362	Joannie	1-856-024-7910x2017	chaim10@example.com	\N
976	19	Elyse	483.180.0168x1288	myrtice.satterfield@example.net	\N
\.


--
-- Data for Name: Performers_in_Bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Performers_in_Bookings" ("Order_ID", "Performer_ID") FROM stdin;
1	153
1	341
2	466
3	798
4	313
7	882
8	650
8	976
9	376
9	656
9	954
11	360
13	313
13	808
15	313
15	656
15	832
15	904
\.


--
-- Data for Name: Products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Products" ("Product_ID", "Product_Name", "Product_Price", "Product_Description", "Other_Product_Service_Details") FROM stdin;
11	photo	4448536.0000	\N	\N
154	film	2302.0000	\N	\N
156	film	17622723.0000	\N	\N
179	film	1432324.0000	\N	\N
188	film	49097627.0000	\N	\N
21	photo	22082866.0000	\N	\N
216	film	157216.0000	\N	\N
232	photo	22.0000	\N	\N
233	photo	4082352.0000	\N	\N
250	photo	797.0000	\N	\N
273	photo	1577.0000	\N	\N
300	dinning	30625.0000	\N	\N
46	dinning	50828.0000	\N	\N
81	dinning	634660.0000	\N	\N
83	film	900.0000	\N	\N
\.


--
-- Data for Name: Ref_Payment_Methods; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Payment_Methods" (payment_method_code, payment_method_description) FROM stdin;
American E	credit
MasterCard	debit
Visa	Visa
\.


--
-- Data for Name: Ref_Service_Types; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Ref_Service_Types" ("Service_Type_Code", "Parent_Service_Type_Code", "Service_Type_Description") FROM stdin;
1	1	provide photo service
2	1	provide dinning service
3	1	provide filming service
4	1	provide adv promoting service
\.


--
-- Data for Name: Services; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Services" ("Service_ID", "Service_Type_Code", "Workshop_Group_ID", "Product_Description", "Product_Name", "Product_Price", "Other_Product_Service_Details") FROM stdin;
191	1	415	\N	film	58932775.8822	\N
219	2	838	\N	film	2704.4719	\N
220	1	708	\N	dinning	6888.8306	\N
396	3	735	\N	photo	31862.0853	\N
414	2	954	\N	photo	213.9459	\N
421	3	470	\N	photo	8004.9880	\N
525	4	838	\N	photo	3499362.8145	\N
597	2	735	\N	photo	5396.2935	\N
630	4	176	\N	photo	19845767.8923	\N
640	2	382	\N	dinning	7299.6747	\N
662	2	954	\N	dinning	641544.2835	\N
773	3	314	\N	dinning	827055.7309	\N
779	1	431	\N	film	9130.7326	\N
798	1	176	\N	film	84063402.4351	\N
840	1	405	\N	film	187358.6469	\N
\.


--
-- Data for Name: Stores; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Stores" ("Store_ID", "Address_ID", "Marketing_Region_Code", "Store_Name", "Store_Phone", "Store_Email_Address", "Other_Details") FROM stdin;
150	286	IN	FJA Filming	+65(1)3590790358	fjacobson@example.com	\N
229	266	CA	Rob Dinning	1-327-185-9368	rborer@example.org	5 stars
231	230	ES	Adan Dinning	896-931-9633x869	adan93@example.com	\N
236	74	CA	Fred Dinning	893-457-3102x4293	frederik37@example.org	\N
291	266	RU	Ewi Filming	+46(1)1411714927	ewisoky@example.org	\N
344	369	ES	Shery Photo	1-678-902-9434x1148	shirley07@example.net	4 stars
421	192	FR	Carmol Photo	(941)444-7666x7089	carmel04@example.com	3 stars
444	110	CN	FK Filming	086-705-8793	fkuvalis@example.net	\N
512	369	CA	Adam Photo	127.870.0753x54565	adams.miles@example.net	5 stars
518	110	ES	Lur Photo	605-319-8245	lurline24@example.org	\N
\.


--
-- Name: Addresses Addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Addresses"
    ADD CONSTRAINT "Addresses_pkey" PRIMARY KEY ("Address_ID");


--
-- Name: Bookings_Services Bookings_Services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Bookings_Services"
    ADD CONSTRAINT "Bookings_Services_pkey" PRIMARY KEY ("Order_ID", "Product_ID");


--
-- Name: Bookings Bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Bookings"
    ADD CONSTRAINT "Bookings_pkey" PRIMARY KEY ("Booking_ID");


--
-- Name: Clients Clients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Clients"
    ADD CONSTRAINT "Clients_pkey" PRIMARY KEY ("Client_ID");


--
-- Name: Customer_Orders Customer_Orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customer_Orders"
    ADD CONSTRAINT "Customer_Orders_pkey" PRIMARY KEY ("Order_ID");


--
-- Name: Customers Customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Customers"
    ADD CONSTRAINT "Customers_pkey" PRIMARY KEY ("Customer_ID");


--
-- Name: Drama_Workshop_Groups Drama_Workshop_Groups_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Drama_Workshop_Groups"
    ADD CONSTRAINT "Drama_Workshop_Groups_pkey" PRIMARY KEY ("Workshop_Group_ID");


--
-- Name: Invoice_Items Invoice_Items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Invoice_Items"
    ADD CONSTRAINT "Invoice_Items_pkey" PRIMARY KEY ("Invoice_Item_ID");


--
-- Name: Invoices Invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Invoices"
    ADD CONSTRAINT "Invoices_pkey" PRIMARY KEY ("Invoice_ID");


--
-- Name: Marketing_Regions Marketing_Regions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Marketing_Regions"
    ADD CONSTRAINT "Marketing_Regions_pkey" PRIMARY KEY ("Marketing_Region_Code");


--
-- Name: Order_Items Order_Items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Order_Items"
    ADD CONSTRAINT "Order_Items_pkey" PRIMARY KEY ("Order_Item_ID");


--
-- Name: Performers_in_Bookings Performers_in_Bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Performers_in_Bookings"
    ADD CONSTRAINT "Performers_in_Bookings_pkey" PRIMARY KEY ("Order_ID", "Performer_ID");


--
-- Name: Performers Performers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Performers"
    ADD CONSTRAINT "Performers_pkey" PRIMARY KEY ("Performer_ID");


--
-- Name: Products Products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Products"
    ADD CONSTRAINT "Products_pkey" PRIMARY KEY ("Product_ID");


--
-- Name: Ref_Payment_Methods Ref_Payment_Methods_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Payment_Methods"
    ADD CONSTRAINT "Ref_Payment_Methods_pkey" PRIMARY KEY (payment_method_code);


--
-- Name: Ref_Service_Types Ref_Service_Types_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Ref_Service_Types"
    ADD CONSTRAINT "Ref_Service_Types_pkey" PRIMARY KEY ("Service_Type_Code");


--
-- Name: Services Services_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Services"
    ADD CONSTRAINT "Services_pkey" PRIMARY KEY ("Service_ID");


--
-- Name: Stores Stores_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Stores"
    ADD CONSTRAINT "Stores_pkey" PRIMARY KEY ("Store_ID");


--
-- PostgreSQL database dump complete
--

