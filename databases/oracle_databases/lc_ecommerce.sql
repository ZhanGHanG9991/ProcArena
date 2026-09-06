CREATE TABLE "discounts" (
    "discountid" NUMBER NOT NULL,
    "productid" NUMBER,
    "discounttype" VARCHAR2(255 CHAR),
    "discountvalue" NUMBER(10,2),
    "startdate" TIMESTAMP,
    "enddate" TIMESTAMP,
    "maxusage" NUMBER,
    "currentusage" NUMBER DEFAULT '0',
    "status" VARCHAR2(255 CHAR) DEFAULT '启用',
    "description" CLOB,
    "creationdate" TIMESTAMP NOT NULL,
    PRIMARY KEY ("discountid")
);

CREATE TABLE "manufacturers" (
    "manufacturerid" NUMBER NOT NULL,
    "manufacturername" VARCHAR2(255 CHAR) NOT NULL,
    "contactperson" VARCHAR2(255 CHAR),
    "contactemail" VARCHAR2(255 CHAR),
    "contactphone" VARCHAR2(20 CHAR),
    "address" VARCHAR2(255 CHAR),
    "city" VARCHAR2(100 CHAR),
    "country" VARCHAR2(100 CHAR),
    "website" VARCHAR2(255 CHAR),
    "revenue" NUMBER(15,2),
    "profit" NUMBER(15,2),
    PRIMARY KEY ("manufacturerid")
);

CREATE TABLE "orderdetails" (
    "detailid" NUMBER NOT NULL,
    "orderid" NUMBER,
    "productid" NUMBER,
    "quantity" NUMBER NOT NULL,
    "unitprice" NUMBER(10,2) NOT NULL,
    "totalprice" NUMBER(10,2) NOT NULL,
    "discount" NUMBER(10,2),
    "tax" NUMBER(10,2),
    "shippingfee" NUMBER(10,2),
    "status" VARCHAR2(255 CHAR) DEFAULT '已发货',
    "deliverydate" TIMESTAMP,
    PRIMARY KEY ("detailid")
);

CREATE TABLE "orders" (
    "orderid" NUMBER NOT NULL,
    "userid" NUMBER,
    "orderdate" TIMESTAMP NOT NULL,
    "totalamount" NUMBER(10,2) NOT NULL,
    "shippingaddress" VARCHAR2(255 CHAR),
    "paymentmethod" VARCHAR2(255 CHAR),
    "orderstatus" VARCHAR2(255 CHAR) DEFAULT '待支付',
    "shippingfee" NUMBER(10,2),
    "tax" NUMBER(10,2),
    "discount" NUMBER(10,2),
    "finalamount" NUMBER(10,2),
    "maintenancedate" DATE,
    "nextmaintenancedate" DATE,
    PRIMARY KEY ("orderid")
);

CREATE TABLE "payments" (
    "paymentid" NUMBER NOT NULL,
    "orderid" NUMBER,
    "paymentdate" TIMESTAMP NOT NULL,
    "paymentmethod" VARCHAR2(255 CHAR),
    "amount" NUMBER(10,2) NOT NULL,
    "transactionid" VARCHAR2(255 CHAR),
    "paymentstatus" VARCHAR2(255 CHAR) DEFAULT '成功',
    "currency" VARCHAR2(255 CHAR) DEFAULT '人民币',
    "payername" VARCHAR2(255 CHAR),
    "payeremail" VARCHAR2(255 CHAR),
    "payerphone" VARCHAR2(20 CHAR),
    PRIMARY KEY ("paymentid")
);

CREATE TABLE "products" (
    "productid" NUMBER NOT NULL,
    "productname" VARCHAR2(255 CHAR) NOT NULL,
    "description" CLOB,
    "price" NUMBER(10,2) NOT NULL,
    "stock" NUMBER NOT NULL,
    "category" VARCHAR2(100 CHAR),
    "weight" NUMBER(10,2),
    "volume" NUMBER(10,2),
    "manufacturerid" NUMBER,
    "creationdate" TIMESTAMP NOT NULL,
    "status" VARCHAR2(255 CHAR) DEFAULT '上架',
    PRIMARY KEY ("productid")
);

CREATE TABLE "returns" (
    "returnid" NUMBER NOT NULL,
    "orderid" NUMBER,
    "userid" NUMBER,
    "returndate" TIMESTAMP NOT NULL,
    "returnreason" CLOB,
    "returnstatus" VARCHAR2(255 CHAR) DEFAULT '待处理',
    "refundamount" NUMBER(10,2),
    "refundmethod" VARCHAR2(255 CHAR),
    "shippingfee" NUMBER(10,2),
    "description" CLOB,
    "approvaldate" TIMESTAMP,
    PRIMARY KEY ("returnid")
);

