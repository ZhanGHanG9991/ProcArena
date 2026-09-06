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
-- Name: item; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item (
    i_id integer NOT NULL,
    title text
);


ALTER TABLE public.item OWNER TO postgres;

--
-- Name: review; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.review (
    a_id integer NOT NULL,
    u_id integer,
    i_id integer,
    rating integer,
    rank integer
);


ALTER TABLE public.review OWNER TO postgres;

--
-- Name: trust; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.trust (
    source_u_id integer,
    target_u_id integer,
    trust integer
);


ALTER TABLE public.trust OWNER TO postgres;

--
-- Name: useracct; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.useracct (
    u_id integer NOT NULL,
    name text
);


ALTER TABLE public.useracct OWNER TO postgres;

--
-- Data for Name: item; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.item (i_id, title) FROM stdin;
0	pear
1	orange
2	apple
3	shampoo
4	avocado
5	comb
6	blue hoodie
7	cup
\.


--
-- Data for Name: review; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.review (a_id, u_id, i_id, rating, rank) FROM stdin;
1	1	1	10	1
2	2	1	5	2
3	1	4	7	3
4	2	7	10	7
5	2	5	7	4
6	1	3	5	5
7	2	7	6	6
\.


--
-- Data for Name: trust; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.trust (source_u_id, target_u_id, trust) FROM stdin;
1	2	10
1	3	6
2	4	8
3	6	10
7	2	3
7	5	2
7	3	4
6	2	1
1	5	7
\.


--
-- Data for Name: useracct; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.useracct (u_id, name) FROM stdin;
1	Helen
2	Mark
3	Terry
4	Nancy
5	Rosie
6	Roxi
7	Emily
\.


--
-- Name: item item_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT item_pkey PRIMARY KEY (i_id);


--
-- Name: review review_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.review
    ADD CONSTRAINT review_pkey PRIMARY KEY (a_id);


--
-- Name: useracct useracct_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.useracct
    ADD CONSTRAINT useracct_pkey PRIMARY KEY (u_id);


--
-- Name: idx_review_IDX_RATING_AID; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_review_IDX_RATING_AID" ON public.review USING btree (a_id);


--
-- Name: idx_review_IDX_RATING_IID; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_review_IDX_RATING_IID" ON public.review USING btree (i_id);


--
-- Name: idx_review_IDX_RATING_UID; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_review_IDX_RATING_UID" ON public.review USING btree (u_id);


--
-- Name: idx_trust_IDX_TRUST_SID; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_trust_IDX_TRUST_SID" ON public.trust USING btree (source_u_id);


--
-- Name: idx_trust_IDX_TRUST_TID; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX "idx_trust_IDX_TRUST_TID" ON public.trust USING btree (target_u_id);


--
-- PostgreSQL database dump complete
--

