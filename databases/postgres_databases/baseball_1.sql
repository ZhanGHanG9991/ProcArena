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
-- Name: all_star; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.all_star (
    player_id text,
    year integer,
    game_num integer,
    game_id text,
    team_id text,
    league_id text,
    gp real,
    starting_pos real
);


ALTER TABLE public.all_star OWNER TO postgres;

--
-- Name: appearances; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.appearances (
    year integer,
    team_id text,
    league_id text,
    player_id text,
    g_all real,
    gs text,
    g_batting integer,
    g_defense real,
    g_p integer,
    g_c integer,
    g_1b integer,
    g_2b integer,
    g_3b integer,
    g_ss integer,
    g_lf integer,
    g_cf integer,
    g_rf integer,
    g_of integer,
    g_dh text,
    g_ph text,
    g_pr text
);


ALTER TABLE public.appearances OWNER TO postgres;

--
-- Name: batting; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.batting (
    player_id text,
    year integer,
    stint integer,
    team_id text,
    league_id text,
    g integer,
    ab real,
    r real,
    h real,
    "real" real,
    triple real,
    hr real,
    rbi real,
    sb real,
    cs real,
    bb real,
    so real,
    ibb text,
    hbp text,
    sh text,
    sf text,
    g_idp text
);


ALTER TABLE public.batting OWNER TO postgres;

--
-- Name: batting_postseason; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.batting_postseason (
    year integer,
    round text,
    player_id text,
    team_id text,
    league_id text,
    g integer,
    ab integer,
    r integer,
    h integer,
    "real" integer,
    triple integer,
    hr integer,
    rbi integer,
    sb integer,
    cs text,
    bb integer,
    so integer,
    ibb real,
    hbp text,
    sh text,
    sf text,
    g_idp text
);


ALTER TABLE public.batting_postseason OWNER TO postgres;

--
-- Name: college; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.college (
    college_id text,
    name_full text,
    city text,
    state text,
    country text
);


ALTER TABLE public.college OWNER TO postgres;

--
-- Name: fielding; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fielding (
    player_id text,
    year integer,
    stint integer,
    team_id text,
    league_id text,
    pos text,
    g integer,
    gs text,
    inn_outs text,
    po real,
    a real,
    e real,
    dp real,
    pb text,
    wp text,
    sb text,
    cs text,
    zr text
);


ALTER TABLE public.fielding OWNER TO postgres;

--
-- Name: fielding_outfield; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fielding_outfield (
    player_id text,
    year integer,
    stint integer,
    glf real,
    gcf real,
    grf real
);


ALTER TABLE public.fielding_outfield OWNER TO postgres;

--
-- Name: fielding_postseason; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fielding_postseason (
    player_id text,
    year integer,
    team_id text,
    league_id text,
    round text,
    pos text,
    g integer,
    gs real,
    inn_outs real,
    po integer,
    a integer,
    e integer,
    dp integer,
    tp integer,
    pb text,
    sb text,
    cs text
);


ALTER TABLE public.fielding_postseason OWNER TO postgres;

--
-- Name: hall_of_fame; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.hall_of_fame (
    player_id text,
    yearid integer,
    votedby text,
    ballots real,
    needed real,
    votes real,
    inducted text,
    category text,
    needed_note text
);


ALTER TABLE public.hall_of_fame OWNER TO postgres;

--
-- Name: home_game; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.home_game (
    year integer,
    league_id text,
    team_id text,
    park_id text,
    span_first text,
    span_last text,
    games integer,
    openings integer,
    attendance integer
);


ALTER TABLE public.home_game OWNER TO postgres;

--
-- Name: manager; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manager (
    player_id text,
    year integer,
    team_id text,
    league_id text,
    inseason integer,
    g integer,
    w integer,
    l integer,
    rank real,
    plyr_mgr text
);


ALTER TABLE public.manager OWNER TO postgres;

--
-- Name: manager_award; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manager_award (
    player_id text,
    award_id text,
    year integer,
    league_id text,
    tie text,
    notes text
);


ALTER TABLE public.manager_award OWNER TO postgres;

--
-- Name: manager_award_vote; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manager_award_vote (
    award_id text,
    year integer,
    league_id text,
    player_id text,
    points_won integer,
    points_max integer,
    votes_first integer
);


ALTER TABLE public.manager_award_vote OWNER TO postgres;

--
-- Name: manager_half; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manager_half (
    player_id text,
    year integer,
    team_id text,
    league_id text,
    inseason integer,
    half integer,
    g integer,
    w integer,
    l integer,
    rank integer
);


ALTER TABLE public.manager_half OWNER TO postgres;

--
-- Name: park; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.park (
    park_id text,
    park_name text,
    park_alias text,
    city text,
    state text,
    country text
);


ALTER TABLE public.park OWNER TO postgres;

--
-- Name: pitching; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pitching (
    player_id text,
    year integer,
    stint integer,
    team_id text,
    league_id text,
    w integer,
    l integer,
    g integer,
    gs integer,
    cg integer,
    sho integer,
    sv integer,
    ipouts real,
    h integer,
    er integer,
    hr integer,
    bb integer,
    so integer,
    baopp text,
    era real,
    ibb text,
    wp text,
    hbp text,
    bk integer,
    bfp text,
    gf text,
    r integer,
    sh text,
    sf text,
    g_idp text
);


ALTER TABLE public.pitching OWNER TO postgres;

--
-- Name: pitching_postseason; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pitching_postseason (
    player_id text,
    year integer,
    round text,
    team_id text,
    league_id text,
    w integer,
    l integer,
    g integer,
    gs integer,
    cg integer,
    sho integer,
    sv integer,
    ipouts integer,
    h integer,
    er integer,
    hr integer,
    bb integer,
    so integer,
    baopp text,
    era real,
    ibb text,
    wp text,
    hbp text,
    bk text,
    bfp text,
    gf integer,
    r integer,
    sh text,
    sf text,
    g_idp text
);


ALTER TABLE public.pitching_postseason OWNER TO postgres;

--
-- Name: player; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player (
    player_id text,
    birth_year real,
    birth_month text,
    birth_day text,
    birth_country text,
    birth_state text,
    birth_city text,
    death_year text,
    death_month text,
    death_day text,
    death_country text,
    death_state text,
    death_city text,
    name_first text,
    name_last text,
    name_given text,
    weight text,
    height text,
    bats text,
    throws text,
    debut text,
    final_game text,
    retro_id text,
    bbref_id text
);


ALTER TABLE public.player OWNER TO postgres;

--
-- Name: player_award; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player_award (
    player_id text,
    award_id text,
    year integer,
    league_id text,
    tie text,
    notes text
);


ALTER TABLE public.player_award OWNER TO postgres;

--
-- Name: player_award_vote; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player_award_vote (
    award_id text,
    year integer,
    league_id text,
    player_id text,
    points_won real,
    points_max integer,
    votes_first real
);


ALTER TABLE public.player_award_vote OWNER TO postgres;

--
-- Name: player_college; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.player_college (
    player_id text,
    college_id text,
    year integer
);


ALTER TABLE public.player_college OWNER TO postgres;

--
-- Name: postseason; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.postseason (
    year integer,
    round text,
    team_id_winner text,
    league_id_winner text,
    team_id_loser text,
    league_id_loser text,
    wins integer,
    losses integer,
    ties integer
);


ALTER TABLE public.postseason OWNER TO postgres;

--
-- Name: salary; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.salary (
    year integer,
    team_id text,
    league_id text,
    player_id text,
    salary integer
);


ALTER TABLE public.salary OWNER TO postgres;

--
-- Name: team; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team (
    year integer,
    league_id text,
    team_id text,
    franchise_id text,
    div_id text,
    rank integer,
    g integer,
    ghome text,
    w integer,
    l integer,
    div_win text,
    wc_win text,
    lg_win text,
    ws_win text,
    r integer,
    ab integer,
    h integer,
    "real" integer,
    triple integer,
    hr integer,
    bb integer,
    so text,
    sb text,
    cs text,
    hbp text,
    sf text,
    ra integer,
    er integer,
    era text,
    cg integer,
    sho integer,
    sv integer,
    ipouts integer,
    ha integer,
    hra integer,
    bba integer,
    soa integer,
    e integer,
    dp text,
    fp text,
    name text,
    park text,
    attendance text,
    bpf integer,
    ppf integer,
    team_id_br text,
    team_id_lahman45 text,
    team_id_retro text
);


ALTER TABLE public.team OWNER TO postgres;

--
-- Name: team_franchise; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_franchise (
    franchise_id text,
    franchise_name text,
    active text,
    na_assoc text
);


ALTER TABLE public.team_franchise OWNER TO postgres;

--
-- Name: team_half; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.team_half (
    year integer,
    league_id text,
    team_id text,
    half integer,
    div_id text,
    div_win text,
    rank integer,
    g integer,
    w integer,
    l integer
);


ALTER TABLE public.team_half OWNER TO postgres;

--
-- Data for Name: all_star; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.all_star (player_id, year, game_num, game_id, team_id, league_id, gp, starting_pos) FROM stdin;
gomezle01	1933	0	ALS193307060	NYA	AL	1	1
ferreri01	1933	0	ALS193307060	BOS	AL	1	2
gehrilo01	1933	0	ALS193307060	NYA	AL	1	3
gehrich01	1933	0	ALS193307060	DET	AL	1	4
dykesji01	1933	0	ALS193307060	CHA	AL	1	5
cronijo01	1933	0	ALS193307060	WS1	AL	1	6
chapmbe01	1933	0	ALS193307060	NYA	AL	1	7
simmoal01	1933	0	ALS193307060	CHA	AL	1	8
ruthba01	1933	0	ALS193307060	NYA	AL	1	9
hallabi01	1933	0	ALS193307060	SLN	NL	1	1
wilsoji01	1933	0	ALS193307060	SLN	NL	1	2
terrybi01	1933	0	ALS193307060	NY1	NL	1	3
friscfr01	1933	0	ALS193307060	SLN	NL	1	4
martipe01	1933	0	ALS193307060	SLN	NL	1	5
bartedi01	1933	0	ALS193307060	PHI	NL	1	6
hafeych01	1933	0	ALS193307060	CIN	NL	1	7
bergewa01	1933	0	ALS193307060	BSN	NL	1	8
kleinch01	1933	0	ALS193307060	PHI	NL	1	9
gomezle01	1934	0	NLS193407100	NYA	AL	1	1
dickebi01	1934	0	NLS193407100	NYA	AL	1	2
gehrilo01	1934	0	NLS193407100	NYA	AL	1	3
gehrich01	1934	0	NLS193407100	DET	AL	1	4
foxxji01	1934	0	NLS193407100	PHA	AL	1	5
cronijo01	1934	0	NLS193407100	WS1	AL	1	6
manushe01	1934	0	NLS193407100	WS1	AL	1	7
simmoal01	1934	0	NLS193407100	CHA	AL	1	8
ruthba01	1934	0	NLS193407100	NYA	AL	1	9
hubbeca01	1934	0	NLS193407100	NY1	NL	1	1
hartnga01	1934	0	NLS193407100	CHN	NL	1	2
terrybi01	1934	0	NLS193407100	NY1	NL	1	3
friscfr01	1934	0	NLS193407100	SLN	NL	1	4
traynpi01	1934	0	NLS193407100	PIT	NL	1	5
jackstr01	1934	0	NLS193407100	NY1	NL	1	6
medwijo01	1934	0	NLS193407100	SLN	NL	1	7
bergewa01	1934	0	NLS193407100	BSN	NL	1	8
cuyleki01	1934	0	NLS193407100	CHN	NL	1	9
gomezle01	1935	0	ALS193507080	NYA	AL	1	1
hemslro01	1935	0	ALS193507080	SLA	AL	1	2
gehrilo01	1935	0	ALS193507080	NYA	AL	1	3
gehrich01	1935	0	ALS193507080	DET	AL	1	4
foxxji01	1935	0	ALS193507080	PHA	AL	1	5
cronijo01	1935	0	ALS193507080	BOS	AL	1	6
johnsbo01	1935	0	ALS193507080	PHA	AL	1	7
simmoal01	1935	0	ALS193507080	CHA	AL	1	8
vosmijo01	1935	0	ALS193507080	CLE	AL	1	9
walkebi01	1935	0	ALS193507080	SLN	NL	1	1
wilsoji01	1935	0	ALS193507080	PHI	NL	1	2
terrybi01	1935	0	ALS193507080	NY1	NL	1	3
\.


--
-- Data for Name: appearances; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.appearances (year, team_id, league_id, player_id, g_all, gs, g_batting, g_defense, g_p, g_c, g_1b, g_2b, g_3b, g_ss, g_lf, g_cf, g_rf, g_of, g_dh, g_ph, g_pr) FROM stdin;
1871	BS1		barnero01	31		31	31	0	0	0	16	0	15	0	0	0	0			
1871	BS1		barrofr01	18		18	18	0	0	0	1	0	0	13	0	4	17			
1871	BS1		birdsda01	29		29	29	0	7	0	0	0	0	0	0	27	27			
1871	BS1		conefr01	19		19	19	0	0	0	0	0	0	18	0	1	18			
1871	BS1		gouldch01	31		31	31	0	0	30	0	0	0	0	0	1	1			
1871	BS1		jackssa01	16		16	16	0	0	0	14	0	1	0	1	0	1			
1871	BS1		mcveyca01	29		29	29	0	29	0	0	1	0	0	0	5	5			
1871	BS1		schafha01	31		31	31	0	0	0	0	31	0	0	0	0	0			
1871	BS1		spaldal01	31		31	31	31	0	0	0	0	0	0	9	0	9			
1871	BS1		wrighge01	16		16	16	0	0	1	0	0	15	0	0	0	0			
1871	BS1		wrighha01	31		31	31	9	0	0	0	0	1	0	30	0	30			
1871	CH1		brannmi01	3		3	3	0	0	0	0	3	0	0	0	0	0			
1871	CH1		duffyed01	26		26	26	0	0	0	0	1	26	0	0	0	0			
1871	CH1		foleyto01	18		18	18	0	4	0	0	1	0	2	9	5	16			
1871	CH1		hodesch01	28		28	28	0	20	0	0	10	1	0	3	1	4			
1871	CH1		kingma01	20		20	20	0	9	0	0	1	3	1	10	0	11			
1871	CH1		mcatebu01	26		26	26	0	0	26	0	0	0	0	0	0	0			
1871	CH1		pinkhed01	24		24	24	3	0	0	0	18	0	0	0	8	8			
1871	CH1		simmojo01	27		27	27	0	0	2	0	0	0	0	9	17	25			
1871	CH1		treacfr01	25		25	25	0	0	0	0	0	0	25	0	0	25			
1871	CH1		woodji01	28		28	28	0	0	0	28	0	0	0	0	0	0			
1871	CH1		zettlge01	28		28	28	28	0	0	0	0	0	0	0	3	3			
1871	CL1		allisar01	29		29	29	0	0	0	2	0	0	0	29	0	29			
1871	CL1		bassjo01	22		22	22	0	1	0	0	0	22	0	0	0	0			
1871	CL1		battijo01	1		1	1	0	0	0	0	0	0	0	0	1	1			
1871	CL1		carleji01	29		29	29	0	0	29	0	0	0	0	0	0	0			
1871	CL1		ewellge01	1		1	1	0	0	0	0	0	0	0	0	1	1			
1871	CL1		johnsca01	16		16	16	0	0	0	10	0	0	0	0	6	6			
1871	CL1		kimbage01	29		29	29	0	0	0	17	2	6	2	1	7	9			
1871	CL1		paborch01	29		29	29	7	0	0	0	0	0	28	0	0	28			
1871	CL1		prattal01	29		29	29	28	0	0	0	0	0	5	0	2	7			
1871	CL1		questjo01	3		3	3	0	0	0	2	0	1	0	0	0	0			
1871	CL1		suttoez01	29		29	29	0	1	0	0	29	0	0	1	1	2			
1871	CL1		whitede01	29		29	29	0	29	0	1	1	2	0	0	1	1			
1871	CL1		whiteel01	15		15	15	0	3	0	0	0	0	0	0	15	15			
1871	FW1		armstbo01	12		12	12	0	0	0	0	0	0	0	11	1	12			
1871	FW1		barrebi01	1		1	1	0	1	0	0	1	0	0	0	0	0			
1871	FW1		biermch01	1		1	1	0	0	1	0	0	0	0	0	0	0			
1871	FW1		careyto01	19		19	19	0	0	0	19	0	0	0	0	0	0			
1871	FW1		deaneha01	6		6	6	0	0	0	0	0	0	6	0	0	6			
1871	FW1		donnepe01	9		9	9	0	0	0	0	2	0	2	1	6	9			
1871	FW1		foranji01	19		19	19	0	0	16	0	0	0	3	1	0	4			
1871	FW1		goldswa01	19		19	19	0	2	0	0	8	14	0	0	0	0			
1871	FW1		halliji01	5		5	5	0	0	0	0	0	5	0	0	0	0			
1871	FW1		kellybi01	18		18	18	0	0	0	0	0	0	1	4	14	18			
1871	FW1		kohlehe01	3		3	3	0	2	2	0	1	0	0	0	0	0			
1871	FW1		lennobi01	12		12	12	0	12	0	0	0	2	0	0	1	1			
1871	FW1		mathebo01	19		19	19	19	0	0	0	0	0	0	0	0	0			
1871	FW1		mcderjo01	2		2	2	0	0	0	0	0	0	0	2	0	2			
1871	FW1		minched01	9		9	9	0	0	0	0	0	0	9	0	0	9			
1871	FW1		phelpne01	1		1	1	0	0	1	0	0	0	0	0	0	0			
1871	FW1		quinnpa02	5		5	5	0	5	0	0	0	0	0	0	0	0			
1871	FW1		selmafr01	14		14	14	0	5	0	0	14	2	0	0	0	0			
1871	NY2		eggleda01	33		33	33	0	0	0	0	0	0	0	33	0	33			
1871	NY2		fergubo01	33		33	33	1	5	0	11	20	0	0	0	0	0			
1871	NY2		fleetfr01	1		1	1	1	0	0	0	0	0	0	0	0	0			
1871	NY2		hatfijo01	33		33	33	0	0	0	7	2	0	24	0	0	24			
1871	NY2		highadi01	21		21	21	0	1	0	12	0	0	0	0	8	8			
1871	NY2		millsch01	32		32	32	0	29	0	0	1	0	0	0	4	4			
1871	NY2		patteda01	32		32	32	0	0	0	2	0	0	9	0	22	31			
1871	NY2		pearcdi01	33		33	33	0	0	0	0	0	33	0	0	0	0			
1871	NY2		smithch01	14		14	14	0	0	0	3	12	0	0	0	0	0			
1871	NY2		startjo01	33		33	33	0	0	33	0	0	0	0	0	0	0			
1871	NY2		woltery01	32		32	32	32	0	0	0	1	0	0	0	0	0			
1871	PH1		bechtge01	20		20	20	3	0	0	0	3	0	1	3	11	15			
1871	PH1		berkena01	1		1	1	0	0	0	0	0	0	0	0	1	1			
1871	PH1		berryto01	1		1	1	0	0	0	0	0	0	0	0	1	1			
1871	PH1		cuthbne01	28		28	28	0	1	0	0	0	0	27	0	0	27			
1871	PH1		fislewe01	28		28	28	0	0	26	2	0	0	0	0	0	0			
1871	PH1		heubege01	17		17	17	0	0	1	0	0	0	0	0	16	16			
1871	PH1		malonfe01	27		27	27	0	27	0	0	0	0	0	0	0	0			
1871	PH1		mcbridi01	25		25	25	25	0	0	0	0	0	0	0	0	0			
1871	PH1		meyerle01	26		26	26	1	0	0	0	26	0	0	0	0	0			
1871	PH1		prattto01	1		1	1	0	0	1	0	0	0	0	0	0	0			
1871	PH1		radcljo01	28		28	28	0	0	0	0	0	28	0	0	0	0			
1871	PH1		reachal01	26		26	26	0	0	0	26	0	0	0	0	0	0			
1871	PH1		senseco01	25		25	25	0	0	0	0	0	0	0	25	0	25			
1871	RC1		addybo01	25		25	25	0	0	0	22	0	3	0	0	0	0			
1871	RC1		ansonca01	25		25	25	0	5	1	2	20	0	1	0	0	1			
1871	RC1		barkeal01	1		1	1	0	0	0	0	0	0	1	0	0	1			
1871	RC1		birdge01	25		25	25	0	0	0	0	0	0	1	25	0	25			
1871	RC1		fishech01	25		25	25	24	0	2	1	0	0	0	0	0	0			
1871	RC1		fulmech01	16		16	16	0	0	1	0	0	16	0	0	0	0			
1871	RC1		hamra01	25		25	25	0	0	0	0	7	2	19	0	0	19			
1871	RC1		hastisc01	25		25	25	0	23	1	2	0	0	2	1	0	2			
1871	RC1		mackde01	25		25	25	3	0	24	0	0	1	1	0	0	1			
1871	RC1		sagerpo01	8		8	8	0	0	0	0	0	4	4	0	0	4			
1871	RC1		stirega01	25		25	25	0	0	0	0	0	0	0	0	25	25			
1871	TRO		abercda01	1		1	1	0	0	0	0	0	1	0	0	0	0			
1871	TRO		beaveed01	3		3	3	0	0	0	3	0	0	0	0	0	0			
1871	TRO		bellast01	29		29	29	0	0	0	0	28	1	0	0	0	0			
1871	TRO		connone01	7		7	7	0	0	4	0	0	0	0	0	3	3			
1871	TRO		cravebi01	27		27	27	0	3	2	18	0	4	0	0	1	1			
1871	TRO		flowedi01	21		21	21	1	0	0	1	0	20	0	0	0	0			
1871	TRO		flynncl01	29		29	29	0	0	19	1	1	0	0	0	8	8			
1871	TRO		kingst01	29		29	29	0	0	0	0	0	0	29	0	0	29			
1871	TRO		mcgeami01	29		29	29	0	26	0	0	0	3	0	0	0	0			
1871	TRO		mcmuljo01	29		29	29	29	0	0	0	0	1	0	0	0	0			
1871	TRO		pikeli01	28		28	28	0	0	4	7	0	0	0	0	18	18			
1871	TRO		yorkto01	29		29	29	0	0	0	0	0	0	0	29	0	29			
1871	WS3		allisdo01	27		27	27	0	27	0	0	0	0	0	0	0	0			
\.


--
-- Data for Name: batting; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.batting (player_id, year, stint, team_id, league_id, g, ab, r, h, "real", triple, hr, rbi, sb, cs, bb, so, ibb, hbp, sh, sf, g_idp) FROM stdin;
abercda01	1871	1	TRO		1	4	0	0	0	0	0	0	0	0	0	0					
addybo01	1871	1	RC1		25	118	30	32	6	0	0	13	8	1	4	0					
allisar01	1871	1	CL1		29	137	28	40	4	5	0	19	3	1	2	5					
allisdo01	1871	1	WS3		27	133	28	44	10	2	2	27	1	1	0	2					
ansonca01	1871	1	RC1		25	120	29	39	11	3	0	16	6	2	2	1					
armstbo01	1871	1	FW1		12	49	9	11	2	1	0	5	0	1	0	1					
barkeal01	1871	1	RC1		1	4	0	1	0	0	0	2	0	0	1	0					
barnero01	1871	1	BS1		31	157	66	63	10	9	0	34	11	6	13	1					
barrebi01	1871	1	FW1		1	5	1	1	1	0	0	1	0	0	0	0					
barrofr01	1871	1	BS1		18	86	13	13	2	1	0	11	1	0	0	0					
bassjo01	1871	1	CL1		22	89	18	27	1	10	3	18	0	1	3	4					
battijo01	1871	1	CL1		1	3	0	0	0	0	0	0	0	0	1	0					
bealsto01	1871	1	WS3		10	36	6	7	0	0	0	1	2	0	2	0					
beaveed01	1871	1	TRO		3	15	7	6	0	0	0	5	2	0	0	0					
bechtge01	1871	1	PH1		20	94	24	33	9	1	1	21	4	0	2	2					
bellast01	1871	1	TRO		29	128	26	32	3	3	0	23	4	4	9	2					
berkena01	1871	1	PH1		1	4	0	0	0	0	0	0	0	0	0	3					
berryto01	1871	1	PH1		1	4	0	1	0	0	0	0	0	0	0	0					
berthha01	1871	1	WS3		17	73	17	17	1	1	0	8	3	1	4	2					
biermch01	1871	1	FW1		1	2	0	0	0	0	0	0	0	0	1	0					
birdge01	1871	1	RC1		25	106	19	28	2	5	0	13	1	0	3	2					
birdsda01	1871	1	BS1		29	152	51	46	3	3	0	24	6	0	4	4					
brainas01	1871	1	WS3		30	134	24	30	4	0	0	21	4	0	7	2					
brannmi01	1871	1	CH1		3	14	2	1	0	0	0	0	0	0	0	0					
burrohe01	1871	1	WS3		12	63	11	15	2	3	1	14	0	0	1	1					
careyto01	1871	1	FW1		19	87	16	20	2	0	0	10	5	0	2	1					
carleji01	1871	1	CL1		29	127	31	32	8	1	0	18	2	1	8	3					
conefr01	1871	1	BS1		19	77	17	20	3	1	0	16	12	1	8	2					
connone01	1871	1	TRO		7	33	6	7	0	0	0	2	0	0	0	0					
cravebi01	1871	1	TRO		27	118	26	38	8	1	0	26	6	3	3	0					
cuthbne01	1871	1	PH1		28	150	47	37	7	5	3	30	16	2	10	2					
deaneha01	1871	1	FW1		6	22	3	4	0	1	0	2	0	0	2	0					
donnepe01	1871	1	FW1		9	34	7	7	1	1	0	3	0	0	1	2					
duffyed01	1871	1	CH1		26	121	30	28	5	0	0	15	11	4	3	2					
eggleda01	1871	1	NY2		33	147	37	47	7	3	0	18	14	3	4	3					
ewellge01	1871	1	CL1		1	3	0	0	0	0	0	0	0	0	0	0					
fergubo01	1871	1	NY2		33	158	30	38	6	1	0	25	4	4	3	2					
fishech01	1871	1	RC1		25	123	24	28	3	3	1	22	1	2	3	1					
fislewe01	1871	1	PH1		28	147	43	41	8	2	0	16	6	3	3	2					
fleetfr01	1871	1	NY2		1	6	1	2	0	0	0	1	0	0	0	0					
flowedi01	1871	1	TRO		21	105	39	33	5	4	0	18	8	2	4	0					
flynncl01	1871	1	TRO		29	142	43	48	6	1	0	27	3	3	4	2					
foleyto01	1871	1	CH1		18	84	18	22	3	1	0	13	1	4	3	2					
foranji01	1871	1	FW1		19	89	21	31	1	3	1	18	1	0	2	1					
forceda01	1871	1	WS3		32	162	45	45	9	4	0	29	8	0	4	0					
fulmech01	1871	1	RC1		16	63	11	17	1	3	0	3	0	0	5	1					
glennjo01	1871	1	WS3		26	120	25	37	3	2	0	21	1	1	3	1					
goldswa01	1871	1	FW1		19	88	8	18	1	0	0	12	0	0	4	2					
gouldch01	1871	1	BS1		31	151	38	43	9	2	2	32	6	2	3	1					
hallge01	1871	1	WS3		32	136	31	40	3	3	2	17	2	1	8	0					
halliji01	1871	1	FW1		5	25	7	5	0	0	0	2	1	1	2	0					
hamra01	1871	1	RC1		25	113	25	28	4	0	0	12	6	2	1	7					
hastisc01	1871	1	RC1		25	118	27	30	6	4	0	20	11	2	2	4					
hatfijo01	1871	1	NY2		33	168	41	43	3	2	0	22	10	3	4	0					
heubege01	1871	1	PH1		17	75	18	23	4	2	0	13	1	0	2	0					
highadi01	1871	1	NY2		21	94	21	34	3	1	0	9	3	2	2	0					
hodesch01	1871	1	CH1		28	130	32	36	4	1	2	25	3	0	7	0					
jackssa01	1871	1	BS1		16	76	17	17	5	3	0	11	0	1	1	4					
johnsca01	1871	1	CL1		16	67	10	15	1	0	0	7	1	0	0	1					
kellybi01	1871	1	FW1		18	67	16	15	1	1	0	7	0	0	6	1					
kimbage01	1871	1	CL1		29	131	18	25	1	0	0	9	5	1	3	2					
kingma01	1871	1	CH1		20	101	23	21	1	0	2	16	5	0	8	1					
kingst01	1871	1	TRO		29	144	45	57	10	6	0	34	3	3	1	1					
kohlehe01	1871	1	FW1		3	12	0	2	1	0	0	1	0	0	0	0					
lennobi01	1871	1	FW1		12	48	5	11	3	0	0	5	1	0	1	0					
leonaan01	1871	1	WS3		31	148	33	43	8	3	0	30	14	3	3	1					
mackde01	1871	1	RC1		25	122	34	30	7	1	0	17	12	0	8	7					
malonfe01	1871	1	PH1		27	134	33	46	7	1	1	33	9	3	9	4					
mathebo01	1871	1	FW1		19	89	15	24	3	1	0	10	2	1	2	0					
mcatebu01	1871	1	CH1		26	135	34	37	8	2	0	10	5	3	5	2					
mcbridi01	1871	1	PH1		25	132	36	31	3	0	0	17	4	0	7	1					
mcderjo01	1871	1	FW1		2	8	3	2	0	0	0	1	1	0	1	1					
mcgeami01	1871	1	TRO		29	148	42	39	4	0	0	12	20	4	6	0					
mcmuljo01	1871	1	TRO		29	136	38	38	0	5	0	32	11	1	8	6					
mcveyca01	1871	1	BS1		29	153	43	66	9	5	0	43	6	0	1	2					
meyerle01	1871	1	PH1		26	130	45	64	9	3	4	40	4	0	2	1					
millsch01	1871	1	NY2		32	146	27	36	4	3	0	22	2	0	1	0					
millsev01	1871	1	WS3		32	157	38	43	6	4	1	24	2	3	3	1					
minched01	1871	1	FW1		9	36	4	8	0	0	0	5	1	0	0	0					
nortofr01	1871	1	WS3		1	1	0	0	0	0	0	0	0	0	0	1					
paborch01	1871	1	CL1		29	142	24	42	2	4	0	18	1	0	1	3					
patteda01	1871	1	NY2		32	151	31	31	2	0	0	13	2	1	1	0					
pearcdi01	1871	1	NY2		33	163	31	44	5	0	0	20	0	0	4	1					
phelpne01	1871	1	FW1		1	3	0	0	0	0	0	0	0	0	1	0					
pikeli01	1871	1	TRO		28	130	43	49	10	7	4	39	3	2	5	7					
pinkhed01	1871	1	CH1		24	95	27	25	5	5	1	17	5	2	18	3					
prattal01	1871	1	CL1		29	130	31	34	6	8	0	20	1	0	1	0					
prattto01	1871	1	PH1		1	6	2	2	0	0	0	1	0	0	0	0					
questjo01	1871	1	CL1		3	13	1	3	1	0	0	2	0	0	1	0					
quinnpa02	1871	1	FW1		5	17	8	4	0	0	0	2	3	1	4	0					
radcljo01	1871	1	PH1		28	145	47	44	7	5	0	22	5	1	6	1					
reachal01	1871	1	PH1		26	133	43	47	7	6	0	34	2	0	5	6					
sagerpo01	1871	1	RC1		8	39	9	11	0	0	0	5	5	1	2	2					
schafha01	1871	1	BS1		31	149	38	42	7	5	0	28	13	4	3	1					
selmafr01	1871	1	FW1		14	65	14	15	3	0	1	10	1	0	4	0					
senseco01	1871	1	PH1		25	127	38	41	5	2	0	23	5	3	0	1					
simmojo01	1871	1	CH1		27	129	29	28	6	1	0	17	4	1	1	0					
smithch01	1871	1	NY2		14	72	15	19	2	1	0	5	6	0	1	1					
spaldal01	1871	1	BS1		31	144	43	39	10	1	1	31	2	0	8	1					
startjo01	1871	1	NY2		33	161	35	58	5	1	1	34	4	2	3	0					
stearbi01	1871	1	WS3		2	9	1	0	0	0	0	1	0	0	2	2					
\.


