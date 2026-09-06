CREATE TABLE "historicaldataanalysis" (
    "id" NUMBER NOT NULL,
    "eventtype" VARCHAR2(100 CHAR),
    "analysistime" VARCHAR2(20 CHAR),
    "datastarttime" VARCHAR2(20 CHAR),
    "dataendtime" VARCHAR2(20 CHAR),
    "totalevents" NUMBER,
    "averageseverity" NUMBER(5,2),
    "maxseverity" NUMBER,
    "minseverity" NUMBER,
    "falsealarmrate" NUMBER(5,2),
    "analysisresult" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "warningevent" (
    "id" NUMBER NOT NULL,
    "eventtype" VARCHAR2(100 CHAR),
    "eventtime" VARCHAR2(20 CHAR),
    "location" VARCHAR2(255 CHAR),
    "severitylevel" NUMBER,
    "latitude" NUMBER(10,6),
    "longitude" NUMBER(10,6),
    "radiuskm" NUMBER(10,2),
    "populationaffected" NUMBER,
    "estimateddamageusd" NUMBER(15,2),
    "eventdescription" CLOB,
    PRIMARY KEY ("id")
);

CREATE TABLE "warningnotificationrecord" (
    "id" NUMBER NOT NULL,
    "eventid" NUMBER,
    "triggerid" NUMBER,
    "notificationtime" VARCHAR2(20 CHAR),
    "recipienttype" VARCHAR2(100 CHAR),
    "recipientcount" NUMBER,
    "notificationmethod" VARCHAR2(100 CHAR),
    "notificationcontent" CLOB,
    "isacknowledged" NUMBER,
    "acknowledgedtime" VARCHAR2(20 CHAR),
    "notificationstatus" VARCHAR2(50 CHAR),
    PRIMARY KEY ("id")
);

CREATE TABLE "warningrule" (
    "id" NUMBER NOT NULL,
    "rulename" VARCHAR2(100 CHAR),
    "eventtype" VARCHAR2(100 CHAR),
    "thresholdvalue" NUMBER(15,2),
    "thresholdunit" VARCHAR2(50 CHAR),
    "conditionoperator" VARCHAR2(10 CHAR),
    "severitylevel" NUMBER,
    "actiontype" VARCHAR2(100 CHAR),
    "ruledescription" CLOB,
    "isactive" NUMBER,
    PRIMARY KEY ("id")
);

CREATE TABLE "warningtriggerrecord" (
    "id" NUMBER NOT NULL,
    "eventid" NUMBER,
    "ruleid" NUMBER,
    "triggertime" VARCHAR2(20 CHAR),
    "triggervalue" NUMBER(15,2),
    "triggerunit" VARCHAR2(50 CHAR),
    "severitylevel" NUMBER,
    "actiontaken" VARCHAR2(255 CHAR),
    "isfalsealarm" NUMBER,
    "triggerdescription" CLOB,
    PRIMARY KEY ("id")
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

INSERT INTO "historicaldataanalysis" VALUES (1, '地震', NULL, '2024-01-01', '2025-05-31', 128, 6.00, NULL, NULL, 5.00, TO_CLOB('震级6.0-6.9级地震响应策略：
1. 启动Ⅱ级应急响应
2. 重点防御区建筑物安全排查
3. 生命线工程应急保障方案'));

INSERT INTO "historicaldataanalysis" VALUES (2, '洪水', NULL, '2024-05-01', '2025-06-01', 28, 7.00, NULL, NULL, NULL, TO_CLOB('长江中游洪水传播模型：
1. 洪峰传播速度5m/s
2. 100km传播时间5.56小时
3. 影响半径25km'));

INSERT INTO "historicaldataanalysis" VALUES (3, '海啸', NULL, NULL, NULL, NULL, NULL, 10, NULL, NULL, TO_CLOB('特大海啸分析报告：
1. 破坏性波浪传播模型
2. 海岸带淹没风险评估
3. 跨洋预警系统响应方案'));

INSERT INTO "historicaldataanalysis" VALUES (4, '核泄漏', NULL, '2020-01-01', '2025-06-01', 3, NULL, 10, NULL, 0.10, TO_CLOB('核泄漏等级INES 7级响应方案：
1. 立即启动50km撤离计划
2. 碘片分发半径100km
3. 建立三级污染控制区

长期影响评估：
• 生态恢复周期>300年
• 致癌风险增加37倍
• 土地禁用期≥60年'));

INSERT INTO "historicaldataanalysis" VALUES (5, '火山喷发', NULL, '2023-03-01', '2025-05-30', NULL, NULL, 9, NULL, NULL, TO_CLOB('富士山级火山喷发分析：
1. 500km扩散时间13.89小时
2. 浓度衰减至初始值0.074%
3. 航空危险半径1200km'));

INSERT INTO "historicaldataanalysis" VALUES (6, '龙卷风', NULL, '2024-05-01', '2025-05-31', 12, NULL, 8, NULL, 2.00, TO_CLOB('EF4级龙卷风应急响应方案：
1. 启动30分钟预警机制
2. 建立三级避难体系
3. 实施交通熔断措施

灾害特征：
• 风速267-322km/h
• 建筑物完全摧毁
• 汽车抛掷距离>100m'));

INSERT INTO "historicaldataanalysis" VALUES (7, '洪水', NULL, '2024-07-01', '2025-06-15', 8, 5.00, NULL, NULL, NULL, TO_CLOB('长江流域洪水事件分析：
1. 50km传播时间6小时56分
2. 洪水锋面高度3.5m
3. 淹没面积预估120km²'));

INSERT INTO "historicaldataanalysis" VALUES (8, '火灾', NULL, '2025-01-01', '2025-06-15', 9, 4.00, NULL, NULL, 3.00, TO_CLOB('工业区火灾三级响应方案：
1. 启动200m安全隔离区
2. 部署泡沫灭火系统
3. 开启厂房排烟装置
4. 伤员分类救治流程

灾后改进：
• 热成像误报校准
• 防火间距增加至15m'));

INSERT INTO "historicaldataanalysis" VALUES (9, '火灾', NULL, '2025-03-01', '2025-06-15', 6, 3.00, NULL, NULL, 1.00, TO_CLOB('商业综合体火灾二级响应方案：
1. 启动100m警戒范围
2. 部署干粉灭火装置
3. 实施垂直疏散方案
4. 启动排烟联动系统

改进措施：
• 优化烟雾探测器灵敏度
• 增加防火分区至每500㎡'));

INSERT INTO "warningevent" VALUES (1, 'Flood', '2023-10-01 14:30:00', 'Yangtze River Basin', 8, 30.123456, 114.567890, 50.00, 100000, 5000000.00, TO_CLOB('Heavy rainfall caused severe flooding in the Yangtze River Basin.'));

INSERT INTO "warningevent" VALUES (2, 'Earthquake', '2023-09-25 08:15:00', 'Sichuan Province', 9, 31.234567, 103.456789, 100.00, 500000, 10000000.00, TO_CLOB('A 7.0 magnitude earthquake struck Sichuan Province, causing widespread damage.'));

INSERT INTO "warningevent" VALUES (3, 'Wildfire', '2023-08-15 12:45:00', 'California, USA', 7, 36.654321, -118.987654, 75.00, 20000, 2000000.00, TO_CLOB('A wildfire broke out in California, destroying thousands of acres of forest.'));

INSERT INTO "warningevent" VALUES (4, 'Tornado', '2023-07-10 16:20:00', 'Oklahoma, USA', 6, 35.987654, -97.123456, 30.00, 15000, 1500000.00, TO_CLOB('A tornado touched down in Oklahoma, causing significant damage to homes and infrastructure.'));

INSERT INTO "warningevent" VALUES (5, 'Tsunami', '2023-06-05 09:00:00', 'Pacific Coast, Japan', 10, 38.123456, 142.654321, 200.00, 1000000, 50000000.00, TO_CLOB('A powerful tsunami hit the Pacific Coast of Japan following an undersea earthquake.'));

INSERT INTO "warningevent" VALUES (6, 'Landslide', '2023-05-20 11:10:00', 'Himalayas, Nepal', 7, 27.987654, 85.123456, 20.00, 5000, 1000000.00, TO_CLOB('Heavy rains triggered a landslide in the Himalayan region of Nepal.'));

INSERT INTO "warningevent" VALUES (7, 'Volcanic Eruption', '2023-04-15 18:30:00', 'Mount Etna, Italy', 8, 37.734567, 15.004321, 50.00, 10000, 3000000.00, TO_CLOB('Mount Etna erupted, causing ash clouds and evacuations in nearby towns.'));

INSERT INTO "warningevent" VALUES (8, '地震', '2024-03-15 10:00:00', '四川成都', 7, 30.658900, 104.063400, 10.00, 50000, 1000000.00, TO_CLOB('一次中等强度地震'));

INSERT INTO "warningevent" VALUES (9, '火灾', '2024-03-15 14:30:00', '上海某工厂', 8, 31.230456, 121.443210, 2.00, 1000, 500000.00, TO_CLOB('工业区大型仓库火灾'));

INSERT INTO "warningevent" VALUES (10, '洪水', '2024-03-15 08:00:00', '湖南长沙', 9, 28.123456, 113.456789, 5.00, 20000, 10000000.00, TO_CLOB('强降雨引发城市内涝'));

INSERT INTO "warningevent" VALUES (11, '地震', '2024-03-15 10:00:00', '四川成都', 7, 30.658900, 104.063400, 10.00, 50000, 1000000.00, TO_CLOB('一次中等强度地震'));

INSERT INTO "warningevent" VALUES (12, '火灾', '2024-03-15 14:30:00', '上海某工厂', 8, 31.230456, 121.443210, 2.00, 1000, 500000.00, TO_CLOB('工业区大型仓库火灾'));

INSERT INTO "warningevent" VALUES (13, '洪水', '2024-03-15 08:00:00', '湖南长沙', 9, 28.123456, 113.456789, 5.00, 20000, 10000000.00, TO_CLOB('强降雨引发城市内涝'));

INSERT INTO "warningevent" VALUES (14, '火山喷发', '2024-04-01 09:00:00', '日本富士山', 10, 35.360000, 138.727000, 500.00, 100000, 1000000000.00, TO_CLOB('大规模火山喷发导致火山灰扩散'));

INSERT INTO "warningevent" VALUES (88888, '火山喷发', '2025-06-16 19:22:00', '环太平洋火山带测试点', 8, 35.360600, 138.727400, 50.00, 120000, 5000000000.00, TO_CLOB('测试用火山喷发事件：扩散速度10m/s'));

INSERT INTO "warningevent" VALUES (99999, '海啸', '2025-06-16 14:42:00', '太平洋测试海域', 9, 35.689500, 139.691700, 200.00, 5000000, 10000000000.00, TO_CLOB('测试用海啸事件数据'));

INSERT INTO "warningevent" VALUES (999999, '地震', '2025-06-16 19:44:00', '日本东京都千代田区', 7, 35.689500, 139.691700, 100.00, 1000000, 10000000000.00, TO_CLOB('M6.5级地震，震源深度10公里，走滑型断层活动'));

INSERT INTO "warningnotificationrecord" VALUES (1, 1, 1, '2023-10-01 15:05:00', 'Public', 100000, 'SMS', TO_CLOB('Flood warning: Water level has exceeded 10 meters. Please evacuate immediately.'), 1, '2023-10-01 15:10:00', 'Success');

INSERT INTO "warningnotificationrecord" VALUES (2, 2, 2, '2023-09-25 08:35:00', 'Government', 500, 'Email', TO_CLOB('Earthquake alert: A 6.5 magnitude earthquake has been detected. Evacuation orders issued.'), 1, '2023-09-25 08:40:00', 'Success');

INSERT INTO "warningnotificationrecord" VALUES (3, 3, 3, '2023-08-15 13:05:00', 'Public', 20000, 'Broadcast', TO_CLOB('Wildfire alert: A wildfire has spread over 1200 acres. Stay indoors and avoid affected areas.'), 1, '2023-08-15 13:10:00', 'Success');

INSERT INTO "warningnotificationrecord" VALUES (4, 4, 4, '2023-07-10 16:35:00', 'Public', 15000, 'SMS', TO_CLOB('Tornado warning: Wind speeds have exceeded 220 km/h. Take shelter immediately.'), 0, NULL, 'Pending');

INSERT INTO "warningnotificationrecord" VALUES (5, 5, 5, '2023-06-05 09:35:00', 'Public', 1000000, 'Broadcast', TO_CLOB('Tsunami alert: Wave height has reached 6 meters. Evacuate coastal areas immediately.'), 1, '2023-06-05 09:40:00', 'Success');

INSERT INTO "warningnotificationrecord" VALUES (6, 6, 6, '2023-05-20 11:35:00', 'Government', 1000, 'Email', TO_CLOB('Landslide warning: Rainfall has exceeded 60 mm in landslide-prone areas. Roads are blocked.'), 1, '2023-05-20 11:40:00', 'Success');

INSERT INTO "warningnotificationrecord" VALUES (7, 7, 7, '2023-04-15 19:05:00', 'Public', 50000, 'SMS', TO_CLOB('Volcanic eruption alert: Volcanic explosivity index (VEI) has reached 4.5. Evacuate nearby towns.'), 1, '2023-04-15 19:10:00', 'Success');

INSERT INTO "warningnotificationrecord" VALUES (8, NULL, NULL, '2025-06-18 16:30:00', '公众', 50000, '广播', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (9, NULL, NULL, '2025-06-18 15:45:00', '企业', 20, '邮件', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (10, NULL, NULL, '2025-06-18 17:10:00', '政府', 1, '短信', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (11, NULL, NULL, '2025-06-18 16:30:00', '公众', 50000, '广播', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (12, NULL, NULL, '2025-06-18 15:45:00', '企业', 20, '邮件', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (13, NULL, NULL, '2025-06-18 17:10:00', '政府', 1, '短信', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (14, NULL, NULL, '2025-06-18 16:30:00', '公众', 50000, '广播', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (15, NULL, NULL, '2025-06-18 15:45:00', '企业', 20, '邮件', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (16, NULL, NULL, '2025-06-18 17:10:00', '政府', 1, '短信', NULL, NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (17, NULL, NULL, '2025-06-18 17:00:00', '公众', 250000, '短信', TO_CLOB('【市应急局】高温红色预警：今日最高气温将达40℃，请避免户外活动，注意防暑降温。'), NULL, NULL, '成功');

INSERT INTO "warningnotificationrecord" VALUES (18, NULL, NULL, '2025-06-18 16:30:00', '政府', 50, '短信', TO_CLOB('应急指挥部指令：立即启动高温Ⅲ级应急响应'), NULL, NULL, '成功');

INSERT INTO "warningnotificationrecord" VALUES (19, NULL, NULL, '2025-06-18 17:15:00', '企业', 300, 'APP推送', TO_CLOB('生产安全提示：高温期间制冷设备满负荷运行通知'), NULL, NULL, '待发送');

INSERT INTO "warningnotificationrecord" VALUES (20, NULL, NULL, '2025-06-18 17:00:00', '公众', 5000000, '广播', TO_CLOB('【国家应急中心】台风"海燕"将于3小时后登陆，中心风力16级'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (21, NULL, NULL, '2025-06-18 17:30:00', '公众', 10000, '短信', TO_CLOB('高温红色预警：户外活动暂停'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (22, NULL, NULL, '2025-06-18 17:35:00', '政府', 200, '短信', TO_CLOB('防汛应急响应通知'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (23, NULL, NULL, '2025-06-18 17:40:00', '企业', 1500, '邮件', TO_CLOB('生产安全通告'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (24, NULL, NULL, '2025-06-18 17:30:00', '企业', 1500, '邮件', TO_CLOB('【国家应急管理部】暴雨红色预警通知

根据气象监测，未来6小时将出现200mm以上特大暴雨：
1. 立即停止户外作业
2. 启动防汛应急预案Ⅲ级响应
3. 检查排水系统
4. 重要设备转移至安全高程
5. 于18:00前反馈准备情况至yjyj@emergency.gov.cn'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (25, NULL, NULL, '2025-06-18 17:45:00', '公众', 1000000, '广播', TO_CLOB('台风"青鸾"路径更新：预计19日03时登陆，中心风力升至15级'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (26, NULL, NULL, '2025-06-18 17:50:00', '政府', 200, '广播', TO_CLOB('防汛应急响应升级至Ⅱ级'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (27, NULL, NULL, '2025-06-18 18:00:00', '企业', 5000, '卫星', TO_CLOB('跨区域电力调度指令'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (28, NULL, NULL, '2025-06-18 17:45:00', '公众', 1000000, '广播', TO_CLOB('台风"青鸾"路径更新：预计19日03时登陆，中心风力升至15级'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (29, NULL, NULL, '2025-06-18 17:50:00', '政府', 200, '广播', TO_CLOB('防汛应急响应升级至Ⅱ级'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (30, NULL, NULL, '2025-06-18 18:00:00', '企业', 5000, '卫星', TO_CLOB('跨区域电力调度指令'), NULL, NULL, NULL);

INSERT INTO "warningnotificationrecord" VALUES (31, NULL, NULL, '2025-06-18 18:15:00', '政府', 385, '短信', TO_CLOB('【省应急厅】地质灾害Ⅰ级响应：立即启动省-市-县三级指挥部，2小时内上报救援方案'), NULL, NULL, NULL);

INSERT INTO "warningrule" VALUES (1, 'FloodWarning', 'Flood', 10.00, 'meters', '>', 8, 'Notify Authorities', TO_CLOB('Triggered when water level exceeds 10 meters.'), 1);

INSERT INTO "warningrule" VALUES (2, 'EarthquakeAlert', 'Earthquake', 6.00, 'magnitude', '>=', 9, 'Evacuate Area', TO_CLOB('Triggered when earthquake magnitude is 6.0 or higher.'), 1);

INSERT INTO "warningrule" VALUES (3, 'WildfireDetection', 'Wildfire', 1000.00, 'acres', '>', 7, 'Deploy Firefighters', TO_CLOB('Triggered when wildfire area exceeds 1000 acres.'), 1);

INSERT INTO "warningrule" VALUES (4, 'TornadoWarning', 'Tornado', 200.00, 'km/h', '>', 6, 'Issue Tornado Alert', TO_CLOB('Triggered when wind speed exceeds 200 km/h.'), 1);

INSERT INTO "warningrule" VALUES (5, 'TsunamiAlert', 'Tsunami', 5.00, 'meters', '>', 10, 'Evacuate Coastal Areas', TO_CLOB('Triggered when tsunami wave height exceeds 5 meters.'), 1);

INSERT INTO "warningrule" VALUES (6, 'LandslideWarning', 'Landslide', 50.00, 'mm', '>', 7, 'Block Roads', TO_CLOB('Triggered when rainfall exceeds 50 mm in landslide-prone areas.'), 1);

INSERT INTO "warningrule" VALUES (7, 'VolcanicEruptionAlert', 'Volcanic Eruption', 4.00, 'VEI', '>=', 8, 'Evacuate Nearby Towns', TO_CLOB('Triggered when volcanic explosivity index (VEI) is 4 or higher.'), 1);

INSERT INTO "warningrule" VALUES (8, NULL, '洪水', NULL, NULL, NULL, 8, '启动Ⅱ级应急响应；疏散低洼地区居民；调拨救援物资；部署抢险队伍；发布避灾指南；协调军队支援；设立临时安置点；切断危险区域电力与燃气供应', NULL, NULL);

INSERT INTO "warningrule" VALUES (9, NULL, '龙卷风', NULL, NULL, NULL, 6, '发布黄色预警；提醒公众关注天气变化；加固户外设施；关闭高风险区域；准备应急物资；组织社区避险演练；协调救援力量待命', NULL, NULL);

INSERT INTO "warningrule" VALUES (10, NULL, '洪水', NULL, NULL, NULL, 8, '启动Ⅱ级应急响应；组织群众转移避险；调拨救援物资；部署抢险队伍；切断电力与燃气供应；设立临时安置点；发布实时汛情通报；协调军队参与救援', NULL, NULL);

INSERT INTO "warningrule" VALUES (11, NULL, '洪水', NULL, NULL, NULL, 8, '启动Ⅱ级应急响应；组织群众转移避险；调拨救援物资；部署抢险队伍；切断电力与燃气供应；设立临时安置点；发布实时汛情通报；协调军队参与救援', NULL, NULL);

INSERT INTO "warningrule" VALUES (12, NULL, '台风', NULL, NULL, NULL, 5, '发布蓝色预警；提醒公众关注天气变化；检查排水系统；加固户外设施；准备应急物资；组织社区防风演练', NULL, NULL);

INSERT INTO "warningrule" VALUES (13, NULL, '地震', NULL, NULL, NULL, 7, '发布橙色预警；启动Ⅲ级应急响应；组织群众避险疏散；检查建筑物安全；切断危险区域电力与燃气；准备救援物资；协调消防和医疗力量待命', NULL, NULL);

INSERT INTO "warningrule" VALUES (14, NULL, '核泄漏', NULL, NULL, NULL, 10, '启动红色预警；发布紧急疏散令；划定隔离区；派遣专业救援队；调拨防辐射物资；切断区域交通；实施空气与水源实时监测；组织国际援助；建立长期生态监测机制', NULL, NULL);

INSERT INTO "warningrule" VALUES (15, NULL, '洪水', 500.00, NULL, NULL, 7, '发布黄色预警；加强河流水位监测；准备应急物资；通知低洼地区居民做好转移准备', NULL, NULL);

INSERT INTO "warningrule" VALUES (16, NULL, '火灾', 1000.00, NULL, NULL, 8, '立即组织人员疏散；切断电力与燃气供应；启动自动喷淋系统；通知消防部门；广播引导群众撤离；封锁现场防止二次伤害', NULL, NULL);

INSERT INTO "warningrule" VALUES (17, NULL, '火灾', 1000.00, NULL, NULL, 8, '疏散', NULL, NULL);

INSERT INTO "warningrule" VALUES (18, NULL, '地震', 5.00, NULL, NULL, 7, '发布黄色预警；启动Ⅲ级应急响应；检查建筑物安全；准备应急物资', NULL, NULL);

INSERT INTO "warningrule" VALUES (19, NULL, '海啸', 10.00, NULL, NULL, 9, '发布红色预警；立即组织沿海居民撤离至高地；关闭低洼地区交通；切断电力与燃气供应；协调救援队伍集结；广播和短信通知群众避险', NULL, NULL);

INSERT INTO "warningrule" VALUES (20, NULL, '海啸', 10.00, NULL, NULL, 9, '疏散', NULL, NULL);

INSERT INTO "warningrule" VALUES (21, NULL, '洪水', 500.00, NULL, NULL, 7, '发布黄色预警；加强河流水位监测；准备应急物资；通知低洼地区居民做好转移准备', NULL, NULL);

INSERT INTO "warningrule" VALUES (22, NULL, '火灾', 100.00, NULL, NULL, 5, '通知', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (1, 1, 1, '2023-10-01 15:00:00', 12.50, 'meters', 8, 'Notified local authorities and issued flood warnings.', 0, TO_CLOB('Water level exceeded the threshold of 10 meters.'));

INSERT INTO "warningtriggerrecord" VALUES (2, 2, 2, '2023-09-25 08:30:00', 6.50, 'magnitude', 9, 'Evacuation orders issued for affected areas.', 0, TO_CLOB('Earthquake magnitude exceeded the threshold of 6.0.'));

INSERT INTO "warningtriggerrecord" VALUES (3, 3, 3, '2023-08-15 13:00:00', 1200.00, 'acres', 7, 'Firefighters deployed to contain the wildfire.', 0, TO_CLOB('Wildfire area exceeded the threshold of 1000 acres.'));

INSERT INTO "warningtriggerrecord" VALUES (4, 4, 4, '2023-07-10 16:30:00', 220.00, 'km/h', 6, 'Tornado alert issued and residents advised to take shelter.', 0, TO_CLOB('Wind speed exceeded the threshold of 200 km/h.'));

INSERT INTO "warningtriggerrecord" VALUES (5, 5, 5, '2023-06-05 09:30:00', 6.00, 'meters', 10, 'Coastal areas evacuated and tsunami warnings issued.', 0, TO_CLOB('Tsunami wave height exceeded the threshold of 5 meters.'));

INSERT INTO "warningtriggerrecord" VALUES (6, 6, 6, '2023-05-20 11:30:00', 60.00, 'mm', 7, 'Roads blocked and residents advised to stay indoors.', 0, TO_CLOB('Rainfall exceeded the threshold of 50 mm in landslide-prone areas.'));

INSERT INTO "warningtriggerrecord" VALUES (7, 7, 7, '2023-04-15 19:00:00', 4.50, 'VEI', 8, 'Nearby towns evacuated and airspace closed.', 0, TO_CLOB('Volcanic explosivity index (VEI) exceeded the threshold of 4.'));

INSERT INTO "warningtriggerrecord" VALUES (8, NULL, NULL, '2025-06-18 10:30:00', 500.00, '毫米', 6, NULL, NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (9, NULL, NULL, '2025-06-18 12:45:00', 750.00, '毫米', 7, NULL, NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (10, NULL, NULL, '2025-06-18 14:00:00', 1000.00, '毫米', 8, NULL, NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (11, NULL, NULL, '2025-06-18 13:15:00', 850.00, '毫米', 7, NULL, NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (12, 1, NULL, '2025-06-18 14:35:00', 100.00, '摄氏度', 9, '厂区人员疏散', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (13, 1, NULL, '2025-06-18 14:40:00', 110.50, '摄氏度', 10, '启动冷却系统', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (14, 2, NULL, '2025-06-18 08:20:00', 85.00, '摄氏度', 8, '设置防火隔离带', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (15, 3, NULL, '2025-06-18 16:45:00', 42.50, '摄氏度', 7, '开放避暑中心', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (16, 1, NULL, '2025-06-18 14:35:00', 100.00, '摄氏度', 9, '疏散', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (17, 1, NULL, '2025-06-18 14:40:00', 110.50, '摄氏度', 10, '启动冷却系统', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (18, 2, NULL, '2025-06-18 08:20:00', 85.00, '摄氏度', 8, '设置防火隔离带', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (19, 3, NULL, '2025-06-18 16:45:00', 42.50, '摄氏度', 7, '开放避暑中心', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (20, 1, NULL, '2025-06-18 14:15:00', 100.00, '毫米', 8, '启动城市防洪响应', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (21, 1, NULL, '2025-06-18 14:30:00', 120.50, '毫米', 9, '地铁停运', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (22, 2, NULL, '2025-06-18 11:00:00', 85.00, '毫米', 7, '渔船回港避风', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (23, 1, NULL, '2025-06-18 16:00:00', 50.00, '摄氏度', 8, '通知应急管理部', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (24, 1, NULL, '2025-06-18 16:15:00', 55.50, '摄氏度', 9, '启动冷却系统', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (25, 1, NULL, '2025-06-18 16:30:00', 60.00, '摄氏度', 10, '全员疏散', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (26, 1, NULL, '2025-06-18 16:00:00', 50.00, '摄氏度', 8, '通知', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (27, 1, NULL, '2025-06-18 16:15:00', 55.50, '摄氏度', 9, '启动冷却系统', NULL, NULL);

INSERT INTO "warningtriggerrecord" VALUES (28, 1, NULL, '2025-06-18 16:30:00', 60.00, '摄氏度', 10, '全员疏散', NULL, NULL);