CREATE TABLE "reviews" (
    "reviewid" NUMBER NOT NULL,
    "userid" NUMBER,
    "productid" NUMBER,
    "rating" NUMBER,
    "reviewtext" CLOB,
    "reviewdate" TIMESTAMP NOT NULL,
    "helpfulvotes" NUMBER DEFAULT '0',
    "unhelpfulvotes" NUMBER DEFAULT '0',
    "status" VARCHAR2(255 CHAR) DEFAULT '未审核',
    "reviewtitle" VARCHAR2(255 CHAR),
    "reviewername" VARCHAR2(255 CHAR),
    PRIMARY KEY ("reviewid")
);

CREATE TABLE "shipping" (
    "shippingid" NUMBER NOT NULL,
    "orderid" NUMBER,
    "shippingmethod" VARCHAR2(255 CHAR),
    "shippingdate" TIMESTAMP,
    "estimateddeliverydate" TIMESTAMP,
    "actualdeliverydate" TIMESTAMP,
    "shippingstatus" VARCHAR2(255 CHAR) DEFAULT '已发货',
    "trackingnumber" VARCHAR2(255 CHAR),
    "shippingaddress" VARCHAR2(255 CHAR),
    "shippingfee" NUMBER(10,2),
    "carriername" VARCHAR2(255 CHAR),
    PRIMARY KEY ("shippingid")
);