--
-- Data for Name: batting_postseason; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.batting_postseason (year, round, player_id, team_id, league_id, g, ab, r, h, "real", triple, hr, rbi, sb, cs, bb, so, ibb, hbp, sh, sf, g_idp) FROM stdin;
1884	WS	becanbu01	NY4	AA	1	2	0	1	0	0	0	0	0		0	0	0				
1884	WS	bradyst01	NY4	AA	3	10	1	0	0	0	0	0	0		0	1	0				
1884	WS	esterdu01	NY4	AA	3	10	0	3	1	0	0	0	1		0	3	0				
1884	WS	forstto01	NY4	AA	1	3	0	0	0	0	0	0	0		0	1	0				
1884	WS	keefeti01	NY4	AA	2	5	0	1	0	0	0	0	0		0	4	0				
1884	WS	kenneed01	NY4	AA	3	7	0	0	0	0	0	0	0		0	2	0				
1884	WS	nelsoca01	NY4	AA	3	10	0	1	0	0	0	0	0		0	1	0				
1884	WS	orrda01	NY4	AA	3	9	0	1	0	0	0	0	0		0	0	0				
1884	WS	reipsch01	NY4	AA	2	5	1	0	0	0	0	0	0		0	1	0				
1884	WS	rosemch01	NY4	AA	3	9	1	3	0	0	0	1	0		0	1	0				
1884	WS	troyda01	NY4	AA	2	5	0	1	0	0	0	1	0		0	1	0				
1884	WS	carrocl01	PRO	NL	3	10	2	1	0	0	0	1	0		1	1	0				
1884	WS	dennyje01	PRO	NL	3	9	3	4	0	1	1	2	0		0	3	0				
1884	WS	farreja02	PRO	NL	3	9	3	4	2	0	0	0	1		0	0	0				
1884	WS	gilliba01	PRO	NL	3	9	3	4	2	0	0	2	0		0	1	0				
1884	WS	hinespa01	PRO	NL	3	8	5	2	0	0	0	1	2		3	0	0				
1884	WS	irwinar01	PRO	NL	3	9	3	2	0	1	0	2	0		0	2	0				
1884	WS	radboch01	PRO	NL	3	10	1	1	0	0	0	2	0		1	3	0				
1884	WS	radfopa01	PRO	NL	3	7	1	0	0	0	0	1	0		0	1	0				
1884	WS	startjo01	PRO	NL	3	10	0	1	0	0	0	1	0		0	2	0				
1885	WS	barklsa01	SL4	AA	7	23	3	2	0	0	0	0	0		2	0	0				
1885	WS	bushodo01	SL4	AA	4	13	1	2	0	0	0	0	0		0	0	0				
1885	WS	carutbo01	SL4	AA	5	15	1	3	0	1	0	0	0		1	0	0				
1885	WS	comisch01	SL4	AA	7	24	6	7	0	0	0	0	0		0	0	0				
1885	WS	foutzda01	SL4	AA	4	12	1	2	0	0	0	0	0		0	0	0				
1885	WS	gleasbi01	SL4	AA	7	26	5	6	2	0	0	0	0		1	0	0				
1885	WS	lathaar01	SL4	AA	7	22	5	7	3	0	0	0	0		2	0	0				
1885	WS	nicolhu01	SL4	AA	1	2	0	0	0	0	0	0	0		0	0	0				
1885	WS	oneilti01	SL4	AA	7	24	4	5	0	0	0	0	0		0	0	0				
1885	WS	robinya01	SL4	AA	7	23	5	4	0	1	0	0	0		1	0	0				
1885	WS	welchcu01	SL4	AA	7	27	5	4	1	1	0	0	0		0	0	0				
1885	WS	ansonca01	CHN	NL	7	26	8	11	1	1	0	0	0		2	0	0				
1885	WS	burnsto01	CHN	NL	7	25	3	2	0	1	0	0	0		0	0	0				
1885	WS	clarkjo01	CHN	NL	4	13	1	2	1	0	0	0	0		0	0	0				
1885	WS	dalryab01	CHN	NL	7	26	4	7	2	0	1	0	0		2	0	0				
1885	WS	flintsi01	CHN	NL	4	14	0	2	0	0	0	0	0		0	0	0				
1885	WS	gorege01	CHN	NL	1	3	1	0	0	0	0	0	0		1	0	0				
1885	WS	hollibu01	CHN	NL	1	4	0	0	0	0	0	0	0		0	0	0				
1885	WS	kellyki01	CHN	NL	7	26	9	9	3	1	0	0	0		2	0	0				
1885	WS	mccorji01	CHN	NL	5	17	1	3	0	0	0	0	0		0	0	0				
1885	WS	pfefffr01	CHN	NL	7	27	5	11	2	0	1	0	0		0	0	0				
1885	WS	sundabi01	CHN	NL	7	22	5	6	2	0	0	0	0		2	0	0				
1885	WS	willine01	CHN	NL	7	23	1	2	0	0	0	0	0		4	0	0				
1886	WS	bushodo01	SL4	AA	6	16	4	3	1	0	0	2	0		4	5	0				
1886	WS	carutbo01	SL4	AA	6	24	6	6	1	2	0	5	1		1	4	0				
1886	WS	comisch01	SL4	AA	6	24	2	7	1	0	0	2	0		0	4	0				
1886	WS	foutzda01	SL4	AA	4	15	2	3	1	1	0	3	0		0	3	0				
1886	WS	gleasbi01	SL4	AA	6	24	3	5	0	0	0	5	0		1	3	0				
1886	WS	hudsona01	SL4	AA	2	6	1	1	0	1	0	0	0		1	3	0				
1886	WS	lathaar01	SL4	AA	6	23	4	4	0	1	0	3	2		3	4	0				
1886	WS	oneilti01	SL4	AA	6	20	4	8	0	2	2	5	2		4	5	0				
1886	WS	robinya01	SL4	AA	6	19	5	6	1	1	0	3	2		2	3	0				
1886	WS	welchcu01	SL4	AA	6	20	7	7	2	0	0	1	2		3	4	0				
1886	WS	ansonca01	CHN	NL	6	21	3	5	1	0	0	1	1		4	0	0				
1886	WS	burnsto01	CHN	NL	6	21	2	6	2	1	0	1	0		0	2	0				
1886	WS	clarkjo01	CHN	NL	4	15	0	1	0	0	0	1	1		0	2	0				
1886	WS	dalryab01	CHN	NL	6	21	2	4	1	1	0	2	1		0	5	0				
1886	WS	flintsi01	CHN	NL	1	3	0	0	0	0	0	1	0		0	1	0				
1886	WS	gorege01	CHN	NL	6	23	4	4	0	0	1	2	0		3	3	0				
1886	WS	kellyki01	CHN	NL	6	24	4	5	0	0	1	1	1		2	2	0				
1886	WS	mccorji01	CHN	NL	1	3	0	0	0	0	0	0	0		0	0	0				
1886	WS	pfefffr01	CHN	NL	6	21	7	6	0	0	1	4	2		2	1	0				
1886	WS	ryanji01	CHN	NL	6	20	4	5	1	0	0	2	1		0	1	0				
1886	WS	willine01	CHN	NL	6	18	2	1	0	1	0	3	1		4	5	0				
1887	WS	boyleja01	SL4	AA	6	24	1	5	0	0	0	2	0		0	4	0				
1887	WS	bushodo01	SL4	AA	9	29	3	7	0	0	0	1	0		4	1	0				
1887	WS	carutbo01	SL4	AA	10	46	2	11	0	0	0	3	3		1	1	0				
1887	WS	comisch01	SL4	AA	15	62	8	19	2	0	0	5	4		1	1	0				
1887	WS	foutzda01	SL4	AA	15	59	4	10	2	1	0	3	0		2	3	0				
1887	WS	gleasbi01	SL4	AA	13	49	3	8	0	0	0	1	1		3	2	0				
1887	WS	kingsi01	SL4	AA	4	14	0	1	0	0	0	1	0		0	3	0				
1887	WS	lathaar01	SL4	AA	15	58	12	17	1	0	0	2	15		9	2	0				
1887	WS	lyonsha01	SL4	AA	2	7	3	2	0	0	0	2	0		1	0	0				
1887	WS	oneilti01	SL4	AA	15	65	7	13	2	1	1	9	0		0	2	0				
1887	WS	robinya01	SL4	AA	15	46	5	15	5	1	0	4	4		10	6	0				
1887	WS	welchcu01	SL4	AA	15	58	6	12	3	1	1	8	1		0	2	0				
1887	WS	baldwla01	DTN	NL	5	17	1	4	1	0	0	1	1		2	2	0				
1887	WS	bennech01	DTN	NL	11	42	6	11	2	1	0	9	5		3	5	0				
1887	WS	broutda01	DTN	NL	1	3	0	2	0	0	0	0	0		0	0	0				
1887	WS	conwape01	DTN	NL	4	12	0	0	0	0	0	0	0		0	2	0				
1887	WS	dunlafr01	DTN	NL	11	40	5	6	0	1	0	1	4		0	4	0				
1887	WS	ganzech01	DTN	NL	14	58	5	13	1	0	0	2	3		1	2	0				
1887	WS	getzich01	DTN	NL	6	20	5	6	2	0	0	2	1		3	6	0				
1887	WS	hanlone01	DTN	NL	15	50	5	11	1	1	0	4	7		5	1	0				
1887	WS	richaha01	DTN	NL	15	66	12	13	5	2	1	4	7		1	9	0				
1887	WS	roweja01	DTN	NL	15	63	12	21	1	1	0	7	5		2	1	0				
1887	WS	sutclsy01	DTN	NL	4	11	1	1	0	0	0	0	1		1	1	0				
1887	WS	thompsa01	DTN	NL	15	58	8	21	2	0	2	7	5		3	3	0				
1887	WS	twitcla01	DTN	NL	6	20	5	5	1	0	1	3	1		0	1	0				
1887	WS	whitede01	DTN	NL	15	58	8	12	1	1	0	3	2		2	0	0				
1888	WS	boyleja01	SL4	AA	4	16	4	7	0	1	0	4	3		2	2	0				
1888	WS	chambel01	SL4	AA	5	13	3	0	0	0	0	0	1		4	3	0				
1888	WS	comisch01	SL4	AA	10	41	6	11	1	1	0	3	4		1	1	0				
1888	WS	devliji02	SL4	AA	1	3	0	0	0	0	0	0	0		0	0	0				
1888	WS	herred01	SL4	AA	3	11	2	1	0	0	0	0	1		0	5	0				
1888	WS	kingsi01	SL4	AA	5	15	1	1	0	0	0	0	0		1	6	0				
1888	WS	lathaar01	SL4	AA	10	40	10	10	0	0	0	3	11		5	6	0				
1888	WS	lyonsha01	SL4	AA	5	17	0	2	0	0	0	1	0		1	5	0				
1888	WS	mccarto01	SL4	AA	10	41	10	10	1	0	1	9	6		0	0	0				
1888	WS	millijo01	SL4	AA	8	25	5	10	2	1	0	4	0		3	3	0				
1888	WS	oneilti01	SL4	AA	10	37	8	9	1	0	2	11	0		6	3	0				
\.


--
-- Data for Name: college; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.college (college_id, name_full, city, state, country) FROM stdin;
abilchrist	Abilene Christian University	Abilene	TX	USA
adelphi	Adelphi University	Garden City	NY	USA
adrianmi	Adrian College	Adrian	MI	USA
akron	University of Akron	Akron	OH	USA
alabama	University of Alabama	Tuscaloosa	AL	USA
alabamaam	Alabama A&M University	Normal	AL	USA
alabamast	Alabama State University	Montgomery	AL	USA
albanyst	Albany State University	Albany	GA	USA
albertsnid	Albertson College	Caldwell	ID	USA
albevil	Bevill State Community College	Sumiton	AL	USA
albionmi	Albion College	Albion	MI	USA
albrightpa	Albright College	Reading	PA	USA
alcalho	Calhoun Community College	Decatur	AL	USA
alchatt	Chattahoochee Valley Community College	Phenix City	AL	USA
alcornst	Alcorn State University	Lorman	MS	USA
alenter	Enterprise-Ozark Community College	Enterprise	AL	USA
alfaulk	Faulkner University	Montgomery	AL	USA
alfscco	Faulkner State College	Bay Minette	AL	USA
algadsd	Gadsden State Community College	Gadsden	AL	USA
aljeffd	Jefferson Davis Community College	Brewton	AL	USA
allegheny	Allegheny College	Meadville	PA	USA
allurle	Lurleen B Wallace Community College	Andalusia	AL	USA
almami	Alma College	Alma	MI	USA
almario	Marion Military Institute	Marion	AL	USA
almiles	Miles College	Fairfield	AL	USA
alnorth	Northwest-Shoals Community College	Muscle Shoals	AL	USA
alsuscc	Southern Union State Community College	Wadley	AL	USA
alverniapa	Alvernia College	Reading	PA	USA
alwsdot	Wallace State Community College (Dothan)	Dothan	AL	USA
alwshan	Wallace State Community College (Hanceville)	Hanceville	AL	USA
american	American University	Washington	DC	USA
amerintl	American International University	Springfield	MA	USA
amherstma	Amherst College	Amherst	MA	USA
andersonsc	Anderson College	Anderson	SC	USA
appalst	Appalachian State University	Boone	NC	USA
aquinasmi	Aquinas College	Grand Rapids	MI	USA
arftsmi	University of Arkansas-Fort Smith	Fort Smith	AR	USA
arizona	University of Arizona	Tucson	AZ	USA
arizonast	Arizona State University	Tempe	AZ	USA
arkansas	University of Arkansas	Fayetteville	AR	USA
arkansaslr	University of Arkansas at Little Rock	Little Rock	AR	USA
arkansaspb	University of Arkansas at Pine Bluff	Pine Bluff	AR	USA
arkansasst	Arkansas State University	Jonesboro	AR	USA
arkmont	University of Arkansas at Monticello	Monticello	AR	USA
arktech	Arkansas Tech University	Russellville	AR	USA
armstratl	Armstrong Atlantic State University	Savannah	GA	USA
army	United States Military Academy	West Point	NY	USA
arnorth	North Arkansas College	Bentonville	AR	USA
ashland	Ashland University	Ashland	OH	USA
athensst	Athens State University	Athens	AL	USA
auburn	Auburn University	Auburn	AL	USA
auburnmont	Auburn University at Montgomery	Montgomery	AL	USA
augsburgmn	Augsburg College	Minneapolis	MN	USA
austincol	Austin College	Sherman	TX	USA
austinpeay	Austin Peay State University	Clarksville	TN	USA
azcentr	Central Arizona College	Coolidge	AZ	USA
azchand	Chandler-Gilbert Community College	Chandler	AZ	USA
azcochi	Cochise Community College	Douglas	AZ	USA
azmescc	Mesa Community College	Mesa	AZ	USA
azphoen	Phoenix College	Phoenix	AZ	USA
azpimcc	Pima Community College	Tucson	AZ	USA
azscott	Scottsdale Community College	Scottsdale	AZ	USA
azsouth	South Mountain Community College	Phoenix	AZ	USA
azusapac	Azusa Pacific University	Azusa	CA	USA
azweste	Arizona Western College	Yuma	AZ	USA
azyavap	Yavapai College	Prescott	AZ	USA
baconeok	Bacone College	Muskogee	OK	USA
bakerks	Baker University	Baldwin City	KS	USA
baldwalloh	Baldwin-Wallace College	Berea	OH	USA
ballst	Ball State University	Muncie	IN	USA
bartonnc	Barton College	Wilson	NC	USA
baruchcuny	Bernard M Baruch College	New York	NY	USA
batesme	Bates College	Lewiston	ME	USA
baylor	Baylor University	Waco	TX	USA
belmont	Belmont University	Nashville	TN	USA
belmontab	Belmont Abbey College	Belmont	NC	USA
beloitwi	Beloit College	Beloit	WI	USA
benedctnks	Benedictine College	Atchison	KS	USA
bethanywv	Bethany College	Bethany	WV	USA
bethcook	Bethune-Cookman College	Daytona Beach	FL	USA
betheltn	Bethel College	McKenzie	TN	USA
biolaca	Biola University	La Mirada	CA	USA
birmsouth	Birmingham-Southern College	Birmingham	AL	USA
blackbrnil	Blackburn College	Carlinville	IL	USA
bloomsburg	Bloomsburg University of Pennsylvania	Bloomsburg	PA	USA
bluefield	Bluefield College	Bluefield	VA	USA
boisest	Boise State University	Boise	ID	USA
bostoncoll	Boston College	Chestnut Hill	MA	USA
bostonuniv	Boston University	Boston	MA	USA
bowdoinme	Bowdoin College	Brunswick	ME	USA
bowlgreen	Bowling Green State University	Bowling Green	OH	USA
bradley	Bradley University	Peoria	IL	USA
brandeisma	Brandeis University	Waltham	MA	USA
brdgwatrva	Bridgewater College	Bridgewater	VA	USA
brewparker	Brewton-Parker College	Mount Vernon	GA	USA
bridgeport	University of Bridgeport	Bridgeport	CT	USA
bridgwtrst	Bridgewater State College	Bridgewater	MA	USA
brklyncuny	Brooklyn College, The City University of New York	Brooklyn	NY	USA
brown	Brown University	Providence	RI	USA
bryant	Bryant College	Smithfield	RI	USA
bucknell	Bucknell University	Lewisburg	PA	USA
\.


--
-- Data for Name: fielding; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fielding (player_id, year, stint, team_id, league_id, pos, g, gs, inn_outs, po, a, e, dp, pb, wp, sb, cs, zr) FROM stdin;
abercda01	1871	1	TRO		SS	1			1	3	2	0					
addybo01	1871	1	RC1		2B	22			67	72	42	5					
addybo01	1871	1	RC1		SS	3			8	14	7	0					
allisar01	1871	1	CL1		2B	2			1	4	0	0					
allisar01	1871	1	CL1		OF	29			51	3	7	1					
allisdo01	1871	1	WS3		C	27			68	15	20	4	0				
ansonca01	1871	1	RC1		1B	1			7	0	0	0					
ansonca01	1871	1	RC1		2B	2			3	4	1	0					
ansonca01	1871	1	RC1		3B	20			38	52	28	2					
ansonca01	1871	1	RC1		C	5			10	0	8	0	0				
ansonca01	1871	1	RC1		OF	1			0	0	0	0					
armstbo01	1871	1	FW1		OF	12			29	2	7	0					
barkeal01	1871	1	RC1		OF	1			2	0	0	0					
barnero01	1871	1	BS1		2B	16			42	61	15	10					
barnero01	1871	1	BS1		SS	15			44	64	21	3					
barrebi01	1871	1	FW1		3B	1			1	0	0	0					
barrebi01	1871	1	FW1		C	1			8	0	0	0	0				
barrofr01	1871	1	BS1		2B	1			2	0	1	0					
barrofr01	1871	1	BS1		OF	17			28	1	6	0					
bassjo01	1871	1	CL1		C	1			4	0	1	0	0				
bassjo01	1871	1	CL1		SS	22			41	61	29	3					
battijo01	1871	1	CL1		OF	1			1	0	0	0					
bealsto01	1871	1	WS3		2B	2			9	7	0	1					
bealsto01	1871	1	WS3		OF	8			20	1	6	0					
beaveed01	1871	1	TRO		2B	3			8	10	4	2					
bechtge01	1871	1	PH1		3B	3			3	3	2	0					
bechtge01	1871	1	PH1		OF	15			21	2	5	1					
bechtge01	1871	1	PH1		P	3			1	7	0	0					
bellast01	1871	1	TRO		3B	28			48	49	39	4					
bellast01	1871	1	TRO		SS	1			1	4	0	0					
berkena01	1871	1	PH1		OF	1			3	0	0	0					
berryto01	1871	1	PH1		OF	1			0	0	1	0					
berthha01	1871	1	WS3		2B	5			16	10	7	1					
berthha01	1871	1	WS3		C	1			0	0	1	0	0				
berthha01	1871	1	WS3		OF	12			29	0	7	0					
biermch01	1871	1	FW1		1B	1			9	0	2	0					
birdge01	1871	1	RC1		OF	25			32	2	11	0					
birdsda01	1871	1	BS1		C	7			9	6	2	0	0				
birdsda01	1871	1	BS1		OF	27			27	3	9	1					
brainas01	1871	1	WS3		P	30			18	28	8	1					
brannmi01	1871	1	CH1		3B	3			3	2	5	0					
burrohe01	1871	1	WS3		2B	1			1	0	1	0					
burrohe01	1871	1	WS3		3B	5			10	11	9	0					
burrohe01	1871	1	WS3		OF	8			11	1	5	0					
careyto01	1871	1	FW1		2B	19			58	50	18	5					
carleji01	1871	1	CL1		1B	29			295	4	34	10					
conefr01	1871	1	BS1		OF	18			39	2	7	0					
connone01	1871	1	TRO		1B	4			35	1	5	1					
connone01	1871	1	TRO		OF	3			4	1	4	0					
cravebi01	1871	1	TRO		1B	2			18	1	1	1					
cravebi01	1871	1	TRO		2B	18			57	50	16	11					
cravebi01	1871	1	TRO		C	3			10	4	1	0	0				
cravebi01	1871	1	TRO		OF	1			0	0	0	0					
cravebi01	1871	1	TRO		SS	4			6	12	4	3					
cuthbne01	1871	1	PH1		C	1			2	1	1	0	0				
cuthbne01	1871	1	PH1		OF	27			78	3	10	0					
deaneha01	1871	1	FW1		OF	6			21	0	0	0					
donnepe01	1871	1	FW1		3B	2			1	1	8	0					
donnepe01	1871	1	FW1		OF	9			5	0	2	0					
duffyed01	1871	1	CH1		3B	1			0	0	1	0					
duffyed01	1871	1	CH1		SS	26			42	90	44	5					
eggleda01	1871	1	NY2		OF	33			88	3	9	1					
ewellge01	1871	1	CL1		OF	1			1	0	0	0					
fergubo01	1871	1	NY2		2B	11			29	22	13	4					
fergubo01	1871	1	NY2		3B	20			31	58	26	3					
fergubo01	1871	1	NY2		C	5			19	0	4	0	0				
fergubo01	1871	1	NY2		P	1			0	0	0	0					
fishech01	1871	1	RC1		1B	2			12	0	1	0					
fishech01	1871	1	RC1		2B	1			1	1	1	0					
fishech01	1871	1	RC1		P	24			22	54	6	3					
fislewe01	1871	1	PH1		1B	26			240	1	7	9					
fislewe01	1871	1	PH1		2B	2			6	2	2	0					
fleetfr01	1871	1	NY2		P	1			0	5	0	0					
flowedi01	1871	1	TRO		2B	1			1	4	2	0					
flowedi01	1871	1	TRO		P	1			0	0	0	0					
flowedi01	1871	1	TRO		SS	20			28	72	30	8					
flynncl01	1871	1	TRO		1B	19			183	8	9	12					
flynncl01	1871	1	TRO		2B	1			2	3	2	0					
flynncl01	1871	1	TRO		3B	1			2	4	2	0					
flynncl01	1871	1	TRO		OF	8			16	2	7	2					
foleyto01	1871	1	CH1		3B	1			2	1	1	0					
foleyto01	1871	1	CH1		C	4			13	1	8	0	0				
foleyto01	1871	1	CH1		OF	16			18	1	11	0					
foranji01	1871	1	FW1		1B	16			111	4	16	2					
foranji01	1871	1	FW1		OF	4			11	1	2	0					
forceda01	1871	1	WS3		3B	1			2	2	1	0					
forceda01	1871	1	WS3		SS	31			46	159	38	7					
fulmech01	1871	1	RC1		1B	1			9	0	0	0					
fulmech01	1871	1	RC1		SS	16			29	65	28	4					
glennjo01	1871	1	WS3		OF	26			34	3	6	2					
goldswa01	1871	1	FW1		3B	8			10	5	14	0					
goldswa01	1871	1	FW1		C	2			4	0	4	0	0				
goldswa01	1871	1	FW1		SS	14			27	29	17	1					
gouldch01	1871	1	BS1		1B	30			343	3	36	21					
gouldch01	1871	1	BS1		OF	1			2	0	1	0					
hallge01	1871	1	WS3		OF	32			92	3	9	0					
halliji01	1871	1	FW1		SS	5			8	11	21	0					
hamra01	1871	1	RC1		3B	7			5	6	13	0					
hamra01	1871	1	RC1		OF	19			29	5	13	1					
hamra01	1871	1	RC1		SS	2			2	8	4	1					
hastisc01	1871	1	RC1		1B	1			4	0	1	0					
\.


