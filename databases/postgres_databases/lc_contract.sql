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
-- Name: addresses; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.addresses (
    address_id integer NOT NULL,
    line_1_number_building character varying(80),
    city character varying(50),
    zip_postcode character varying(20),
    state_province_county character varying(50),
    country character varying(50)
);


ALTER TABLE public.addresses OWNER TO postgres;

--
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: contacts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.contacts (
    contact_id integer NOT NULL,
    customer_id integer NOT NULL,
    gender character varying(1),
    first_name character varying(80),
    last_name character varying(50),
    contact_phone character varying(80)
);


ALTER TABLE public.contacts OWNER TO postgres;

--
-- Name: customer_address_history; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer_address_history (
    customer_id integer NOT NULL,
    address_id integer NOT NULL,
    date_from timestamp without time zone NOT NULL,
    date_to timestamp without time zone
);


ALTER TABLE public.customer_address_history OWNER TO postgres;

--
-- Name: customer_orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer_orders (
    order_id integer NOT NULL,
    customer_id integer NOT NULL,
    order_date timestamp without time zone NOT NULL,
    order_status_code character varying(15)
);


ALTER TABLE public.customer_orders OWNER TO postgres;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customers (
    customer_id integer NOT NULL,
    payment_method_code character varying(15),
    customer_number character varying(20),
    customer_name character varying(80),
    customer_address character varying(255),
    customer_phone character varying(80),
    customer_email character varying(80)
);


ALTER TABLE public.customers OWNER TO postgres;

--
-- Name: energy_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.energy_data (
    device_id integer,
    energy_saved numeric(10,2),
    "timestamp" timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.energy_data OWNER TO postgres;

--
-- Name: fuzzy_membership; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fuzzy_membership (
    id integer NOT NULL,
    variable_name character varying(50),
    membership_level character varying(50),
    threshold_value numeric(10,2)
);


ALTER TABLE public.fuzzy_membership OWNER TO postgres;

--
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    order_item_id integer NOT NULL,
    order_id integer NOT NULL,
    product_id integer NOT NULL,
    order_quantity character varying(80)
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    product_id integer NOT NULL,
    product_type_code character varying(15),
    product_name character varying(80),
    product_price double precision
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Data for Name: addresses; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.addresses (address_id, line_1_number_building, city, zip_postcode, state_province_county, country) FROM stdin;
1	4315 Kerluke Canyon Apt. 800	Hertafurt	740	Nevada	USA
2	319 Kozey Highway Suite 973	Edgardoberg	282	Colorado	USA
3	592 Frederique Ridge	Gilbertmouth	167	Virginia	USA
4	01868 Laverna Green	Lake Floyd	041	Oklahoma	USA
5	6017 Price Greens	Gibsonfurt	873	District of Columbia	USA
6	037 Luella Path	North Jairo	126	Maryland	USA
7	044 Greenfelder Fort	East Rickey	564	Louisiana	USA
8	2676 Connelly Islands Apt. 199	West Kaiatown	770	Oregon	USA
9	6830 Alexanne Forks Apt. 925	Agustinstad	248	Illinois	USA
10	918 Lauren Drive	Gleasonland	116	Kentucky	USA
11	70345 Marvin Glens Apt. 669	Lake Katheryn	505	Kentucky	USA
12	65854 McKenzie Tunnel	North Lisandroport	202	Maine	USA
13	494 Bruen Radial Apt. 723	Estaland	381	Idaho	USA
14	794 Doyle Lake Apt. 531	West Muriel	571	Vermont	USA
15	9590 Rogahn Point Apt. 466	Port Montytown	037	SouthDakota	USA
\.


--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: contacts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.contacts (contact_id, customer_id, gender, first_name, last_name, contact_phone) FROM stdin;
\.


--
-- Data for Name: customer_address_history; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer_address_history (customer_id, address_id, date_from, date_to) FROM stdin;
\.


--
-- Data for Name: customer_orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer_orders (order_id, customer_id, order_date, order_status_code) FROM stdin;
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customers (customer_id, payment_method_code, customer_number, customer_name, customer_address, customer_phone, customer_email) FROM stdin;
\.


--
-- Data for Name: energy_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.energy_data (device_id, energy_saved, "timestamp") FROM stdin;
\.


--
-- Data for Name: fuzzy_membership; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fuzzy_membership (id, variable_name, membership_level, threshold_value) FROM stdin;
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (order_item_id, order_id, product_id, order_quantity) FROM stdin;
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (product_id, product_type_code, product_name, product_price) FROM stdin;
\.


--
-- Name: addresses addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT addresses_pkey PRIMARY KEY (address_id);


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: contacts contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_pkey PRIMARY KEY (contact_id);


--
-- Name: customer_orders customer_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer_orders
    ADD CONSTRAINT customer_orders_pkey PRIMARY KEY (order_id);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (customer_id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (product_id);


--
-- PostgreSQL database dump complete
--

