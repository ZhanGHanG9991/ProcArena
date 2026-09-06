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
-- Name: historicaldataanalysis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.historicaldataanalysis (
    id integer NOT NULL,
    eventtype character varying(100),
    analysistime character varying(20),
    datastarttime character varying(20),
    dataendtime character varying(20),
    totalevents integer,
    averageseverity numeric(5,2),
    maxseverity integer,
    minseverity integer,
    falsealarmrate numeric(5,2),
    analysisresult text
);


ALTER TABLE public.historicaldataanalysis OWNER TO postgres;

--
-- Name: warningevent; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warningevent (
    id integer NOT NULL,
    eventtype character varying(100),
    eventtime character varying(20),
    location character varying(255),
    severitylevel integer,
    latitude numeric(10,6),
    longitude numeric(10,6),
    radiuskm numeric(10,2),
    populationaffected integer,
    estimateddamageusd numeric(15,2),
    eventdescription text
);


ALTER TABLE public.warningevent OWNER TO postgres;

--
-- Name: warningnotificationrecord; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warningnotificationrecord (
    id integer NOT NULL,
    eventid integer,
    triggerid integer,
    notificationtime character varying(20),
    recipienttype character varying(100),
    recipientcount integer,
    notificationmethod character varying(100),
    notificationcontent text,
    isacknowledged smallint,
    acknowledgedtime character varying(20),
    notificationstatus character varying(50)
);


ALTER TABLE public.warningnotificationrecord OWNER TO postgres;

--
-- Name: warningrule; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warningrule (
    id integer NOT NULL,
    rulename character varying(100),
    eventtype character varying(100),
    thresholdvalue numeric(15,2),
    thresholdunit character varying(50),
    conditionoperator character varying(10),
    severitylevel integer,
    actiontype character varying(100),
    ruledescription text,
    isactive smallint
);


ALTER TABLE public.warningrule OWNER TO postgres;

--
-- Name: warningtriggerrecord; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.warningtriggerrecord (
    id integer NOT NULL,
    eventid integer,
    ruleid integer,
    triggertime character varying(20),
    triggervalue numeric(15,2),
    triggerunit character varying(50),
    severitylevel integer,
    actiontaken character varying(255),
    isfalsealarm smallint,
    triggerdescription text
);


ALTER TABLE public.warningtriggerrecord OWNER TO postgres;

--
-- Data for Name: carbon_emissions; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.carbon_emissions (id, emission_factor, annual_emissions_tonnes) FROM stdin;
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
-- Data for Name: historicaldataanalysis; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.historicaldataanalysis (id, eventtype, analysistime, datastarttime, dataendtime, totalevents, averageseverity, maxseverity, minseverity, falsealarmrate, analysisresult) FROM stdin;
1	地震	\N	2024-01-01	2025-05-31	128	6.00	\N	\N	5.00	震级6.0-6.9级地震响应策略：\n1. 启动Ⅱ级应急响应\n2. 重点防御区建筑物安全排查\n3. 生命线工程应急保障方案
2	洪水	\N	2024-05-01	2025-06-01	28	7.00	\N	\N	\N	长江中游洪水传播模型：\n1. 洪峰传播速度5m/s\n2. 100km传播时间5.56小时\n3. 影响半径25km
3	海啸	\N	\N	\N	\N	\N	10	\N	\N	特大海啸分析报告：\n1. 破坏性波浪传播模型\n2. 海岸带淹没风险评估\n3. 跨洋预警系统响应方案
4	核泄漏	\N	2020-01-01	2025-06-01	3	\N	10	\N	0.10	核泄漏等级INES 7级响应方案：\n1. 立即启动50km撤离计划\n2. 碘片分发半径100km\n3. 建立三级污染控制区\n\n长期影响评估：\n• 生态恢复周期>300年\n• 致癌风险增加37倍\n• 土地禁用期≥60年
5	火山喷发	\N	2023-03-01	2025-05-30	\N	\N	9	\N	\N	富士山级火山喷发分析：\n1. 500km扩散时间13.89小时\n2. 浓度衰减至初始值0.074%\n3. 航空危险半径1200km
6	龙卷风	\N	2024-05-01	2025-05-31	12	\N	8	\N	2.00	EF4级龙卷风应急响应方案：\n1. 启动30分钟预警机制\n2. 建立三级避难体系\n3. 实施交通熔断措施\n\n灾害特征：\n• 风速267-322km/h\n• 建筑物完全摧毁\n• 汽车抛掷距离>100m
7	洪水	\N	2024-07-01	2025-06-15	8	5.00	\N	\N	\N	长江流域洪水事件分析：\n1. 50km传播时间6小时56分\n2. 洪水锋面高度3.5m\n3. 淹没面积预估120km²
8	火灾	\N	2025-01-01	2025-06-15	9	4.00	\N	\N	3.00	工业区火灾三级响应方案：\n1. 启动200m安全隔离区\n2. 部署泡沫灭火系统\n3. 开启厂房排烟装置\n4. 伤员分类救治流程\n\n灾后改进：\n• 热成像误报校准\n• 防火间距增加至15m
9	火灾	\N	2025-03-01	2025-06-15	6	3.00	\N	\N	1.00	商业综合体火灾二级响应方案：\n1. 启动100m警戒范围\n2. 部署干粉灭火装置\n3. 实施垂直疏散方案\n4. 启动排烟联动系统\n\n改进措施：\n• 优化烟雾探测器灵敏度\n• 增加防火分区至每500㎡
\.


