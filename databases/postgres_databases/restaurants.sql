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
-- Name: GEOGRAPHIC; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."GEOGRAPHIC" (
    "CITY_NAME" text NOT NULL,
    "COUNTY" text,
    "REGION" text
);


ALTER TABLE public."GEOGRAPHIC" OWNER TO postgres;

--
-- Name: LOCATION; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."LOCATION" (
    "RESTAURANT_ID" integer NOT NULL,
    "HOUSE_NUMBER" integer,
    "STREET_NAME" text,
    "CITY_NAME" text
);


ALTER TABLE public."LOCATION" OWNER TO postgres;

--
-- Name: RESTAURANT; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."RESTAURANT" (
    "ID" integer NOT NULL,
    "NAME" text,
    "FOOD_TYPE" text,
    "CITY_NAME" text,
    "RATING" real
);


ALTER TABLE public."RESTAURANT" OWNER TO postgres;

--
-- Data for Name: GEOGRAPHIC; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."GEOGRAPHIC" ("CITY_NAME", "COUNTY", "REGION") FROM stdin;
\.


--
-- Data for Name: LOCATION; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."LOCATION" ("RESTAURANT_ID", "HOUSE_NUMBER", "STREET_NAME", "CITY_NAME") FROM stdin;
\.


--
-- Data for Name: RESTAURANT; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."RESTAURANT" ("ID", "NAME", "FOOD_TYPE", "CITY_NAME", "RATING") FROM stdin;
\.


--
-- Name: GEOGRAPHIC GEOGRAPHIC_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."GEOGRAPHIC"
    ADD CONSTRAINT "GEOGRAPHIC_pkey" PRIMARY KEY ("CITY_NAME");


--
-- Name: LOCATION LOCATION_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."LOCATION"
    ADD CONSTRAINT "LOCATION_pkey" PRIMARY KEY ("RESTAURANT_ID");


--
-- Name: RESTAURANT RESTAURANT_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."RESTAURANT"
    ADD CONSTRAINT "RESTAURANT_pkey" PRIMARY KEY ("ID");


--
-- PostgreSQL database dump complete
--