--
-- Data for Name: fielding_outfield; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fielding_outfield (player_id, year, stint, glf, gcf, grf) FROM stdin;
allisar01	1871	1	0	29	0
ansonca01	1871	1	1	0	0
armstbo01	1871	1	0	11	1
barkeal01	1871	1	1	0	0
barrofr01	1871	1	13	0	4
battijo01	1871	1	0	0	1
bealsto01	1871	1	4	0	4
bechtge01	1871	1	1	3	11
berkena01	1871	1	0	0	1
berryto01	1871	1	0	0	1
berthha01	1871	1	11	1	0
birdge01	1871	1	1	25	0
birdsda01	1871	1	0	0	27
burrohe01	1871	1	4	0	4
conefr01	1871	1	18	0	1
connone01	1871	1	0	0	3
cravebi01	1871	1	0	0	1
cuthbne01	1871	1	27	0	0
deaneha01	1871	1	6	0	0
donnepe01	1871	1	2	1	6
eggleda01	1871	1	0	33	0
ewellge01	1871	1	0	0	1
flynncl01	1871	1	0	0	8
foleyto01	1871	1	2	9	5
foranji01	1871	1	3	1	0
glennjo01	1871	1	1	0	25
gouldch01	1871	1	0	0	1
hallge01	1871	1	1	31	0
hamra01	1871	1	19	0	0
hastisc01	1871	1	2	1	0
hatfijo01	1871	1	24	0	0
heubege01	1871	1	0	0	16
highadi01	1871	1	0	0	8
hodesch01	1871	1	0	3	1
jackssa01	1871	1	0	1	0
johnsca01	1871	1	0	0	6
kellybi01	1871	1	1	4	14
kimbage01	1871	1	2	1	7
kingma01	1871	1	1	10	0
kingst01	1871	1	29	0	0
lennobi01	1871	1	0	0	1
leonaan01	1871	1	11	0	0
mackde01	1871	1	1	0	0
mcderjo01	1871	1	0	2	0
mcveyca01	1871	1	0	0	5
millsch01	1871	1	0	0	4
minched01	1871	1	9	0	0
nortofr01	1871	1	0	0	1
paborch01	1871	1	28	0	0
patteda01	1871	1	9	0	22
pikeli01	1871	1	0	0	18
pinkhed01	1871	1	0	0	8
prattal01	1871	1	5	0	2
sagerpo01	1871	1	4	0	0
senseco01	1871	1	0	25	0
simmojo01	1871	1	0	9	17
spaldal01	1871	1	0	9	0
stirega01	1871	1	0	0	25
suttoez01	1871	1	0	1	1
treacfr01	1871	1	25	0	0
whitede01	1871	1	0	0	1
whiteel01	1871	1	0	0	15
wrighha01	1871	1	0	30	0
yorkto01	1871	1	0	29	0
zettlge01	1871	1	0	0	3
allenha01	1872	1	4	3	2
allisan01	1872	1	0	0	1
allisar01	1872	1	0	17	2
allisbi01	1872	1	0	1	1
arnolbi01	1872	1	0	0	2
barre01	1872	1	8	0	0
bassjo01	1872	1	0	0	2
bealsto01	1872	1	0	2	0
beaveed01	1872	1	1	0	0
bechtge01	1872	1	13	0	37
bellast01	1872	1	0	6	0
bentlcy01	1872	1	0	0	7
bielaos01	1872	1	0	0	10
birdsda01	1872	1	4	0	4
boothed01	1872	1	0	3	1
boothed01	1872	2	6	0	8
boydbi01	1872	1	0	0	1
brainas01	1872	2	0	0	1
brownol01	1872	1	0	0	4
burrohe01	1872	1	0	2	0
buttefr01	1872	1	0	0	8
careyto01	1872	1	0	0	3
clappjo01	1872	1	0	1	0
clintji01	1872	1	0	8	3
coughde01	1872	1	0	5	0
cravebi01	1872	1	0	0	4
cummica01	1872	1	1	0	1
cuthbne01	1872	1	47	0	0
doschhe01	1872	1	0	0	6
eggleda01	1872	1	1	55	0
fieldge01	1872	1	1	0	4
fishech01	1872	1	0	3	17
fleetfr01	1872	1	0	1	1
fletcge01	1872	1	0	0	2
gedneco01	1872	1	0	9	0
gedneco01	1872	2	18	0	0
\.


--
-- Data for Name: fielding_postseason; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fielding_postseason (player_id, year, team_id, league_id, round, pos, g, gs, inn_outs, po, a, e, dp, tp, pb, sb, cs) FROM stdin;
colliji01	1903	BOS	AL	WS	3B	8	8	213	9	18	1	1	0			
crigelo01	1903	BOS	AL	WS	C	8	8	213	54	7	3	2	0	0	9	3
dinnebi01	1903	BOS	AL	WS	P	4	4	105	2	9	0	0	0		6	1
doughpa01	1903	BOS	AL	WS	LF	8	8	213	13	3	1	1	0			
ferriho01	1903	BOS	AL	WS	2B	8	8	213	18	23	2	2	0			
freembu01	1903	BOS	AL	WS	RF	8	8	213	10	0	0	0	0			
hugheto01	1903	BOS	AL	WS	P	1	1	6	0	0	0	0	0		0	0
lachaca01	1903	BOS	AL	WS	1B	8	8	213	77	3	3	3	0			
parenfr01	1903	BOS	AL	WS	SS	8	8	213	16	28	3	2	0			
stahlch01	1903	BOS	AL	WS	CF	8	8	213	14	1	0	0	0			
youngcy01	1903	BOS	AL	WS	P	4	3	102	0	8	1	0	0		3	2
beaumgi01	1903	PIT	NL	WS	CF	8	8	210	21	0	0	0	0			
branski01	1903	PIT	NL	WS	1B	8	8	210	81	6	3	5	0			
clarkfr01	1903	PIT	NL	WS	LF	8	8	210	18	0	1	0	0			
kennebr01	1903	PIT	NL	WS	P	1	1	21	0	1	0	0	0		2	0
leachto01	1903	PIT	NL	WS	3B	8	8	210	5	16	4	0	0			
leevesa01	1903	PIT	NL	WS	P	2	2	30	0	2	0	0	0		1	0
phelped01	1903	PIT	NL	WS	C	7	7	186	36	5	2	0	0	0	3	2
phillde01	1903	PIT	NL	WS	P	5	5	132	2	9	1	0	0		0	2
ritchcl01	1903	PIT	NL	WS	2B	8	8	210	20	29	0	5	0			
sebriji01	1903	PIT	NL	WS	RF	8	8	210	13	1	0	0	0			
smithha03	1903	PIT	NL	WS	C	1	1	24	2	1	1	0	0	0	2	0
thompgu01	1903	PIT	NL	WS	P	1	0	6	0	1	0	0	0		0	0
veilbu01	1903	PIT	NL	WS	P	1	0	21	0	0	1	0	0		2	0
wagneho01	1903	PIT	NL	WS	SS	8	8	210	12	30	6	4	0			
amesre01	1905	NY1	NL	WS	P	1	0	3	0	1	0	0	0		0	0
bresnro01	1905	NY1	NL	WS	C	5	5	135	27	8	1	1	0	0	2	2
brownge01	1905	NY1	NL	WS	RF	5	5	135	3	0	1	0	0			
dahlebi01	1905	NY1	NL	WS	SS	5	5	135	10	19	0	3	0			
devliar01	1905	NY1	NL	WS	3B	5	5	135	7	16	1	0	0			
donlimi01	1905	NY1	NL	WS	CF	5	5	135	16	0	0	0	0			
gilbebi02	1905	NY1	NL	WS	2B	5	5	135	9	15	0	0	0			
mathech01	1905	NY1	NL	WS	P	3	3	81	1	9	2	0	0		1	2
mcganda01	1905	NY1	NL	WS	1B	5	5	135	59	1	1	2	0			
mcginjo01	1905	NY1	NL	WS	P	2	2	51	0	6	0	0	0		1	0
mertesa01	1905	NY1	NL	WS	LF	5	5	135	3	1	0	0	0			
bendech01	1905	PHA	AL	WS	P	2	2	51	0	4	0	0	0		2	2
coaklan01	1905	PHA	AL	WS	P	1	1	27	0	2	0	1	0		4	2
crossla01	1905	PHA	AL	WS	3B	5	5	129	6	6	0	1	0			
crossmo01	1905	PHA	AL	WS	SS	5	5	129	13	12	2	0	0			
davisha01	1905	PHA	AL	WS	1B	5	5	129	51	1	0	2	0			
hartsto01	1905	PHA	AL	WS	LF	5	5	129	9	1	1	1	0			
lordbr01	1905	PHA	AL	WS	CF	5	5	129	12	0	0	0	0			
murphda02	1905	PHA	AL	WS	2B	5	5	129	3	12	4	0	0			
planked01	1905	PHA	AL	WS	P	2	2	51	1	6	0	0	0		4	1
powerdo01	1905	PHA	AL	WS	C	3	2	60	13	5	0	1	0	0	2	3
schreos01	1905	PHA	AL	WS	C	3	3	69	17	4	0	1	0	0	8	2
seyboso01	1905	PHA	AL	WS	RF	5	5	129	4	1	0	1	0			
altroni01	1906	CHA	AL	WS	P	2	2	54	6	11	0	1	0		1	2
davisge01	1906	CHA	AL	WS	SS	3	3	81	7	15	2	1	0			
donahji02	1906	CHA	AL	WS	1B	6	6	162	80	9	1	2	0			
doughpa01	1906	CHA	AL	WS	LF	6	6	162	4	0	1	0	0			
hahned01	1906	CHA	AL	WS	RF	6	6	150	3	0	0	0	0			
isbelfr01	1906	CHA	AL	WS	2B	6	6	162	11	16	5	0	0			
jonesfi01	1906	CHA	AL	WS	CF	6	6	162	9	0	0	0	0			
oneilbi01	1906	CHA	AL	WS	RF	1	0	12	1	0	0	0	0			
owenfr01	1906	CHA	AL	WS	P	1	0	18	0	4	0	0	0		5	1
rohege01	1906	CHA	AL	WS	3B	6	6	162	4	17	3	0	0			
sullibi03	1906	CHA	AL	WS	C	6	6	162	35	10	2	1	0	0	9	6
tannele01	1906	CHA	AL	WS	SS	3	3	81	1	8	0	0	0			
walshed01	1906	CHA	AL	WS	P	2	2	45	0	5	1	0	0		2	1
whitedo01	1906	CHA	AL	WS	P	3	2	45	1	3	0	0	0		1	2
brownmo01	1906	CHN	NL	WS	P	3	3	59	1	11	1	0	0		3	3
chancfr01	1906	CHN	NL	WS	1B	6	6	159	61	2	0	1	0			
eversjo01	1906	CHN	NL	WS	2B	6	6	159	13	19	1	3	0			
hofmaso01	1906	CHN	NL	WS	CF	6	6	159	10	1	0	0	0			
klingjo01	1906	CHN	NL	WS	C	6	6	159	45	9	1	3	0	3	6	6
overaor01	1906	CHN	NL	WS	P	2	0	36	0	2	0	0	0		0	0
pfiesja01	1906	CHN	NL	WS	P	2	1	31	0	2	1	0	0		3	2
reulbed01	1906	CHN	NL	WS	P	2	2	33	0	4	0	0	0		0	1
schulfr01	1906	CHN	NL	WS	RF	6	6	159	6	1	0	1	0			
sheckji01	1906	CHN	NL	WS	LF	6	6	159	10	1	0	1	0			
steinha01	1906	CHN	NL	WS	3B	6	6	159	3	9	1	0	0			
tinkejo01	1906	CHN	NL	WS	SS	6	6	159	10	20	2	0	0			
brownmo01	1907	CHN	NL	WS	P	1	1	27	1	1	0	0	0		3	1
chancfr01	1907	CHN	NL	WS	1B	4	4	117	44	1	0	3	0			
eversjo01	1907	CHN	NL	WS	2B	5	5	135	11	12	2	2	0			
eversjo01	1907	CHN	NL	WS	SS	1	0	9	0	0	1	0	0			
howarde01	1907	CHN	NL	WS	1B	1	1	27	10	1	0	0	0			
klingjo01	1907	CHN	NL	WS	C	5	5	144	25	10	1	0	0	0	6	5
overaor01	1907	CHN	NL	WS	P	2	2	54	0	7	0	0	0		2	1
pfiesja01	1907	CHN	NL	WS	P	1	1	27	0	0	0	0	0		1	3
reulbed01	1907	CHN	NL	WS	P	2	1	36	1	3	0	0	0		0	0
schulfr01	1907	CHN	NL	WS	RF	5	5	144	4	2	1	0	0			
sheckji01	1907	CHN	NL	WS	LF	5	5	144	10	0	0	0	0			
slaglji01	1907	CHN	NL	WS	CF	5	5	144	13	0	1	0	0			
steinha01	1907	CHN	NL	WS	3B	5	5	144	9	6	1	1	0			
tinkejo01	1907	CHN	NL	WS	SS	5	5	135	16	23	3	5	0			
zimmehe01	1907	CHN	NL	WS	2B	1	0	9	0	2	0	0	0			
archeji01	1907	DET	AL	WS	C	1	1	27	4	1	0	0	0	0	3	1
cobbty01	1907	DET	AL	WS	RF	5	5	138	10	0	0	0	0			
coughbi01	1907	DET	AL	WS	3B	5	5	138	9	7	2	0	0			
crawfsa01	1907	DET	AL	WS	CF	5	5	138	6	2	0	1	0			
donovbi01	1907	DET	AL	WS	P	2	2	63	2	3	0	0	0		8	3
jonesda01	1907	DET	AL	WS	LF	5	5	138	10	2	1	0	0			
killied01	1907	DET	AL	WS	P	1	0	12	0	0	0	0	0		0	0
mullige01	1907	DET	AL	WS	P	2	2	51	1	5	0	0	0		7	2
olearch01	1907	DET	AL	WS	SS	5	5	138	12	15	2	0	0			
paynefr01	1907	DET	AL	WS	C	1	1	24	6	1	1	0	0	0	4	1
rossmcl01	1907	DET	AL	WS	1B	5	5	138	47	4	1	1	0			
schaege01	1907	DET	AL	WS	2B	5	5	138	11	18	0	2	0			
\.


--
-- Data for Name: hall_of_fame; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.hall_of_fame (player_id, yearid, votedby, ballots, needed, votes, inducted, category, needed_note) FROM stdin;
cobbty01	1936	BBWAA	226	170	222	Y	Player	
ruthba01	1936	BBWAA	226	170	215	Y	Player	
wagneho01	1936	BBWAA	226	170	215	Y	Player	
mathech01	1936	BBWAA	226	170	205	Y	Player	
johnswa01	1936	BBWAA	226	170	189	Y	Player	
lajoina01	1936	BBWAA	226	170	146	N	Player	
speaktr01	1936	BBWAA	226	170	133	N	Player	
youngcy01	1936	BBWAA	226	170	111	N	Player	
hornsro01	1936	BBWAA	226	170	105	N	Player	
cochrmi01	1936	BBWAA	226	170	80	N	Player	
sislege01	1936	BBWAA	226	170	77	N	Player	
collied01	1936	BBWAA	226	170	60	N	Player	
colliji01	1936	BBWAA	226	170	58	N	Player	
alexape01	1936	BBWAA	226	170	55	N	Player	
gehrilo01	1936	BBWAA	226	170	51	N	Player	
bresnro01	1936	BBWAA	226	170	47	N	Player	
keelewi01	1936	BBWAA	226	170	40	N	Player	
ansonca01	1936	Veterans	78	59	39	N	Player	
ewingbu01	1936	Veterans	78	59	39	N	Player	
keelewi01	1936	Veterans	78	59	33	N	Player	
wadderu01	1936	BBWAA	226	170	33	N	Player	
youngcy01	1936	Veterans	78	59	32	N	Player	
delahed01	1936	Veterans	78	59	21	N	Player	
foxxji01	1936	BBWAA	226	170	21	N	Player	
walshed01	1936	BBWAA	226	170	20	N	Player	
mcgrajo01	1936	Veterans	78	59	17	N	Player	
delahed01	1936	BBWAA	226	170	17	N	Player	
radboch01	1936	Veterans	78	59	16	N	Player	
traynpi01	1936	BBWAA	226	170	16	N	Player	
kellyki01	1936	Veterans	78	59	15	N	Player	
longhe01	1936	Veterans	78	59	15	N	Player	
friscfr01	1936	BBWAA	226	170	14	N	Player	
grovele01	1936	BBWAA	226	170	12	N	Player	
jennihu01	1936	Veterans	78	59	11	N	Player	
rusieam01	1936	Veterans	78	59	11	N	Player	
chaseha01	1936	BBWAA	226	170	11	N	Player	
youngro01	1936	BBWAA	226	170	10	N	Player	
clarkfr01	1936	Veterans	78	59	9	N	Player	
terrybi01	1936	BBWAA	226	170	9	N	Player	
colliji01	1936	Veterans	78	59	8	N	Player	
klingjo01	1936	BBWAA	226	170	8	N	Player	
crigelo01	1936	BBWAA	226	170	7	N	Player	
comisch01	1936	Veterans	78	59	6	N	Player	
dennyje01	1936	Veterans	78	59	6	N	Player	
langebi01	1936	Veterans	78	59	6	N	Player	
robinwi01	1936	Veterans	78	59	6	N	Player	
stoveha01	1936	Veterans	78	59	6	N	Player	
wrighge01	1936	Veterans	78	59	6	N	Player	
brownmo01	1936	BBWAA	226	170	6	N	Player	
eversjo01	1936	BBWAA	226	170	6	N	Player	
clarkjo01	1936	Veterans	78	59	5	N	Player	
wagneho01	1936	Veterans	78	59	5	N	Player	
chancfr01	1936	BBWAA	226	170	5	N	Player	
spaldal01	1936	Veterans	78	59	4	N	Player	
mcgrajo01	1936	BBWAA	226	170	4	N	Player	
schalra01	1936	BBWAA	226	170	4	N	Player	
simmoal01	1936	BBWAA	226	170	4	N	Player	
barnero01	1936	Veterans	78	59	3	N	Player	
bennech01	1936	Veterans	78	59	3	N	Player	
duffyhu01	1936	Veterans	78	59	3	N	Player	
nichoki01	1936	Veterans	78	59	3	N	Player	
wardjo01	1936	Veterans	78	59	3	N	Player	
broutda01	1936	Veterans	78	59	2	N	Player	
dunlafr01	1936	Veterans	78	59	2	N	Player	
glassja01	1936	Veterans	78	59	2	N	Player	
hamilbi01	1936	Veterans	78	59	2	N	Player	
lajoina01	1936	Veterans	78	59	2	N	Player	
willine01	1936	Veterans	78	59	2	N	Player	
bendech01	1936	BBWAA	226	170	2	N	Player	
jacksjo01	1936	BBWAA	226	170	2	N	Player	
roushed01	1936	BBWAA	226	170	2	N	Player	
allisdo01	1936	Veterans	78	59	1	N	Player	
battijo01	1936	Veterans	78	59	1	N	Player	
becklja01	1936	Veterans	78	59	1	N	Player	
bondto01	1936	Veterans	78	59	1	N	Player	
burkeje01	1936	Veterans	78	59	1	N	Player	
crigelo01	1936	Veterans	78	59	1	N	Player	
dahlebi01	1936	Veterans	78	59	1	N	Player	
daubeja01	1936	Veterans	78	59	1	N	Player	
doyleja01	1936	Veterans	78	59	1	N	Player	
keefeti01	1936	Veterans	78	59	1	N	Player	
kilroma01	1936	Veterans	78	59	1	N	Player	
lathaar01	1936	Veterans	78	59	1	N	Player	
lowebo01	1936	Veterans	78	59	1	N	Player	
mcaleji01	1936	Veterans	78	59	1	N	Player	
mccarto01	1936	Veterans	78	59	1	N	Player	
mcveyca01	1936	Veterans	78	59	1	N	Player	
paborch01	1936	Veterans	78	59	1	N	Player	
pikeli01	1936	Veterans	78	59	1	N	Player	
remseja01	1936	Veterans	78	59	1	N	Player	
richaha01	1936	Veterans	78	59	1	N	Player	
tennefr02	1936	Veterans	78	59	1	N	Player	
vanhage01	1936	Veterans	78	59	1	N	Player	
wallabo01	1936	Veterans	78	59	1	N	Player	
whitede01	1936	Veterans	78	59	1	N	Player	
bakerfr01	1936	BBWAA	226	170	1	N	Player	
bradlbi01	1936	BBWAA	226	170	1	N	Player	
clarkfr01	1936	BBWAA	226	170	1	N	Player	
crawfsa01	1936	BBWAA	226	170	1	N	Player	
elberki01	1936	BBWAA	226	170	1	N	Player	
mackco01	1936	BBWAA	226	170	1	N	Player	
\.


--
-- Data for Name: home_game; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.home_game (year, league_id, team_id, park_id, span_first, span_last, games, openings, attendance) FROM stdin;
1871		BS1	BOS01	1871-05-16	1871-10-07	16	16	32600
1871		BS1	NYC01	1871-05-27	1871-05-27	1	1	3000
1871		CH1	CHI01	1871-05-08	1871-09-29	16	15	85500
1871		CH1	NYC01	1871-10-30	1871-10-30	1	1	600
1871		CL1	CIN01	1871-05-13	1871-07-22	2	2	2200
1871		CL1	CLE01	1871-05-11	1871-09-27	11	6	9500
1871		FW1	FOR01	1871-05-04	1871-08-29	9	4	2350
1871		NY2	NYC01	1871-05-25	1871-09-22	19	18	42050
1871		PH1	PHI01	1871-06-03	1871-10-18	14	14	52000
1871		RC1	CHI01	1871-08-08	1871-08-08	1	1	1000
1871		RC1	RCK01	1871-05-06	1871-08-03	6	5	5200
1871		TRO	TRO01	1871-05-09	1871-10-23	17	10	14050
1871		WS3	BAL01	1871-07-08	1871-07-08	1	1	1000
1871		WS3	CIN01	1871-07-04	1871-07-04	1	1	5500
1871		WS3	NYC01	1871-07-28	1871-07-28	1	1	1500
1871		WS3	WAS01	1871-05-05	1871-08-26	11	8	15950
1872		BL1	BAL02	1872-04-22	1872-10-17	29	19	23100
1872		BR1	NYC01	1872-05-07	1872-10-22	14	8	3400
1872		BR2	NYC02	1872-05-06	1872-10-31	18	14	8350
1872		BS1	BOS01	1872-05-11	1872-10-05	21	21	38400
1872		CL1	CHI02	1872-05-29	1872-05-30	2	2	5000
1872		CL1	CLE01	1872-06-01	1872-08-19	5	2	1500
1872		MID	HRT02	1872-06-21	1872-08-09	3	1	600
1872		MID	MID01	1872-05-02	1872-07-27	7	1	500
1872		MID	SPR01	1872-07-23	1872-07-23	1	1	1200
1872		NY2	NYC01	1872-04-29	1872-10-30	29	28	46750
1872		PH1	PHI01	1872-05-01	1872-10-07	28	28	66500
1872		TRO	CHI02	1872-06-17	1872-07-04	4	4	13100
1872		TRO	TRO01	1872-04-26	1872-06-06	8	7	9500
1872		WS3	WAS01	1872-04-18	1872-05-24	7	2	700
1872		WS4	WAS02	1872-04-20	1872-05-25	7	2	450
1873		BL1	BAL02	1873-04-21	1873-10-21	27	0	0
1873		BL4	BAL02	1873-04-14	1873-04-14	1	0	0
1873		BR2	NYC01	1873-05-07	1873-11-01	29	0	0
1873		BS1	BOS01	1873-04-23	1873-10-13	28	0	0
1873		BS1	CHI02	1873-08-16	1873-08-16	1	0	0
1873		BS1	SPR01	1873-07-16	1873-07-16	1	0	0
1873		ELI	NYC01	1873-06-12	1873-06-12	1	0	0
1873		ELI	WAV01	1873-04-28	1873-07-23	7	0	0
1873		NY2	NYC01	1873-05-05	1873-10-21	31	0	0
1873		PH1	PHI01	1873-04-21	1873-10-29	27	0	0
1873		PH2	CHI02	1873-08-19	1873-08-19	1	0	0
1873		PH2	PHI01	1873-05-01	1873-10-16	27	0	0
1873		WS5	WAS01	1873-04-15	1873-10-23	18	0	0
1874		BL1	BAL02	1874-04-22	1874-10-14	20	15	11100
1874		BR2	NYC01	1874-05-05	1874-10-29	29	27	19800
1874		BS1	BOS01	1874-05-02	1874-10-28	34	32	45300
1874		BS1	WOR03	1874-10-30	1874-10-30	1	1	500
1874		CH2	CHI02	1874-05-13	1874-10-10	28	28	75692
1874		HR1	BOS01	1874-08-12	1874-08-12	1	1	500
1874		HR1	HRT01	1874-05-01	1874-10-28	30	26	28355
1874		NY2	NYC01	1874-05-06	1874-10-30	35	32	37600
1874		PH1	PHI01	1874-04-16	1874-10-24	29	29	29600
1874		PH2	PHI01	1874-05-04	1874-10-21	25	25	24050
1875		BR2	NYC01	1875-05-05	1875-10-09	27	26	11324
1875		BS1	BOS01	1875-04-19	1875-10-30	35	34	46030
1875		BS1	PRO01	1875-06-22	1875-06-22	1	1	1400
1875		BS1	SPR01	1875-05-14	1875-05-14	1	1	1600
1875		CH2	CHI02	1875-05-15	1875-10-02	33	33	61155
1875		HR1	HRT01	1875-04-24	1875-10-29	38	37	54524
1875		HR1	PRO01	1875-06-12	1875-06-12	1	1	1200
1875		KEO	KEO01	1875-05-04	1875-06-14	8	8	4277
1875		NH1	NEW01	1875-04-26	1875-10-28	26	23	14404
1875		NH1	NEW02	1875-04-21	1875-04-21	1	1	700
1875		NY2	NYC01	1875-04-30	1875-10-29	36	36	29202
1875		PH1	DOV01	1875-06-24	1875-06-24	1	0	0
1875		PH1	PHI01	1875-04-22	1875-10-28	36	35	45353
1875		PH1	PHI02	1875-06-04	1875-06-04	1	1	300
1875		PH2	COV01	1875-09-21	1875-09-21	1	1	800
1875		PH2	LUD01	1875-09-22	1875-09-22	1	1	500
1875		PH2	PHI01	1875-04-26	1875-10-25	31	29	25229
1875		PH3	PHI02	1875-04-21	1875-05-24	7	5	3300
1875		SL1	STL01	1875-05-04	1875-07-04	14	14	5700
1875		SL2	STL02	1875-05-06	1875-10-08	34	34	81028
1875		WS6	BAL02	1875-06-01	1875-06-09	2	1	200
1875		WS6	RIC01	1875-04-29	1875-05-01	2	2	2000
1875		WS6	WAS01	1875-04-26	1875-06-08	8	7	8350
1876	NL	BSN	BOS01	1876-04-29	1876-10-21	36	0	0
1876	NL	CHN	CHI02	1876-05-10	1876-09-27	31	0	0
1876	NL	CN1	CIN02	1876-04-25	1876-10-09	30	0	0
1876	NL	HAR	HRT01	1876-05-01	1876-09-16	32	0	0
1876	NL	LS1	LOU01	1876-04-25	1876-10-05	33	0	0
1876	NL	NY3	NYC01	1876-04-25	1876-10-17	33	0	0
1876	NL	PHN	PHI01	1876-04-22	1876-09-16	35	0	0
1876	NL	SL3	STL02	1876-05-05	1876-10-04	30	0	0
1877	NL	BSN	BOS01	1877-06-02	1877-09-29	32	0	0
1877	NL	CHN	CHI02	1877-05-08	1877-10-06	29	0	0
1877	NL	CN1	CIN02	1877-05-14	1877-09-29	31	0	0
1877	NL	HAR	NEW01	1877-09-22	1877-09-22	1	0	0
1877	NL	HAR	NYC01	1877-04-30	1877-09-21	28	0	0
1877	NL	LS1	LOU01	1877-05-10	1877-09-29	29	0	0
1877	NL	SL3	STL02	1877-05-08	1877-10-06	30	0	0
1878	NL	BSN	BOS01	1878-05-04	1878-09-28	30	0	0
1878	NL	CHN	CHI03	1878-05-14	1878-09-14	35	0	0
1878	NL	CN1	CIN02	1878-05-01	1878-09-07	34	0	0
1878	NL	IN1	IND01	1878-05-01	1878-09-13	22	0	0
1878	NL	IN1	PIT01	1878-08-22	1878-08-24	3	0	0
1878	NL	IN1	STL02	1878-07-09	1878-07-13	3	0	0
1878	NL	ML2	MIL01	1878-05-14	1878-09-14	25	0	0
1878	NL	PRO	NYC01	1878-07-26	1878-07-26	1	0	0
1878	NL	PRO	PRO02	1878-05-01	1878-09-30	31	0	0
\.