--
-- Data for Name: warningevent; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warningevent (id, eventtype, eventtime, location, severitylevel, latitude, longitude, radiuskm, populationaffected, estimateddamageusd, eventdescription) FROM stdin;
1	Flood	2023-10-01 14:30:00	Yangtze River Basin	8	30.123456	114.567890	50.00	100000	5000000.00	Heavy rainfall caused severe flooding in the Yangtze River Basin.
2	Earthquake	2023-09-25 08:15:00	Sichuan Province	9	31.234567	103.456789	100.00	500000	10000000.00	A 7.0 magnitude earthquake struck Sichuan Province, causing widespread damage.
3	Wildfire	2023-08-15 12:45:00	California, USA	7	36.654321	-118.987654	75.00	20000	2000000.00	A wildfire broke out in California, destroying thousands of acres of forest.
4	Tornado	2023-07-10 16:20:00	Oklahoma, USA	6	35.987654	-97.123456	30.00	15000	1500000.00	A tornado touched down in Oklahoma, causing significant damage to homes and infrastructure.
5	Tsunami	2023-06-05 09:00:00	Pacific Coast, Japan	10	38.123456	142.654321	200.00	1000000	50000000.00	A powerful tsunami hit the Pacific Coast of Japan following an undersea earthquake.
6	Landslide	2023-05-20 11:10:00	Himalayas, Nepal	7	27.987654	85.123456	20.00	5000	1000000.00	Heavy rains triggered a landslide in the Himalayan region of Nepal.
7	Volcanic Eruption	2023-04-15 18:30:00	Mount Etna, Italy	8	37.734567	15.004321	50.00	10000	3000000.00	Mount Etna erupted, causing ash clouds and evacuations in nearby towns.
8	地震	2024-03-15 10:00:00	四川成都	7	30.658900	104.063400	10.00	50000	1000000.00	一次中等强度地震
9	火灾	2024-03-15 14:30:00	上海某工厂	8	31.230456	121.443210	2.00	1000	500000.00	工业区大型仓库火灾
10	洪水	2024-03-15 08:00:00	湖南长沙	9	28.123456	113.456789	5.00	20000	10000000.00	强降雨引发城市内涝
11	地震	2024-03-15 10:00:00	四川成都	7	30.658900	104.063400	10.00	50000	1000000.00	一次中等强度地震
12	火灾	2024-03-15 14:30:00	上海某工厂	8	31.230456	121.443210	2.00	1000	500000.00	工业区大型仓库火灾
13	洪水	2024-03-15 08:00:00	湖南长沙	9	28.123456	113.456789	5.00	20000	10000000.00	强降雨引发城市内涝
14	火山喷发	2024-04-01 09:00:00	日本富士山	10	35.360000	138.727000	500.00	100000	1000000000.00	大规模火山喷发导致火山灰扩散
88888	火山喷发	2025-06-16 19:22:00	环太平洋火山带测试点	8	35.360600	138.727400	50.00	120000	5000000000.00	测试用火山喷发事件：扩散速度10m/s
99999	海啸	2025-06-16 14:42:00	太平洋测试海域	9	35.689500	139.691700	200.00	5000000	10000000000.00	测试用海啸事件数据
999999	地震	2025-06-16 19:44:00	日本东京都千代田区	7	35.689500	139.691700	100.00	1000000	10000000000.00	M6.5级地震，震源深度10公里，走滑型断层活动
\.


