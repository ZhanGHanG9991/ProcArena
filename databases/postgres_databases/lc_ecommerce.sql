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
-- Name: carbon_emissions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.carbon_emissions (
    id integer NOT NULL,
    emission_factor numeric(10,2),
    annual_emissions_tonnes numeric(10,2)
);


ALTER TABLE public.carbon_emissions OWNER TO postgres;

--
-- Name: discounts; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.discounts (
    discountid integer NOT NULL,
    productid integer,
    discounttype text,
    discountvalue numeric(10,2),
    startdate timestamp without time zone,
    enddate timestamp without time zone,
    maxusage integer,
    currentusage integer DEFAULT 0,
    status text DEFAULT '启用'::text,
    description text,
    creationdate timestamp without time zone NOT NULL
);


ALTER TABLE public.discounts OWNER TO postgres;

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
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.manufacturers (
    manufacturerid integer NOT NULL,
    manufacturername character varying(255) NOT NULL,
    contactperson character varying(255),
    contactemail character varying(255),
    contactphone character varying(20),
    address character varying(255),
    city character varying(100),
    country character varying(100),
    website character varying(255),
    revenue numeric(15,2),
    profit numeric(15,2)
);


ALTER TABLE public.manufacturers OWNER TO postgres;

--
-- Name: orderdetails; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orderdetails (
    detailid integer NOT NULL,
    orderid integer,
    productid integer,
    quantity integer NOT NULL,
    unitprice numeric(10,2) NOT NULL,
    totalprice numeric(10,2) NOT NULL,
    discount numeric(10,2),
    tax numeric(10,2),
    shippingfee numeric(10,2),
    status text DEFAULT '已发货'::text,
    deliverydate timestamp without time zone
);


ALTER TABLE public.orderdetails OWNER TO postgres;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    orderid integer NOT NULL,
    userid integer,
    orderdate timestamp without time zone NOT NULL,
    totalamount numeric(10,2) NOT NULL,
    shippingaddress character varying(255),
    paymentmethod text,
    orderstatus text DEFAULT '待支付'::text,
    shippingfee numeric(10,2),
    tax numeric(10,2),
    discount numeric(10,2),
    finalamount numeric(10,2),
    maintenancedate date,
    nextmaintenancedate date
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payments (
    paymentid integer NOT NULL,
    orderid integer,
    paymentdate timestamp without time zone NOT NULL,
    paymentmethod text,
    amount numeric(10,2) NOT NULL,
    transactionid character varying(255),
    paymentstatus text DEFAULT '成功'::text,
    currency text DEFAULT '人民币'::text,
    payername character varying(255),
    payeremail character varying(255),
    payerphone character varying(20)
);


ALTER TABLE public.payments OWNER TO postgres;

--
-- Name: products; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.products (
    productid integer NOT NULL,
    productname character varying(255) NOT NULL,
    description text,
    price numeric(10,2) NOT NULL,
    stock integer NOT NULL,
    category character varying(100),
    weight numeric(10,2),
    volume numeric(10,2),
    manufacturerid integer,
    creationdate timestamp without time zone NOT NULL,
    status text DEFAULT '上架'::text
);


ALTER TABLE public.products OWNER TO postgres;

--
-- Name: returns; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.returns (
    returnid integer NOT NULL,
    orderid integer,
    userid integer,
    returndate timestamp without time zone NOT NULL,
    returnreason text,
    returnstatus text DEFAULT '待处理'::text,
    refundamount numeric(10,2),
    refundmethod text,
    shippingfee numeric(10,2),
    description text,
    approvaldate timestamp without time zone
);


ALTER TABLE public.returns OWNER TO postgres;

--
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    reviewid integer NOT NULL,
    userid integer,
    productid integer,
    rating integer,
    reviewtext text,
    reviewdate timestamp without time zone NOT NULL,
    helpfulvotes integer DEFAULT 0,
    unhelpfulvotes integer DEFAULT 0,
    status text DEFAULT '未审核'::text,
    reviewtitle character varying(255),
    reviewername character varying(255)
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- Name: shipping; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.shipping (
    shippingid integer NOT NULL,
    orderid integer,
    shippingmethod text,
    shippingdate timestamp without time zone,
    estimateddeliverydate timestamp without time zone,
    actualdeliverydate timestamp without time zone,
    shippingstatus text DEFAULT '已发货'::text,
    trackingnumber character varying(255),
    shippingaddress character varying(255),
    shippingfee numeric(10,2),
    carriername character varying(255)
);


ALTER TABLE public.shipping OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    userid integer NOT NULL,
    username character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    passwordhash character varying(255) NOT NULL,
    phone character varying(20),
    address character varying(255),
    city character varying(100),
    country character varying(100),
    registrationdate timestamp without time zone NOT NULL,
    lastlogindate timestamp without time zone,
    userrole text DEFAULT '普通用户'::text
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
\.