--
-- Data for Name: manager; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manager (player_id, year, team_id, league_id, inseason, g, w, l, rank, plyr_mgr) FROM stdin;
wrighha01	1871	BS1		1	31	20	10	3	Y
woodji01	1871	CH1		1	28	19	9	2	Y
paborch01	1871	CL1		1	29	10	19	8	Y
lennobi01	1871	FW1		1	14	5	9	8	Y
deaneha01	1871	FW1		2	5	2	3	8	Y
fergubo01	1871	NY2		1	33	16	17	5	Y
mcbridi01	1871	PH1		1	28	21	7	1	Y
hastisc01	1871	RC1		1	25	4	21	9	Y
pikeli01	1871	TRO		1	4	1	3	6	Y
cravebi01	1871	TRO		2	25	12	12	6	Y
youngni99	1871	WS3		1	32	15	15	4	N
cravebi01	1872	BL1		1	41	27	13	2	Y
millsev01	1872	BL1		2	17	8	6	2	Y
clintji01	1872	BR1		1	11	0	11	9	Y
woodji01	1872	BR1		2	18	3	15	9	Y
fergubo01	1872	BR2		1	37	9	28	7	Y
wrighha01	1872	BS1		1	48	39	8	1	Y
hastisc01	1872	CL1		1	20	6	14	7	Y
whitede01	1872	CL1		2	2	0	2	7	Y
clappjo01	1872	MID		1	24	5	19	9	Y
pearcdi01	1872	NY2		1	16	10	6	3	Y
hatfijo01	1872	NY2		2	40	24	14	3	Y
mcbridi01	1872	PH1		1	47	30	14	2	Y
woodji01	1872	TRO		1	25	15	10	5	Y
youngni99	1872	WS3		1	9	2	7	8	N
millejo01	1872	WS4		1	11	0	11	11	Y
mcveyca01	1873	BL1		1	33	20	13	3	Y
careyto01	1873	BL1		2	24	14	9	3	Y
smithbi01	1873	BL4		1	5	0	5	9	Y
fergubo01	1873	BR2		1	55	17	37	6	Y
wrighha01	1873	BS1		1	60	43	16	1	Y
allisdo01	1873	ELI		1	23	2	21	8	N
hatfijo01	1873	NY2		1	28	11	17	4	Y
startjo01	1873	NY2		2	25	18	7	4	Y
mcbridi01	1873	PH1		1	52	28	23	4	Y
malonfe01	1873	PH2		1	10	8	2	2	Y
woodji01	1873	PH2		2	43	28	15	2	Y
youngni99	1873	WS5		1	39	8	31	7	N
whitewa01	1874	BL1		1	47	9	38	8	Y
fergubo01	1874	BR2		1	56	22	33	6	Y
wrighha01	1874	BS1		1	71	52	18	1	Y
malonfe01	1874	CH2		1	36	18	18	5	Y
woodji01	1874	CH2		2	23	10	13	5	N
pikeli01	1874	HR1		1	53	16	37	7	Y
careyto01	1874	NY2		1	25	13	12	2	Y
highadi01	1874	NY2		2	40	29	11	2	Y
mcbridi01	1874	PH1		1	56	33	23	3	Y
cravebi01	1874	PH2		1	58	29	29	4	Y
paborch01	1875	BR2		1	42	2	40	12	Y
boydbi01	1875	BR2		2	2	0	2	12	Y
wrighha01	1875	BS1		1	82	71	8	1	Y
woodji01	1875	CH2		1	69	30	37	6	N
fergubo01	1875	HR1		1	86	54	28	3	Y
simmojo01	1875	KEO		1	13	1	12	12	Y
gouldch01	1875	NH1		1	23	2	21	8	Y
lathaju01	1875	NH1		2	18	4	14	8	Y
paborch01	1875	NH1		3	6	1	5	8	Y
hicksna01	1875	NY2		1	71	30	38	7	Y
mcbridi01	1875	PH1		1	69	49	18	2	Y
ansonca01	1875	PH1		2	8	4	2	2	Y
mcgeami01	1875	PH2		1	63	34	27	5	Y
addybo01	1875	PH2		2	7	3	4	5	Y
cravebi01	1875	PH3		1	14	2	12	11	Y
sweasch01	1875	SL1		1	19	4	15	8	Y
pearcdi01	1875	SL2		1	72	39	29	4	Y
holliho01	1875	WS6		1	20	4	16	10	Y
parksbi01	1875	WS6		2	8	1	7	10	Y
wrighha01	1876	BSN	NL	1	70	39	31	4	Y
spaldal01	1876	CHN	NL	1	66	52	14	1	Y
gouldch01	1876	CN1	NL	1	65	9	56	8	Y
fergubo01	1876	HAR	NL	1	69	47	21	3	Y
chapmja01	1876	LS1	NL	1	69	30	36	5	Y
cammebi99	1876	NY3	NL	1	57	21	35	6	N
wrighal99	1876	PHN	NL	1	60	14	45	7	N
graffma99	1876	SL3	NL	1	56	39	17	2	N
mcmange99	1876	SL3	NL	2	8	6	2	2	N
wrighha01	1877	BSN	NL	1	61	42	18	1	Y
spaldal01	1877	CHN	NL	1	60	26	33	5	Y
pikeli01	1877	CN1	NL	1	14	3	11	6	Y
addybo01	1877	CN1	NL	2	24	5	19	6	Y
mannija01	1877	CN1	NL	3	20	7	12	6	Y
fergubo01	1877	HAR	NL	1	60	31	27	3	Y
chapmja01	1877	LS1	NL	1	61	35	25	2	N
mcmange99	1877	SL3	NL	1	60	28	32	4	N
wrighha01	1878	BSN	NL	1	60	41	19	1	N
fergubo01	1878	CHN	NL	1	61	30	30	4	Y
mcveyca01	1878	CN1	NL	1	61	37	23	2	Y
clappjo01	1878	IN1	NL	1	63	24	36	5	Y
chapmja01	1878	ML2	NL	1	61	15	45	6	N
yorkto01	1878	PRO	NL	1	62	33	27	3	Y
clappjo01	1879	BFN	NL	1	79	46	32	3	Y
wrighha01	1879	BSN	NL	1	84	54	30	2	N
ansonca01	1879	CHN	NL	1	64	41	21	4	Y
flintsi01	1879	CHN	NL	2	19	5	12	4	Y
mccorji01	1879	CL2	NL	1	82	27	55	6	Y
whitede01	1879	CN1	NL	1	18	9	9	5	Y
mcveyca01	1879	CN1	NL	2	63	34	28	5	Y
wrighge01	1879	PRO	NL	1	85	59	25	1	Y
dorgami01	1879	SR1	NL	1	43	17	26	7	Y
holbebi01	1879	SR1	NL	2	1	0	1	7	Y
maculji01	1879	SR1	NL	3	27	5	21	7	Y
\.


--
-- Data for Name: manager_award; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manager_award (player_id, award_id, year, league_id, tie, notes) FROM stdin;
larusto01	BBWAA Manager of the year	1983	AL		
lasorto01	BBWAA Manager of the year	1983	NL		
andersp01	BBWAA Manager of the year	1984	AL		
freyji99	BBWAA Manager of the year	1984	NL		
coxbo01	BBWAA Manager of the year	1985	AL		
herzowh01	BBWAA Manager of the year	1985	NL		
mcnamjo99	BBWAA Manager of the year	1986	AL		
lanieha01	BBWAA Manager of the year	1986	NL		
andersp01	BBWAA Manager of the year	1987	AL		
rodgebu01	BBWAA Manager of the year	1987	NL		
larusto01	BBWAA Manager of the year	1988	AL		
lasorto01	BBWAA Manager of the year	1988	NL		
robinfr02	BBWAA Manager of the year	1989	AL		
zimmedo01	BBWAA Manager of the year	1989	NL		
torboje01	BBWAA Manager of the year	1990	AL		
leylaji99	BBWAA Manager of the year	1990	NL		
kellyto01	BBWAA Manager of the year	1991	AL		
coxbo01	BBWAA Manager of the year	1991	NL		
larusto01	BBWAA Manager of the year	1992	AL		
leylaji99	BBWAA Manager of the year	1992	NL		
lamonge01	BBWAA Manager of the year	1993	AL		
bakerdu01	BBWAA Manager of the year	1993	NL		
showabu99	BBWAA Manager of the year	1994	AL		
aloufe01	BBWAA Manager of the year	1994	NL		
pinielo01	BBWAA Manager of the year	1995	AL		
baylodo01	BBWAA Manager of the year	1995	NL		
oatesjo01	BBWAA Manager of the year	1996	AL	Y	
torrejo01	BBWAA Manager of the year	1996	AL	Y	
bochybr01	BBWAA Manager of the year	1996	NL		
johnsda02	BBWAA Manager of the year	1997	AL		
bakerdu01	BBWAA Manager of the year	1997	NL		
torrejo01	BBWAA Manager of the year	1998	AL		
dierkla01	BBWAA Manager of the year	1998	NL		
williji03	BBWAA Manager of the year	1999	AL		
mckeoja99	BBWAA Manager of the year	1999	NL		
manueje01	BBWAA Manager of the year	2000	AL		
bakerdu01	BBWAA Manager of the year	2000	NL		
pinielo01	BBWAA Manager of the year	2001	AL		
bowala01	BBWAA Manager of the year	2001	NL		
sciosmi01	BBWAA Manager of the year	2002	AL		
larusto01	BBWAA Manager of the year	2002	NL		
penato01	BBWAA Manager of the year	2003	AL		
mckeoja99	BBWAA Manager of the year	2003	NL		
showabu99	BBWAA Manager of the year	2004	AL		
coxbo01	BBWAA Manager of the year	2004	NL		
guilloz01	BBWAA Manager of the year	2005	AL		
coxbo01	BBWAA Manager of the year	2005	NL		
leylaji99	BBWAA Manager of the year	2006	AL		
girarjo01	BBWAA Manager of the year	2006	NL		
wedgeer01	BBWAA Manager of the year	2007	AL		
melvibo01	BBWAA Manager of the year	2007	NL		
maddojo99	BBWAA Manager of the year	2008	AL		
pinielo01	BBWAA Manager of the year	2008	NL		
sciosmi01	BBWAA Manager of the year	2009	AL		
tracyji01	BBWAA Manager of the year	2009	NL		
gardero01	BBWAA Manager of the year	2010	AL		
blackbu02	BBWAA Manager of the year	2010	NL		
maddojo99	BBWAA Manager of the year	2011	AL		
gibsoki01	BBWAA Manager of the year	2011	NL		
melvibo01	BBWAA Manager of the year	2012	AL		
johnsda02	BBWAA Manager of the year	2012	NL		
francte01	BBWAA Manager of the year	2013	AL		
hurdlcl01	BBWAA Manager of the year	2013	NL		
mccarjo99	TSN Manager of the Year	1936	ML		
mckecbi01	TSN Manager of the Year	1937	ML		
mccarjo99	TSN Manager of the Year	1938	ML		
durocle01	TSN Manager of the Year	1939	ML		
mckecbi01	TSN Manager of the Year	1940	ML		
southbi01	TSN Manager of the Year	1941	ML		
southbi01	TSN Manager of the Year	1942	ML		
mccarjo99	TSN Manager of the Year	1943	ML		
sewellu01	TSN Manager of the Year	1944	ML		
bluegos01	TSN Manager of the Year	1945	ML		
dyered01	TSN Manager of the Year	1946	ML		
harribu01	TSN Manager of the Year	1947	ML		
meyerbi01	TSN Manager of the Year	1948	ML		
stengca01	TSN Manager of the Year	1949	ML		
rolfere01	TSN Manager of the Year	1950	ML		
durocle01	TSN Manager of the Year	1951	ML		
stanked01	TSN Manager of the Year	1952	ML		
stengca01	TSN Manager of the Year	1953	ML		
durocle01	TSN Manager of the Year	1954	ML		
alstowa01	TSN Manager of the Year	1955	ML		
tebbebi01	TSN Manager of the Year	1956	ML		
hutchfr01	TSN Manager of the Year	1957	ML		
stengca01	TSN Manager of the Year	1958	ML		
alstowa01	TSN Manager of the Year	1959	ML		
murtada01	TSN Manager of the Year	1960	ML		
houkra01	TSN Manager of the Year	1961	ML		
rignebi01	TSN Manager of the Year	1962	ML		
alstowa01	TSN Manager of the Year	1963	ML		
keanejo99	TSN Manager of the Year	1964	ML		
melesa01	TSN Manager of the Year	1965	ML		
bauerha01	TSN Manager of the Year	1966	ML		
willidi02	TSN Manager of the Year	1967	ML		
smithma01	TSN Manager of the Year	1968	ML		
hodgegi01	TSN Manager of the Year	1969	ML		
murtada01	TSN Manager of the Year	1970	ML		
foxch01	TSN Manager of the Year	1971	ML		
tannech01	TSN Manager of the Year	1972	ML		
mauchge01	TSN Manager of the Year	1973	ML		
\.


--
-- Data for Name: manager_award_vote; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manager_award_vote (award_id, year, league_id, player_id, points_won, points_max, votes_first) FROM stdin;
Mgr of the year	1983	AL	altobjo01	7	28	7
Mgr of the year	1983	AL	coxbo01	4	28	4
Mgr of the year	1983	AL	larusto01	17	28	17
Mgr of the year	1983	NL	lasorto01	10	24	10
Mgr of the year	1983	NL	lillibo01	9	24	9
Mgr of the year	1983	NL	owenspa99	1	24	1
Mgr of the year	1983	NL	tannech01	4	24	4
Mgr of the year	1984	AL	andersp01	96	140	13
Mgr of the year	1984	AL	coxbo01	9	140	0
Mgr of the year	1984	AL	gardnbi02	48	140	4
Mgr of the year	1984	AL	howsedi01	95	140	11
Mgr of the year	1984	AL	mcnamjo99	4	140	0
Mgr of the year	1984	NL	freyji99	101	120	16
Mgr of the year	1984	NL	johnsda02	72	120	4
Mgr of the year	1984	NL	lillibo01	2	120	1
Mgr of the year	1984	NL	willidi02	41	120	4
Mgr of the year	1985	AL	coxbo01	104	140	16
Mgr of the year	1985	AL	howsedi01	66	140	4
Mgr of the year	1985	AL	larusto01	1	140	0
Mgr of the year	1985	AL	martibi02	19	140	0
Mgr of the year	1985	AL	mauchge01	57	140	8
Mgr of the year	1985	AL	mcnamjo99	1	140	0
Mgr of the year	1985	AL	mooreja01	4	140	0
Mgr of the year	1985	NL	herzowh01	86	120	11
Mgr of the year	1985	NL	johnsda02	4	120	0
Mgr of the year	1985	NL	lasorto01	39	120	3
Mgr of the year	1985	NL	rodgebu01	2	120	0
Mgr of the year	1985	NL	rosepe01	85	120	10
Mgr of the year	1986	AL	corrapa01	18	140	1
Mgr of the year	1986	AL	mauchge01	44	140	2
Mgr of the year	1986	AL	mcnamjo99	95	140	13
Mgr of the year	1986	AL	pinielo01	5	140	0
Mgr of the year	1986	AL	valenbo02	90	140	12
Mgr of the year	1986	NL	craigro01	42	120	2
Mgr of the year	1986	NL	felskjo01	3	120	0
Mgr of the year	1986	NL	johnsda02	62	120	3
Mgr of the year	1986	NL	lanieha01	108	120	19
Mgr of the year	1986	NL	leylaji99	1	120	0
Mgr of the year	1987	AL	andersp01	90	140	11
Mgr of the year	1987	AL	edwardo01	1	140	0
Mgr of the year	1987	AL	kellyto01	74	140	10
Mgr of the year	1987	AL	larusto01	8	140	0
Mgr of the year	1987	AL	pinielo01	1	140	0
Mgr of the year	1987	AL	trebeto99	78	140	7
Mgr of the year	1987	NL	craigro01	65	120	6
Mgr of the year	1987	NL	herzowh01	54	120	5
Mgr of the year	1987	NL	johnsda02	3	120	0
Mgr of the year	1987	NL	leylaji99	2	120	0
Mgr of the year	1987	NL	rodgebu01	92	120	13
Mgr of the year	1988	AL	andersp01	37	140	3
Mgr of the year	1988	AL	fregoji01	1	140	0
Mgr of the year	1988	AL	kellyto01	6	140	0
Mgr of the year	1988	AL	larusto01	103	140	15
Mgr of the year	1988	AL	morgajo01	89	140	9
Mgr of the year	1988	AL	pinielo01	1	140	0
Mgr of the year	1988	AL	trebeto99	15	140	1
Mgr of the year	1988	NL	johnsda02	38	120	2
Mgr of the year	1988	NL	lasorto01	101	120	19
Mgr of the year	1988	NL	leylaji99	50	120	1
Mgr of the year	1988	NL	mckeoja99	27	120	2
Mgr of the year	1989	AL	gastoci01	62	140	3
Mgr of the year	1989	AL	larusto01	51	140	2
Mgr of the year	1989	AL	raderdo02	13	140	0
Mgr of the year	1989	AL	robinfr02	125	140	23
Mgr of the year	1989	AL	wathajo01	1	140	0
Mgr of the year	1989	NL	craigro01	62	120	1
Mgr of the year	1989	NL	herzowh01	31	120	0
Mgr of the year	1989	NL	howear01	4	120	0
Mgr of the year	1989	NL	mckeoja99	1	120	0
Mgr of the year	1989	NL	zimmedo01	118	120	23
Mgr of the year	1990	AL	andersp01	12	140	0
Mgr of the year	1990	AL	gastoci01	6	140	0
Mgr of the year	1990	AL	larusto01	72	140	4
Mgr of the year	1990	AL	lefebji01	1	140	0
Mgr of the year	1990	AL	morgajo01	28	140	1
Mgr of the year	1990	AL	raderdo02	1	140	0
Mgr of the year	1990	AL	torboje01	128	140	23
Mgr of the year	1990	AL	valenbo02	4	140	0
Mgr of the year	1990	NL	craigro01	2	120	0
Mgr of the year	1990	NL	harrebu01	2	120	0
Mgr of the year	1990	NL	lasorto01	32	120	1
Mgr of the year	1990	NL	leylaji99	99	120	17
Mgr of the year	1990	NL	pinielo01	49	120	3
Mgr of the year	1990	NL	rodgebu01	32	120	3
Mgr of the year	1991	AL	andersp01	50	140	1
Mgr of the year	1991	AL	gastoci01	17	140	0
Mgr of the year	1991	AL	kellyto01	138	140	27
Mgr of the year	1991	AL	larusto01	2	140	0
Mgr of the year	1991	AL	lefebji01	16	140	0
Mgr of the year	1991	AL	mcraeha01	3	140	0
Mgr of the year	1991	AL	merrist99	1	140	0
Mgr of the year	1991	AL	morgajo01	16	140	0
Mgr of the year	1991	AL	torboje01	6	140	0
Mgr of the year	1991	AL	valenbo02	3	140	0
Mgr of the year	1991	NL	coxbo01	96	120	13
Mgr of the year	1991	NL	lasorto01	5	120	0
Mgr of the year	1991	NL	leylaji99	74	120	9
Mgr of the year	1991	NL	torrejo01	41	120	2
Mgr of the year	1992	AL	garneph01	76	140	2
Mgr of the year	1992	AL	gastoci01	13	140	1
Mgr of the year	1992	AL	hargrmi01	4	140	0
\.


--
-- Data for Name: manager_half; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manager_half (player_id, year, team_id, league_id, inseason, half, g, w, l, rank) FROM stdin;
hanlone01	1892	BLN	NL	3	1	56	17	39	12
hanlone01	1892	BLN	NL	3	2	77	26	46	10
vanhage01	1892	BLN	NL	1	1	11	1	10	12
waltzjo99	1892	BLN	NL	2	1	8	2	6	12
wardjo01	1892	BRO	NL	1	1	78	51	26	2
wardjo01	1892	BRO	NL	1	2	80	44	33	3
seleefr99	1892	BSN	NL	1	1	75	52	22	1
seleefr99	1892	BSN	NL	1	2	77	50	26	2
ansonca01	1892	CHN	NL	1	1	71	31	39	8
ansonca01	1892	CHN	NL	1	2	76	39	37	7
comisch01	1892	CIN	NL	1	1	77	44	31	4
comisch01	1892	CIN	NL	1	2	78	38	37	8
tebeapa01	1892	CL4	NL	1	1	74	40	33	5
tebeapa01	1892	CL4	NL	1	2	79	53	23	1
chapmja01	1892	LS3	NL	1	1	54	21	33	11
pfefffr01	1892	LS3	NL	2	1	23	9	14	11
pfefffr01	1892	LS3	NL	2	2	77	33	42	9
powerpa99	1892	NY1	NL	1	1	74	31	43	10
powerpa99	1892	NY1	NL	1	2	79	40	37	6
wrighha01	1892	PHI	NL	1	1	77	46	30	3
wrighha01	1892	PHI	NL	1	2	78	41	36	5
buckeal99	1892	PIT	NL	1	1	29	15	14	6
buckeal99	1892	PIT	NL	3	2	66	38	27	4
burnsto01	1892	PIT	NL	2	1	47	22	25	6
burnsto01	1892	PIT	NL	2	2	13	5	7	4
carutbo01	1892	SLN	NL	5	2	50	16	32	11
crookja01	1892	SLN	NL	3	1	47	24	22	9
crookja01	1892	SLN	NL	3	2	15	3	11	11
glassja01	1892	SLN	NL	1	1	4	1	3	9
gorege01	1892	SLN	NL	4	2	16	6	9	11
striccu01	1892	SLN	NL	2	1	23	6	17	9
barnibi01	1892	WAS	NL	1	1	2	0	2	7
irwinar01	1892	WAS	NL	2	1	74	35	39	7
irwinar01	1892	WAS	NL	2	2	34	11	21	12
richada01	1892	WAS	NL	3	2	43	12	31	12
coxbo01	1981	ATL	NL	1	1	55	25	29	4
coxbo01	1981	ATL	NL	1	2	52	25	27	5
weaveea99	1981	BAL	AL	1	1	54	31	23	2
weaveea99	1981	BAL	AL	1	2	51	28	23	4
houkra01	1981	BOS	AL	1	1	56	30	26	5
houkra01	1981	BOS	AL	1	2	52	29	23	2
fregoji01	1981	CAL	AL	1	1	47	22	25	4
mauchge01	1981	CAL	AL	2	1	13	9	4	4
mauchge01	1981	CAL	AL	2	2	50	20	30	7
larusto01	1981	CHA	AL	1	1	53	31	22	3
larusto01	1981	CHA	AL	1	2	53	23	30	6
amalfjo01	1981	CHN	NL	1	1	54	15	37	6
amalfjo01	1981	CHN	NL	1	2	52	23	28	5
mcnamjo99	1981	CIN	NL	1	1	56	35	21	2
mcnamjo99	1981	CIN	NL	1	2	52	31	21	2
garcida99	1981	CLE	AL	1	1	50	26	24	6
garcida99	1981	CLE	AL	1	2	53	26	27	5
andersp01	1981	DET	AL	1	1	57	31	26	4
andersp01	1981	DET	AL	1	2	52	29	23	2
virdobi01	1981	HOU	NL	1	1	57	28	29	3
virdobi01	1981	HOU	NL	1	2	53	33	20	1
freyji99	1981	KCA	AL	1	1	50	20	30	5
freyji99	1981	KCA	AL	1	2	20	10	10	1
howsedi01	1981	KCA	AL	2	2	33	20	13	1
lasorto01	1981	LAN	NL	1	1	57	36	21	1
lasorto01	1981	LAN	NL	1	2	53	27	26	4
gardnbi02	1981	MIN	AL	2	1	20	6	14	7
gardnbi02	1981	MIN	AL	2	2	53	24	29	4
goryljo01	1981	MIN	AL	1	1	37	11	25	7
rodgebu01	1981	ML4	AL	1	1	56	31	25	3
rodgebu01	1981	ML4	AL	1	2	53	31	22	1
fanniji01	1981	MON	NL	2	2	27	16	11	1
willidi02	1981	MON	NL	1	1	55	30	25	3
willidi02	1981	MON	NL	1	2	26	14	12	1
lemonbo01	1981	NYA	AL	2	2	25	11	14	6
michage01	1981	NYA	AL	1	1	56	34	22	1
michage01	1981	NYA	AL	1	2	26	14	12	6
torrejo01	1981	NYN	NL	1	1	52	17	34	5
torrejo01	1981	NYN	NL	1	2	53	24	28	4
martibi02	1981	OAK	AL	1	1	60	37	23	1
martibi02	1981	OAK	AL	1	2	49	27	22	2
greenda02	1981	PHI	NL	1	1	55	34	21	1
greenda02	1981	PHI	NL	1	2	52	25	27	3
tannech01	1981	PIT	NL	1	1	49	25	23	4
tannech01	1981	PIT	NL	1	2	54	21	33	6
howarfr01	1981	SDN	NL	1	1	56	23	33	6
howarfr01	1981	SDN	NL	1	2	54	18	36	6
lachere01	1981	SEA	AL	2	1	33	15	18	6
lachere01	1981	SEA	AL	2	2	52	23	29	5
willsma01	1981	SEA	AL	1	1	25	6	18	6
robinfr02	1981	SFN	NL	1	1	59	27	32	5
robinfr02	1981	SFN	NL	1	2	52	29	23	3
herzowh01	1981	SLN	NL	1	1	51	30	20	2
herzowh01	1981	SLN	NL	1	2	52	29	23	2
zimmedo01	1981	TEX	AL	1	1	55	33	22	2
zimmedo01	1981	TEX	AL	1	2	50	24	26	3
mattibo01	1981	TOR	AL	1	1	58	16	42	7
mattibo01	1981	TOR	AL	1	2	48	21	27	7
\.


