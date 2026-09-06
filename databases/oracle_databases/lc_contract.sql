CREATE TABLE "addresses" (
    "address_id" NUMBER NOT NULL,
    "line_1_number_building" VARCHAR2(80 CHAR),
    "city" VARCHAR2(50 CHAR),
    "zip_postcode" VARCHAR2(20 CHAR),
    "state_province_county" VARCHAR2(50 CHAR),
    "country" VARCHAR2(50 CHAR),
    PRIMARY KEY ("address_id")
);

CREATE TABLE "contacts" (
    "contact_id" NUMBER NOT NULL,
    "customer_id" NUMBER NOT NULL,
    "gender" VARCHAR2(1 CHAR),
    "first_name" VARCHAR2(80 CHAR),
    "last_name" VARCHAR2(50 CHAR),
    "contact_phone" VARCHAR2(80 CHAR),
    PRIMARY KEY ("contact_id")
);

CREATE TABLE "customer_address_history" (
    "customer_id" NUMBER NOT NULL,
    "address_id" NUMBER NOT NULL,
    "date_from" TIMESTAMP NOT NULL,
    "date_to" TIMESTAMP
);

CREATE TABLE "customer_orders" (
    "order_id" NUMBER NOT NULL,
    "customer_id" NUMBER NOT NULL,
    "order_date" TIMESTAMP NOT NULL,
    "order_status_code" VARCHAR2(15 CHAR),
    PRIMARY KEY ("order_id")
);

CREATE TABLE "customers" (
    "customer_id" NUMBER NOT NULL,
    "payment_method_code" VARCHAR2(15 CHAR),
    "customer_number" VARCHAR2(20 CHAR),
    "customer_name" VARCHAR2(80 CHAR),
    "customer_address" VARCHAR2(255 CHAR),
    "customer_phone" VARCHAR2(80 CHAR),
    "customer_email" VARCHAR2(80 CHAR),
    PRIMARY KEY ("customer_id")
);

CREATE TABLE "order_items" (
    "order_item_id" NUMBER NOT NULL,
    "order_id" NUMBER NOT NULL,
    "product_id" NUMBER NOT NULL,
    "order_quantity" VARCHAR2(80 CHAR),
    PRIMARY KEY ("order_item_id")
);

CREATE TABLE "products" (
    "product_id" NUMBER NOT NULL,
    "product_type_code" VARCHAR2(15 CHAR),
    "product_name" VARCHAR2(80 CHAR),
    "product_price" BINARY_DOUBLE,
    PRIMARY KEY ("product_id")
);

CREATE TABLE "carbon_emissions" (
    "id" NUMBER NOT NULL,
    "emission_factor" NUMBER(10,2),
    "annual_emissions_tonnes" NUMBER(10,2),
    PRIMARY KEY ("id")
);

CREATE TABLE "energy_data" (
    "device_id" NUMBER,
    "energy_saved" NUMBER(10,2),
    "timestamp" TIMESTAMP DEFAULT SYSTIMESTAMP NOT NULL
);

CREATE TABLE "fuzzy_membership" (
    "id" NUMBER NOT NULL,
    "variable_name" VARCHAR2(50 CHAR),
    "membership_level" VARCHAR2(50 CHAR),
    "threshold_value" NUMBER(10,2),
    PRIMARY KEY ("id")
);

INSERT INTO "addresses" VALUES (1, '4315 Kerluke Canyon Apt. 800', 'Hertafurt', '740', 'Nevada', 'USA');

INSERT INTO "addresses" VALUES (2, '319 Kozey Highway Suite 973', 'Edgardoberg', '282', 'Colorado', 'USA');

INSERT INTO "addresses" VALUES (3, '592 Frederique Ridge', 'Gilbertmouth', '167', 'Virginia', 'USA');

INSERT INTO "addresses" VALUES (4, '01868 Laverna Green', 'Lake Floyd', '041', 'Oklahoma', 'USA');

INSERT INTO "addresses" VALUES (5, '6017 Price Greens', 'Gibsonfurt', '873', 'District of Columbia', 'USA');

INSERT INTO "addresses" VALUES (6, '037 Luella Path', 'North Jairo', '126', 'Maryland', 'USA');

INSERT INTO "addresses" VALUES (7, '044 Greenfelder Fort', 'East Rickey', '564', 'Louisiana', 'USA');

INSERT INTO "addresses" VALUES (8, '2676 Connelly Islands Apt. 199', 'West Kaiatown', '770', 'Oregon', 'USA');

INSERT INTO "addresses" VALUES (9, '6830 Alexanne Forks Apt. 925', 'Agustinstad', '248', 'Illinois', 'USA');

INSERT INTO "addresses" VALUES (10, '918 Lauren Drive', 'Gleasonland', '116', 'Kentucky', 'USA');

INSERT INTO "addresses" VALUES (11, '70345 Marvin Glens Apt. 669', 'Lake Katheryn', '505', 'Kentucky', 'USA');

INSERT INTO "addresses" VALUES (12, '65854 McKenzie Tunnel', 'North Lisandroport', '202', 'Maine', 'USA');

INSERT INTO "addresses" VALUES (13, '494 Bruen Radial Apt. 723', 'Estaland', '381', 'Idaho', 'USA');

INSERT INTO "addresses" VALUES (14, '794 Doyle Lake Apt. 531', 'West Muriel', '571', 'Vermont', 'USA');

INSERT INTO "addresses" VALUES (15, '9590 Rogahn Point Apt. 466', 'Port Montytown', '037', 'SouthDakota', 'USA');