--
-- Data for Name: discounts; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.discounts (discountid, productid, discounttype, discountvalue, startdate, enddate, maxusage, currentusage, status, description, creationdate) FROM stdin;
1	1	百分比折扣	10.00	2023-10-01 00:00:00	2023-10-31 23:59:59	100	10	启用	10% off on Smartphone X	2023-09-25 12:00:00
2	2	固定金额折扣	100.00	2023-10-01 00:00:00	2023-10-31 23:59:59	50	5	启用	$100 off on Laptop Pro	2023-09-26 12:00:00
3	3	百分比折扣	5.00	2023-10-01 00:00:00	2023-10-31 23:59:59	200	20	启用	5% off on Smartwatch 3	2023-09-27 12:00:00
4	1	百分比折扣	10.00	2023-10-01 00:00:00	2023-10-31 23:59:59	100	10	启用	10% off on Smartphone X	2023-09-25 12:00:00
5	2	固定金额折扣	100.00	2023-10-01 00:00:00	2023-10-31 23:59:59	50	5	启用	$100 off on Laptop Pro	2023-09-26 12:00:00
6	3	百分比折扣	5.00	2023-10-01 00:00:00	2023-10-31 23:59:59	200	20	启用	5% off on Smartwatch 3	2023-09-27 12:00:00
7	1	固定金额折扣	50.00	2023-11-01 00:00:00	2023-11-30 23:59:59	150	0	启用	$50 off on Smartphone X	2023-10-25 12:00:00
8	2	百分比折扣	15.00	2023-11-01 00:00:00	2023-11-30 23:59:59	75	0	启用	15% off on Laptop Pro	2023-10-26 12:00:00
9	3	固定金额折扣	20.00	2023-11-01 00:00:00	2023-11-30 23:59:59	100	0	启用	$20 off on Smartwatch 3	2023-10-27 12:00:00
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
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.manufacturers (manufacturerid, manufacturername, contactperson, contactemail, contactphone, address, city, country, website, revenue, profit) FROM stdin;
1	TechCorp	John Doe	john.doe@techcorp.com	+1234567890	123 Tech Street	Tech City	USA	www.techcorp.com	1000000.00	200000.00
2	GadgetWorld	Jane Smith	jane.smith@gadgetworld.com	+0987654321	456 Gadget Avenue	Gadget Town	Canada	www.gadgetworld.com	500000.00	100000.00
3	ElectroWorks	Alice Johnson	alice.johnson@electroworks.com	+1122334455	789 Electro Lane	Electro City	UK	www.electroworks.com	750000.00	150000.00
\.


--
-- Data for Name: orderdetails; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orderdetails (detailid, orderid, productid, quantity, unitprice, totalprice, discount, tax, shippingfee, status, deliverydate) FROM stdin;
1	1	1	1	999.99	999.99	0.00	50.00	10.00	已收货	2023-10-05 14:00:00
2	2	2	1	1499.99	1499.99	0.00	75.00	15.00	已发货	\N
3	3	3	1	299.99	299.99	0.00	15.00	5.00	已发货	\N
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (orderid, userid, orderdate, totalamount, shippingaddress, paymentmethod, orderstatus, shippingfee, tax, discount, finalamount, maintenancedate, nextmaintenancedate) FROM stdin;
1	1	2023-10-01 08:00:00	999.99	123 Home Street, Home City, USA	信用卡	已完成	10.00	50.00	0.00	1059.99	\N	\N
2	2	2023-10-01 09:00:00	1499.99	456 Work Avenue, Work Town, Canada	支付宝	已发货	15.00	75.00	0.00	1589.99	\N	\N
3	3	2023-10-01 10:00:00	299.99	789 Office Lane, Office City, UK	微信支付	待支付	5.00	15.00	0.00	319.99	\N	\N
4	2	2023-10-01 09:00:00	1499.99	456 Work Avenue, Work Town, Canada	支付宝	已完成	15.00	75.00	0.00	1589.99	\N	\N
5	3	2023-10-01 10:00:00	299.99	789 Office Lane, Office City, UK	信用卡	待支付	5.00	15.00	0.00	319.99	\N	\N
6	2	2023-10-01 10:00:00	60000.00	789 Office Lane, Office City, UK	支付宝	已完成	5.00	15.00	0.00	60000.00	\N	\N
7	2	2023-10-01 10:00:00	60000.00	789 Office Lane, Office City, UK	支付宝	已发货	5.00	15.00	0.00	60000.00	\N	\N
1001	1	2024-08-01 00:00:00	999.99	北京市朝阳区	支付宝	已发货	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payments (paymentid, orderid, paymentdate, paymentmethod, amount, transactionid, paymentstatus, currency, payername, payeremail, payerphone) FROM stdin;
1	1	2023-10-01 08:05:00	信用卡	1059.99	txn_123456	成功	人民币	Alice	alice@example.com	+1111111111
2	2	2023-10-01 09:05:00	支付宝	1589.99	txn_654321	成功	人民币	Bob	bob@example.com	+2222222222
3	3	2023-10-01 10:05:00	微信支付	319.99	txn_987654	成功	人民币	Charlie	charlie@example.com	+3333333333
4	6	2023-10-01 10:05:00	支付宝	60000.00	txn_987654	失败	人民币	Charlie	charlie@example.com	+3333333333
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.products (productid, productname, description, price, stock, category, weight, volume, manufacturerid, creationdate, status) FROM stdin;
1	Smartphone X	Latest model with advanced features	999.99	100	Electronics	0.20	0.01	1	2023-01-15 10:00:00	上架
2	Laptop Pro	High-performance laptop for professionals	1499.99	50	Electronics	2.50	0.05	2	2023-02-20 11:00:00	上架
3	Smartwatch 3	Fitness and health tracking smartwatch	299.99	200	Wearables	0.10	0.01	3	2023-03-10 12:00:00	上架
4	Smartphone 5	Latest model with advanced features	9999.99	5	Electronics	0.20	0.01	1	2023-01-15 10:00:00	上架
5	Smartphone 1	Latest model with advanced features	9999.99	5	电子产品	0.20	0.01	1	2023-01-15 10:00:00	上架
6	Smartphone 8	Latest model with advanced features	9999.99	0	电子产品	0.20	0.01	1	2023-01-15 10:00:00	上架
\.


