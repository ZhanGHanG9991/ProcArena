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
-- Name: Web_client_accelerator; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."Web_client_accelerator" (
    id integer NOT NULL,
    name text,
    "Operating_system" text,
    "Client" text,
    "Connection" text
);


ALTER TABLE public."Web_client_accelerator" OWNER TO postgres;

--
-- Name: accelerator_compatible_browser; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.accelerator_compatible_browser (
    accelerator_id integer NOT NULL,
    browser_id integer NOT NULL,
    compatible_since_year integer
);


ALTER TABLE public.accelerator_compatible_browser OWNER TO postgres;

--
-- Name: browser; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.browser (
    id integer NOT NULL,
    name text,
    market_share real
);


ALTER TABLE public.browser OWNER TO postgres;

--
-- Data for Name: Web_client_accelerator; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."Web_client_accelerator" (id, name, "Operating_system", "Client", "Connection") FROM stdin;
1	CACHEbox	Appliance (Linux)	End user, ISP	Broadband, Satellite, Wireless, Fiber, DSL
2	CProxy	Windows	user	up to 756kbit/s
3	Fasterfox	Windows, Mac, Linux and Mobile devices	user	Dialup, Wireless, Broadband, DSL
4	fasTun	Any	All	Any
5	Freewire	Windows, except NT and 95	ISP	Dial-up
6	Google Web Accelerator (discontinued)	Windows	user/Google server	Broadband
7	Heigh Speed	Windows	All	Any
8	Netfury	Windows, Mac	End User, ISP	Dial-up, Broadband, DSL, ISDN, Satellite, Wireless
9	Nitro	Windows, Mac	End User, ISP	Dial-up, Broadband, DSL, ISDN, Satellite, Wireless
10	ONSPEED	Windows, Mac and Mobile devices	user	Dialup, Wireless, Broadband, DSL
11	Opera Turbo	Android, Linux, Mac and Windows devices	user/Opera server	Any
12	Polipo	Unix (Linux, *BSD, Mac OS X, others), Windows	user/ISP	Any
13	Propel	Windows, Mac	End User, ISP	Dial, DSL, ISDN, Satellite, wireless
14	Proxyconn Web Accelerator	Windows, Mac, Mobile devices	user	Dialup, Wireless, Broadband, DSL
15	RabbIT	Any system with Java 1.6 VM available	ISP	Any
16	Squid	Unix (Linux, *BSD, Mac OS X, others), Windows	user/ISP	Any
17	Toonel	Windows, Linux, Mac OS, Symbian, WindowsMobile	user/ISP	Any
18	WinGate	Windows (2000 onwards)	All	Any
19	Ziproxy	Unix (Linux, *BSD, Mac OS X, others)	ISP	Any
\.


--
-- Data for Name: accelerator_compatible_browser; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.accelerator_compatible_browser (accelerator_id, browser_id, compatible_since_year) FROM stdin;
1	1	1995
1	2	1996
2	3	1996
2	4	2000
3	1	2005
3	2	2007
3	3	2008
4	4	2009
9	1	2010
\.


--
-- Data for Name: browser; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.browser (id, name, market_share) FROM stdin;
1	Internet Explorer	28.96
2	Firefox	18.11
3	Safari	8.54
4	Opera	1.2
\.


--
-- Name: Web_client_accelerator Web_client_accelerator_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."Web_client_accelerator"
    ADD CONSTRAINT "Web_client_accelerator_pkey" PRIMARY KEY (id);


--
-- Name: accelerator_compatible_browser accelerator_compatible_browser_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.accelerator_compatible_browser
    ADD CONSTRAINT accelerator_compatible_browser_pkey PRIMARY KEY (accelerator_id, browser_id);


--
-- Name: browser browser_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.browser
    ADD CONSTRAINT browser_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