CREATE TABLE "users" (
    "userid" NUMBER NOT NULL,
    "username" VARCHAR2(255 CHAR) NOT NULL,
    "email" VARCHAR2(255 CHAR) NOT NULL,
    "passwordhash" VARCHAR2(255 CHAR) NOT NULL,
    "phone" VARCHAR2(20 CHAR),
    "address" VARCHAR2(255 CHAR),
    "city" VARCHAR2(100 CHAR),
    "country" VARCHAR2(100 CHAR),
    "registrationdate" TIMESTAMP NOT NULL,
    "lastlogindate" TIMESTAMP,
    "userrole" VARCHAR2(255 CHAR) DEFAULT '普通用户',
    PRIMARY KEY ("userid"),
    UNIQUE ("email")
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

INSERT INTO "discounts" VALUES (1, 1, '百分比折扣', 10.00, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 100, 10, '启用', TO_CLOB('10% off on Smartphone X'), TO_TIMESTAMP('2023-09-25 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (2, 2, '固定金额折扣', 100.00, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 50, 5, '启用', TO_CLOB('$100 off on Laptop Pro'), TO_TIMESTAMP('2023-09-26 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (3, 3, '百分比折扣', 5.00, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 200, 20, '启用', TO_CLOB('5% off on Smartwatch 3'), TO_TIMESTAMP('2023-09-27 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (4, 1, '百分比折扣', 10.00, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 100, 10, '启用', TO_CLOB('10% off on Smartphone X'), TO_TIMESTAMP('2023-09-25 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (5, 2, '固定金额折扣', 100.00, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 50, 5, '启用', TO_CLOB('$100 off on Laptop Pro'), TO_TIMESTAMP('2023-09-26 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (6, 3, '百分比折扣', 5.00, TO_TIMESTAMP('2023-10-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-31 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 200, 20, '启用', TO_CLOB('5% off on Smartwatch 3'), TO_TIMESTAMP('2023-09-27 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (7, 1, '固定金额折扣', 50.00, TO_TIMESTAMP('2023-11-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-30 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 150, 0, '启用', TO_CLOB('$50 off on Smartphone X'), TO_TIMESTAMP('2023-10-25 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (8, 2, '百分比折扣', 15.00, TO_TIMESTAMP('2023-11-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-30 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 75, 0, '启用', TO_CLOB('15% off on Laptop Pro'), TO_TIMESTAMP('2023-10-26 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "discounts" VALUES (9, 3, '固定金额折扣', 20.00, TO_TIMESTAMP('2023-11-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-11-30 23:59:59', 'YYYY-MM-DD HH24:MI:SS'), 100, 0, '启用', TO_CLOB('$20 off on Smartwatch 3'), TO_TIMESTAMP('2023-10-27 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "manufacturers" VALUES (1, 'TechCorp', 'John Doe', 'john.doe@techcorp.com', '+1234567890', '123 Tech Street', 'Tech City', 'USA', 'www.techcorp.com', 1000000.00, 200000.00);

INSERT INTO "manufacturers" VALUES (2, 'GadgetWorld', 'Jane Smith', 'jane.smith@gadgetworld.com', '+0987654321', '456 Gadget Avenue', 'Gadget Town', 'Canada', 'www.gadgetworld.com', 500000.00, 100000.00);

INSERT INTO "manufacturers" VALUES (3, 'ElectroWorks', 'Alice Johnson', 'alice.johnson@electroworks.com', '+1122334455', '789 Electro Lane', 'Electro City', 'UK', 'www.electroworks.com', 750000.00, 150000.00);

INSERT INTO "orderdetails" VALUES (1, 1, 1, 1, 999.99, 999.99, 0.00, 50.00, 10.00, '已收货', TO_TIMESTAMP('2023-10-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "orderdetails" VALUES (2, 2, 2, 1, 1499.99, 1499.99, 0.00, 75.00, 15.00, '已发货', NULL);

INSERT INTO "orderdetails" VALUES (3, 3, 3, 1, 299.99, 299.99, 0.00, 15.00, 5.00, '已发货', NULL);

INSERT INTO "orders" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:00:00', 'YYYY-MM-DD HH24:MI:SS'), 999.99, '123 Home Street, Home City, USA', '信用卡', '已完成', 10.00, 50.00, 0.00, 1059.99, NULL, NULL);

INSERT INTO "orders" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1499.99, '456 Work Avenue, Work Town, Canada', '支付宝', '已发货', 15.00, 75.00, 0.00, 1589.99, NULL, NULL);

INSERT INTO "orders" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 299.99, '789 Office Lane, Office City, UK', '微信支付', '待支付', 5.00, 15.00, 0.00, 319.99, NULL, NULL);

INSERT INTO "orders" VALUES (4, 2, TO_TIMESTAMP('2023-10-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), 1499.99, '456 Work Avenue, Work Town, Canada', '支付宝', '已完成', 15.00, 75.00, 0.00, 1589.99, NULL, NULL);

INSERT INTO "orders" VALUES (5, 3, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 299.99, '789 Office Lane, Office City, UK', '信用卡', '待支付', 5.00, 15.00, 0.00, 319.99, NULL, NULL);

INSERT INTO "orders" VALUES (6, 2, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60000.00, '789 Office Lane, Office City, UK', '支付宝', '已完成', 5.00, 15.00, 0.00, 60000.00, NULL, NULL);

INSERT INTO "orders" VALUES (7, 2, TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), 60000.00, '789 Office Lane, Office City, UK', '支付宝', '已发货', 5.00, 15.00, 0.00, 60000.00, NULL, NULL);

INSERT INTO "orders" VALUES (1001, 1, TO_TIMESTAMP('2024-08-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 999.99, '北京市朝阳区', '支付宝', '已发货', NULL, NULL, NULL, NULL, NULL, NULL);

INSERT INTO "payments" VALUES (1, 1, TO_TIMESTAMP('2023-10-01 08:05:00', 'YYYY-MM-DD HH24:MI:SS'), '信用卡', 1059.99, 'txn_123456', '成功', '人民币', 'Alice', 'alice@example.com', '+1111111111');

INSERT INTO "payments" VALUES (2, 2, TO_TIMESTAMP('2023-10-01 09:05:00', 'YYYY-MM-DD HH24:MI:SS'), '支付宝', 1589.99, 'txn_654321', '成功', '人民币', 'Bob', 'bob@example.com', '+2222222222');

INSERT INTO "payments" VALUES (3, 3, TO_TIMESTAMP('2023-10-01 10:05:00', 'YYYY-MM-DD HH24:MI:SS'), '微信支付', 319.99, 'txn_987654', '成功', '人民币', 'Charlie', 'charlie@example.com', '+3333333333');

INSERT INTO "payments" VALUES (4, 6, TO_TIMESTAMP('2023-10-01 10:05:00', 'YYYY-MM-DD HH24:MI:SS'), '支付宝', 60000.00, 'txn_987654', '失败', '人民币', 'Charlie', 'charlie@example.com', '+3333333333');

INSERT INTO "products" VALUES (1, 'Smartphone X', TO_CLOB('Latest model with advanced features'), 999.99, 100, 'Electronics', 0.20, 0.01, 1, TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '上架');

INSERT INTO "products" VALUES (2, 'Laptop Pro', TO_CLOB('High-performance laptop for professionals'), 1499.99, 50, 'Electronics', 2.50, 0.05, 2, TO_TIMESTAMP('2023-02-20 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '上架');

INSERT INTO "products" VALUES (3, 'Smartwatch 3', TO_CLOB('Fitness and health tracking smartwatch'), 299.99, 200, 'Wearables', 0.10, 0.01, 3, TO_TIMESTAMP('2023-03-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '上架');

INSERT INTO "products" VALUES (4, 'Smartphone 5', TO_CLOB('Latest model with advanced features'), 9999.99, 5, 'Electronics', 0.20, 0.01, 1, TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '上架');

INSERT INTO "products" VALUES (5, 'Smartphone 1', TO_CLOB('Latest model with advanced features'), 9999.99, 5, '电子产品', 0.20, 0.01, 1, TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '上架');

INSERT INTO "products" VALUES (6, 'Smartphone 8', TO_CLOB('Latest model with advanced features'), 9999.99, 0, '电子产品', 0.20, 0.01, 1, TO_TIMESTAMP('2023-01-15 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '上架');

INSERT INTO "returns" VALUES (1, 1, 1, TO_TIMESTAMP('2023-10-07 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_CLOB('Product not as described'), '已退款', 999.99, '原路退回', 10.00, TO_CLOB('Refund processed'), TO_TIMESTAMP('2023-10-08 12:00:00', 'YYYY-MM-DD HH24:MI:SS'));

INSERT INTO "returns" VALUES (2, 2, 2, TO_TIMESTAMP('2023-10-12 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_CLOB('Product damaged'), '待处理', 1499.99, '银行转账', 15.00, TO_CLOB('Awaiting approval'), NULL);

INSERT INTO "returns" VALUES (3, 3, 3, TO_TIMESTAMP('2023-10-09 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_CLOB('Product not needed'), '待处理', 299.99, '原路退回', 5.00, TO_CLOB('Awaiting approval'), NULL);

INSERT INTO "reviews" VALUES (1, 1, 1, 5, TO_CLOB('Great phone with excellent features!'), TO_TIMESTAMP('2023-10-06 15:00:00', 'YYYY-MM-DD HH24:MI:SS'), 10, 2, '已审核', 'Excellent Product', 'Alice');

INSERT INTO "reviews" VALUES (2, 2, 2, 4, TO_CLOB('Good laptop, but a bit heavy.'), TO_TIMESTAMP('2023-10-11 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 5, 1, '已审核', 'Good but Heavy', 'Bob');

INSERT INTO "reviews" VALUES (3, 3, 3, 3, TO_CLOB('Average smartwatch, battery life could be better.'), TO_TIMESTAMP('2023-10-08 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 3, 0, '未审核', 'Average Product', 'Charlie');

INSERT INTO "shipping" VALUES (1, 1, '快递', TO_TIMESTAMP('2023-10-01 08:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-05 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), '已签收', 'TRK123456', '123 Home Street, Home City, USA', 10.00, '顺丰速运');

INSERT INTO "shipping" VALUES (2, 2, '物流', TO_TIMESTAMP('2023-10-01 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-10 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '已发货', 'TRK654321', '456 Work Avenue, Work Town, Canada', 15.00, '德邦物流');

INSERT INTO "shipping" VALUES (3, 3, '快递', TO_TIMESTAMP('2023-10-01 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-07 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '已发货', 'TRK987654', '789 Office Lane, Office City, UK', 5.00, '圆通速递');

INSERT INTO "shipping" VALUES (4, 7, '快递', TO_TIMESTAMP('2023-10-01 10:30:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-07 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '已发货', 'NULL', '789 Office Lane, Office City, UK', 5.00, '圆通速递');

INSERT INTO "shipping" VALUES (5, 1001, '快递', TO_TIMESTAMP('2024-08-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2024-08-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), NULL, '已发货', NULL, '北京市朝阳区', 20.00, NULL);

INSERT INTO "users" VALUES (1, 'Alice', 'alice@example.com', 'hashedpassword1', '+1111111111', '123 Home Street', 'Home City', 'USA', TO_TIMESTAMP('2023-01-01 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), '普通用户');

INSERT INTO "users" VALUES (2, 'Bob', 'bob@example.com', 'hashedpassword2', '+2222222222', '456 Work Avenue', 'Work Town', 'Canada', TO_TIMESTAMP('2023-02-01 10:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), '普通用户');

INSERT INTO "users" VALUES (3, 'Charlie', 'charlie@example.com', 'hashedpassword3', '+3333333333', '789 Office Lane', 'Office City', 'UK', TO_TIMESTAMP('2023-03-01 11:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2023-10-01 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), '管理员');