--
-- Data for Name: returns; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.returns (returnid, orderid, userid, returndate, returnreason, returnstatus, refundamount, refundmethod, shippingfee, description, approvaldate) FROM stdin;
1	1	1	2023-10-07 10:00:00	Product not as described	已退款	999.99	原路退回	10.00	Refund processed	2023-10-08 12:00:00
2	2	2	2023-10-12 11:00:00	Product damaged	待处理	1499.99	银行转账	15.00	Awaiting approval	\N
3	3	3	2023-10-09 12:00:00	Product not needed	待处理	299.99	原路退回	5.00	Awaiting approval	\N
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (reviewid, userid, productid, rating, reviewtext, reviewdate, helpfulvotes, unhelpfulvotes, status, reviewtitle, reviewername) FROM stdin;
1	1	1	5	Great phone with excellent features!	2023-10-06 15:00:00	10	2	已审核	Excellent Product	Alice
2	2	2	4	Good laptop, but a bit heavy.	2023-10-11 16:00:00	5	1	已审核	Good but Heavy	Bob
3	3	3	3	Average smartwatch, battery life could be better.	2023-10-08 17:00:00	3	0	未审核	Average Product	Charlie
\.


--
-- Data for Name: shipping; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.shipping (shippingid, orderid, shippingmethod, shippingdate, estimateddeliverydate, actualdeliverydate, shippingstatus, trackingnumber, shippingaddress, shippingfee, carriername) FROM stdin;
1	1	快递	2023-10-01 08:30:00	2023-10-05 14:00:00	2023-10-05 14:00:00	已签收	TRK123456	123 Home Street, Home City, USA	10.00	顺丰速运
2	2	物流	2023-10-01 09:30:00	2023-10-10 12:00:00	\N	已发货	TRK654321	456 Work Avenue, Work Town, Canada	15.00	德邦物流
3	3	快递	2023-10-01 10:30:00	2023-10-07 10:00:00	\N	已发货	TRK987654	789 Office Lane, Office City, UK	5.00	圆通速递
4	7	快递	2023-10-01 10:30:00	2023-10-07 10:00:00	\N	已发货	NULL	789 Office Lane, Office City, UK	5.00	圆通速递
5	1001	快递	2024-08-02 00:00:00	2024-08-05 00:00:00	\N	已发货	\N	北京市朝阳区	20.00	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (userid, username, email, passwordhash, phone, address, city, country, registrationdate, lastlogindate, userrole) FROM stdin;
1	Alice	alice@example.com	hashedpassword1	+1111111111	123 Home Street	Home City	USA	2023-01-01 09:00:00	2023-10-01 10:00:00	普通用户
2	Bob	bob@example.com	hashedpassword2	+2222222222	456 Work Avenue	Work Town	Canada	2023-02-01 10:00:00	2023-10-01 11:00:00	普通用户
3	Charlie	charlie@example.com	hashedpassword3	+3333333333	789 Office Lane	Office City	UK	2023-03-01 11:00:00	2023-10-01 12:00:00	管理员
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: discounts discounts_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.discounts
    ADD CONSTRAINT discounts_pkey PRIMARY KEY (discountid);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (manufacturerid);


--
-- Name: orderdetails orderdetails_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orderdetails
    ADD CONSTRAINT orderdetails_pkey PRIMARY KEY (detailid);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (orderid);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (paymentid);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (productid);


--
-- Name: returns returns_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.returns
    ADD CONSTRAINT returns_pkey PRIMARY KEY (returnid);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (reviewid);


--
-- Name: shipping shipping_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.shipping
    ADD CONSTRAINT shipping_pkey PRIMARY KEY (shippingid);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (userid);


--
-- PostgreSQL database dump complete
--