--
-- Data for Name: park; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.park (park_id, park_name, park_alias, city, state, country) FROM stdin;
ALB01	Riverside Park		Albany	NY	US
ALT01	Columbia Park		Altoona	PA	US
ANA01	Angel Stadium of Anaheim	Edison Field; Anaheim Stadium	Anaheim	CA	US
ARL01	Arlington Stadium		Arlington	TX	US
ARL02	Rangers Ballpark in Arlington	The Ballpark in Arlington; Ameriquest Field	Arlington	TX	US
ATL01	Atlanta-Fulton County Stadium		Atlanta	GA	US
ATL02	Turner Field		Atlanta	GA	US
BAL01	Madison Avenue Grounds		Baltimore	MD	US
BAL02	Newington Park		Baltimore	MD	US
BAL03	Oriole Park I		Baltimore	MD	US
BAL04	Belair Lot		Baltimore	MD	US
BAL05	Monumental Park		Baltimore	MD	US
BAL06	Oriole Park II		Baltimore	MD	US
BAL07	Oriole Park III		Baltimore	MD	US
BAL09	Oriole Park IV	American League Park	Baltimore	MD	US
BAL10	Terrapin Park	Oriole Park V	Baltimore	MD	US
BAL11	Memorial Stadium		Baltimore	MD	US
BAL12	Oriole Park at Camden Yards		Baltimore	MD	US
BOS01	South End Grounds I	Walpole Street Grounds	Boston	MA	US
BOS02	Dartmouth Grounds	Union Park	Boston	MA	US
BOS03	South End Grounds II		Boston	MA	US
BOS04	Congress Street Grounds		Boston	MA	US
BOS05	South End Grounds III		Boston	MA	US
BOS06	Huntington Avenue Baseball Grounds		Boston	MA	US
BOS07	Fenway Park		Boston	MA	US
BOS08	Braves Field	Bee Hive	Boston	MA	US
BUF01	Riverside Grounds		Buffalo	NY	US
BUF02	Olympic Park I		Buffalo	NY	US
BUF03	Olympic Park II		Buffalo	NY	US
BUF04	International Fair Association Grounds	Federal League Park	Buffalo	NY	US
CAN01	Mahaffey Park	Pastime Park	Canton	OH	US
CAN02	Pastime Park		Canton	OH	US
CHI01	Lake Front Park I	Union Base-ball Grounds	Chicago	IL	US
CHI02	23rd Street Park		Chicago	IL	US
CHI03	Lake Front Park II		Chicago	IL	US
CHI04	Lake Front Park III		Chicago	IL	US
CHI05	South Side Park I	Cricket Club Grounds; Union Grounds	Chicago	IL	US
CHI06	West Side Park		Chicago	IL	US
CHI07	South Side Park II		Chicago	IL	US
CHI08	West Side Grounds		Chicago	IL	US
CHI09	South Side Park III		Chicago	IL	US
CHI10	Comiskey Park I	White Sox Park	Chicago	IL	US
CHI11	Wrigley Field	Weeghman Park; Cubs Park	Chicago	IL	US
CHI12	U.S. Cellular Field	White Sox Park; Comiskey Park II	Chicago	IL	US
CIN01	Lincoln Park Grounds	Union Cricket Club Grounds	Cincinnati	OH	US
CIN02	Avenue Grounds		Cincinnati	OH	US
CIN03	Bank Street Grounds		Cincinnati	OH	US
CIN04	League Park I		Cincinnati	OH	US
CIN05	League Park II		Cincinnati	OH	US
CIN06	Palace of the Fans	League Park III	Cincinnati	OH	US
CIN07	Crosley Field	Redland Field	Cincinnati	OH	US
CIN08	Cinergy Field	Riverfront Stadium	Cincinnati	OH	US
CIN09	Great American Ballpark		Cincinnati	OH	US
CLE01	National Association Grounds		Cleveland	OH	US
CLE02	League Park I	Kennard Street Park	Cleveland	OH	US
CLE03	League Park II	American Association Park	Cleveland	OH	US
CLE04	Brotherhood Park	Players League Park	Cleveland	OH	US
CLE05	League Park III	National League Park III	Cleveland	OH	US
CLE06	League Park IV	Dunn Field	Cleveland	OH	US
CLE07	Cleveland Stadium	Municipal Stadium	Cleveland	OH	US
CLE08	Progressive Field	Jacobs Field	Cleveland	OH	US
CLE09	Cedar Avenue Driving Park		Cleveland	OH	US
CLL01	Euclid Beach Park		Collinwood	OH	US
COL01	Recreation Park I		Columbus	OH	US
COL02	Recreation Park II		Columbus	OH	US
COL03	Neil Park I		Columbus	OH	US
COL04	Neil Park II		Columbus	OH	US
COV01	Star Baseball Park		Covington	KY	US
DAY01	Fairview Park		Dayton	OH	US
DEN01	Mile High Stadium		Denver	CO	US
DEN02	Coors Field		Denver	CO	US
DET01	Recreation Park		Detroit	MI	US
DET02	Bennett Park		Detroit	MI	US
DET03	Burns Park	West End Park	Detroit	MI	US
DET04	Tiger Stadium	Navin Field; Briggs Stadium	Detroit	MI	US
DET05	Comerica Park		Detroit	MI	US
DOV01	Fairview Park Fair Grounds		Dover	DE	US
ELM01	Maple Avenue Driving Park		Elmira	NY	US
FOR01	Grand Duchess	Hamilton Field	Fort Wayne	IN	US
FOR02	Swinney Park		Fort Wayne	IN	US
FOR03	Jailhouse Flats		Fort Wayne	IN	US
GEA01	Geauga Lake Grounds		Geauga Lake	OH	US
GLO01	Gloucester Point Grounds		Gloucester City	NJ	US
GRA01	Ramona Park		Grand Rapids	MI	US
HAR01	Harrison Field		Harrison	NJ	US
HON01	Aloha Stadium		Honolulu	HI	US
HOU01	Colt Stadium		Houston	TX	US
HOU02	Astrodome		Houston	TX	US
HOU03	Minute Maid Park	Enron Field; Astros Field	Houston	TX	US
HRT01	Hartford Ball Club Grounds		Hartford	CT	US
HRT02	Hartford Trotting Park		Hartford	CT	US
IND01	South Street Park		Indianapolis	IN	US
IND02	Seventh Street Park I		Indianapolis	IN	US
IND03	Bruce Grounds		Indianapolis	IN	US
IND04	Seventh Street Park II		Indianapolis	IN	US
IND05	Seventh Street Park III		Indianapolis	IN	US
IND06	Indianapolis Park		Indianapolis	IN	US
IND07	Federal League Park	Washington Park	Indianapolis	IN	US
IRO01	Windsor Beach		Irondequoit	NY	US
JER01	Oakland Park		Jersey City	NJ	US
JER02	Roosevelt Stadium		Jersey City	NJ	US
\.


--
-- Data for Name: pitching; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pitching (player_id, year, stint, team_id, league_id, w, l, g, gs, cg, sho, sv, ipouts, h, er, hr, bb, so, baopp, era, ibb, wp, hbp, bk, bfp, gf, r, sh, sf, g_idp) FROM stdin;
bechtge01	1871	1	PH1		1	2	3	3	2	0	0	78	43	23	0	11	1		7.96				0			42			
brainas01	1871	1	WS3		12	15	30	30	30	0	0	792	361	132	4	37	13		4.5				0			292			
fergubo01	1871	1	NY2		0	0	1	0	0	0	0	3	8	3	0	0	0		27				0			9			
fishech01	1871	1	RC1		4	16	24	24	22	1	0	639	295	103	3	31	15		4.35				0			257			
fleetfr01	1871	1	NY2		0	1	1	1	1	0	0	27	20	10	0	3	0		10				0			21			
flowedi01	1871	1	TRO		0	0	1	0	0	0	0	3	1	0	0	0	0		0				0			0			
mackde01	1871	1	RC1		0	1	3	1	1	0	0	39	20	5	0	3	1		3.46				0			30			
mathebo01	1871	1	FW1		6	11	19	19	19	1	0	507	261	97	5	21	17		5.17				2			243			
mcbridi01	1871	1	PH1		18	5	25	25	25	0	0	666	285	113	3	40	15		4.58				0			223			
mcmuljo01	1871	1	TRO		12	15	29	29	28	0	0	747	430	153	4	75	12		5.53				0			362			
meyerle01	1871	1	PH1		0	0	1	0	0	0	0	3	1	1	0	2	0		9				0			1			
paborch01	1871	1	CL1		0	2	7	1	1	0	0	88	50	22	4	6	0		6.75				0			53			
pinkhed01	1871	1	CH1		1	0	3	0	0	0	1	31	10	4	0	3	0		3.48				0			8			
prattal01	1871	1	CL1		10	17	28	28	22	0	0	674	296	94	9	47	34		3.77				0			288			
spaldal01	1871	1	BS1		19	10	31	31	22	1	0	772	333	96	2	38	23		3.36				0			272			
stearbi01	1871	1	WS3		2	0	2	2	2	0	0	54	10	5	0	8	0		2.5				0			11			
woltery01	1871	1	NY2		16	16	32	32	31	1	0	849	345	108	7	39	22		3.43				0			283			
wrighha01	1871	1	BS1		1	0	9	0	0	0	3	56	34	13	0	4	0		6.27				0			31			
zettlge01	1871	1	CH1		18	9	28	28	25	0	0	722	298	73	6	25	22		2.73				0			233			
bentlcy01	1872	1	MID		2	15	18	17	16	0	0	462	273	105	4	12	5		6.14				0			252			
brainas01	1872	1	WS3		2	7	9	9	9	0	0	237	147	56	0	5	1		6.38				0			140			
brainas01	1872	2	MID		0	2	2	2	1	0	0	24	14	7	1	0	0		7.88				0			17			
brittji01	1872	1	BR2		9	28	37	37	37	0	0	1008	561	189	6	19	13		5.06				1			473			
buttefr01	1872	1	MID		3	2	6	5	5	0	0	147	81	28	0	1	0		5.14				0			78			
cummica01	1872	1	NY2		33	20	55	55	53	3	0	1491	600	139	2	30	43		2.52				0			347			
fishech01	1872	1	BL1		10	1	19	11	9	1	1	331	89	31	0	11	20		2.53				0			78			
malonma01	1872	1	BR1		0	3	3	3	3	0	0	81	98	34	1	0	0		11.33				0			86			
martiph01	1872	2	BR1		2	7	10	9	9	0	0	255	142	42	1	4	2		4.45				0			106			
martiph01	1872	1	TRO		1	2	8	3	0	0	0	112	73	24	0	2	1		5.79				0			59			
mathebo01	1872	1	BL1		25	18	49	47	39	0	0	1216	477	142	3	52	55		3.15				0			356			
mcbridi01	1872	1	PH1		30	14	47	47	47	1	0	1257	513	140	3	26	44		3.01				0			349			
mcderjo01	1872	1	BR1		0	7	7	7	7	0	0	189	142	58	3	12	1		8.29				0			144			
mcmuljo01	1872	1	NY2		1	0	3	1	1	0	0	45	18	6	0	2	1		3.6				0			15			
orour01	1872	1	BR1		0	1	1	1	1	0	0	27	16	6	0	2	0		6				0			15			
paborch01	1872	1	CL1		1	1	2	2	2	0	0	54	20	6	0	3	0		3				0			15			
prattal01	1872	1	CL1		2	9	15	12	8	0	0	314	150	51	3	14	7		4.39				0			133			
spaldal01	1872	1	BS1		38	8	48	48	41	3	0	1214	412	89	0	27	27		1.98				1			224			
stearbi01	1872	1	WS4		0	11	11	11	11	0	0	297	194	76	2	3	2		6.91				0			190			
woltery01	1872	1	CL1		3	6	12	8	5	0	0	229	119	44	3	7	4		5.19				0			106			
wrighha01	1872	1	BS1		1	0	7	0	0	0	1	77	26	6	0	0	1		2.1				0			12			
zettlge01	1872	1	TRO		14	8	25	22	17	2	0	563	209	53	2	8	17		2.54				0			132			
zettlge01	1872	2	BR1		1	8	9	9	8	0	0	226	105	25	1	6	8		2.99				0			62			
bechtge01	1873	1	PH2		0	2	3	2	1	0	0	48	27	8	0	2	0		4.5				0			24			
brainas01	1873	1	BL1		5	7	14	14	12	0	0	326	182	50	0	9	3		4.14				0			139			
brittji01	1873	1	BR2		17	36	54	54	51	1	0	1442	696	208	6	40	15		3.89				0			519			
campbhu01	1873	1	ELI		2	16	19	18	18	0	0	495	250	52	7	7	5		2.84				0			213			
cummica01	1873	1	BL1		28	14	42	42	42	1	0	1146	475	113	4	33	31		2.66				0			292			
fergubo01	1873	1	BR2		0	1	4	1	1	0	0	58	41	13	2	2	0		6.05				0			30			
fishech01	1873	1	PH1		3	4	13	5	5	0	1	253	90	17	1	10	14		1.81				0			73			
fleetfr01	1873	1	ELI		0	3	3	3	2	0	0	72	57	15	0	0	1		5.63				0			47			
forceda01	1873	1	BL1		1	1	3	1	1	0	0	54	23	7	0	0	0		3.5				0			20			
frencbi01	1873	1	BL4		0	1	1	1	1	0	0	27	30	12	1	0	0		12				0			27			
fulmech01	1873	1	PH2		0	0	2	0	0	0	0	15	7	2	0	1	0		3.6				0			4			
greasjo01	1873	1	WS5		1	6	7	7	7	0	0	189	112	38	3	7	3		5.43				0			90			
lovetle01	1873	1	ELI		0	1	1	1	1	0	0	27	22	7	0	1	1		7				0			16			
martiph01	1873	1	NY2		0	1	6	1	1	0	0	102	50	13	0	7	1		3.44				0			37			
mathebo01	1873	1	NY2		29	23	52	52	47	2	0	1329	489	126	5	62	75		2.56				0			348			
mcbridi01	1873	1	PH1		24	19	46	46	38	3	0	1148	453	141	3	47	25		3.32				0			325			
mcdoo01	1873	1	BL4		0	1	1	1	1	0	0	27	18	3	0	0	0		3				0			24			
mcmuljo01	1873	1	PH1		1	0	1	1	1	0	0	24	10	2	0	1	2		2.25				0			5			
selmafr01	1873	1	BL4		0	1	1	1	1	0	0	27	21	8	0	0	0		8				0			26			
spaldal01	1873	1	BS1		41	14	60	55	48	1	2	1493	643	136	5	28	31		2.46				0			414			
stearbi01	1873	1	WS5		7	25	32	32	32	0	0	849	481	143	8	15	4		4.55				0			395			
strated01	1873	1	BL4		0	3	3	3	3	0	0	81	75	25	3	0	0		8.33				0			75			
woltery01	1873	1	ELI		0	1	1	1	1	0	0	27	13	0	0	1	1		0				0			23			
wrighha01	1873	1	BS1		2	2	12	5	0	0	1	115	65	18	0	7	0		4.23				1			46			
zettlge01	1873	1	PH2		36	15	51	51	49	0	0	1380	593	138	3	41	28		2.7				0			368			
bechtge01	1874	1	PH2		1	3	6	4	4	0	0	126	64	18	0	0	13		3.86				0			42			
bondto01	1874	1	BR2		22	32	55	55	55	1	0	1491	609	176	16	10	11		3.19				0			440			
brainas01	1874	1	BL1		5	22	29	27	25	0	0	717	403	131	1	27	16		4.93				0			329			
collida01	1874	1	CH2		1	1	2	2	1	0	0	33	21	7	0	2	18		5.73				0			17			
cummica01	1874	1	PH2		28	26	54	54	52	3	0	1446	602	154	4	21	11		2.88				0			386			
fergubo01	1874	1	BR2		0	1	1	1	1	0	0	27	12	4	0	3	15		4				0			10			
fishech01	1874	1	HR1		14	23	39	35	31	0	0	951	405	107	1	10	11		3.04				0			277			
forceda01	1874	1	CH2		0	0	1	0	0	0	0	21	22	19	4	0	0		24.43				0			24			
hatfijo01	1874	1	NY2		0	1	3	0	0	0	0	24	11	2	0	1	13		2.25				0			6			
mannija01	1874	1	BL1		4	16	22	20	18	0	0	539	231	68	3	10	12		3.41				0			168			
mathebo01	1874	1	NY2		42	22	65	65	62	4	0	1734	647	148	3	39	10		2.3				0			371			
mcbridi01	1874	1	PH1		33	22	55	55	55	0	0	1461	514	138	5	29	10		2.55				0			344			
ryanjo01	1874	1	BL1		0	0	1	0	0	0	0	10	13	3	0	0	0		8.1				0			8			
spaldal01	1874	1	BS1		52	16	71	69	65	4	0	1849	753	161	1	23	11		2.35				0			402			
stearbi01	1874	1	HR1		2	14	22	18	14	0	1	492	255	82	1	13	14		4.5				0			194			
wrighha01	1874	1	BS1		0	2	6	2	0	0	3	50	24	5	0	4	15		2.7				0			13			
zettlge01	1874	1	CH2		27	30	57	57	57	3	0	1547	653	176	3	46	12		3.07				0			439			
arundha01	1875	1	BR2		0	1	1	1	0	0	0	7	6	3	0	0	0		11.57				0			6			
bechtge01	1875	2	PH1		3	1	4	4	4	0	0	108	45	9	0	3	12		2.25				0			19			
bechtge01	1875	1	PH3		2	12	14	14	14	0	0	378	170	55	0	3	12		3.93				0			138			
blongjo01	1875	1	SL1		3	12	15	15	12	1	0	387	169	48	0	2	11		3.35				1			121			
bondto01	1875	1	HR1		19	16	40	39	37	6	0	1056	301	61	3	10	8		1.56				0			152			
bordejo01	1875	1	PH2		2	4	7	7	7	2	0	198	47	12	0	7	7		1.64				0			30			
boydbi01	1875	1	BR2		0	0	1	0	0	0	0	5	4	0	0	0	0		0				0			3			
bradlge01	1875	1	SL2		33	26	60	60	57	4	0	1607	538	122	3	16	9		2.05				0			304			
cassijo01	1875	1	BR2		1	20	30	22	18	0	0	644	278	95	6	12	12		3.98				0			242			
clintji01	1875	1	BR2		1	14	17	14	9	0	0	369	146	44	0	8	11		3.22				0			104			
cummica01	1875	1	HR1		35	12	48	47	46	7	0	1251	396	74	0	6	8		1.6				0			184			
devliji01	1875	1	CH2		7	16	28	24	24	0	0	672	254	72	0	11	10		2.89				0			179			
edwar01	1875	1	BR2		0	1	1	1	0	0	0	6	4	2	0	0	0		9				0			6			
fergubo01	1875	1	HR1		0	0	1	0	0	0	0	6	9	4	1	0	0		18				0			7			
fishech01	1875	1	PH2		22	19	41	41	36	2	0	1070	345	76	6	9	8		1.92				0			189			
fleetfr01	1875	1	SL2		2	1	3	3	3	0	0	81	33	7	0	3	12		2.33				0			17			
fleetfr01	1875	2	BR2		0	1	2	1	1	0	0	46	24	8	1	0	14		4.7				0			20			
\.


--
-- Data for Name: pitching_postseason; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pitching_postseason (player_id, year, round, team_id, league_id, w, l, g, gs, cg, sho, sv, ipouts, h, er, hr, bb, so, baopp, era, ibb, wp, hbp, bk, bfp, gf, r, sh, sf, g_idp) FROM stdin;
becanbu01	1884	WS	NY4	AA	0	1	1	1	1	0	0	18	9	7	0	2	1		10.5						0	12			
keefeti01	1884	WS	NY4	AA	0	2	2	2	2	0	0	45	10	6	1	3	12		3.6						0	9			
radboch01	1884	WS	PRO	NL	3	0	3	3	3	1	0	66	11	0	0	0	17		0						0	3			
clarkjo01	1885	WS	CHN	NL	0	1	2	2	2	0	0	48	15	2	0	1	15		1.13						0	14			
mccorji01	1885	WS	CHN	NL	3	2	5	5	5	0	0	108	27	8	0	6	19		2						0	22			
carutbo01	1885	WS	SL4	AA	1	1	3	3	3	0	0	78	25	7	1	4	16		2.42						0	18			
foutzda01	1885	WS	SL4	AA	2	2	4	4	4	0	0	87	30	2	1	9	14		0.62						0	20			
clarkjo01	1886	WS	CHN	NL	2	2	4	4	3	1	0	93	25	7	0	12	28		2.03						0	15			
mccorji01	1886	WS	CHN	NL	0	1	1	1	1	0	0	24	13	6	1	2	4		6.75						0	12			
ryanji01	1886	WS	CHN	NL	0	0	1	1	0	0	0	15	8	5	0	4	4		9						1	8			
willine01	1886	WS	CHN	NL	0	1	2	0	0	0	0	6	4	1	0	1	2		4.5						1	3			
carutbo01	1886	WS	SL4	AA	2	1	3	3	3	1	0	78	18	7	3	6	12		2.42						0	14			
foutzda01	1886	WS	SL4	AA	1	1	2	2	2	0	0	45	16	6	0	6	7		3.6						0	11			
hudsona01	1886	WS	SL4	AA	1	0	1	1	1	0	0	21	3	2	0	3	3		2.57						0	3			
baldwla01	1887	WS	DTN	NL	4	1	5	5	5	1	0	126	28	7	1	10	4		1.5						0	16			
conwape01	1887	WS	DTN	NL	2	2	4	4	4	0	0	99	31	11	0	6	10		3						0	15			
getzich01	1887	WS	DTN	NL	4	2	6	6	6	1	0	174	61	16	1	15	17		2.48						0	23			
carutbo01	1887	WS	SL4	AA	4	4	8	8	8	0	0	213	64	17	3	12	19		2.15						0	29			
foutzda01	1887	WS	SL4	AA	0	3	3	3	3	0	0	78	36	10	1	9	6		3.46						0	27			
kingsi01	1887	WS	SL4	AA	1	3	4	4	4	0	0	93	26	7	0	2	21		2.03						0	17			
craneed01	1888	WS	NY1	NL	1	1	2	2	2	0	0	51	15	4	0	6	12		2.12						0	10			
georgbi01	1888	WS	NY1	NL	0	1	1	1	1	0	0	30	15	8	1	3	4		7.2						0	14			
hatfigi01	1888	WS	NY1	NL	0	0	1	0	0	0	0	15	12	7	1	3	2		12.6						1	12			
keefeti01	1888	WS	NY1	NL	4	0	4	4	4	0	0	105	18	2	0	9	30		0.51						0	12			
titcoca01	1888	WS	NY1	NL	0	1	1	1	0	0	0	12	5	3	1	2	2		6.75						0	6			
welchmi01	1888	WS	NY1	NL	1	1	2	2	2	0	0	51	10	5	0	9	2		2.65						0	8			
chambel01	1888	WS	SL4	AA	2	3	5	5	5	1	0	132	52	26	3	16	13		5.32						0	36			
devliji02	1888	WS	SL4	AA	1	0	1	0	0	0	0	21	5	2	0	2	5		2.57						1	3			
kingsi01	1888	WS	SL4	AA	1	3	5	5	4	0	0	105	37	9	0	9	12		2.31						0	23			
carutbo01	1889	WS	BR3	AA	0	2	4	2	2	0	1	72	28	10	3	6	6		3.75						2	19			
foutzda01	1889	WS	BR3	AA	0	0	1	0	0	0	0	15	5	4	0	2	2		7.2						1	4			
hughemi01	1889	WS	BR3	AA	1	0	1	1	0	0	0	21	14	6	1	3	3		7.71						0	7			
lovetto01	1889	WS	BR3	AA	0	1	1	1	0	0	0	9	8	8	2	2	1		24						0	9			
terryad01	1889	WS	BR3	AA	2	3	5	5	4	0	0	111	47	25	2	18	14		6.08						0	34			
craneed01	1889	WS	NY1	NL	4	1	5	5	4	0	0	114	29	16	3	32	19		3.79						0	26			
keefeti01	1889	WS	NY1	NL	0	1	2	1	1	0	1	33	17	10	1	2	4		8.18						1	15			
odayha01	1889	WS	NY1	NL	2	0	3	2	2	0	0	69	10	3	0	14	12		1.17						1	3			
welchmi01	1889	WS	NY1	NL	0	1	1	1	0	0	0	15	11	5	1	3	1		9						0	8			
lovetto01	1890	WS	BRO	NL	2	2	4	4	4	0	0	105	29	11	0	6	14		2.83						0	16			
terryad01	1890	WS	BRO	NL	1	1	3	3	3	1	0	75	25	10	0	10	8		3.6						0	16			
dailyed01	1890	WS	LS2	AA	0	2	2	2	2	0	0	51	12	5	1	8	5		2.65						0	12			
ehretre01	1890	WS	LS2	AA	2	0	3	2	2	0	1	60	12	3	0	6	13		1.35						0	9			
meakige01	1890	WS	LS2	AA	0	0	1	0	0	0	0	12	6	0	0	1	1		0						1	6			
stratsc01	1890	WS	LS2	AA	1	1	3	3	1	0	0	57	26	5	0	4	8		2.37						1	15			
nichoki01	1892	CS	BSN	NL	2	0	2	2	2	1	0	54	17	2	0	4	13		1						0	3			
staleha01	1892	CS	BSN	NL	1	0	1	1	1	0	0	27	10	3	0	1	0		3						0	3			
stiveja01	1892	CS	BSN	NL	2	0	3	3	3	1	0	87	21	3	1	7	17		0.93						0	9			
clarkjo01	1892	CS	CL4	NL	0	2	2	2	2	0	0	51	24	10	1	5	9		5.29						0	16			
cuppyni01	1892	CS	CL4	NL	0	1	1	1	1	0	0	24	6	1	1	4	1		1.13						0	4			
youngcy01	1892	CS	CL4	NL	0	2	3	3	3	1	0	81	26	9	1	3	9		3						0	11			
dinnebi01	1903	WS	BOS	AL	3	1	4	4	4	2	0	105	29	8	0	8	28	0.23	2.06	0	0	0	0	134	0	8	0	0	0
hugheto01	1903	WS	BOS	AL	0	1	1	1	0	0	0	6	4	2	0	2	0	0.4	9	0	0	0	0	12	0	3	0	0	0
youngcy01	1903	WS	BOS	AL	2	1	4	3	3	0	0	102	31	7	1	4	17	0.23	1.85	0	0	1	0	142	1	13	3	0	1
kennebr01	1903	WS	PIT	NL	0	1	1	1	0	0	0	21	10	4	0	3	3	0.29	5.14	0	0	0	0	38	0	10	1	0	0
leevesa01	1903	WS	PIT	NL	0	2	2	2	1	0	0	30	13	6	1	3	2	0.3	5.4	0	0	1	0	48	0	8	0	1	1
phillde01	1903	WS	PIT	NL	3	2	5	5	5	0	0	132	38	15	0	3	22	0.22	3.07	0	1	1	0	178	0	19	3	4	1
thompgu01	1903	WS	PIT	NL	0	0	1	0	0	0	0	6	3	1	0	0	1	0.33	4.5	0	0	0	0	9	1	1	0	0	0
veilbu01	1903	WS	PIT	NL	0	0	1	0	0	0	0	21	5	1	1	5	1	0.21	1.29	0	0	1	0	31	1	1	2	0	2
amesre01	1905	WS	NY1	NL	0	0	1	0	0	0	0	3	1	0	0	1	1	0.25	0	0	0	0	0	5	1	0	0	0	0
mathech01	1905	WS	NY1	NL	3	0	3	3	3	3	0	81	13	0	0	1	18	0.14	0	0	1	1	0	94	0	0	0	0	2
mcginjo01	1905	WS	NY1	NL	1	1	2	2	1	1	0	51	10	0	0	3	6	0.16	0	0	0	0	0	65	0	3	3	0	0
bendech01	1905	WS	PHA	AL	1	1	2	2	2	1	0	51	9	2	0	6	13	0.16	1.06	0	0	0	0	64	0	2	2	1	0
coaklan01	1905	WS	PHA	AL	0	1	1	1	1	0	0	27	9	3	0	5	2	0.26	3	1	0	1	0	40	0	9	0	0	1
planked01	1905	WS	PHA	AL	0	2	2	2	2	0	0	51	15	3	0	4	11	0.23	1.59	1	1	1	0	71	0	4	3	0	0
altroni01	1906	WS	CHA	AL	1	1	2	2	2	0	0	54	11	2	0	2	5	0.19	1	0	1	0	0	65	0	2	7	0	0
owenfr01	1906	WS	CHA	AL	0	0	1	0	0	0	0	18	6	2	0	3	2	0.28	3	0	1	0	0	26	1	3	2	0	0
walshed01	1906	WS	CHA	AL	2	0	2	2	1	1	0	45	7	1	0	6	17	0.13	0.6	0	2	1	0	62	0	6	2	0	0
whitedo01	1906	WS	CHA	AL	1	1	3	2	1	0	1	45	12	3	0	7	4	0.22	1.8	1	0	1	0	64	1	7	2	0	1
brownmo01	1906	WS	CHN	NL	1	2	3	3	2	1	0	59	14	8	0	4	12	0.2	3.66	0	1	0	0	76	0	9	2	0	0
overaor01	1906	WS	CHN	NL	0	0	2	0	0	0	0	36	10	2	0	3	8	0.22	1.5	0	1	0	0	48	2	2	1	0	0
pfiesja01	1906	WS	CHN	NL	0	2	2	1	1	0	0	31	7	7	0	3	11	0.19	6.1	0	0	2	0	43	0	7	2	0	0
reulbed01	1906	WS	CHN	NL	1	0	2	2	1	0	0	33	6	3	0	8	4	0.16	2.45	0	1	1	0	47	0	4	1	0	1
brownmo01	1907	WS	CHN	NL	1	0	1	1	1	1	0	27	7	0	0	1	4	0.21	0	0	0	0	0	34	0	0	0	0	0
overaor01	1907	WS	CHN	NL	1	0	2	2	1	0	0	54	14	2	0	4	11	0.21	1	0	0	0	0	72	0	4	3	1	0
pfiesja01	1907	WS	CHN	NL	1	0	1	1	1	0	0	27	10	1	0	1	3	0.31	1	0	0	1	0	34	0	1	0	0	1
reulbed01	1907	WS	CHN	NL	1	0	2	1	1	0	0	36	6	1	0	3	4	0.14	0.75	0	0	0	0	45	1	1	0	0	1
donovbi01	1907	WS	DET	AL	0	1	2	2	2	0	0	63	17	4	0	5	16	0.23	1.71	0	0	3	0	86	0	9	6	0	0
killied01	1907	WS	DET	AL	0	0	1	0	0	0	0	12	3	1	0	1	1	0.2	2.25	0	0	0	0	16	1	1	0	0	0
mullige01	1907	WS	DET	AL	0	2	2	2	2	0	0	51	15	4	0	7	8	0.24	2.12	0	0	1	0	71	0	5	2	0	0
sieveed01	1907	WS	DET	AL	0	1	1	1	0	0	0	12	7	2	0	0	1	0.38	4.5	0	0	0	0	19	0	4	1	0	0
brownmo01	1908	WS	CHN	NL	2	0	2	1	1	1	0	33	6	0	0	1	5	0.16	0	0	0	1	0	40	1	1	2	0	1
overaor01	1908	WS	CHN	NL	2	0	3	2	2	1	0	55	7	2	0	7	15	0.11	0.98	0	1	1	0	69	0	2	1	0	1
pfiesja01	1908	WS	CHN	NL	0	1	1	1	0	0	0	24	11	7	0	3	1	0.34	7.88	0	0	0	0	37	0	8	1	1	0
reulbed01	1908	WS	CHN	NL	0	0	2	1	0	0	0	23	9	4	0	1	5	0.3	4.7	0	0	0	0	31	1	4	0	0	0
donovbi01	1908	WS	DET	AL	0	2	2	2	2	0	0	51	17	8	1	4	10	0.28	4.24	0	1	0	0	67	0	8	3	0	1
killied01	1908	WS	DET	AL	0	0	1	1	0	0	0	7	5	3	0	3	1	0.41	11.57	0	0	0	0	15	0	4	0	0	0
mullige01	1908	WS	DET	AL	1	0	1	1	1	0	0	27	7	0	0	1	8	0.21	0	0	0	0	0	33	0	3	0	0	2
summeed01	1908	WS	DET	AL	0	2	2	1	0	0	0	44	18	7	0	4	7	0.32	4.3	0	0	0	0	66	1	8	5	1	0
wintege01	1908	WS	DET	AL	0	0	1	0	0	0	0	3	1	0	0	1	0	0.25	0	0	0	0	0	5	1	1	0	0	0
donovbi01	1909	WS	DET	AL	1	1	2	2	1	0	0	36	7	4	0	8	7	0.18	3	0	0	1	0	51	0	4	3	1	0
mullige01	1909	WS	DET	AL	2	1	4	3	3	1	0	96	23	8	1	8	20	0.19	2.25	0	0	2	0	132	1	14	4	1	0
summeed01	1909	WS	DET	AL	0	2	2	2	0	0	0	22	13	7	1	4	4	0.38	8.59	0	2	1	0	41	0	13	2	0	0
willeed01	1909	WS	DET	AL	0	0	2	0	0	0	0	23	3	0	0	0	1	0.12	0	0	0	2	0	27	1	1	0	0	0
worksra01	1909	WS	DET	AL	0	0	1	0	0	0	0	6	4	2	0	0	2	0.44	9	0	0	0	0	10	1	2	0	1	0
adamsba01	1909	WS	PIT	NL	3	0	3	3	3	1	0	81	18	4	2	6	11	0.18	1.33	0	0	1	0	106	0	5	2	0	0
camniho01	1909	WS	PIT	NL	0	1	2	1	0	0	0	10	8	5	0	2	2	0.47	13.5	0	0	0	0	20	0	6	1	0	0
leifile01	1909	WS	PIT	NL	0	1	1	1	0	0	0	12	7	5	0	1	0	0.36	11.25	0	0	2	0	22	0	5	0	0	1
maddoni01	1909	WS	PIT	NL	1	0	1	1	1	0	0	27	11	1	0	2	4	0.28	1	0	0	0	0	41	0	6	0	0	0
phillde01	1909	WS	PIT	NL	0	0	2	0	0	0	0	18	2	0	0	1	2	0.1	0	0	0	0	0	23	2	0	2	0	0
willivi01	1909	WS	PIT	NL	0	1	2	1	0	0	0	35	10	6	0	8	3	0.25	4.63	0	0	1	0	49	1	6	0	0	0
brownmo01	1910	WS	CHN	NL	1	2	3	2	1	0	0	54	23	11	0	7	14	0.29	5.5	0	1	0	0	86	1	16	2	0	1
\.


