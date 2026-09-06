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
-- Name: chip_model; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.chip_model (
    "Model_name" text NOT NULL,
    "Launch_year" real,
    "RAM_MiB" real,
    "ROM_MiB" real,
    "Slots" text,
    "WiFi" text,
    "Bluetooth" text
);


ALTER TABLE public.chip_model OWNER TO postgres;

--
-- Name: phone; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.phone (
    "Company_name" text,
    "Hardware_Model_name" text NOT NULL,
    "Accreditation_type" text,
    "Accreditation_level" text,
    "integer" text,
    chip_model text,
    screen_mode text
);


ALTER TABLE public.phone OWNER TO postgres;

--
-- Name: screen_mode; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.screen_mode (
    "Graphics_mode" real NOT NULL,
    "Char_cells" text,
    "Pixels" text,
    "Hardware_colours" real,
    used_kb real,
    map text,
    "Type" text
);


ALTER TABLE public.screen_mode OWNER TO postgres;

--
-- Data for Name: chip_model; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.chip_model ("Model_name", "Launch_year", "RAM_MiB", "ROM_MiB", "Slots", "WiFi", "Bluetooth") FROM stdin;
X5	2002	32	32	1CFII,1SD	No	No
X5 high end	2002	64	48	1CFII,1SD	No	No
X3 Basic	2003	32	32	1SD	No	No
X3 Advanced	2003	64	64	1SD	No	No
X3i	2003	64	64	1SD	802.11b	No
X30 low-end	2004	32	32	1SD	No	No
X30 mid-range	2004	64	64	1SD	802.11b	1.1
X30 high-end	2004	64	64	1SD	802.11b	1.1
X50 Standard	2004	64	64	1CFII,1SD	No	Yes
X50 Advanced	2004	64	128	1CFII,1SD	802.11b	Yes
X50v	2004	64	128	1CFII,1SD	802.11b	1.2
X51 low-end	2005	64	128	1CFII,1SD	No	1.2
X51 mid-range	2005	64	128	1CFII,1SD	802.11b	1.2
X51v	2005	64	256	1CFII,1SD	802.11b	1.2
\.


--
-- Data for Name: phone; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.phone ("Company_name", "Hardware_Model_name", "Accreditation_type", "Accreditation_level", "integer", chip_model, screen_mode) FROM stdin;
Sony Mobile Communications	XPERIA T, XPERIA J	Full	joyn Hot Fixes	Approved (awarded 15.11.12)	X5	1
LG Electronics	LG-P760	Full	joyn Hot Fixes	Approved (awarded 19.11.12)	X51v	3
Nokia Corporation	Lumia 920, Lumia 820, Lumia 620	Full	joyn Hot Fixes	Approved (awarded 05.12.12)	X5	4
Samsung Electronics Co Ltd	GT-I9300	Full	joyn	Approved (awarded 23.10.12)	X30 low-end	5
HTC Corporation	Z520e	Provisional	joyn	Approved (valid until 14.09.13)	X3i	6
Samsung Electronics Co Ltd	GT-I9100	Provisional	joyn	Approved (valid until 06.04.13)	X50 Advanced	1
Nokia Corporation	Nokia 700	Provisional	joyn	Approved (valid until 03.05.13)	X5	2
Huawei Technologies Co.Ltd.	U8815 Asura	Provisional	joyn	Approved (valid until 03.05.13)	X50 Standard	3
\.


--
-- Data for Name: screen_mode; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.screen_mode ("Graphics_mode", "Char_cells", "Pixels", "Hardware_colours", used_kb, map, "Type") FROM stdin;
0	80 × 32	640 × 256	2	20	3000–7FFF	Graphics
1	40 × 32	320 × 256	4	20	3000–7FFF	Graphics
2	20 × 32	160 × 256	8	20	3000–7FFF	Graphics
3	80 × 25	640 × 200	2	16	4000–7FFF	text
4	40 × 32	320 × 256	2	10	5800–7FFF	Graphics
5	20 × 32	160 × 256	4	10	5800–7FFF	Graphics
6	40 × 25	320 × 200	2	8	6000–7FFF	text
\.


--
-- Name: chip_model chip_model_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.chip_model
    ADD CONSTRAINT chip_model_pkey PRIMARY KEY ("Model_name");


--
-- Name: phone phone_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.phone
    ADD CONSTRAINT phone_pkey PRIMARY KEY ("Hardware_Model_name");


--
-- Name: screen_mode screen_mode_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.screen_mode
    ADD CONSTRAINT screen_mode_pkey PRIMARY KEY ("Graphics_mode");


--
-- PostgreSQL database dump complete
--

