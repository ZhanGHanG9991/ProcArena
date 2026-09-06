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
-- Name: book_club; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book_club (
    book_club_id integer NOT NULL,
    "Year" integer,
    "Author_or_Editor" text,
    "Book_Title" text,
    "Publisher" text,
    "Category" text,
    "Result" text
);


ALTER TABLE public.book_club OWNER TO postgres;

--
-- Name: culture_company; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.culture_company (
    "Company_name" text NOT NULL,
    "Type" text,
    "Incorporated_in" text,
    "Group_Equity_Shareholding" real,
    book_club_id text,
    movie_id text
);


ALTER TABLE public.culture_company OWNER TO postgres;

--
-- Name: movie; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.movie (
    movie_id integer NOT NULL,
    "Title" text,
    "Year" integer,
    "Director" text,
    "Budget_million" real,
    "Gross_worldwide" integer
);


ALTER TABLE public.movie OWNER TO postgres;

--
-- Data for Name: book_club; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.book_club (book_club_id, "Year", "Author_or_Editor", "Book_Title", "Publisher", "Category", "Result") FROM stdin;
1	1989	Michael Nava	Goldenboy	Alyson	Gay M/SF	Won [A ]
2	1989	Donald Ward	Death Takes the Stage	St. Martin's Press	Gay M/SF	Nom
3	1989	Michael Bishop	Unicorn Mountain	William Morrow	Gay M/SF	Nom
4	1989	Joseph Hansen	Obedience	Mysterious Press	Gay M/SF	Nom
5	1989	George Baxt	Whoӳ Next	International Polygonics	Gay M/SF	Nom
6	1989	Antoinette Azolakov	Skiptrace	Banned Books	Lesb. M/SF	Won
7	1989	Claire McNab	Lessons In Murder	Naiad Press	Lesb. M/SF	Nom
8	1989	Judy Grahn	Mundaneӳ World	Crossing Press	Lesb. M/SF	Nom
9	1989	Dolores Klaich	Heavy Gilt	Naiad Press	Lesb. M/SF	Nom
10	1989	Sandy Bayer	The Crystal Curtain	Alyson	Lesb. M/SF	Nom
11	1990	Jeffrey N. McMahan	Somewhere in the Night	Alyson	Gay SF/F	Won [B ]
12	1990	Thom Nickels	Walking Water / After All This	Banned Books	Gay SF/F	Nom
\.


--
-- Data for Name: culture_company; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.culture_company ("Company_name", "Type", "Incorporated_in", "Group_Equity_Shareholding", book_club_id, movie_id) FROM stdin;
Culture China	Corporate	China	18.77	1	2
Culture China Cargo	Joint Venture	China	49	2	3
Culture Hong Kong	Joint Venture	Hong Kong	60	3	4
Dragonair	Subsidiary	Hong Kong	100	5	7
Cathay Pacific Culture	Subsidiary	Hong Kong	100	5	5
Cathay Pacific Culture Services (HK) Limited	Subsidiary	Hong Kong	100	6	6
\.


--
-- Data for Name: movie; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.movie (movie_id, "Title", "Year", "Director", "Budget_million", "Gross_worldwide") FROM stdin;
1	The Boondock Saints	1999	Troy Duffy	6	30471
2	The Big Kahuna	1999	John Swanbeck	7	3728888
3	Storm Catcher	1999	Anthony Hickox	5	40500
4	Jill Rips	2000	Anthony Hickox	4	456774
5	The Whole Nine Yards	2000	Jonathan Lynn	41.3	106371651
6	Battlefield Earth	2000	Roger Christian	44	29725663
7	Get Carter	2000	Stephen Kay	63.6	19412993
8	The Art of War	2000	Christian Duguay	60	40400425
9	Agent Red	2000	Damian Lee	47	543356
10	3000 Miles to Graceland	2001	Demian Lichtenstein	62	18720175
\.


--
-- Name: book_club book_club_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_club
    ADD CONSTRAINT book_club_pkey PRIMARY KEY (book_club_id);


--
-- Name: culture_company culture_company_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.culture_company
    ADD CONSTRAINT culture_company_pkey PRIMARY KEY ("Company_name");


--
-- Name: movie movie_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.movie
    ADD CONSTRAINT movie_pkey PRIMARY KEY (movie_id);


--
-- PostgreSQL database dump complete
--