--
-- Data for Name: player; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player (player_id, birth_year, birth_month, birth_day, birth_country, birth_state, birth_city, death_year, death_month, death_day, death_country, death_state, death_city, name_first, name_last, name_given, weight, height, bats, throws, debut, final_game, retro_id, bbref_id) FROM stdin;
aardsda01	1981	12	27	USA	CO	Denver							David	Aardsma	David Allan	220	75	R	R	2004-04-06	2015-08-23	aardd001	aardsda01
aaronha01	1934	2	5	USA	AL	Mobile							Hank	Aaron	Henry Louis	180	72	R	R	1954-04-13	1976-10-03	aaroh101	aaronha01
aaronto01	1939	8	5	USA	AL	Mobile	1984	8	16	USA	GA	Atlanta	Tommie	Aaron	Tommie Lee	190	75	R	R	1962-04-10	1971-09-26	aarot101	aaronto01
aasedo01	1954	9	8	USA	CA	Orange							Don	Aase	Donald William	190	75	R	R	1977-07-26	1990-10-03	aased001	aasedo01
abadan01	1972	8	25	USA	FL	Palm Beach							Andy	Abad	Fausto Andres	184	73	L	L	2001-09-10	2006-04-13	abada001	abadan01
abadfe01	1985	12	17	D.R.	La Romana	La Romana							Fernando	Abad	Fernando Antonio	220	73	L	L	2010-07-28	2015-10-03	abadf001	abadfe01
abadijo01	1854	11	4	USA	PA	Philadelphia	1905	5	17	USA	NJ	Pemberton	John	Abadie	John W.	192	72	R	R	1875-04-26	1875-06-10	abadj101	abadijo01
abbated01	1877	4	15	USA	PA	Latrobe	1957	1	6	USA	FL	Fort Lauderdale	Ed	Abbaticchio	Edward James	170	71	R	R	1897-09-04	1910-09-15	abbae101	abbated01
abbeybe01	1869	11	11	USA	VT	Essex	1962	6	11	USA	VT	Colchester	Bert	Abbey	Bert Wood	175	71	R	R	1892-06-14	1896-09-23	abbeb101	abbeybe01
abbeych01	1866	10	14	USA	NE	Falls City	1926	4	27	USA	CA	San Francisco	Charlie	Abbey	Charles S.	169	68	L	L	1893-08-16	1897-08-19	abbec101	abbeych01
abbotda01	1862	3	16	USA	OH	Portage	1930	2	13	USA	MI	Ottawa Lake	Dan	Abbott	Leander Franklin	190	71	R	R	1890-04-19	1890-05-23	abbod101	abbotda01
abbotfr01	1874	10	22	USA	OH	Versailles	1935	6	11	USA	CA	Los Angeles	Fred	Abbott	Harry Frederick	180	70	R	R	1903-04-25	1905-09-20	abbof101	abbotfr01
abbotgl01	1951	2	16	USA	AR	Little Rock							Glenn	Abbott	William Glenn	200	78	R	R	1973-07-29	1984-08-08	abbog001	abbotgl01
abbotje01	1972	8	17	USA	GA	Atlanta							Jeff	Abbott	Jeffrey William	190	74	R	L	1997-06-10	2001-09-29	abboj002	abbotje01
abbotji01	1967	9	19	USA	MI	Flint							Jim	Abbott	James Anthony	200	75	L	L	1989-04-08	1999-07-21	abboj001	abbotji01
abbotku01	1969	6	2	USA	OH	Zanesville							Kurt	Abbott	Kurt Thomas	180	71	R	R	1993-09-07	2001-04-13	abbok002	abbotku01
abbotky01	1968	2	18	USA	MA	Newburyport							Kyle	Abbott	Lawrence Kyle	200	76	L	L	1991-09-10	1996-08-24	abbok001	abbotky01
abbotod01	1888	9	5	USA	PA	New Eagle	1933	4	13	USA	DC	Washington	Ody	Abbott	Ody Cleon	180	74	R	R	1910-09-10	1910-10-15	abboo101	abbotod01
abbotpa01	1967	9	15	USA	CA	Van Nuys							Paul	Abbott	Paul David	185	75	R	R	1990-08-21	2004-08-07	abbop001	abbotpa01
aberal01	1927	7	31	USA	OH	Cleveland	1993	5	20	USA	OH	Garfield Heights	Al	Aber	Albert Julius	195	74	L	L	1950-09-15	1957-09-11	abera101	aberal01
abercda01	1850	1	2	USA	OK	Fort Towson	1939	11	11	USA	PA	Philadelphia	Frank	Abercrombie	Francis Patterson					1871-10-21	1871-10-21	aberd101	abercda01
abercre01	1980	7	15	USA	GA	Columbus							Reggie	Abercrombie	Reginald Damascus	215	75	R	R	2006-04-04	2008-09-28	aberr001	abercre01
abernbi01	1929	1	30	USA	CA	Torrance	2006	2	19	USA	CA	Yucaipa	Bill	Abernathie	William Edward	190	70	R	R	1952-09-27	1952-09-27	aberb101	abernbi01
abernbr01	1977	9	23	USA	GA	Atlanta							Brent	Abernathy	Michael Brent	185	73	R	R	2001-06-25	2005-09-29	aberb001	abernbr01
abernte01	1921	10	30	USA	NC	Bynum	2001	11	16	USA	NC	Charlotte	Ted	Abernathy	Talmadge Lafayette	210	74	R	L	1942-09-19	1944-04-29	abert102	abernte01
abernte02	1933	3	6	USA	NC	Stanley	2004	12	16	USA	NC	Gastonia	Ted	Abernathy	Theodore Wade	215	76	R	R	1955-04-13	1972-09-30	abert101	abernte02
abernwo01	1915	2	1	USA	NC	Forest City	1994	12	5	USA	KY	Louisville	Woody	Abernathy	Virgil Woodrow	170	72	L	L	1946-07-28	1947-04-17	aberw101	abernwo01
aberscl01	1921	8	28	USA	IL	Chicago	1973	6	23	USA	CA	Vallejo	Cliff	Aberson	Clifford Alexander	200	72	R	R	1947-07-18	1949-05-09	aberc101	aberscl01
ablesha01	1883	10	4	USA	TX	Terrell	1951	2	8	USA	TX	San Antonio	Harry	Ables	Harry Terrell	200	74	R	L	1905-09-04	1911-05-05	ableh101	ablesha01
abnersh01	1966	6	17	USA	OH	Hamilton							Shawn	Abner	Shawn Wesley	190	73	R	R	1987-09-08	1992-10-03	abnes001	abnersh01
abramca01	1924	3	2	USA	PA	Philadelphia	1997	2	25	USA	FL	Fort Lauderdale	Cal	Abrams	Calvin Ross	185	72	L	L	1949-04-19	1956-05-09	abrac101	abramca01
abramge01	1899	11	9	USA	WA	Seattle	1986	12	5	USA	FL	Clearwater	George	Abrams	George Allen	170	69	R	R	1923-04-19	1923-05-04	abrag101	abramge01
abregjo01	1962	7	4	USA	TX	Corpus Christi							Johnny	Abrego	Johnny Ray	185	72	R	R	1985-09-04	1985-10-03	abrej001	abregjo01
abreubo01	1974	3	11	Venezuela	Aragua	Maracay							Bobby	Abreu	Bob Kelly	220	72	L	R	1996-09-01	2014-09-28	abreb001	abreubo01
abreujo01	1913	5	24	USA	CA	Oakland	1993	3	17	USA	CA	Hayward	Joe	Abreu	Joseph Lawrence	160	68	R	R	1942-04-23	1942-07-11	abrej101	abreujo01
abreujo02	1987	1	29	Cuba	Cienfuegos	Cienfuegos							Jose	Abreu	Jose Dariel	255	75	R	R	2014-03-31	2015-10-03	abrej003	abreujo02
abreuju01	1985	4	8	D.R.	Duarte	San Francisco de Macoris							Juan	Abreu	Juan de Dios	185	72	R	R	2011-08-29	2011-09-27	abrej002	abreuju01
abreuto01	1984	11	13	D.R.	Puerto Plata	Puerto Plata							Tony	Abreu	Etanislao Toni	200	70	B	R	2007-05-22	2014-07-28	abret001	abreuto01
abreuwi01	1977	4	5	D.R.	Sanchez Ramirez	Cotui							Winston	Abreu	Winston Leonardo	170	74	R	R	2006-08-06	2009-07-25	abrew001	abreuwi01
abstebi01	1883	2	2	USA	MO	St. Louis	1940	4	8	USA	MO	St. Louis	Bill	Abstein	William Henry	185	72	R	R	1906-09-25	1910-06-02	abstb101	abstebi01
accarje01	1981	12	18	USA	AZ	Phoenix							Jeremy	Accardo	Jeremiah Lee	195	72	R	R	2005-05-04	2012-09-27	accaj001	accarje01
aceveal01	1982	12	8	Mexico	Sonora	San Luis Rio Colorado							Alfredo	Aceves	Alfredo	205	74	R	R	2008-08-31	2014-06-02	aceva001	aceveal01
acevejo01	1977	12	18	D.R.	Distrito Nacional	Santo Domingo							Jose	Acevedo	Jose Omar	185	72	R	R	2001-06-19	2005-09-29	acevj002	acevejo01
aceveju01	1970	5	5	Mexico	Chihuahua	Ciudad Juarez							Juan	Acevedo	Juan Carlos	245	74	R	R	1995-04-30	2003-08-05	acevj001	aceveju01
achteaj01	1988	8	27	USA	OH	Toledo							A. J.	Achter	Adam Joseph	205	77	R	R	2014-09-03	2015-10-04	achta001	achteaj01
ackerji01	1958	9	24	USA	TX	Freer							Jim	Acker	James Justin	210	74	R	R	1983-04-07	1992-06-14	ackej001	ackerji01
ackerto01	1930	3	7	USA	NJ	Paterson							Tom	Acker	Thomas James	215	76	R	R	1956-04-20	1959-09-20	acket101	ackerto01
ackledu01	1988	2	26	USA	NC	Winston-Salem							Dustin	Ackley	Dustin Michael	205	73	L	R	2011-06-17	2015-10-04	ackld001	ackledu01
acklefr01	1937	4	10	USA	WI	Hayward	2002	5	22	USA	MN	Duluth	Fritz	Ackley	Florian Frederick	202	73	L	R	1963-09-21	1964-05-09	acklf101	acklefr01
acostcy01	1946	11	22	Mexico	Sinaloa	El Sabino							Cy	Acosta	Cecilio	165	70	R	R	1972-06-04	1975-05-05	acosc101	acostcy01
acosted01	1944	3	9	Panama		Boquete							Ed	Acosta	Eduardo Elixbet	215	77	B	R	1970-09-07	1972-10-04	acose101	acosted01
acostjo01	1891	3	4	Cuba	La Habana	La Habana	1977	11	16	Cuba	La Habana	La Habana	Jose	Acosta	Jose	134	66	R	R	1920-07-28	1922-05-12	acosj101	acostjo01
acostma01	1981	5	1	Panama	Colon	Colon							Manny	Acosta	Manuel Alcides	215	76	R	R	2007-08-12	2012-10-03	acosm001	acostma01
acostme01	1896	5	19	Cuba		Bauta	1963	11	17	USA	FL	Miami	Merito	Acosta	Baldomero Pedro	140	67	L	L	1913-06-15	1918-09-02	acosm101	acostme01
acrema01	1968	9	16	USA	CA	Concord							Mark	Acre	Mark Robert	235	80	R	R	1994-05-13	1997-05-10	acrem001	acrema01
actama99	1969	1	11	D.R.	San Pedro de Macoris	San Pedro de Macoris							Manny	Acta	Manuel Elias	172	74	R	R			actam801	actama99
adairbi99	1913	2	10	USA	AL	Mobile	2002	6	17	USA	AL	Bay Minette	Bill	Adair	Marion Danne	168	72	R	R			adaib801	adairbi99
adairje01	1936	12	17	USA	OK	Sand Springs	1987	5	31	USA	OK	Tulsa	Jerry	Adair	Kenneth Jerry	175	72	R	R	1958-09-02	1970-05-03	adaij101	adairje01
adairji01	1907	1	25	USA	TX	Waxahachie	1982	12	9	USA	TX	Farmers Branch	Jimmy	Adair	James Audrey	154	70	R	R	1931-08-24	1931-09-07	adaij102	adairji01
adamecr01	1991	7	26	D.R.	Distrito Nacional	Santo Domingo							Cristhian	Adames	Cristhian Pascual	185	72	B	R	2014-07-29	2015-10-04	adamc001	adamecr01
adamsac01	1910	3	2	USA	CA	Willows	2006	2	26	USA	GA	Albany	Ace	Adams	Ace Townsend	182	70	R	R	1941-04-15	1946-04-24	adama101	adamsac01
adamsau01	1986	8	19	USA	AL	Montgomery							Austin	Adams	Austin David	200	71	R	R	2014-07-12	2015-09-30	adama001	adamsau01
adamsba01	1882	5	18	USA	IN	Tipton	1968	7	27	USA	MD	Silver Spring	Babe	Adams	Charles Benjamin	185	71	L	R	1906-04-18	1926-08-11	adamb104	adamsba01
adamsbe01	1891	6	21	USA	TX	Wharton	1940	6	24	USA	CA	Los Angeles	Bert	Adams	John Bertram	185	73	B	R	1910-08-30	1919-09-28	adamb106	adamsbe01
adamsbo01	1901	7	24	USA	MA	Holyoke	1996	10	17	USA	PA	Lemoyne	Bob	Adams	Robert Burnette	168	71	R	R	1925-09-22	1925-09-23	adamb107	adamsbo01
adamsbo02	1907	1	20	USA	AL	Birmingham	1970	3	6	USA	FL	Jacksonville	Bob	Adams	Robert Andrew	165	72	R	R	1931-09-27	1932-09-17	adamb102	adamsbo02
adamsbo03	1921	12	14	USA	CA	Tuolumne	1997	2	13	USA	WA	Gig Harbor	Bobby	Adams	Robert Henry	160	70	R	R	1946-04-16	1959-04-22	adamb103	adamsbo03
adamsbo04	1952	1	6	USA	PA	Pittsburgh							Bob	Adams	Robert Melvin	200	74	R	R	1977-07-10	1977-09-29	adamb105	adamsbo04
adamsbu01	1915	6	24	USA	CO	Trinidad	1990	9	1	USA	CA	Rancho Mirage	Buster	Adams	Elvin Clark	180	72	R	R	1939-04-27	1947-09-21	adamb101	adamsbu01
adamsda01	1887	6	19	USA	MO	St. Louis	1964	10	6	USA	MO	St. Louis	Dan	Adams	Daniel Leslie	165	71	R	R	1914-05-22	1915-09-26	adamd103	adamsda01
adamsda02	1987	5	15	USA	FL	Margate							David	Adams	David Lee	205	73	R	R	2013-05-15	2013-09-29	adamd001	adamsda02
adamsdi01	1920	4	8	USA	CA	Tuolumne							Dick	Adams	Richard Leroy	185	72	R	L	1947-05-20	1947-09-28	adamd102	adamsdi01
adamsdo01	1943	1	27	USA	WI	Blue River							Doug	Adams	Harold Douglas	185	75	L	R	1969-09-08	1969-10-01	adamd101	adamsdo01
adamsge01	1855	1	26	USA	MA	Worcester	1920	10	11	USA	WA	Clarkston	George	Adams	George Henry	175	66	R	R	1879-06-14	1879-06-21	adamg102	adamsge01
adamsgl01	1947	10	4	USA	MA	Northbridge							Glenn	Adams	Glenn Charles	180	73	L	R	1975-05-04	1982-10-03	adamg101	adamsgl01
adamshe01	1928	4	14	USA	CA	Hollywood	2012	2	1	USA	OK	Tulsa	Herb	Adams	Herbert Loren	160	69	L	L	1948-09-17	1950-08-30	adamh101	adamshe01
adamsji01	1868			USA	IL	East St. Louis							Jim	Adams	James J.	148	66		R	1890-04-21	1890-04-21	adamj101	adamsji01
adamsjo01	1877	10	28	USA	IL	Cowden	1952	10	8	USA	MO	Bachelor	Joe	Adams	Joseph Edward	190	72	R	L	1902-04-26	1902-04-26	adamj102	adamsjo01
adamsjo02	1971	7	2	USA	CA	Lakewood							Joel	Adamson	Joel Lee	185	76	L	L	1996-04-10	1998-04-26	adamj001	adamsjo02
adamska01	1891	8	11	USA	GA	Columbus	1967	9	17	USA	WA	Everett	Karl	Adams	Karl Tutwiler	170	74	R	R	1914-04-19	1915-09-23	adamk101	adamska01
adamsla01	1989	11	13	USA	OK	Talihina							Lane	Adams	Lane Weston	190	76	R	R	2014-09-01	2014-09-28	adaml001	adamsla01
adamsma01	1988	8	31	USA	PA	Philipsburg							Matt	Adams	Matthew James	260	75	L	R	2012-05-20	2015-10-04	adamm002	adamsma01
adamsmi01	1947	9	13	USA	CA	San Diego							Mike	Adamson	John Michael	185	74	R	R	1967-07-01	1969-05-07	adamm101	adamsmi01
adamsmi02	1948	7	24	USA	OH	Cincinnati							Mike	Adams	Robert Michael	180	69	R	R	1972-09-10	1978-07-25	adamm102	adamsmi02
adamsmi03	1978	7	29	USA	TX	Corpus Christi							Mike	Adams	Jon Michael	210	77	R	R	2004-05-18	2014-09-18	adamm001	adamsmi03
adamsre01	1921	10	7	USA	CA	Parlier							Red	Adams	Charles Dwight	185	72	R	R	1946-05-05	1946-07-02	adamr101	adamsre01
adamsri01	1878	12	24	USA	TX	Paris	1955	3	10	USA	TX	Paris	Rick	Adams	Reuben Alexander	165	72	L	L	1905-07-13	1905-09-29	adamr102	adamsri01
adamsri02	1959	1	21	USA	CA	Upland	2011	10	28	USA	CA	Rancho Cucamonga	Ricky	Adams	Ricky Lee	180	74	R	R	1982-09-15	1985-10-05	adamr001	adamsri02
adamsru01	1980	8	30	USA	NC	Laurinburg							Russ	Adams	Russ Moore	205	72	L	R	2004-09-03	2009-06-30	adamr002	adamsru01
adamsry01	1987	4	21	USA	LA	New Orleans							Ryan	Adams	Ryan Scott	185	71	R	R	2011-05-20	2011-09-19	adamr003	adamsry01
adamssp01	1894	8	26	USA	PA	Zerbe	1989	2	24	USA	PA	Pottsville	Sparky	Adams	Earl John	151	65	R	R	1922-09-18	1934-09-30	adams101	adamssp01
adamssp02	1898	6	21	USA	UT	Layton	1970	11	24	USA	UT	Salt Lake City	Spencer	Adams	Spencer Dewey	158	69	L	R	1923-04-22	1927-10-02	adams102	adamssp02
adamste01	1973	3	6	USA	AL	Mobile							Terry	Adams	Terry Wayne	180	75	R	R	1995-08-10	2005-05-23	adamt001	adamste01
adamswi01	1890	9	27	USA	PA	Clearfield	1937	6	18	USA	NY	Albany	Willie	Adams	James Irvin	180	76	R	R	1912-06-30	1919-09-06	adamw101	adamswi01
adamswi02	1972	10	8	USA	NM	Gallup							Willie	Adams	William Edward	215	79	R	R	1996-06-11	1997-08-14	adamw001	adamswi02
adcocjo01	1927	10	30	USA	LA	Coushatta	1999	5	3	USA	LA	Coushatta	Joe	Adcock	Joseph Wilbur	210	76	R	R	1950-04-23	1966-10-01	adcoj101	adcocjo01
adcocna01	1988	2	25	USA	KY	Elizabethtown							Nathan	Adcock	Nathan Masler	235	76	R	R	2011-03-31	2015-07-26	adcon001	adcocna01
addisbo01	1925	11	6	USA	OH	Mineral							Bob	Addis	Robert Gordon	175	72	L	R	1950-09-01	1953-06-12	addib101	addisbo01
adducji01	1959	8	9	USA	IL	Chicago							Jim	Adduci	James David	200	77	L	L	1983-09-12	1989-07-26	adduj001	adducji01
adducji02	1985	5	15	CAN	BC	Burnaby							Jim	Adduci	Jim Charles	210	74	L	L	2013-09-01	2014-09-28	adduj002	adducji02
addybo01	1842	2		CAN	ON	Port Hope	1910	4	9	USA	ID	Pocatello	Bob	Addy	Robert Edward	160	68	L	L	1871-05-06	1877-10-06	addyb101	addybo01
\.


--
-- Data for Name: player_award; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player_award (player_id, award_id, year, league_id, tie, notes) FROM stdin;
bondto01	Pitching Triple Crown	1877	NL		
hinespa01	Triple Crown	1878	NL		
heckegu01	Pitching Triple Crown	1884	AA		
radboch01	Pitching Triple Crown	1884	NL		
oneilti01	Triple Crown	1887	AA		
keefeti01	Pitching Triple Crown	1888	NL		
clarkjo01	Pitching Triple Crown	1889	NL		
rusieam01	Pitching Triple Crown	1894	NL		
duffyhu01	Triple Crown	1894	NL		
youngcy01	Pitching Triple Crown	1901	AL		
lajoina01	Triple Crown	1901	AL		
wadderu01	Pitching Triple Crown	1905	AL		
mathech01	Pitching Triple Crown	1905	NL		
chaseha01	Baseball Magazine All-Star	1908	AL		1B
lajoina01	Baseball Magazine All-Star	1908	AL		2B
lordha01	Baseball Magazine All-Star	1908	AL		3B
crigelo01	Baseball Magazine All-Star	1908	AL		C
sullibi03	Baseball Magazine All-Star	1908	AL		C
crawfsa01	Baseball Magazine All-Star	1908	AL		CF
stonege01	Baseball Magazine All-Star	1908	AL		LF
walshed01	Baseball Magazine All-Star	1908	AL		P1
youngcy01	Baseball Magazine All-Star	1908	AL		P2
wadderu01	Baseball Magazine All-Star	1908	AL		P3
jossad01	Baseball Magazine All-Star	1908	AL		P4
donovbi01	Baseball Magazine All-Star	1908	AL		P5
cobbty01	Baseball Magazine All-Star	1908	AL		RF
wallabo01	Baseball Magazine All-Star	1908	AL		SS
chaseha01	Baseball Magazine All-Star	1908	ML		1B
lajoina01	Baseball Magazine All-Star	1908	ML		2B
devliar01	Baseball Magazine All-Star	1908	ML		3B
bresnro01	Baseball Magazine All-Star	1908	ML		C
klingjo01	Baseball Magazine All-Star	1908	ML		C
donlimi01	Baseball Magazine All-Star	1908	ML		CF
clarkfr01	Baseball Magazine All-Star	1908	ML		LF
walshed01	Baseball Magazine All-Star	1908	ML		P1
mathech01	Baseball Magazine All-Star	1908	ML		P2
youngcy01	Baseball Magazine All-Star	1908	ML		P3
brownmo01	Baseball Magazine All-Star	1908	ML		P4
ruckena01	Baseball Magazine All-Star	1908	ML		P5
cobbty01	Baseball Magazine All-Star	1908	ML		RF
wagneho01	Baseball Magazine All-Star	1908	ML		SS
tennefr02	Baseball Magazine All-Star	1908	NL		1B
eversjo01	Baseball Magazine All-Star	1908	NL		2B
devliar01	Baseball Magazine All-Star	1908	NL		3B
bresnro01	Baseball Magazine All-Star	1908	NL		C
klingjo01	Baseball Magazine All-Star	1908	NL		C
donlimi01	Baseball Magazine All-Star	1908	NL		CF
clarkfr01	Baseball Magazine All-Star	1908	NL		LF
brownmo01	Baseball Magazine All-Star	1908	NL		P1
mathech01	Baseball Magazine All-Star	1908	NL		P2
ruckena01	Baseball Magazine All-Star	1908	NL		P3
willivi01	Baseball Magazine All-Star	1908	NL		P4
reulbed01	Baseball Magazine All-Star	1908	NL		P5
schulfr01	Baseball Magazine All-Star	1908	NL		RF
wagneho01	Baseball Magazine All-Star	1908	NL		SS
mathech01	Pitching Triple Crown	1908	NL		
chaseha01	Baseball Magazine All-Star	1909	AL		1B
collied01	Baseball Magazine All-Star	1909	AL		2B
lordha01	Baseball Magazine All-Star	1909	AL		3B
carribi02	Baseball Magazine All-Star	1909	AL		C1
sullibi03	Baseball Magazine All-Star	1909	AL		C2
streega01	Baseball Magazine All-Star	1909	AL		C3
speaktr01	Baseball Magazine All-Star	1909	AL		CF
crawfsa01	Baseball Magazine All-Star	1909	AL		LF
walshed01	Baseball Magazine All-Star	1909	AL		P1
planked01	Baseball Magazine All-Star	1909	AL		P2
johnswa01	Baseball Magazine All-Star	1909	AL		P3
mullige01	Baseball Magazine All-Star	1909	AL		P4
woodjo02	Baseball Magazine All-Star	1909	AL		P5
cobbty01	Baseball Magazine All-Star	1909	AL		RF
bushdo01	Baseball Magazine All-Star	1909	AL		SS
chaseha01	Baseball Magazine All-Star	1909	ML		1B
collied01	Baseball Magazine All-Star	1909	ML		2B
lordha01	Baseball Magazine All-Star	1909	ML		3B
klingjo01	Baseball Magazine All-Star	1909	ML		C1
carribi02	Baseball Magazine All-Star	1909	ML		C2
gibsoge01	Baseball Magazine All-Star	1909	ML		C3
speaktr01	Baseball Magazine All-Star	1909	ML		CF
clarkfr01	Baseball Magazine All-Star	1909	ML		LF
mathech01	Baseball Magazine All-Star	1909	ML		P1
walshed01	Baseball Magazine All-Star	1909	ML		P2
brownmo01	Baseball Magazine All-Star	1909	ML		P3
adamsba01	Baseball Magazine All-Star	1909	ML		P4
planked01	Baseball Magazine All-Star	1909	ML		P5
johnswa01	Baseball Magazine All-Star	1909	ML		P6
cobbty01	Baseball Magazine All-Star	1909	ML		RF
wagneho01	Baseball Magazine All-Star	1909	ML		SS
chancfr01	Baseball Magazine All-Star	1909	NL		1B
eversjo01	Baseball Magazine All-Star	1909	NL		2B
devliar01	Baseball Magazine All-Star	1909	NL		3B
klingjo01	Baseball Magazine All-Star	1909	NL		C1
gibsoge01	Baseball Magazine All-Star	1909	NL		C2
bresnro01	Baseball Magazine All-Star	1909	NL		C3
leachto01	Baseball Magazine All-Star	1909	NL		CF
clarkfr01	Baseball Magazine All-Star	1909	NL		LF
mathech01	Baseball Magazine All-Star	1909	NL		P1
brownmo01	Baseball Magazine All-Star	1909	NL		P2
reulbed01	Baseball Magazine All-Star	1909	NL		P3
camniho01	Baseball Magazine All-Star	1909	NL		P4
adamsba01	Baseball Magazine All-Star	1909	NL		P5
hofmaso01	Baseball Magazine All-Star	1909	NL		RF
\.