--
-- Data for Name: warningnotificationrecord; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warningnotificationrecord (id, eventid, triggerid, notificationtime, recipienttype, recipientcount, notificationmethod, notificationcontent, isacknowledged, acknowledgedtime, notificationstatus) FROM stdin;
1	1	1	2023-10-01 15:05:00	Public	100000	SMS	Flood warning: Water level has exceeded 10 meters. Please evacuate immediately.	1	2023-10-01 15:10:00	Success
2	2	2	2023-09-25 08:35:00	Government	500	Email	Earthquake alert: A 6.5 magnitude earthquake has been detected. Evacuation orders issued.	1	2023-09-25 08:40:00	Success
3	3	3	2023-08-15 13:05:00	Public	20000	Broadcast	Wildfire alert: A wildfire has spread over 1200 acres. Stay indoors and avoid affected areas.	1	2023-08-15 13:10:00	Success
4	4	4	2023-07-10 16:35:00	Public	15000	SMS	Tornado warning: Wind speeds have exceeded 220 km/h. Take shelter immediately.	0	\N	Pending
5	5	5	2023-06-05 09:35:00	Public	1000000	Broadcast	Tsunami alert: Wave height has reached 6 meters. Evacuate coastal areas immediately.	1	2023-06-05 09:40:00	Success
6	6	6	2023-05-20 11:35:00	Government	1000	Email	Landslide warning: Rainfall has exceeded 60 mm in landslide-prone areas. Roads are blocked.	1	2023-05-20 11:40:00	Success
7	7	7	2023-04-15 19:05:00	Public	50000	SMS	Volcanic eruption alert: Volcanic explosivity index (VEI) has reached 4.5. Evacuate nearby towns.	1	2023-04-15 19:10:00	Success
8	\N	\N	2025-06-18 16:30:00	公众	50000	广播	\N	\N	\N	\N
9	\N	\N	2025-06-18 15:45:00	企业	20	邮件	\N	\N	\N	\N
10	\N	\N	2025-06-18 17:10:00	政府	1	短信	\N	\N	\N	\N
11	\N	\N	2025-06-18 16:30:00	公众	50000	广播	\N	\N	\N	\N
12	\N	\N	2025-06-18 15:45:00	企业	20	邮件	\N	\N	\N	\N
13	\N	\N	2025-06-18 17:10:00	政府	1	短信	\N	\N	\N	\N
14	\N	\N	2025-06-18 16:30:00	公众	50000	广播	\N	\N	\N	\N
15	\N	\N	2025-06-18 15:45:00	企业	20	邮件	\N	\N	\N	\N
16	\N	\N	2025-06-18 17:10:00	政府	1	短信	\N	\N	\N	\N
17	\N	\N	2025-06-18 17:00:00	公众	250000	短信	【市应急局】高温红色预警：今日最高气温将达40℃，请避免户外活动，注意防暑降温。	\N	\N	成功
18	\N	\N	2025-06-18 16:30:00	政府	50	短信	应急指挥部指令：立即启动高温Ⅲ级应急响应	\N	\N	成功
19	\N	\N	2025-06-18 17:15:00	企业	300	APP推送	生产安全提示：高温期间制冷设备满负荷运行通知	\N	\N	待发送
20	\N	\N	2025-06-18 17:00:00	公众	5000000	广播	【国家应急中心】台风"海燕"将于3小时后登陆，中心风力16级	\N	\N	\N
21	\N	\N	2025-06-18 17:30:00	公众	10000	短信	高温红色预警：户外活动暂停	\N	\N	\N
22	\N	\N	2025-06-18 17:35:00	政府	200	短信	防汛应急响应通知	\N	\N	\N
23	\N	\N	2025-06-18 17:40:00	企业	1500	邮件	生产安全通告	\N	\N	\N
24	\N	\N	2025-06-18 17:30:00	企业	1500	邮件	【国家应急管理部】暴雨红色预警通知\n\n根据气象监测，未来6小时将出现200mm以上特大暴雨：\n1. 立即停止户外作业\n2. 启动防汛应急预案Ⅲ级响应\n3. 检查排水系统\n4. 重要设备转移至安全高程\n5. 于18:00前反馈准备情况至yjyj@emergency.gov.cn	\N	\N	\N
25	\N	\N	2025-06-18 17:45:00	公众	1000000	广播	台风"青鸾"路径更新：预计19日03时登陆，中心风力升至15级	\N	\N	\N
26	\N	\N	2025-06-18 17:50:00	政府	200	广播	防汛应急响应升级至Ⅱ级	\N	\N	\N
27	\N	\N	2025-06-18 18:00:00	企业	5000	卫星	跨区域电力调度指令	\N	\N	\N
28	\N	\N	2025-06-18 17:45:00	公众	1000000	广播	台风"青鸾"路径更新：预计19日03时登陆，中心风力升至15级	\N	\N	\N
29	\N	\N	2025-06-18 17:50:00	政府	200	广播	防汛应急响应升级至Ⅱ级	\N	\N	\N
30	\N	\N	2025-06-18 18:00:00	企业	5000	卫星	跨区域电力调度指令	\N	\N	\N
31	\N	\N	2025-06-18 18:15:00	政府	385	短信	【省应急厅】地质灾害Ⅰ级响应：立即启动省-市-县三级指挥部，2小时内上报救援方案	\N	\N	\N
\.


