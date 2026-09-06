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
-- Name: maintenance_record; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.maintenance_record (
    maintenance_id integer NOT NULL,
    coaster_id integer NOT NULL,
    maintenance_type text NOT NULL,
    maintenance_date date NOT NULL,
    maintenance_description text NOT NULL,
    track_condition text NOT NULL,
    safety_check_result text NOT NULL,
    maintenance_cost numeric(10,2) NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.maintenance_record OWNER TO postgres;

--
-- Name: passenger_feedback; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.passenger_feedback (
    feedback_id integer NOT NULL,
    coaster_id integer NOT NULL,
    passenger_name character varying(100) NOT NULL,
    ride_date date NOT NULL,
    rating integer NOT NULL,
    comments text,
    ride_experience text NOT NULL,
    safety_perception text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.passenger_feedback OWNER TO postgres;

--
-- Name: roller_coaster; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.roller_coaster (
    coaster_id integer NOT NULL,
    coaster_name character varying(100) NOT NULL,
    park_name character varying(100) NOT NULL,
    manufacturer character varying(100) NOT NULL,
    coaster_type text NOT NULL,
    max_speed numeric(10,2) NOT NULL,
    track_length numeric(10,2) NOT NULL,
    height numeric(10,2) NOT NULL,
    drop_height numeric(10,2) NOT NULL,
    inversions integer NOT NULL,
    duration time without time zone NOT NULL,
    max_g_force numeric(10,2) NOT NULL,
    capacity_per_hour integer NOT NULL,
    status text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.roller_coaster OWNER TO postgres;

--
-- Name: track_segment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.track_segment (
    segment_id integer NOT NULL,
    coaster_id integer NOT NULL,
    segment_type text NOT NULL,
    length numeric(10,2) NOT NULL,
    height numeric(10,2) NOT NULL,
    angle numeric(10,2),
    radius numeric(10,2),
    g_force numeric(10,2) NOT NULL,
    speed numeric(10,2) NOT NULL,
    notes text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.track_segment OWNER TO postgres;

--
-- Data for Name: maintenance_record; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.maintenance_record (maintenance_id, coaster_id, maintenance_type, maintenance_date, maintenance_description, track_condition, safety_check_result, maintenance_cost, notes, created_at, updated_at) FROM stdin;
1	1	Routine	2023-09-01	Regular inspection and lubrication	Excellent	Pass	5000.00	Routine maintenance completed	2025-01-23 22:41:54	2025-01-23 22:41:54
2	2	Emergency	2023-09-15	Repair of broken track segment	Good	Pass	15000.00	Emergency repair needed	2025-01-23 22:41:54	2025-01-23 22:41:54
3	3	Upgrade	2023-09-20	Installation of new safety harnesses	Fair	Pass	20000.00	Safety upgrade completed	2025-01-23 22:41:54	2025-01-23 22:41:54
4	4	Routine	2023-09-25	Track alignment and bolt tightening	Excellent	Pass	10000.00	Routine maintenance	2025-01-23 22:41:54	2025-01-23 22:41:54
5	5	Emergency	2023-09-30	Replacement of worn-out wheels	Poor	Pass	12000.00	Emergency repair completed	2025-01-23 22:41:54	2025-01-23 22:41:54
6	1	Emergency	2023-10-10	Emergency repair due to severe track wear and structural issues detected during inspection.	Poor	Fail	30000.00	Immediate shutdown required until critical track sections are repaired.	2025-11-26 13:57:35	2025-11-26 13:57:35
7	2	Upgrade	2023-10-12	Upgrade of track components and support structures to improve safety on degraded sections.	Poor	Fail	45000.00	Track modernization project initiated after failed safety check.	2025-11-26 13:57:35	2025-11-26 13:57:35
8	3	Routine	2023-10-15	Intensive routine maintenance focusing on rail alignment, bolt tightening, and replacement of damaged fasteners.	Poor	Fail	18000.00	Routine maintenance escalated due to poor overall track condition.	2025-11-26 13:57:35	2025-11-26 13:57:35
9	2	Emergency	2025-11-26	Severe structural fatigue and track deformation detected, requiring full reconstruction.	Poor	Fail	1000000.00	Extremely high maintenance cost scenario for strategy analysis	2025-11-26 14:36:39	2025-11-26 14:36:39
10	3	Upgrade	2025-11-26	Major system upgrade due to aging wooden track and rising instability risks.	Fair	Pass	1500000.00	High-cost upgrade to analyze cost–condition correlation	2025-11-26 14:36:39	2025-11-26 14:36:39
11	4	Routine	2025-11-26	Extensive preventive maintenance conducted due to early signs of wear.	Good	Pass	1200000.00	High maintenance investment for long-term stability	2025-11-26 14:36:39	2025-11-26 14:36:39
12	1	Emergency	2025-11-06	Critical repair due to sudden structural damage.	Poor	Fail	30000.00	Emergency repair within last 3 months	2025-11-26 14:50:39	2025-11-26 14:50:39
13	2	Emergency	2025-10-12	Track deformation required urgent reinforcement.	Fair	Pass	50000.00	Emergency maintenance within last 3 months	2025-11-26 14:50:39	2025-11-26 14:50:39
14	1	Emergency	2025-11-26	Comprehensive structural failure detected during inspection, requiring full reconstruction.	Poor	Fail	99999999.99	Extremely high-cost maintenance with all passenger ratings recorded as 5 stars.	2025-11-26 14:51:55	2025-11-26 14:51:55
15	10	Emergency	2025-11-26	Track reinforcement required due to extreme stress.	Fair	Pass	500000.00	\N	2025-11-26 15:28:47	2025-11-26 15:28:47
17	26	Emergency	2025-11-16	High stress detected	Fair	Fail	80000.00	\N	2025-11-26 15:51:52	2025-11-26 15:51:52
\.


--
-- Data for Name: passenger_feedback; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.passenger_feedback (feedback_id, coaster_id, passenger_name, ride_date, rating, comments, ride_experience, safety_perception, created_at, updated_at) FROM stdin;
1	1	John Doe	2023-10-01	5	Amazing ride!	Thrilling	Very Safe	2025-01-23 22:42:05	2025-01-23 22:42:05
2	2	Jane Smith	2023-10-02	4	Very fast and exciting!	Scary	Safe	2025-01-23 22:42:05	2025-01-23 22:42:05
3	3	Mike Johnson	2023-10-03	3	A bit bumpy but fun.	Bumpy	Neutral	2025-01-23 22:42:05	2025-01-23 22:42:05
4	4	Emily Brown	2023-10-04	5	Smooth and thrilling!	Smooth	Very Safe	2025-01-23 22:42:05	2025-01-23 22:42:05
5	5	David Wilson	2023-10-05	2	Too intense for me.	Scary	Unsafe	2025-01-23 22:42:05	2025-01-23 22:42:05
6	1	Test Passenger A	2025-11-16	2	Felt unsafe during the ride.	Scary	Unsafe	2025-11-26 14:50:44	2025-11-26 14:50:44
7	2	Test Passenger B	2025-11-21	1	Very uncomfortable and felt dangerous.	Bumpy	Unsafe	2025-11-26 14:50:44	2025-11-26 14:50:44
\.


--
-- Data for Name: roller_coaster; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.roller_coaster (coaster_id, coaster_name, park_name, manufacturer, coaster_type, max_speed, track_length, height, drop_height, inversions, duration, max_g_force, capacity_per_hour, status, created_at, updated_at) FROM stdin;
1	Steel Dragon	Nagashima Spa Land	Morgan	Steel	153.00	2479.00	97.00	93.50	0	00:04:00	4.50	1500	Operational	2025-01-23 22:41:28	2025-01-23 22:41:28
2	Kingda Ka	Six Flags Great Adventure	Intamin	Steel	206.00	950.00	139.00	127.00	0	00:00:28	5.00	1200	Operational	2025-01-23 22:41:28	2025-01-23 22:41:28
3	The Beast	Kings Island	Philadelphia Toboggan Coasters	Wooden	104.60	2243.00	35.00	41.10	0	00:04:10	3.80	1000	Operational	2025-01-23 22:41:28	2025-01-23 22:41:28
4	Fury 325	Carowinds	Bolliger & Mabillard	Steel	153.00	2000.00	99.00	81.00	0	00:03:25	4.50	1600	Operational	2025-01-23 22:41:28	2025-01-23 22:41:28
5	Nemesis	Alton Towers	Bolliger & Mabillard	Inverted	129.00	716.00	13.50	10.00	4	00:01:30	3.50	1400	Under Maintenance	2025-01-23 22:41:28	2025-01-23 22:41:28
6	Safety Test Coaster	Test Park	Test Manufacturer	Steel	120.00	1000.00	40.00	35.00	0	00:01:30	4.50	800	Operational	2025-11-26 13:58:53	2025-11-26 13:58:53
7	Hyper Mega Coaster	Future Theme Park	NextGen Coasters	Steel	1000.00	100000.00	120.00	110.00	0	02:00:00	4.00	500	Operational	2025-11-26 14:12:55	2025-11-26 14:12:55
8	Ultra Capacity Coaster	Mega Theme Park	Extreme Coasters Inc.	Steel	180.00	2500.00	120.00	110.00	2	00:03:00	4.80	1000000	Operational	2025-11-26 14:36:01	2025-11-26 14:36:01
9	Hyper Capacity Coaster	Mega Park	Extreme Rides Inc.	Steel	180.00	3000.00	80.00	70.00	2	20:00:00	4.50	6000	Operational	2025-11-26 15:11:04	2025-11-26 15:11:04
10	Quantum Loop	Gravity Park	HyperSteel Co.	Steel	300.00	900.00	40.00	35.00	1	00:01:10	6.00	1200	Operational	2025-11-26 15:28:40	2025-11-26 15:28:40
11	Mini Brake Test Coaster	Test Park	SafeRide Corp	Steel	50.00	20.00	5.00	4.00	0	00:00:30	1.50	300	Operational	2025-11-26 15:29:26	2025-11-26 15:29:26
12	Ultra Long Runner	Endurance Park	GigaRide Works	Steel	120.00	1500.00	60.00	55.00	1	21:00:00	3.20	1800	Operational	2025-11-26 15:29:57	2025-11-26 15:29:57
15	Impossible Dive Coaster	Physics Challenge Park	Concept Rides Inc.	Steel	120.00	800.00	50.00	45.00	0	00:01:30	4.20	900	Operational	2025-11-26 15:31:56	2025-11-26 15:31:56
16	Tight Curve Coaster	Extreme Physics Park	Precision Rides Ltd.	Steel	100.00	800.00	40.00	35.00	1	00:02:00	6.50	1200	Operational	2025-11-26 15:33:43	2025-11-26 15:33:43
17	Energy Extreme Coaster	Extreme Physics Park	HighEnergy Rides Inc.	Steel	150.00	5000.00	60.00	55.00	1	00:02:30	6.00	1800	Operational	2025-11-26 15:35:17	2025-11-26 15:35:17
18	Hyper Curve Coaster	Velocity Park	Precision Rides Ltd.	Steel	160.00	1200.00	45.00	40.00	0	00:01:20	4.80	1500	Operational	2025-11-26 15:35:45	2025-11-26 15:35:45
19	Vertical Dive Test Coaster	Physics Lab Park	Concept Dynamics	Steel	80.00	500.00	20.00	18.00	0	00:01:00	8.00	800	Operational	2025-11-26 15:39:24	2025-11-26 15:39:24
25	Inverted Phantom	SkyPark	B&M	Inverted	120.00	800.00	30.00	28.00	4	00:01:45	4.20	1300	Operational	2025-11-26 15:50:42	2025-11-26 15:50:42
26	Inverted Phantom	SkyPark	B&M	Inverted	120.00	800.00	30.00	28.00	4	00:01:45	4.20	1300	Operational	2025-11-26 15:51:36	2025-11-26 15:51:36
100	Centrifugal Safety Coaster	Advanced Dynamics Park	Precision Rides Ltd.	Steel	200.00	1500.00	60.00	55.00	3	00:02:00	6.00	1800	Operational	2025-11-26 15:46:27	2025-11-26 15:46:27
101	Energy Transition Coaster	Research Test Park	Energy Dynamics Corp.	Steel	300.00	3000.00	100.00	90.00	1	00:10:00	7.00	1200	Operational	2025-11-26 15:46:27	2025-11-26 15:46:27
\.


--
-- Data for Name: track_segment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.track_segment (segment_id, coaster_id, segment_type, length, height, angle, radius, g_force, speed, notes, created_at, updated_at) FROM stdin;
1	1	Straight	200.00	10.00	\N	\N	1.00	80.00	Initial straight section	2025-01-23 22:41:42	2025-01-23 22:41:42
2	1	Drop	100.00	93.50	90.00	\N	4.50	153.00	Main drop section	2025-01-23 22:41:42	2025-01-23 22:41:42
3	2	Curve	150.00	50.00	45.00	100.00	3.00	120.00	High-speed curve	2025-01-23 22:41:42	2025-01-23 22:41:42
4	3	Loop	50.00	30.00	360.00	20.00	3.80	90.00	Vertical loop	2025-01-23 22:41:42	2025-01-23 22:41:42
5	4	Corkscrew	80.00	20.00	360.00	15.00	3.50	100.00	Double corkscrew	2025-01-23 22:41:42	2025-01-23 22:41:42
6	1	Loop	50.00	20.00	360.00	10.00	5.00	90.00	Test loop segment for safety calculation	2025-11-26 14:13:55	2025-11-26 14:13:55
7	2	Drop	120.00	50.00	90.00	\N	3.00	110.00	Safety test drop segment with 50m height and 3G force	2025-11-26 14:14:14	2025-11-26 14:14:14
8	3	Straight	1000000.00	10000.00	\N	\N	10.00	150.00	Extreme test segment: 1000 km length, 10 km height, 10G force	2025-11-26 14:14:35	2025-11-26 14:14:35
9	15	Drop	100.00	45.00	127.00	\N	4.20	100.00	Hypothetical over-vertical dive segment at 127 degrees for analysis	2025-11-26 15:31:56	2025-11-26 15:31:56
10	16	Curve	60.00	15.00	45.00	10.00	6.20	100.00	High-G tight curve with radius below theoretical minimum for given speed	2025-11-26 15:33:43	2025-11-26 15:33:43
11	17	Drop	2000.00	60000.00	75.00	50.00	6.50	150.00	Extreme high-energy drop segment for energy-change test (>1e9 J).	2025-11-26 15:35:17	2025-11-26 15:35:17
12	18	Curve	80.00	12.00	50.00	8.00	4.90	120.00	High-speed tight-radius curve segment (<10 m radius, >100 km/h speed).	2025-11-26 15:35:45	2025-11-26 15:35:45
13	19	Drop	10.00	-0.10	180.00	\N	8.00	5.10	Hypothetical vertical dive segment at 180 degrees for terminal velocity anomaly test	2025-11-26 15:39:24	2025-11-26 15:39:24
1000	100	Corkscrew	80.00	20.00	60.00	10.00	5.50	2000.00	Corkscrew segment with very high speed and small radius for centrifugal safety factor test	2025-11-26 15:46:28	2025-11-26 15:46:28
1001	101	Straight	100.00	0.00	0.00	\N	1.00	0.00	Start segment with low height and zero speed for energy change rate test	2025-11-26 15:46:28	2025-11-26 15:46:28
1002	101	Straight	100.00	1000000.00	10.00	\N	8.00	300.00	Next segment with very high height and high speed for large energy change rate	2025-11-26 15:46:28	2025-11-26 15:46:28
1003	100	Straight	40.00	15.00	0.00	\N	4.50	220.00	High-speed straight segment with short length for critical straight-segment detection	2025-11-26 15:46:28	2025-11-26 15:46:28
1004	100	Drop	120.00	60.00	70.00	\N	3.80	40.00	Drop segment with high height and relatively low speed for energy efficiency evaluation	2025-11-26 15:46:28	2025-11-26 15:46:28
1005	100	Loop	60.00	25.00	360.00	10.00	6.20	150.00	Loop segment with high speed and small radius for centripetal power consumption analysis	2025-11-26 15:46:28	2025-11-26 15:46:28
1006	5	Curve	70.00	18.00	60.00	15.00	3.80	110.00	High-angle high-G curve segment for safety analysis	2025-11-26 15:55:24	2025-11-26 15:55:24
1007	2	Straight	50.00	60.00	90.00	30.00	4.50	1300.00	Vertical ascent segment exceeding sound speed	2025-11-26 15:56:59	2025-11-26 15:56:59
\.


--
-- Name: maintenance_record maintenance_record_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.maintenance_record
    ADD CONSTRAINT maintenance_record_pkey PRIMARY KEY (maintenance_id);


--
-- Name: passenger_feedback passenger_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.passenger_feedback
    ADD CONSTRAINT passenger_feedback_pkey PRIMARY KEY (feedback_id);


--
-- Name: roller_coaster roller_coaster_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.roller_coaster
    ADD CONSTRAINT roller_coaster_pkey PRIMARY KEY (coaster_id);


--
-- Name: track_segment track_segment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.track_segment
    ADD CONSTRAINT track_segment_pkey PRIMARY KEY (segment_id);


--
-- PostgreSQL database dump complete
--