--
-- Data for Name: player_award_vote; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player_award_vote (award_id, year, league_id, player_id, points_won, points_max, votes_first) FROM stdin;
Cy Young	1956	ML	fordwh01	1	16	1
Cy Young	1956	ML	maglisa01	4	16	4
Cy Young	1956	ML	newcodo01	10	16	10
Cy Young	1956	ML	spahnwa01	1	16	1
Cy Young	1957	ML	donovdi01	1	16	1
Cy Young	1957	ML	spahnwa01	15	16	15
Cy Young	1958	ML	burdele01	3	16	3
Cy Young	1958	ML	frienbo01	3	16	3
Cy Young	1958	ML	spahnwa01	4	16	4
Cy Young	1958	ML	turlebo01	5	16	5
Cy Young	1959	ML	jonessa02	2	16	2
Cy Young	1959	ML	shawbo01	1	16	1
Cy Young	1959	ML	wynnea01	13	16	13
Cy Young	1960	ML	brogler01	1	16	1
Cy Young	1960	ML	lawve01	8	16	8
Cy Young	1960	ML	mcdanli01	1	16	1
Cy Young	1960	ML	spahnwa01	4	16	4
Cy Young	1961	ML	fordwh01	9	18	9
Cy Young	1961	ML	laryfr01	2	18	2
Cy Young	1961	ML	spahnwa01	6	18	6
Cy Young	1962	ML	drysddo01	14	20	14
Cy Young	1962	ML	piercbi02	1	20	1
Cy Young	1962	ML	purkebo01	1	20	1
Cy Young	1962	ML	sanfoja02	4	20	4
Cy Young	1963	ML	koufasa01	20	20	20
Cy Young	1964	ML	chancde01	17	20	17
Cy Young	1964	ML	jacksla01	2	20	2
Cy Young	1964	ML	koufasa01	1	20	1
Cy Young	1965	ML	koufasa01	20	20	20
Cy Young	1966	ML	koufasa01	20	20	20
Cy Young	1967	AL	horlejo01	2	20	2
Cy Young	1967	AL	lonboji01	18	20	18
Cy Young	1967	NL	bunniji01	1	20	1
Cy Young	1967	NL	jenkife01	1	20	1
Cy Young	1967	NL	mccormi03	18	20	18
Cy Young	1968	AL	mclaide01	20	20	20
Cy Young	1968	NL	gibsobo01	20	20	20
Cy Young	1969	AL	cuellmi01	10	24	10
Cy Young	1969	AL	mclaide01	10	24	10
Cy Young	1969	AL	mcnalda01	1	24	1
Cy Young	1969	AL	perryji01	3	24	3
Cy Young	1969	NL	niekrph01	1	24	1
Cy Young	1969	NL	seaveto01	23	24	23
Cy Young	1970	AL	cuellmi01	44	120	6
Cy Young	1970	AL	mcdowsa01	45	120	4
Cy Young	1970	AL	mcnalda01	47	120	5
Cy Young	1970	AL	palmeji01	11	120	1
Cy Young	1970	AL	perraro01	5	120	1
Cy Young	1970	AL	perryji01	55	120	6
Cy Young	1970	AL	wrighcl01	9	120	1
Cy Young	1970	NL	gibsobo01	118	120	23
Cy Young	1970	NL	giustda01	8	120	0
Cy Young	1970	NL	grangwa01	3	120	0
Cy Young	1970	NL	jenkife01	16	120	0
Cy Young	1970	NL	merriji01	8	120	0
Cy Young	1970	NL	mortoca01	2	120	0
Cy Young	1970	NL	nolanga01	5	120	0
Cy Young	1970	NL	perryga01	51	120	1
Cy Young	1970	NL	seaveto01	4	120	0
Cy Young	1970	NL	walkelu01	1	120	0
Cy Young	1971	AL	bluevi01	98	120	14
Cy Young	1971	AL	dragodi01	1	120	0
Cy Young	1971	AL	lolicmi01	85	120	9
Cy Young	1971	AL	mcnalda01	8	120	0
Cy Young	1971	AL	messean01	1	120	0
Cy Young	1971	AL	woodwi01	23	120	1
Cy Young	1971	NL	downial01	40	120	1
Cy Young	1971	NL	ellisdo01	9	120	0
Cy Young	1971	NL	gibsobo01	3	120	0
Cy Young	1971	NL	jenkife01	97	120	17
Cy Young	1971	NL	johnsje01	2	120	0
Cy Young	1971	NL	maricju01	1	120	0
Cy Young	1971	NL	roberda05	2	120	0
Cy Young	1971	NL	seaveto01	61	120	6
Cy Young	1971	NL	stonebi01	1	120	0
Cy Young	1972	AL	hunteca01	26	120	2
Cy Young	1972	AL	lolicmi01	27	120	3
Cy Young	1972	AL	lylesp01	3	120	0
Cy Young	1972	AL	palmeji01	20	120	2
Cy Young	1972	AL	perryga01	64	120	9
Cy Young	1972	AL	ryanno01	2	120	0
Cy Young	1972	AL	tiantlu01	16	120	1
Cy Young	1972	AL	woodwi01	58	120	7
Cy Young	1972	NL	blassst01	35	120	0
Cy Young	1972	NL	carltst01	120	120	24
Cy Young	1972	NL	carrocl02	6	120	0
Cy Young	1972	NL	gibsobo01	3	120	0
Cy Young	1972	NL	jenkife01	23	120	0
Cy Young	1972	NL	marshmi01	8	120	0
Cy Young	1972	NL	nolanga01	6	120	0
Cy Young	1972	NL	pappami01	3	120	0
Cy Young	1972	NL	seaveto01	6	120	0
Cy Young	1972	NL	suttodo01	6	120	0
Cy Young	1973	AL	bluevi01	1	120	0
Cy Young	1973	AL	blylebe01	1	120	0
Cy Young	1973	AL	colboji01	2	120	0
Cy Young	1973	AL	hillejo01	6	120	0
Cy Young	1973	AL	hunteca01	52	120	1
Cy Young	1973	AL	palmeji01	88	120	14
Cy Young	1973	AL	perryga01	1	120	0
Cy Young	1973	AL	ryanno01	62	120	9
\.


--
-- Data for Name: player_college; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.player_college (player_id, college_id, year) FROM stdin;
aardsda01	pennst	2001
aardsda01	rice	2002
aardsda01	rice	2003
abadan01	gamiddl	1992
abadan01	gamiddl	1993
abbeybe01	vermont	1889
abbeybe01	vermont	1890
abbeybe01	vermont	1891
abbeybe01	vermont	1892
abbotje01	kentucky	1991
abbotje01	kentucky	1992
abbotje01	kentucky	1994
abbotji01	michigan	1986
abbotji01	michigan	1987
abbotji01	michigan	1988
abbotky01	ucsd	1987
abbotky01	ucsd	1988
abbotky01	longbeach	1989
abercre01	flgateway	2000
abernte01	elon	1939
abernte01	elon	1940
abernte01	elon	1941
ablesha01	swesterntx	1903
ablesha01	swesterntx	1904
accarje01	illinoisst	2001
accarje01	illinoisst	2002
accarje01	illinoisst	2003
aceveju01	ilparkl	1992
ackerji01	texas	1978
ackerji01	texas	1979
ackerji01	texas	1980
ackledu01	unc	2007
ackledu01	unc	2008
ackledu01	unc	2009
acrema01	nmstate	1989
acrema01	nmstate	1990
acrema01	nmstate	1991
adairje01	okstate	1957
adairje01	okstate	1958
adamsbo01	lehigh	1922
adamsbo01	lehigh	1923
adamsbo01	lehigh	1924
adamsbo01	lehigh	1925
adamsbo04	ucla	1971
adamsbo04	ucla	1972
adamsbo04	ucla	1973
adamsda02	virginia	2006
adamsda02	virginia	2007
adamsda02	virginia	2008
adamsgl01	sprngfldma	1967
adamsjo02	cacerri	1990
adamsma01	sliprock	2007
adamsma01	sliprock	2008
adamsma01	sliprock	2009
adamsmi01	usc	1967
adamsmi03	tamukvill	1999
adamsmi03	tamukvill	2000
adamsmi03	tamukvill	2001
adamsru01	unc	2000
adamsru01	unc	2001
adamsru01	unc	2002
adamssp02	utah	1920
adamswi02	stanford	1991
adamswi02	stanford	1992
adamswi02	stanford	1993
adcocjo01	lsu	1947
adducji01	sillinois	1978
adducji01	sillinois	1979
adducji01	sillinois	1980
aderhmo01	wake	1935
aderhmo01	wake	1936
aderhmo01	wake	1937
aderhmo01	wake	1938
adkindo01	beloitwi	1898
adkindo01	beloitwi	1899
adkindo01	beloitwi	1900
adkindo01	beloitwi	1901
adkinhe01	chicago	1893
adkinhe01	chicago	1894
adkinhe01	chicago	1895
adkinhe01	chicago	1896
adkinjo01	okstate	1996
adkinjo01	okstate	1997
adkinjo01	okstate	1998
adkinst01	upenn	1983
adkinst01	upenn	1984
adkinst01	upenn	1985
adkinst01	upenn	1986
afenitr01	capalom	1982
afenitr01	capalom	1983
agbaybe01	hawaiipac	1991
agbaybe01	hawaiipac	1992
agbaybe01	hawaiipac	1993
ageeto01	grambling	1961
agganha01	bostonuniv	1950
agganha01	bostonuniv	1952
aguilri01	byu	1981
aguilri01	byu	1982
aguilri01	byu	1983
ahearpa01	pepperdine	1991
ahearpa01	pepperdine	1992
\.


--
-- Data for Name: postseason; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.postseason (year, round, team_id_winner, league_id_winner, team_id_loser, league_id_loser, wins, losses, ties) FROM stdin;
1884	WS	PRO	NL	NYP	AA	3	0	0
1885	WS	CHC	NL	STL	AA	3	3	1
1886	WS	STL	AA	CHC	NL	4	2	0
1887	WS	DTN	NL	STL	AA	10	5	0
1888	WS	NYG	NL	STL	AA	6	4	0
1889	WS	NYG	NL	BRO	AA	6	3	0
1890	WS	BRO	NL	LOU	AA	3	3	1
1892	CS	BSN	NL	CLV	NL	5	0	1
1903	WS	BOS	AL	PIT	NL	5	3	0
1905	WS	NY1	NL	PHA	AL	4	1	0
1906	WS	CHA	AL	CHN	NL	4	2	0
1907	WS	CHN	NL	DET	AL	4	0	0
1908	WS	CHN	NL	DET	AL	4	1	0
1909	WS	PIT	NL	DET	AL	4	3	0
1910	WS	PHA	AL	CHN	NL	4	1	0
1911	WS	PHA	AL	NY1	NL	4	2	0
1912	WS	BOS	AL	NY1	NL	4	3	0
1913	WS	PHA	AL	NY1	NL	4	1	0
1914	WS	BSN	NL	PHA	AL	4	0	0
1915	WS	BOS	AL	PHI	NL	4	1	0
1916	WS	BOS	AL	BRO	NL	4	1	0
1917	WS	CHA	AL	NY1	NL	4	2	0
1918	WS	BOS	AL	CHN	NL	4	2	0
1919	WS	CIN	NL	CHA	AL	5	3	0
1920	WS	CLE	AL	BRO	NL	5	2	0
1921	WS	NY1	NL	NYA	AL	5	3	0
1922	WS	NY1	NL	NYA	AL	4	0	0
1923	WS	NYA	AL	NY1	NL	4	2	0
1924	WS	WS1	AL	NY1	NL	4	3	0
1925	WS	PIT	NL	WS1	AL	4	3	0
1926	WS	SLN	NL	NYA	AL	4	3	0
1927	WS	NYA	AL	PIT	NL	4	0	0
1928	WS	NYA	AL	SLN	NL	4	0	0
1929	WS	PHA	AL	CHN	NL	4	1	0
1930	WS	PHA	AL	SLN	NL	4	2	0
1931	WS	SLN	NL	PHA	AL	4	3	0
1932	WS	NYA	AL	CHN	NL	4	0	0
1933	WS	NY1	NL	WS1	AL	4	1	0
1934	WS	SLN	NL	DET	AL	4	3	0
1935	WS	DET	AL	CHN	NL	4	2	0
1936	WS	NYA	AL	NY1	NL	4	2	0
1937	WS	NYA	AL	NY1	NL	4	1	0
1938	WS	NYA	AL	CHN	NL	4	0	0
1939	WS	NYA	AL	CIN	NL	4	0	0
1940	WS	CIN	NL	DET	AL	4	3	0
1941	WS	NYA	AL	BRO	NL	4	1	0
1942	WS	SLN	NL	NYA	AL	4	1	0
1943	WS	NYA	AL	SLN	NL	4	1	0
1944	WS	SLN	NL	SLA	AL	4	2	0
1945	WS	DET	AL	CHN	NL	4	3	0
1946	WS	SLN	NL	BOS	AL	4	3	0
1947	WS	NYA	AL	BRO	NL	4	3	0
1948	WS	CLE	AL	BSN	NL	4	2	0
1949	WS	NYA	AL	BRO	NL	4	1	0
1950	WS	NYA	AL	PHI	NL	4	0	0
1951	WS	NYA	AL	NY1	NL	4	2	0
1952	WS	NYA	AL	BRO	NL	4	3	0
1953	WS	NYA	AL	BRO	NL	4	2	0
1954	WS	NY1	NL	CLE	AL	4	0	0
1955	WS	BRO	NL	NYA	AL	4	3	0
1956	WS	NYA	AL	BRO	NL	4	3	0
1957	WS	ML1	NL	NYA	AL	4	3	0
1958	WS	NYA	AL	ML1	NL	4	3	0
1959	WS	LAN	NL	CHA	AL	4	2	0
1960	WS	PIT	NL	NYA	AL	4	3	0
1961	WS	NYA	AL	CIN	NL	4	1	0
1962	WS	NYA	AL	SFN	NL	4	3	0
1963	WS	LAN	NL	NYA	AL	4	0	0
1964	WS	SLN	NL	NYA	AL	4	3	0
1965	WS	LAN	NL	MIN	AL	4	3	0
1966	WS	BAL	AL	LAN	NL	4	0	0
1967	WS	SLN	NL	BOS	AL	4	3	0
1968	WS	DET	AL	SLN	NL	4	3	0
1969	ALCS	BAL	AL	MIN	AL	3	0	0
1969	NLCS	NYN	NL	ATL	NL	3	0	0
1969	WS	NYN	NL	BAL	AL	4	1	0
1970	ALCS	BAL	AL	MIN	AL	3	0	0
1970	NLCS	CIN	NL	PIT	NL	3	0	0
1970	WS	BAL	AL	CIN	NL	4	1	0
1971	ALCS	BAL	AL	OAK	AL	3	0	0
1971	NLCS	PIT	NL	SFN	NL	3	1	0
1971	WS	PIT	NL	BAL	AL	4	3	0
1972	ALCS	OAK	AL	DET	AL	3	2	0
1972	NLCS	CIN	NL	PIT	NL	3	2	0
1972	WS	OAK	AL	CIN	NL	4	3	0
1973	ALCS	OAK	AL	BAL	AL	3	2	0
1973	NLCS	NYN	NL	CIN	NL	3	2	0
1973	WS	OAK	AL	NYN	NL	4	3	0
1974	ALCS	OAK	AL	BAL	AL	3	1	0
1974	NLCS	LAN	NL	PIT	NL	3	1	0
1974	WS	OAK	AL	LAN	NL	4	1	0
1975	ALCS	BOS	AL	OAK	AL	3	0	0
1975	NLCS	CIN	NL	PIT	NL	3	0	0
1975	WS	CIN	NL	BOS	AL	4	3	0
1976	ALCS	NYA	AL	KCA	AL	3	2	0
1976	NLCS	CIN	NL	PHI	NL	3	0	0
1976	WS	CIN	NL	NYA	AL	4	0	0
1977	ALCS	NYA	AL	KCA	AL	3	2	0
1977	NLCS	LAN	NL	PHI	NL	3	1	0
1977	WS	NYA	AL	LAN	NL	4	2	0
1978	ALCS	NYA	AL	KCA	AL	3	1	0
\.


--
-- Data for Name: salary; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.salary (year, team_id, league_id, player_id, salary) FROM stdin;
1985	ATL	NL	barkele01	870000
1985	ATL	NL	bedrost01	550000
1985	ATL	NL	benedbr01	545000
1985	ATL	NL	campri01	633333
1985	ATL	NL	ceronri01	625000
1985	ATL	NL	chambch01	800000
1985	ATL	NL	dedmoje01	150000
1985	ATL	NL	forstte01	483333
1985	ATL	NL	garbege01	772000
1985	ATL	NL	harpete01	250000
1985	ATL	NL	hornebo01	1500000
1985	ATL	NL	hubbagl01	455000
1985	ATL	NL	mahleri01	407500
1985	ATL	NL	mcmurcr01	275000
1985	ATL	NL	mumphje01	775000
1985	ATL	NL	murphda05	1625000
1985	ATL	NL	oberkke01	616667
1985	ATL	NL	perezpa01	450000
1985	ATL	NL	perryge01	120000
1985	ATL	NL	ramirra01	750000
1985	ATL	NL	suttebr01	1354167
1985	ATL	NL	washicl01	800000
1985	BAL	AL	boddimi01	625000
1985	BAL	AL	dauerri01	480000
1985	BAL	AL	davisst02	437500
1985	BAL	AL	dempsri01	512500
1985	BAL	AL	dwyerji01	375000
1985	BAL	AL	flanami01	641667
1985	BAL	AL	fordda01	450000
1985	BAL	AL	grosswa01	483333
1985	BAL	AL	lacyle01	725000
1985	BAL	AL	lynnfr01	1090000
1985	BAL	AL	martide01	560000
1985	BAL	AL	martiti01	440000
1985	BAL	AL	mcgresc01	547143
1985	BAL	AL	murraed02	1472819
1985	BAL	AL	nolanjo01	341667
1985	BAL	AL	rayfofl01	128500
1985	BAL	AL	ripkeca01	800000
1985	BAL	AL	roeniga01	558333
1985	BAL	AL	sheetla01	60000
1985	BAL	AL	shelbjo01	130000
1985	BAL	AL	stewasa01	581250
1985	BAL	AL	youngmi01	121000
1985	BOS	AL	armasto01	915000
1985	BOS	AL	barrema02	272500
1985	BOS	AL	boggswa01	1000000
1985	BOS	AL	bordiri01	115000
1985	BOS	AL	boydoi01	177500
1985	BOS	AL	bucknbi01	747500
1985	BOS	AL	clearma01	580000
1985	BOS	AL	clemero02	140000
1985	BOS	AL	crawfst01	160000
1985	BOS	AL	easlemi01	650000
1985	BOS	AL	evansdw01	800000
1985	BOS	AL	gedmari01	477500
1985	BOS	AL	gutieja01	130000
1985	BOS	AL	hoffmgl01	335000
1985	BOS	AL	hurstbr01	300000
1985	BOS	AL	juraked01	125000
1985	BOS	AL	kisonbr01	370000
1985	BOS	AL	milleri01	275000
1985	BOS	AL	nichore01	260000
1985	BOS	AL	nippeal01	165000
1985	BOS	AL	ojedabo01	240000
1985	BOS	AL	remyje01	483333
1985	BOS	AL	riceji01	779227
1985	BOS	AL	stanlbo01	1075000
1985	BOS	AL	staplda01	325000
1985	CAL	AL	beniqju01	365000
1985	CAL	AL	boonebo01	883000
1985	CAL	AL	burleri01	856667
1985	CAL	AL	candejo01	612500
1985	CAL	AL	carewro01	875000
1985	CAL	AL	clibust02	60000
1985	CAL	AL	corbedo01	360000
1985	CAL	AL	decindo01	1100000
1985	CAL	AL	downibr01	808333
1985	CAL	AL	forscke01	633333
1985	CAL	AL	grichbo01	700000
1985	CAL	AL	hendrge01	737000
1985	CAL	AL	hollaal01	625000
1985	CAL	AL	jacksre01	1058894
1985	CAL	AL	jonesru01	390000
1985	CAL	AL	lacorfr01	346667
1985	CAL	AL	mccaski01	60000
1985	CAL	AL	mooredo01	407500
1985	CAL	AL	pettiga01	125000
1985	CAL	AL	romanro01	146500
1985	CAL	AL	sanchlu01	340000
1985	CAL	AL	schofdi02	120000
1985	CAL	AL	sconida01	130000
1985	CAL	AL	slatoji01	437500
1985	CAL	AL	suttodo01	750000
1985	CAL	AL	wilforo01	266667
1985	CAL	AL	wittmi01	683333
1985	CAL	AL	zahnge01	550000
1985	CHA	AL	agostju01	147500
1985	CHA	AL	baineha01	675000
1985	CHA	AL	bannifl01	811250
1985	CHA	AL	burnsbr01	727500
\.