--
-- Data for Name: warningrule; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warningrule (id, rulename, eventtype, thresholdvalue, thresholdunit, conditionoperator, severitylevel, actiontype, ruledescription, isactive) FROM stdin;
1	FloodWarning	Flood	10.00	meters	>	8	Notify Authorities	Triggered when water level exceeds 10 meters.	1
2	EarthquakeAlert	Earthquake	6.00	magnitude	>=	9	Evacuate Area	Triggered when earthquake magnitude is 6.0 or higher.	1
3	WildfireDetection	Wildfire	1000.00	acres	>	7	Deploy Firefighters	Triggered when wildfire area exceeds 1000 acres.	1
4	TornadoWarning	Tornado	200.00	km/h	>	6	Issue Tornado Alert	Triggered when wind speed exceeds 200 km/h.	1
5	TsunamiAlert	Tsunami	5.00	meters	>	10	Evacuate Coastal Areas	Triggered when tsunami wave height exceeds 5 meters.	1
6	LandslideWarning	Landslide	50.00	mm	>	7	Block Roads	Triggered when rainfall exceeds 50 mm in landslide-prone areas.	1
7	VolcanicEruptionAlert	Volcanic Eruption	4.00	VEI	>=	8	Evacuate Nearby Towns	Triggered when volcanic explosivity index (VEI) is 4 or higher.	1
8	\N	洪水	\N	\N	\N	8	启动Ⅱ级应急响应；疏散低洼地区居民；调拨救援物资；部署抢险队伍；发布避灾指南；协调军队支援；设立临时安置点；切断危险区域电力与燃气供应	\N	\N
9	\N	龙卷风	\N	\N	\N	6	发布黄色预警；提醒公众关注天气变化；加固户外设施；关闭高风险区域；准备应急物资；组织社区避险演练；协调救援力量待命	\N	\N
10	\N	洪水	\N	\N	\N	8	启动Ⅱ级应急响应；组织群众转移避险；调拨救援物资；部署抢险队伍；切断电力与燃气供应；设立临时安置点；发布实时汛情通报；协调军队参与救援	\N	\N
11	\N	洪水	\N	\N	\N	8	启动Ⅱ级应急响应；组织群众转移避险；调拨救援物资；部署抢险队伍；切断电力与燃气供应；设立临时安置点；发布实时汛情通报；协调军队参与救援	\N	\N
12	\N	台风	\N	\N	\N	5	发布蓝色预警；提醒公众关注天气变化；检查排水系统；加固户外设施；准备应急物资；组织社区防风演练	\N	\N
13	\N	地震	\N	\N	\N	7	发布橙色预警；启动Ⅲ级应急响应；组织群众避险疏散；检查建筑物安全；切断危险区域电力与燃气；准备救援物资；协调消防和医疗力量待命	\N	\N
14	\N	核泄漏	\N	\N	\N	10	启动红色预警；发布紧急疏散令；划定隔离区；派遣专业救援队；调拨防辐射物资；切断区域交通；实施空气与水源实时监测；组织国际援助；建立长期生态监测机制	\N	\N
15	\N	洪水	500.00	\N	\N	7	发布黄色预警；加强河流水位监测；准备应急物资；通知低洼地区居民做好转移准备	\N	\N
16	\N	火灾	1000.00	\N	\N	8	立即组织人员疏散；切断电力与燃气供应；启动自动喷淋系统；通知消防部门；广播引导群众撤离；封锁现场防止二次伤害	\N	\N
17	\N	火灾	1000.00	\N	\N	8	疏散	\N	\N
18	\N	地震	5.00	\N	\N	7	发布黄色预警；启动Ⅲ级应急响应；检查建筑物安全；准备应急物资	\N	\N
19	\N	海啸	10.00	\N	\N	9	发布红色预警；立即组织沿海居民撤离至高地；关闭低洼地区交通；切断电力与燃气供应；协调救援队伍集结；广播和短信通知群众避险	\N	\N
20	\N	海啸	10.00	\N	\N	9	疏散	\N	\N
21	\N	洪水	500.00	\N	\N	7	发布黄色预警；加强河流水位监测；准备应急物资；通知低洼地区居民做好转移准备	\N	\N
22	\N	火灾	100.00	\N	\N	5	通知	\N	\N
\.


--
-- Data for Name: warningtriggerrecord; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.warningtriggerrecord (id, eventid, ruleid, triggertime, triggervalue, triggerunit, severitylevel, actiontaken, isfalsealarm, triggerdescription) FROM stdin;
1	1	1	2023-10-01 15:00:00	12.50	meters	8	Notified local authorities and issued flood warnings.	0	Water level exceeded the threshold of 10 meters.
2	2	2	2023-09-25 08:30:00	6.50	magnitude	9	Evacuation orders issued for affected areas.	0	Earthquake magnitude exceeded the threshold of 6.0.
3	3	3	2023-08-15 13:00:00	1200.00	acres	7	Firefighters deployed to contain the wildfire.	0	Wildfire area exceeded the threshold of 1000 acres.
4	4	4	2023-07-10 16:30:00	220.00	km/h	6	Tornado alert issued and residents advised to take shelter.	0	Wind speed exceeded the threshold of 200 km/h.
5	5	5	2023-06-05 09:30:00	6.00	meters	10	Coastal areas evacuated and tsunami warnings issued.	0	Tsunami wave height exceeded the threshold of 5 meters.
6	6	6	2023-05-20 11:30:00	60.00	mm	7	Roads blocked and residents advised to stay indoors.	0	Rainfall exceeded the threshold of 50 mm in landslide-prone areas.
7	7	7	2023-04-15 19:00:00	4.50	VEI	8	Nearby towns evacuated and airspace closed.	0	Volcanic explosivity index (VEI) exceeded the threshold of 4.
8	\N	\N	2025-06-18 10:30:00	500.00	毫米	6	\N	\N	\N
9	\N	\N	2025-06-18 12:45:00	750.00	毫米	7	\N	\N	\N
10	\N	\N	2025-06-18 14:00:00	1000.00	毫米	8	\N	\N	\N
11	\N	\N	2025-06-18 13:15:00	850.00	毫米	7	\N	\N	\N
12	1	\N	2025-06-18 14:35:00	100.00	摄氏度	9	厂区人员疏散	\N	\N
13	1	\N	2025-06-18 14:40:00	110.50	摄氏度	10	启动冷却系统	\N	\N
14	2	\N	2025-06-18 08:20:00	85.00	摄氏度	8	设置防火隔离带	\N	\N
15	3	\N	2025-06-18 16:45:00	42.50	摄氏度	7	开放避暑中心	\N	\N
16	1	\N	2025-06-18 14:35:00	100.00	摄氏度	9	疏散	\N	\N
17	1	\N	2025-06-18 14:40:00	110.50	摄氏度	10	启动冷却系统	\N	\N
18	2	\N	2025-06-18 08:20:00	85.00	摄氏度	8	设置防火隔离带	\N	\N
19	3	\N	2025-06-18 16:45:00	42.50	摄氏度	7	开放避暑中心	\N	\N
20	1	\N	2025-06-18 14:15:00	100.00	毫米	8	启动城市防洪响应	\N	\N
21	1	\N	2025-06-18 14:30:00	120.50	毫米	9	地铁停运	\N	\N
22	2	\N	2025-06-18 11:00:00	85.00	毫米	7	渔船回港避风	\N	\N
23	1	\N	2025-06-18 16:00:00	50.00	摄氏度	8	通知应急管理部	\N	\N
24	1	\N	2025-06-18 16:15:00	55.50	摄氏度	9	启动冷却系统	\N	\N
25	1	\N	2025-06-18 16:30:00	60.00	摄氏度	10	全员疏散	\N	\N
26	1	\N	2025-06-18 16:00:00	50.00	摄氏度	8	通知	\N	\N
27	1	\N	2025-06-18 16:15:00	55.50	摄氏度	9	启动冷却系统	\N	\N
28	1	\N	2025-06-18 16:30:00	60.00	摄氏度	10	全员疏散	\N	\N
\.


--
-- Name: carbon_emissions carbon_emissions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.carbon_emissions
    ADD CONSTRAINT carbon_emissions_pkey PRIMARY KEY (id);


--
-- Name: fuzzy_membership fuzzy_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fuzzy_membership
    ADD CONSTRAINT fuzzy_membership_pkey PRIMARY KEY (id);


--
-- Name: historicaldataanalysis historicaldataanalysis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.historicaldataanalysis
    ADD CONSTRAINT historicaldataanalysis_pkey PRIMARY KEY (id);


--
-- Name: warningevent warningevent_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warningevent
    ADD CONSTRAINT warningevent_pkey PRIMARY KEY (id);


--
-- Name: warningnotificationrecord warningnotificationrecord_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warningnotificationrecord
    ADD CONSTRAINT warningnotificationrecord_pkey PRIMARY KEY (id);


--
-- Name: warningrule warningrule_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warningrule
    ADD CONSTRAINT warningrule_pkey PRIMARY KEY (id);


--
-- Name: warningtriggerrecord warningtriggerrecord_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.warningtriggerrecord
    ADD CONSTRAINT warningtriggerrecord_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