--
-- Data for Name: team; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team (year, league_id, team_id, franchise_id, div_id, rank, g, ghome, w, l, div_win, wc_win, lg_win, ws_win, r, ab, h, "real", triple, hr, bb, so, sb, cs, hbp, sf, ra, er, era, cg, sho, sv, ipouts, ha, hra, bba, soa, e, dp, fp, name, park, attendance, bpf, ppf, team_id_br, team_id_lahman45, team_id_retro) FROM stdin;
1871		BS1	BNA		3	31		20	10			N		401	1372	426	70	37	3	60	19	73				303	109	3.55	22	1	3	828	367	2	42	23	225		0.83	Boston Red Stockings	South End Grounds I		103	98	BOS	BS1	BS1
1871		CH1	CNA		2	28		19	9			N		302	1196	323	52	21	10	60	22	69				241	77	2.76	25	0	1	753	308	6	28	22	218		0.82	Chicago White Stockings	Union Base-Ball Grounds		104	102	CHI	CH1	CH1
1871		CL1	CFC		8	29		10	19			N		249	1186	328	35	40	7	26	25	18				341	116	4.11	23	0	0	762	346	13	53	34	223		0.81	Cleveland Forest Citys	National Association Grounds		96	100	CLE	CL1	CL1
1871		FW1	KEK		7	19		7	12			N		137	746	178	19	8	2	33	9	16				243	97	5.17	19	1	0	507	261	5	21	17	163		0.8	Fort Wayne Kekiongas	Hamilton Field		101	107	KEK	FW1	FW1
1871		NY2	NNA		5	33		16	17			N		302	1404	403	43	21	1	33	15	46				313	121	3.72	32	1	0	879	373	7	42	22	227		0.83	New York Mutuals	Union Grounds (Brooklyn)		90	88	NYU	NY2	NY2
1871		PH1	PNA		1	28		21	7			Y		376	1281	410	66	27	9	46	23	56				266	137	4.95	27	0	0	747	329	3	53	16	194		0.84	Philadelphia Athletics	Jefferson Street Grounds		102	98	ATH	PH1	PH1
1871		RC1	ROK		9	25		4	21			N		231	1036	274	44	25	3	38	30	53				287	108	4.3	23	1	0	678	315	3	34	16	220		0.82	Rockford Forest Citys	Agricultural Society Fair Grounds		97	99	ROK	RC1	RC1
1871		TRO	TRO		6	29		13	15			N		351	1248	384	51	34	6	49	19	62				362	153	5.51	28	0	0	750	431	4	75	12	198		0.84	Troy Haymakers	Haymakers' Grounds		101	100	TRO	TRO	TRO
1871		WS3	OLY		4	32		15	15			N		310	1353	375	54	26	6	48	13	48				303	137	4.37	32	0	0	846	371	4	45	13	217		0.85	Washington Olympics	Olympics Grounds		94	98	OLY	WS3	WS3
1872		BL1	BLC		2	58		35	19			N		617	2576	747	94	35	14	27	28	35	15			434	173	3.02	48	1	1	1545	566	3	63	0	432		0.82	Baltimore Canaries	Newington Park		106	102	BAL	BL1	BL1
1872		BR1	ECK		9	29		3	26			N		152	1075	235	26	6	0	14	29	8	4			413	165	5.73	28	0	0	777	503	6	24	0	278		0.79	Brooklyn Eckfords	Union Grounds		87	96	ECK	BR1	BR1
1872		BR2	BRA		6	37		9	28			N		237	1466	370	46	10	0	19	24	17	14			473	189	5.06	37	0	0	1008	561	6	19	0	358		0.81	Brooklyn Atlantics	Capitoline Grounds		115	122	BRA	BR2	BR2
1872		BS1	BNA		1	48		39	8			Y		521	2137	677	114	31	7	28	26	47	14			236	95	1.99	41	3	1	1290	438	0	27	0	263		0.87	Boston Red Stockings	South End Grounds I		105	100	BOS	BS1	BS1
1872		CL1	CFC		7	22		6	16			N		174	935	272	37	6	0	17	13	12	3			254	101	4.57	15	0	0	597	289	6	24	0	168		0.82	Cleveland Forest Citys	National Association Grounds		96	100	CLE	CL1	CL1
1872		MID	MAN		8	24		5	19			N		220	1014	305	31	8	1	5	12	5	3			348	140	5.97	22	0	0	633	368	5	13	0	224		0.8	Middletown Mansfields	Mansfield Club Grounds		98	103	MAN	MID	MID
1872		NY2	NNA		3	56		34	20			N		523	2423	668	86	13	4	55	52	56	21			362	145	2.55	54	3	0	1536	618	2	32	0	326		0.86	New York Mutuals	Union Grounds (Brooklyn)		93	92	NYU	NY2	NY2
1872		PH1	PNA		4	47		30	14			N		539	2140	678	77	23	4	69	47	58	32			349	140	3.01	47	1	0	1257	513	3	26	0	298		0.85	Philadelphia Athletics	Jefferson Street Grounds		102	100	ATH	PH1	PH1
1872		TRO	TRO		5	25		15	10			N		273	1124	329	56	11	5	7	14	9	7			191	77	3.08	17	2	0	675	282	2	10	0	144		0.86	Troy Haymakers	Haymakers' Grounds		101	100	TRO	TRO	TRO
1872		WS3	OLY		10	9		2	7			N		54	363	93	12	3	0	4	4	0	3			140	56	6.38	9	0	0	237	147	0	5	0	96		0.78	Washington Olympics	Olympics Grounds		94	98	OLY	WS3	WS3
1872		WS4	NAT		11	11		0	11			N		80	460	105	3	2	0	1	3	0	0			190	76	6.91	11	0	0	297	194	2	3	0	100		0.76	Washington Nationals	Nationals Grounds		129	141	NAT	WS4	WS4
1873		BL1	BLC		3	57		34	22			N		644	2563	810	119	39	12	40	25	21	10			451	170	3.01	55	1	0	1524	680	4	42	34	366		0.85	Baltimore Canaries	Newington Park		101	102	BAL	BL1	BL1
1873		BL4	MAR		9	6		0	6			N		26	211	33	5	0	0	0	0	0	0			152	48	8	6	0	0	162	144	4	0	0	70		0.76	Baltimore Marylands	Newington Park		77	99	MAR	BL4	BL4
1873		BR2	BRA		6	55		17	37			N		366	2210	588	60	27	6	53	43	18	9			549	221	3.98	52	1	0	1500	737	8	42	15	505		0.82	Brooklyn Atlantics	Union Grounds		90	94	BRA	BR2	BR2
1873		BS1	BNA		1	60		43	16			Y		739	2755	930	137	46	13	62	24	39	27			460	154	2.59	48	1	3	1608	708	5	35	31	434		0.83	Boston Red Stockings	South End Grounds I		106	100	BOS	BS1	BS1
1873		ELI	RES		8	23		2	21			N		98	868	204	21	8	0	8	22	2	1			299	74	3.22	22	0	0	621	342	7	9	8	247		0.78	Elizabeth Resolutes	Waverly Fairgrounds		92	103	RES	ELI	ELI
1873		NY2	NNA		4	53		29	24			N		424	2214	622	67	41	5	42	22	15	5			385	139	2.62	48	2	0	1431	539	5	69	76	419		0.82	New York Mutuals	Union Grounds (Brooklyn)		98	96	NYU	NY2	NY2
1873		PH1	PNA		5	52		28	23			N		474	2266	683	76	22	4	35	32	29	24			403	160	3.03	44	3	1	1425	553	4	58	41	383		0.84	Philadelphia Athletics	Jefferson Street Grounds		108	105	ATH	PH1	PH1
1873		PH2	PWS		2	53		36	17			N		526	2325	645	83	20	8	62	39	44	14			396	148	2.77	50	0	0	1443	627	3	44	28	361		0.84	Philadelphia Whites	Jefferson Street Grounds		103	101	PHI	PH2	PH2
1873		WS5	WBL		7	39		8	31			N		283	1563	408	45	25	3	19	33	5	5			485	181	4.71	39	0	0	1038	593	11	22	7	240		0.84	Washington Blue Legs	Olympics Grounds		96	102	WAS	WS5	WS5
1874		BL1	BLC		8	47		9	38			N		227	1781	435	53	8	1	24	0					505	201	4.31	43	0	0	1260	643	4	37	0	355		0.81	Baltimore Canaries	Newington Park		102	104	BAL	BL1	BL1
1874		BR2	BRA		6	56		22	33			N		301	2165	497	50	11	1	32	0					449	180	3.2	56	1	0	1518	621	16	13	0	500		0.82	Brooklyn Atlantics	Union Grounds		89	94	BRA	BR2	BR2
1874		BS1	BNA		1	71		52	18			Y		735	3122	981	130	57	18	32	0					415	166	2.36	65	4	3	1899	777	1	27	0	457		0.85	Boston Red Stockings	South End Grounds I		105	98	BOS	BS1	BS1
1874		CH2	CNA		5	59		28	31			N		418	2457	690	89	3	3	34	0					480	192	3.24	58	3	0	1599	696	7	48	0	446		0.83	Chicago White Stockings	23rd Street Grounds		101	102	CHI	CH2	CH2
1874		HR1	HNA		7	53		16	37			N		371	2140	587	92	19	2	26	0					471	189	3.54	45	0	1	1443	660	2	23	0	501		0.8	Hartford Dark Blues	Hartford Ball Club Grounds		106	106	HAR	HR1	HR1
1874		NY2	NNA		2	65		42	23			N		500	2719	709	100	31	8	38	0					377	150	2.3	62	4	0	1758	658	3	40	0	438		0.84	New York Mutuals	Union Grounds (Brooklyn)		103	102	NYU	NY2	NY2
1874		PH1	PNA		3	55		33	22			N		441	2260	646	87	17	6	24	0					344	138	2.55	55	0	0	1461	514	5	29	0	396		0.83	Philadelphia Athletics	Jefferson Street Grounds		108	105	ATH	PH1	PH1
1874		PH2	PWS		4	58		29	29			N		476	2432	690	74	51	3	28	0					428	172	2.95	56	3	0	1572	666	4	21	0	518		0.8	Philadelphia Whites	Jefferson Street Grounds		103	101	PHI	PH2	PH2
1875		BR2	BRA		11	44		2	42			N		132	1547	304	32	9	2	10	0					438	174	3.95	31	0	0	1188	531	9	22	0	426		0.8	Brooklyn Atlantics	Union Grounds		88	94	BRA	BR2	BR2
1875		BS1	BNA		1	82		71	8			Y		831	3516	1124	157	54	14	31	0					343	138	1.7	60	10	17	2196	751	2	29	0	464		0.86	Boston Red Stockings	South End Grounds I		103	96	BOS	BS1	BS1
1875		CH2	CNA		6	69		30	37			N		379	2658	697	85	13	0	24	0					416	167	2.4	65	7	0	1875	652	0	28	0	385		0.86	Chicago White Stockings	23rd Street Grounds		101	102	CHI	CH2	CH2
1875		HR1	HNA		3	86		54	28			N		557	3342	873	98	34	2	40	0					343	138	1.61	83	13	0	2313	706	4	16	0	432		0.88	Hartford Dark Blues	Hartford Ball Club Grounds		107	105	HAR	HR1	HR1
1875		KEO	WES		13	13		1	12			N		45	449	81	9	6	0	1	0					88	35	2.81	13	0	0	336	110	0	14	0	68		0.85	Keokuk Westerns	Perry Park		105	109	WES	KEO	KEO
1875		NH1	NHV		8	47		7	40			N		170	1708	374	42	12	2	13	0					397	158	3.34	40	0	0	1278	500	5	22	0	437		0.81	New Haven Elm Citys	Hamilton Park		87	93	NHV	NH1	NH1
1875		NY2	NNA		6	71		30	38			N		328	2683	626	84	24	7	21	0					425	170	2.4	70	2	0	1911	716	3	24	0	526		0.83	New York Mutuals	Union Grounds (Brooklyn)		99	100	NYU	NY2	NY2
1875		PH1	PNA		2	77		53	20			N		699	3245	940	126	61	10	40	0					402	161	2.11	75	6	0	2061	775	4	40	0	418		0.87	Philadelphia Athletics	Jefferson Street Grounds		107	106	ATH	PH1	PH1
1875		PH2	PWS		5	70		37	31			N		470	2717	681	65	28	5	22	0					376	150	2.15	64	5	0	1881	650	6	30	0	475		0.84	Philadelphia Whites	Jefferson Street Grounds		104	102	PHI	PH2	PH2
1875		PH3	CEN		11	14		2	12			N		70	529	126	19	3	0	8	0					138	55	3.93	14	0	0	378	170	0	3	0	164		0.76	Philadelphia Centennials	Centennial Grounds		92	98	CEN	PH3	PH3
1875		SL1	SLR		10	19		4	15			N		60	688	138	20	1	0	14	0					161	64	3.37	16	2	0	513	207	0	3	0	150		0.83	St. Louis Red Stockings	Red Stocking Baseball Park		90	98	SLR	SL1	SL1
1875		SL2	SNA		4	70		39	29			N		386	2679	641	84	27	0	33	0					369	148	2.11	67	5	1	1890	634	3	20	0	424		0.86	St. Louis Brown Stockings	Grand Avenue Park		89	86	STL	SL2	SL2
1875		WS6	WNT		9	28		5	23			N		107	997	194	12	11	0	5	0					338	135	4.86	23	0	0	750	397	6	11	0	263		0.79	Washington Nationals	Olympics Grounds		96	106	WAS	WS6	WS6
1876	NL	BSN	ATL		4	70		39	31			N		471	2722	723	96	24	9	58	98					450	176	2.51	49	3	7	1896	732	7	104	77	422	42	0.86	Boston Red Caps	South End Grounds I		102	98	BSN	BSN	BSN
1876	NL	CHN	CHC		1	66		52	14			Y		624	2748	926	131	32	8	70	45					257	116	1.76	59	9	4	1776	608	6	29	51	282	33	0.89	Chicago White Stockings	23rd Street Grounds		112	106	CHC	CHN	CHN
1876	NL	CN1	CNR		8	65		9	56			N		238	2372	555	51	12	4	41	136					579	238	3.62	57	0	0	1773	850	9	34	60	469	45	0.84	Cincinnati Reds	Avenue Grounds		86	95	CIN	CN1	CN1
1876	NL	HAR	HAR		2	69		47	21			N		429	2664	711	96	22	2	39	78					261	116	1.67	69	11	0	1872	570	2	27	114	337	27	0.88	Hartford Dark Blues	Hartford Ball Club Grounds		110	106	HAR	HAR	HAR
1876	NL	LS1	LGR		5	69		30	36			N		280	2570	641	68	14	6	24	98					344	121	1.69	67	5	0	1929	605	3	38	125	396	44	0.87	Louisville Grays	Louisville Baseball Park		117	117	LOU	LS1	LS1
1876	NL	NY3	NYU		6	57		21	35			N		260	2180	494	39	15	2	18	35					412	173	2.94	56	2	0	1590	718	8	24	37	475	18	0.82	New York Mutuals	Union Grounds (Brooklyn)		96	100	NYU	NY3	NY3
1876	NL	PHN	ATH		7	60		14	45			N		378	2387	646	79	35	7	27	36					534	197	3.22	53	1	2	1650	783	2	41	22	456	32	0.83	Philadelphia Athletics	Jefferson Street Grounds		104	104	ATH	PHN	PHN
1876	NL	SL3	SBS		3	64		45	19			N		386	2478	642	73	27	2	59	63					229	78	1.22	63	16	0	1731	472	3	39	103	268	33	0.9	St. Louis Brown Stockings	Sportsman's Park I		93	92	STL	SL3	SL3
1877	NL	BSN	ATL		1	61		42	18			Y		419	2368	700	91	37	4	65	121					263	131	2.15	61	7	0	1644	557	5	38	177	289	36	0.88	Boston Red Caps	South End Grounds I		104	100	BSN	BSN	BSN
1877	NL	CHN	CHC		5	60		26	33			N		366	2273	633	79	30	0	57	111					375	200	3.37	45	3	3	1602	630	7	58	92	313	43	0.88	Chicago White Stockings	23rd Street Grounds		112	106	CHC	CHN	CHN
1877	NL	CN1	CNR		6	58		15	42			N		291	2135	545	72	34	6	78	110					485	240	4.19	48	1	1	1545	747	4	61	85	393	33	0.85	Cincinnati Reds	Avenue Grounds		89	94	CIN	CN1	CN1
1877	NL	HAR	HAR		3	60		31	27			N		341	2358	637	63	31	4	30	97					311	140	2.32	59	4	0	1632	572	2	56	99	313	32	0.88	Hartford Dark Blues	Union Grounds (Brooklyn)		90	87	HAR	HAR	HAR
1877	NL	LS1	LGR		2	61		35	25			N		339	2355	659	75	36	9	58	140					288	140	2.25	61	4	0	1677	617	4	41	141	267	37	0.9	Louisville Grays	Louisville Baseball Park		117	117	LOU	LS1	LS1
1877	NL	SL3	SBS		4	60		28	32			N		284	2178	531	51	36	1	57	147					318	160	2.66	52	1	0	1623	582	2	92	132	281	29	0.89	St. Louis Brown Stockings	Sportsman's Park I		95	93	STL	SL3	SL3
1878	NL	BSN	ATL		1	60		41	19			Y		298	2220	535	75	25	2	35	154					241	140	2.32	58	9	0	1632	595	6	38	184	228	48	0.91	Boston Red Caps	South End Grounds I		108	102	BSN	BSN	BSN
1878	NL	CHN	CHC		4	61		30	30			N		371	2333	677	91	20	3	88	157					331	145	2.37	61	1	0	1653	577	4	35	175	304	37	0.89	Chicago White Stockings	Lake Front Park I		106	105	CHC	CHN	CHN
1878	NL	CN1	CNR		2	61		37	23			N		333	2281	629	67	22	5	58	141					281	112	1.84	61	6	0	1644	546	2	63	220	254	37	0.9	Cincinnati Reds	Avenue Grounds		91	92	CIN	CN1	CN1
1878	NL	IN1	IBL		5	63		24	36			N		293	2300	542	76	15	3	64	197					328	149	2.32	59	2	1	1734	621	3	87	182	290	37	0.89	Indianapolis Blues	South Street Park		87	89	IND	IN1	IN1
1878	NL	ML2	MLG		6	61		15	45			N		256	2212	552	65	20	2	69	214					386	158	2.6	54	1	0	1641	589	3	55	147	376	32	0.86	Milwaukee Grays	Eclipse Park II		106	113	MLG	ML2	ML2
1878	NL	PRO	PRO		3	62		33	27			N		353	2298	604	107	30	8	50	218					337	147	2.38	59	6	0	1668	609	5	86	173	311	42	0.89	Providence Grays	Messer Street Grounds		100	96	PRO	PRO	PRO
1879	NL	BFN	BUF		3	79		46	32			N		394	2906	733	105	54	2	78	314					365	185	2.34	78	8	0	2139	698	3	47	198	331	62	0.9	Buffalo Bisons	Riverside Park		102	105	BUF	BFN	BFN
1879	NL	BSN	ATL		2	84		54	30			N		562	3217	883	138	51	20	90	222					348	183	2.19	80	13	0	2259	757	9	46	230	319	58	0.91	Boston Red Caps	South End Grounds I		102	100	BSN	BSN	BSN
1879	NL	CHN	CHC		4	83		46	33			N		437	3116	808	167	32	3	73	294					411	203	2.46	82	6	0	2232	762	5	57	211	381	52	0.9	Chicago White Stockings	Lake Front Park I		106	103	CHC	CHN	CHN
1879	NL	CL2	CBL		6	82		27	55			N		322	2987	666	116	29	4	37	214					461	218	2.65	79	3	0	2223	818	4	116	287	405	42	0.88	Cleveland Blues	Kennard Street Park		99	100	CLV	CL2	CL2
1879	NL	CN1	CNR		5	81		43	37			N		485	3085	813	127	53	8	66	207					464	185	2.29	79	4	0	2178	756	11	81	246	426	48	0.87	Cincinnati Reds	Avenue Grounds		95	94	CIN	CN1	CN1
1879	NL	PRO	PRO		1	85		59	25			Y		612	3392	1003	142	55	12	91	172					355	188	2.18	73	3	2	2328	765	9	62	329	382	41	0.9	Providence Grays	Messer Street Grounds		99	95	PRO	PRO	PRO
1879	NL	SR1	SYR		7	71		22	48			N		276	2611	592	61	19	5	28	238					462	230	3.19	64	5	0	1947	775	4	52	132	398	37	0.87	Syracuse Stars	Newell Park		89	95	SYR	SR1	SR1
1879	NL	TRN	TRT		8	77		19	56			N		321	2841	673	102	24	4	45	182					543	216	2.8	75	3	0	2085	840	13	47	210	460	44	0.87	Troy Trojans	Putnam Grounds		93	100	TRO	TRN	TRN
1880	NL	BFN	BUF		7	85		24	58			N		331	2962	669	104	37	3	90	327					502	254	3.09	72	6	1	2217	879	10	78	186	403	55	0.89	Buffalo Bisons	Riverside Park		102	103	BUF	BFN	BFN
1880	NL	BSN	ATL		6	86		40	44			N		416	3080	779	134	41	20	105	221					456	255	3.08	70	4	0	2232	840	2	86	187	368	54	0.9	Boston Red Caps	South End Grounds I		97	96	BSN	BSN	BSN
1880	NL	CHN	CHC		1	86		67	17			Y		538	3135	876	164	39	4	104	217					317	166	1.93	80	8	3	2325	622	8	129	367	329	41	0.91	Chicago White Stockings	Lake Front Park I		106	102	CHC	CHN	CHN
1880	NL	CL2	CBL		3	85		47	37			N		387	3002	726	130	52	7	76	237					337	160	1.9	83	7	1	2277	685	4	98	289	330	52	0.91	Cleveland Blues	Kennard Street Park		98	99	CLV	CL2	CL2
1880	NL	CN1	CNR		8	83		21	59			N		296	2895	649	91	36	7	75	267					472	193	2.44	79	3	0	2139	785	10	88	208	427	49	0.87	Cincinnati Reds	Bank Street Grounds		98	104	CIN	CN1	CN1
1880	NL	PRO	PRO		2	87		52	32			N		419	3196	793	114	34	8	89	186					299	146	1.64	75	13	2	2397	663	7	51	286	357	53	0.91	Providence Grays	Messer Street Grounds		97	93	PRO	PRO	PRO
1880	NL	TRN	TRT		4	83		41	42			N		392	3007	755	114	37	5	120	260					438	225	2.74	81	4	0	2214	763	8	113	173	366	58	0.9	Troy Trojans	Haymakers' Grounds		105	106	TRO	TRN	TRN
1880	NL	WOR	WOR		5	85		40	43			N		412	3024	699	129	52	8	81	278					370	192	2.27	68	7	5	2286	709	13	97	297	355	49	0.9	Worcester Ruby Legs	Worcester Driving Park Grounds		108	109	WOR	WOR	WOR
1881	NL	BFN	BUF		3	83		45	38			N		440	3019	797	157	50	12	108	270					447	234	2.84	72	5	0	2226	881	9	89	185	408	48	0.89	Buffalo Bisons	Riverside Park		99	100	BUF	BFN	BFN
1881	NL	BSN	ATL		6	83		38	45			N		349	2916	733	121	27	5	110	193					410	220	2.71	72	6	3	2190	763	9	143	199	293	54	0.91	Boston Red Caps	South End Grounds I		96	96	BSN	BSN	BSN
1881	NL	CHN	CHC		1	84		56	28			Y		550	3114	918	157	36	12	140	224					379	201	2.43	81	9	0	2232	722	14	122	228	309	54	0.91	Chicago White Stockings	Lake Front Park I		105	99	CHC	CHN	CHN
1881	NL	CL2	CBL		7	85		36	48			N		392	3117	796	120	39	7	132	224					414	226	2.68	82	2	0	2280	737	9	126	240	348	68	0.9	Cleveland Blues	Kennard Street Park		95	95	CLV	CL2	CL2
1881	NL	DTN	DTN		4	84		41	43			N		439	2995	780	131	53	17	136	250					429	219	2.65	83	10	0	2232	785	8	137	265	338	80	0.9	Detroit Wolverines	Recreation Park		104	105	DTN	DTN	DTN
1881	NL	PRO	PRO		2	85		47	37			N		447	3077	780	144	37	11	146	214					426	202	2.4	76	7	0	2271	756	5	138	264	389	66	0.89	Providence Grays	Messer Street Grounds		98	96	PRO	PRO	PRO
1881	NL	TRN	TRT		5	85		39	45			N		399	3046	754	124	31	5	140	240					429	254	2.97	85	8	0	2310	813	11	159	207	311	70	0.91	Troy Trojans	Haymakers' Grounds		105	106	TRO	TRN	TRN
1881	NL	WOR	WOR		8	83		32	50			N		410	3093	781	114	31	7	121	169					492	290	3.54	80	5	0	2211	882	11	120	196	353	50	0.9	Worcester Ruby Legs	Worcester Driving Park Grounds		105	108	WOR	WOR	WOR
1882	NL	BFN	BUF		3	84		45	39			N		500	3128	858	146	47	18	116	228					461	266	3.25	79	3	0	2211	778	16	114	287	315	42	0.91	Buffalo Bisons	Riverside Park		102	101	BUF	BFN	BFN
1882	AA	BL2	BLO		6	74		19	54			N		273	2583	535	60	24	4	72	215					515	278	3.87	64	1	0	1938	760	15	108	113	488	41	0.85	Baltimore Orioles	Newington Park		90	100	BAL	BL2	BL2
1882	NL	BSN	ATL		3	85		45	39			N		472	3118	823	114	50	15	134	244					414	233	2.8	81	4	0	2247	738	10	77	352	295	37	0.91	Boston Red Caps	South End Grounds I		100	98	BSN	BSN	BSN
1882	NL	CHN	CHC		1	84		55	29			Y		604	3225	892	209	54	15	142	262					353	188	2.22	83	7	0	2289	667	13	102	279	376	54	0.89	Chicago White Stockings	Lake Front Park I/Lake Front Park II		105	99	CHC	CHN	CHN
1882	NL	CL2	CBL		5	84		42	40			N		402	3009	716	139	40	20	122	261					411	229	2.74	81	4	0	2253	743	22	132	232	355	71	0.9	Cleveland Blues	Kennard Street Park		97	97	CLV	CL2	CL2
1882	AA	CN2	CIN		1	80		55	25			Y		489	3007	795	95	47	5	102	204					268	132	1.65	77	11	0	2163	609	7	125	165	322	41	0.9	Cincinnati Red Stockings	Bank Street Grounds		106	99	CIN	CN2	CN2
1882	NL	DTN	DTN		5	86		42	41			N		407	3144	724	117	44	19	122	308					488	263	2.98	82	7	0	2379	808	19	129	354	377	44	0.89	Detroit Wolverines	Recreation Park		100	101	DTN	DTN	DTN
\.


--
-- Data for Name: team_franchise; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_franchise (franchise_id, franchise_name, active, na_assoc) FROM stdin;
ALT	Altoona Mountain City	N	
ANA	Los Angeles Angels of Anaheim	Y	
ARI	Arizona Diamondbacks	Y	
ATH	Philadelphia Athletics	N	PNA
ATL	Atlanta Braves	Y	BNA
BAL	Baltimore Orioles	Y	
BFB	Buffalo Bisons	N	
BFL	Buffalo Bisons	N	
BLC	Baltimore Canaries		
BLO	Baltimore Orioles	N	
BLT	Baltimore Terrapins	N	
BLU	Baltimore Monumentals	N	
BNA	Boston Red Stockings		ATL
BOS	Boston Red Sox	Y	
BRA	Brooklyn Atlantics		
BRD	Boston Reds	N	
BRG	Brooklyn Gladiators	N	
BRS	Boston Reds	N	
BTT	Brooklyn Tip-Tops	N	
BUF	Buffalo Bisons	N	
BWW	Brooklyn Ward's Wonders	N	
CBK	Columbus Buckeyes	N	
CBL	Cleveland Blues	N	
CEN	Philadelphia Centennials		
CFC	Cleveland Forest Citys		
CHC	Chicago Cubs	Y	CNA
CHH	Chicago Whales	N	
CHP	Chicago Pirates	N	
CHW	Chicago White Sox	Y	
CIN	Cincinnati Reds	Y	
CKK	Cincinnati Kelly's Killers	N	
CLE	Cleveland Indians	Y	
CLI	Cleveland Infants	N	
CLS	Columbus Solons	N	
CLV	Cleveland Spiders	N	
CNA	Chicago White Stockings		CHC
CNR	Cincinnati Reds	N	
COL	Colorado Rockies	Y	
COR	Cincinnati Outlaw Reds	N	
CPI	Chicago/Pittsburgh (Union League)	N	
DET	Detroit Tigers	Y	
DTN	Detroit Wolverines	N	
ECK	Brooklyn Eckfords		
FLA	Florida Marlins	Y	
HAR	Hartford Dark Blues	N	HNA
HNA	Hartford Dark Blues		HAR
HOU	Houston Astros	Y	
IBL	Indianapolis Blues	N	
IHO	Indianapolis Hoosiers	N	
IND	Indianapolis Hoosiers	N	
KCC	Kansas City Cowboys	N	
KCN	Kansas City Cowboys	N	
KCP	Kansas City Packers	N	
KCR	Kansas City Royals	Y	
KCU	Kansas City Cowboys	N	
KEK	Fort Wayne Kekiongas		
LAD	Los Angeles Dodgers	Y	
LGR	Louisville Grays	N	
LOU	Louisville Colonels	N	
MAN	Middletown Mansfields		
MAR	Baltimore Marylands		
MIL	Milwaukee Brewers	Y	
MIN	Minnesota Twins	Y	
MLA	Milwaukee Brewers	N	
MLG	Milwaukee Grays	N	
MLU	Milwaukee Brewers	N	
NAT	Washington Nationals		
NEW	Newark Pepper	N	
NHV	New Haven Elm Citys		
NNA	New York Mutuals		NYU
NYI	New York Giants	N	
NYM	New York Mets	Y	
NYP	New York Metropolitans	N	
NYU	New York Mutuals	N	NNA
NYY	New York Yankees	Y	
OAK	Oakland Athletics	Y	
OLY	Washington Olympics		
PBB	Pittsburgh Burghers	N	
PBS	Pittsburgh Rebels	N	
PHA	Philadelphia Athletics	N	
PHI	Philadelphia Phillies	Y	
PHK	Philadelphia Keystones	N	
PHQ	Philadelphia Athletics	N	
PIT	Pittsburgh Pirates	Y	
PNA	Philadelphia Athletics		ATH
PRO	Providence Grays	N	
PWS	Philadelphia White Stockings		
RES	Elizabeth Resolutes		
RIC	Richmond Virginians	N	
ROC	Rochester Broncos	N	
ROK	Rockford Forest Citys		
SBS	St. Louis Brown Stockings	N	SNA
SDP	San Diego Padres	Y	
SEA	Seattle Mariners	Y	
SFG	San Francisco Giants	Y	
SLI	St. Louis Terriers	N	
SLM	St. Louis Maroons	N	
SLR	St. Louis Red Stockings		
SNA	St. Louis Brown Stockings		SBS
STL	St. Louis Cardinals	Y	
STP	St. Paul Apostles	N	
\.


--
-- Data for Name: team_half; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.team_half (year, league_id, team_id, half, div_id, div_win, rank, g, w, l) FROM stdin;
1981	NL	ATL	1	W	N	4	54	25	29
1981	NL	ATL	2	W	N	5	52	25	27
1981	AL	BAL	1	E	N	2	54	31	23
1981	AL	BAL	2	E	N	4	51	28	23
1981	AL	BOS	1	E	N	5	56	30	26
1981	AL	BOS	2	E	N	2	52	29	23
1981	AL	CAL	1	W	N	4	60	31	29
1981	AL	CAL	2	W	N	6	50	20	30
1981	AL	CHA	1	W	N	3	53	31	22
1981	AL	CHA	2	W	N	6	53	23	30
1981	NL	CHN	1	E	N	6	52	15	37
1981	NL	CHN	2	E	N	5	51	23	28
1981	NL	CIN	1	W	N	2	56	35	21
1981	NL	CIN	2	W	N	2	52	31	21
1981	AL	CLE	1	E	N	6	50	26	24
1981	AL	CLE	2	E	N	5	53	26	27
1981	AL	DET	1	E	N	4	57	31	26
1981	AL	DET	2	E	N	2	52	29	23
1981	NL	HOU	1	W	N	3	57	28	29
1981	NL	HOU	2	W	N	1	53	33	20
1981	AL	KCA	1	W	N	5	50	20	30
1981	AL	KCA	2	W	N	1	53	30	23
1981	NL	LAN	1	W	N	1	57	36	21
1981	NL	LAN	2	W	N	4	53	27	26
1981	AL	MIN	1	W	N	7	56	17	39
1981	AL	MIN	2	W	N	4	53	24	29
1981	AL	ML4	1	E	N	3	56	31	25
1981	AL	ML4	2	E	N	1	53	31	22
1981	NL	MON	1	E	N	3	55	30	25
1981	NL	MON	2	E	N	1	53	30	23
1981	AL	NYA	1	E	N	1	56	34	22
1981	AL	NYA	2	E	N	5	51	25	26
1981	NL	NYN	1	E	N	5	51	17	34
1981	NL	NYN	2	E	N	4	52	24	28
1981	AL	OAK	1	W	N	1	60	37	23
1981	AL	OAK	2	W	N	2	49	27	22
1981	NL	PHI	1	E	N	1	55	34	21
1981	NL	PHI	2	E	N	3	52	25	27
1981	NL	PIT	1	E	N	4	48	25	23
1981	NL	PIT	2	E	N	6	54	21	33
1981	NL	SDN	1	W	N	6	56	23	33
1981	NL	SDN	2	W	N	6	54	18	36
1981	AL	SEA	1	W	N	6	57	21	36
1981	AL	SEA	2	W	N	5	52	23	29
1981	NL	SFN	1	W	N	5	59	27	32
1981	NL	SFN	2	W	N	3	52	29	23
1981	NL	SLN	1	E	N	2	50	30	20
1981	NL	SLN	2	E	N	2	52	29	23
1981	AL	TEX	1	W	N	2	55	33	22
1981	AL	TEX	2	W	N	3	50	24	26
1981	AL	TOR	1	E	N	7	58	16	42
1981	AL	TOR	2	E	N	6	48	21	27
\.


--
-- PostgreSQL database dump complete
--

