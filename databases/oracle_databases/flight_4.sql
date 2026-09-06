CREATE TABLE "routes" (
	"rid"	NUMBER,
	"dst_apid"	NUMBER,
	"dst_ap"	VARCHAR2(255),
	"src_apid"	NUMBER,
	"src_ap"	VARCHAR2(255),
	"alid"	NUMBER,
	"airline"	VARCHAR2(255),
	"codeshare"	VARCHAR2(255),
	PRIMARY KEY("rid")
);
CREATE TABLE "airports" (
	"apid"	NUMBER,
	"name"	VARCHAR2(255) ,
	"city"	VARCHAR2(255),
	"country"	VARCHAR2(255),
	"x"	NUMBER,
	"y"	NUMBER,
	"elevation"	NUMBER,
	"iata"	VARCHAR2(255),
	"icao" VARCHAR2(255),
	PRIMARY KEY("apid")
);
CREATE TABLE "airlines" (
	"alid"	NUMBER,
	"name"	VARCHAR2(255),
	"iata"	VARCHAR2(255),
	"icao"	VARCHAR2(255),
	"callsign"	VARCHAR2(255),
	"country"	VARCHAR2(255),
	"active"	VARCHAR2(255),
	PRIMARY KEY("alid")
);

INSERT INTO "routes" VALUES (37,2990,'KZ',2965,'AER',410,'2B',NULL);
INSERT INTO "routes" VALUES (38,2990,'KZ',2966,'ASF',410,'2B',NULL);
INSERT INTO "routes" VALUES (39,2962,'MRV',2966,'ASF',410,'2B',NULL);
INSERT INTO "routes" VALUES (40,2990,'KZ',2968,'CEK',410,'2B',NULL);
INSERT INTO "routes" VALUES (41,4078,'OVB',2968,'CEK',410,'2B',NULL);
INSERT INTO "routes" VALUES (42,2990,'KZ',4029,'DME',410,'2B',NULL);
INSERT INTO "routes" VALUES (43,6969,'BC',4029,'DME',410,'2B',NULL);
INSERT INTO "routes" VALUES (45,6160,'A',4029,'DME',410,'2B',NULL);
INSERT INTO "routes" VALUES (46,2952,'KGD',6156,'EGO',410,'2B',NULL);
INSERT INTO "routes" VALUES (47,2990,'KZ',6156,'EGO',410,'2B',NULL);
INSERT INTO "routes" VALUES (48,6969,'BC',2922,'GYD',410,'2B',NULL);
INSERT INTO "routes" VALUES (49,6156,'EGO',2952,'KGD',410,'2B',NULL);
INSERT INTO "routes" VALUES (50,2965,'AER',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (51,2966,'ASF',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (52,2968,'CEK',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (53,4029,'DME',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (54,6156,'EGO',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (55,2948,'ED',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (56,2975,'SVX',2990,'KZ',410,'2B',NULL);
INSERT INTO "routes" VALUES (57,2990,'KZ',2948,'ED',410,'2B',NULL);
INSERT INTO "routes" VALUES (58,6969,'BC',2948,'ED',410,'2B',NULL);
INSERT INTO "routes" VALUES (59,6160,'A',2948,'ED',410,'2B',NULL);
INSERT INTO "routes" VALUES (60,2966,'ASF',2962,'MRV',410,'2B',NULL);
INSERT INTO "routes" VALUES (61,4029,'DME',6969,'BC',410,'2B',NULL);
INSERT INTO "routes" VALUES (62,2922,'GYD',6969,'BC',410,'2B',NULL);
INSERT INTO "routes" VALUES (63,2948,'ED',6969,'BC',410,'2B',NULL);
INSERT INTO "routes" VALUES (64,2975,'SVX',6969,'BC',410,'2B',NULL);
INSERT INTO "routes" VALUES (65,2975,'SVX',2972,'JC',410,'2B',NULL);
INSERT INTO "routes" VALUES (66,6160,'A',2972,'JC',410,'2B',NULL);
INSERT INTO "routes" VALUES (67,2975,'SVX',4364,'X',410,'2B',NULL);
INSERT INTO "routes" VALUES (68,2968,'CEK',4078,'OVB',410,'2B',NULL);
INSERT INTO "routes" VALUES (69,2975,'SVX',4078,'OVB',410,'2B',NULL);
INSERT INTO "routes" VALUES (70,2990,'KZ',2975,'SVX',410,'2B',NULL);
INSERT INTO "routes" VALUES (71,6969,'BC',2975,'SVX',410,'2B',NULL);
INSERT INTO "routes" VALUES (72,2972,'JC',2975,'SVX',410,'2B',NULL);
INSERT INTO "routes" VALUES (73,4364,'X',2975,'SVX',410,'2B',NULL);
INSERT INTO "routes" VALUES (74,4078,'OVB',2975,'SVX',410,'2B',NULL);
INSERT INTO "routes" VALUES (76,4029,'DME',6160,'A',410,'2B',NULL);
INSERT INTO "routes" VALUES (77,2948,'ED',6160,'A',410,'2B',NULL);
INSERT INTO "routes" VALUES (78,2972,'JC',6160,'A',410,'2B',NULL);
INSERT INTO "routes" VALUES (79,2937,'IKT',2936,'BTK',1654,'2G',NULL);
INSERT INTO "routes" VALUES (80,4078,'OVB',2936,'BTK',1654,'2G',NULL);
INSERT INTO "routes" VALUES (81,4078,'OVB',2968,'CEK',1654,'2G',NULL);
INSERT INTO "routes" VALUES (82,2937,'IKT',2935,'HTA',1654,'2G',NULL);
INSERT INTO "routes" VALUES (83,2936,'BTK',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (84,2935,'HTA',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (86,8944,'ODO',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (87,4078,'OVB',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (88,6924,'KX',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (89,9026,'K',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (90,2923,'YKS',2937,'IKT',1654,'2G',NULL);
INSERT INTO "routes" VALUES (92,4078,'OVB',2925,'MJZ',1654,'2G',NULL);
INSERT INTO "routes" VALUES (93,2937,'IKT',8944,'ODO',1654,'2G',NULL);
INSERT INTO "routes" VALUES (94,2936,'BTK',4078,'OVB',1654,'2G',NULL);
INSERT INTO "routes" VALUES (95,2968,'CEK',4078,'OVB',1654,'2G',NULL);
INSERT INTO "routes" VALUES (96,2937,'IKT',4078,'OVB',1654,'2G',NULL);
INSERT INTO "routes" VALUES (97,2937,'IKT',6924,'KX',1654,'2G',NULL);
INSERT INTO "routes" VALUES (98,2937,'IKT',9026,'K',1654,'2G',NULL);
INSERT INTO "routes" VALUES (99,2937,'IKT',2923,'YKS',1654,'2G',NULL);
INSERT INTO "routes" VALUES (100,2789,'IM',2786,'AYP',8359,'2I',NULL);
INSERT INTO "routes" VALUES (101,2789,'IM',2812,'CZ',8359,'2I',NULL);
INSERT INTO "routes" VALUES (102,2808,'PEM',2812,'CZ',8359,'2I',NULL);
INSERT INTO "routes" VALUES (103,2789,'IM',6067,'H',8359,'2I',NULL);
INSERT INTO "routes" VALUES (104,2781,'PC',2801,'IQT',8359,'2I',NULL);
INSERT INTO "routes" VALUES (105,2806,'TPP',2801,'IQT',8359,'2I',NULL);
INSERT INTO "routes" VALUES (106,2786,'AYP',2789,'IM',8359,'2I',NULL);
INSERT INTO "routes" VALUES (107,2812,'CZ',2789,'IM',8359,'2I',NULL);
INSERT INTO "routes" VALUES (108,6067,'H',2789,'IM',8359,'2I',NULL);
INSERT INTO "routes" VALUES (109,2781,'PC',2789,'IM',8359,'2I',NULL);
INSERT INTO "routes" VALUES (110,2806,'TPP',2789,'IM',8359,'2I',NULL);
INSERT INTO "routes" VALUES (111,2801,'IQT',2781,'PC',8359,'2I',NULL);
INSERT INTO "routes" VALUES (112,2789,'IM',2781,'PC',8359,'2I',NULL);
INSERT INTO "routes" VALUES (113,2806,'TPP',2781,'PC',8359,'2I',NULL);
INSERT INTO "routes" VALUES (114,2812,'CZ',2808,'PEM',8359,'2I',NULL);
INSERT INTO "routes" VALUES (115,2801,'IQT',2806,'TPP',8359,'2I',NULL);
INSERT INTO "routes" VALUES (116,2789,'IM',2806,'TPP',8359,'2I',NULL);
INSERT INTO "routes" VALUES (117,2781,'PC',2806,'TPP',8359,'2I',NULL);
INSERT INTO "routes" VALUES (118,247,'BOY',253,'ABJ',470,'2J',NULL);
INSERT INTO "routes" VALUES (119,246,'OA',253,'ABJ',470,'2J',NULL);
INSERT INTO "routes" VALUES (120,246,'OA',248,'ACC',470,'2J',NULL);
INSERT INTO "routes" VALUES (121,253,'ABJ',1044,'BKO',470,'2J',NULL);
INSERT INTO "routes" VALUES (122,1084,'DKR',1044,'BKO',470,'2J',NULL);
INSERT INTO "routes" VALUES (123,246,'OA',1044,'BKO',470,'2J',NULL);
INSERT INTO "routes" VALUES (124,253,'ABJ',247,'BOY',470,'2J',NULL);
INSERT INTO "routes" VALUES (125,246,'OA',247,'BOY',470,'2J',NULL);
INSERT INTO "routes" VALUES (126,298,'FW',245,'COO',470,'2J',NULL);
INSERT INTO "routes" VALUES (127,246,'OA',245,'COO',470,'2J',NULL);
INSERT INTO "routes" VALUES (128,1044,'BKO',1084,'DKR',470,'2J',NULL);
INSERT INTO "routes" VALUES (129,246,'OA',1084,'DKR',470,'2J',NULL);
INSERT INTO "routes" VALUES (130,246,'OA',298,'FW',470,'2J',NULL);
INSERT INTO "routes" VALUES (131,246,'OA',280,'IM',470,'2J',NULL);
INSERT INTO "routes" VALUES (132,253,'ABJ',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (133,248,'ACC',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (134,1044,'BKO',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (135,247,'BOY',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (136,245,'COO',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (137,1084,'DKR',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (138,298,'FW',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (139,280,'IM',246,'OA',470,'2J',NULL);
INSERT INTO "routes" VALUES (140,2673,'GYE',2709,'BOG',1338,'2K',NULL);
INSERT INTO "routes" VALUES (141,2688,'IO',2709,'BOG',1338,'2K',NULL);

INSERT INTO "airports" VALUES (1,'Goroka Airport','Goroka','Papua New Guinea',145.391998291,-6.08168983459,5282,'GKA','AYGA');
INSERT INTO "airports" VALUES (2,'Madang Airport','Madang','Papua New Guinea',145.789001465,-5.20707988739,20,'MAG','AYMD');
INSERT INTO "airports" VALUES (3,'Mount Hagen Kagamuga Airport','Mount Hagen','Papua New Guinea',144.296005249023,-5.82678985595703,5388,'HGU','AYMH');
INSERT INTO "airports" VALUES (4,'Nadzab Airport','Nadzab','Papua New Guinea',146.725977,-6.569803,239,'LAE','AYNZ');
INSERT INTO "airports" VALUES (5,'Port Moresby Jacksons International Airport','Port Moresby','Papua New Guinea',147.220001220703,-9.44338035583496,146,'POM','AYPY');
INSERT INTO "airports" VALUES (6,'Wewak International Airport','Wewak','Papua New Guinea',143.669006348,-3.58383011818,19,'WWK','AYWK');
INSERT INTO "airports" VALUES (7,'Narsarsuaq Airport','Narssarssuaq','Greenland',-45.4259986877,61.1604995728,112,'UAK','BGBW');
INSERT INTO "airports" VALUES (8,'Godthaab / Nuuk Airport','Godthaab','Greenland',-51.6781005859,64.19090271,283,'GOH','BGGH');
INSERT INTO "airports" VALUES (9,'Kangerlussuaq Airport','Sondrestrom','Greenland',-50.7116031647,67.0122218992,165,'SFJ','BGSF');
INSERT INTO "airports" VALUES (10,'Thule Air Base','Thule','Greenland',-68.7032012939,76.5311965942,251,'THU','BGTL');
INSERT INTO "airports" VALUES (11,'Akureyri Airport','Akureyri','Iceland',-18.0727005004883,65.6600036621094,6,'AEY','BIAR');
INSERT INTO "airports" VALUES (12,'Egilsstaðir Airport','Egilsstadir','Iceland',-14.4013996124268,65.2833023071289,76,'EGS','BIEG');
INSERT INTO "airports" VALUES (13,'Hornafjörður Airport','Hofn','Iceland',-15.2272,64.295601,24,'HFN','BIHN');
INSERT INTO "airports" VALUES (14,'Húsavík Airport','Husavik','Iceland',-17.426001,65.952301,48,'HZK','BIHU');
INSERT INTO "airports" VALUES (15,'Ísafjörður Airport','Isafjordur','Iceland',-23.1352996826172,66.0580978393555,8,'IFJ','BIIS');
INSERT INTO "airports" VALUES (16,'Keflavik International Airport','Keflavik','Iceland',-22.605600357056,63.985000610352,171,'KEF','BIKF');
INSERT INTO "airports" VALUES (17,'Patreksfjörður Airport','Patreksfjordur','Iceland',-23.965,65.555801,11,'PFJ','BIPA');
INSERT INTO "airports" VALUES (18,'Reykjavik Airport','Reykjavik','Iceland',-21.9405994415,64.1299972534,48,'RKV','BIRK');
INSERT INTO "airports" VALUES (19,'Siglufjörður Airport','Siglufjordur','Iceland',-18.9167,66.133301,10,'SIJ','BISI');
INSERT INTO "airports" VALUES (20,'Vestmannaeyjar Airport','Vestmannaeyjar','Iceland',-20.2789001464844,63.4243011474609,326,'VEY','BIVM');
INSERT INTO "airports" VALUES (21,'Sault Ste Marie Airport','Sault Sainte Marie','Canada',-84.5093994140625,46.4850006103516,630,'YAM','CYAM');
INSERT INTO "airports" VALUES (22,'Winnipeg / St. Andrews Airport','Winnipeg','Canada',-97.0325012207,50.0564002991,760,'YAV','CYAV');
INSERT INTO "airports" VALUES (23,'Halifax / CFB Shearwater Heliport','Halifax','Canada',-63.4994010925,44.6397018433,144,'YAW','CYAW');
INSERT INTO "airports" VALUES (24,'St. Anthony Airport','St. Anthony','Canada',-56.0830993652,51.3918991089,108,'YAY','CYAY');
INSERT INTO "airports" VALUES (25,'Tofino / Long Beach Airport','Tofino','Canada',-125.775583,49.079833,80,'YAZ','CYAZ');
INSERT INTO "airports" VALUES (26,'Kugaaruk Airport','Pelly Bay','Canada',-89.808098,68.534401,56,'YBB','CYBB');
INSERT INTO "airports" VALUES (27,'Baie Comeau Airport','Baie Comeau','Canada',-68.2043991088867,49.1324996948242,71,'YBC','CYBC');
INSERT INTO "airports" VALUES (28,'CFB Bagotville','Bagotville','Canada',-70.9963989257813,48.3306007385254,522,'YBG','CYBG');
INSERT INTO "airports" VALUES (29,'Baker Lake Airport','Baker Lake','Canada',-96.077796936,64.2988967896,59,'YBK','CYBK');
INSERT INTO "airports" VALUES (30,'Campbell River Airport','Campbell River','Canada',-125.271003723145,49.9508018493652,346,'YBL','CYBL');
INSERT INTO "airports" VALUES (31,'Brandon Municipal Airport','Brandon','Canada',-99.951897,49.91,1343,'YBR','CYBR');
INSERT INTO "airports" VALUES (32,'Cambridge Bay Airport','Cambridge Bay','Canada',-105.138000488,69.1081008911,90,'YCB','CYCB');
INSERT INTO "airports" VALUES (33,'Nanaimo Airport','Nanaimo','Canada',-123.869862556,49.0549702249,92,'YCD','CYCD');
INSERT INTO "airports" VALUES (34,'Castlegar/West Kootenay Regional Airport','Castlegar','Canada',-117.632003784,49.2963981628,1624,'YCG','CYCG');
INSERT INTO "airports" VALUES (35,'Miramichi Airport','Chatham','Canada',-65.449203,47.007801,108,'YCH','CYCH');
INSERT INTO "airports" VALUES (36,'Charlo Airport','Charlo','Canada',-66.330299,47.990799,132,'YCL','CYCL');
INSERT INTO "airports" VALUES (37,'Kugluktuk Airport','Coppermine','Canada',-115.143997192,67.8167037964,74,'YCO','CYCO');
INSERT INTO "airports" VALUES (38,'Coronation Airport','Coronation','Canada',-111.444999695,52.0750007629,2595,'YCT','CYCT');
INSERT INTO "airports" VALUES (39,'Chilliwack Airport','Chilliwack','Canada',-121.939002991,49.1528015137,32,'YCW','CYCW');
INSERT INTO "airports" VALUES (40,'Clyde River Airport','Clyde River','Canada',-68.5167007446,70.4860992432,87,'YCY','CYCY');
INSERT INTO "airports" VALUES (41,'Coral Harbour Airport','Coral Harbour','Canada',-83.3593978882,64.1932983398,210,'YZS','CYZS');
INSERT INTO "airports" VALUES (42,'Dawson City Airport','Dawson','Canada',-139.128005981445,64.043098449707,1215,'YDA','CYDA');
INSERT INTO "airports" VALUES (43,'Burwash Airport','Burwash','Canada',-139.041000366211,61.3711013793945,2647,'YDB','CYDB');
INSERT INTO "airports" VALUES (44,'Princeton Airport','Princeton','Canada',-120.511001587,49.4681015015,2298,'YDC','CYDC');
INSERT INTO "airports" VALUES (45,'Deer Lake Airport','Deer Lake','Canada',-57.3913993835449,49.2108001708984,72,'YDF','CYDF');
INSERT INTO "airports" VALUES (46,'Dease Lake Airport','Dease Lake','Canada',-130.031997681,58.4221992493,2600,'YDL','CYDL');
INSERT INTO "airports" VALUES (47,'Dauphin Barker Airport','Dauphin','Canada',-100.052001953125,51.1007995605469,999,'YDN','CYDN');
INSERT INTO "airports" VALUES (48,'Dawson Creek Airport','Dawson Creek','Canada',-120.182998657227,55.7422981262207,2148,'YDQ','CYDQ');
INSERT INTO "airports" VALUES (49,'Edmonton International Airport','Edmonton','Canada',-113.580001831,53.3097000122,2373,'YEG','CYEG');
INSERT INTO "airports" VALUES (50,'Arviat Airport','Eskimo Point','Canada',-94.0708007812,61.0942001343,32,'YEK','CYEK');
INSERT INTO "airports" VALUES (51,'Estevan Airport','Estevan','Canada',-102.966003418,49.2103004456,1905,'YEN','CYEN');
INSERT INTO "airports" VALUES (52,'Edson Airport','Edson','Canada',-116.464996338,53.5788993835,3043,'YET','CYET');
INSERT INTO "airports" VALUES (53,'Eureka Airport','Eureka','Canada',-85.814201355,79.9946975708,256,'YEU','CYEU');
INSERT INTO "airports" VALUES (54,'Inuvik Mike Zubko Airport','Inuvik','Canada',-133.483001709,68.3041992188,224,'YEV','CYEV');
INSERT INTO "airports" VALUES (55,'Iqaluit Airport','Iqaluit','Canada',-68.5558013916,63.756401062,110,'YFB','CYFB');
INSERT INTO "airports" VALUES (56,'Fredericton Airport','Fredericton','Canada',-66.5372009277344,45.8689002990723,68,'YFC','CYFC');
INSERT INTO "airports" VALUES (57,'Forestville Airport','Forestville','Canada',-69.0971984863281,48.7461013793945,293,'NULL','CYFE');
INSERT INTO "airports" VALUES (58,'Flin Flon Airport','Flin Flon','Canada',-101.681999206543,54.6781005859375,997,'YFO','CYFO');
INSERT INTO "airports" VALUES (59,'Fort Resolution Airport','Fort Resolution','Canada',-113.690002441,61.1808013916,526,'YFR','CYFR');
INSERT INTO "airports" VALUES (60,'Fort Simpson Airport','Fort Simpson','Canada',-121.236999511719,61.7602005004883,555,'YFS','CYFS');
INSERT INTO "airports" VALUES (61,'Kingston Norman Rogers Airport','Kingston','Canada',-76.5969009399414,44.2252998352051,305,'YGK','CYGK');
INSERT INTO "airports" VALUES (62,'La Grande Rivière Airport','La Grande Riviere','Canada',-77.7042007446289,53.625301361084,639,'YGL','CYGL');
INSERT INTO "airports" VALUES (63,'Gaspé (Michel-Pouliot) Airport','Gaspe','Canada',-64.4785995483,48.7752990723,112,'YGP','CYGP');
INSERT INTO "airports" VALUES (64,'Geraldton Greenstone Regional Airport','Geraldton','Canada',-86.9393997192383,49.7783012390137,1144,'YGQ','CYGQ');
INSERT INTO "airports" VALUES (65,'Îles-de-la-Madeleine Airport','Iles De La Madeleine','Canada',-61.7780990600586,47.4247016906738,35,'YGR','CYGR');
INSERT INTO "airports" VALUES (66,'Hudson Bay Airport','Hudson Bay','Canada',-102.310997009,52.8166999817,1175,'YHB','CYHB');
INSERT INTO "airports" VALUES (67,'Dryden Regional Airport','Dryden','Canada',-92.7442016601563,49.8316993713379,1354,'YHD','CYHD');
INSERT INTO "airports" VALUES (68,'Ulukhaktok Holman Airport','Holman Island','Canada',-117.805999755859,70.7628021240234,117,'YHI','CYHI');
INSERT INTO "airports" VALUES (69,'Gjoa Haven Airport','Gjoa Haven','Canada',-95.8497009277,68.635597229,152,'YHK','CYHK');
INSERT INTO "airports" VALUES (70,'John C. Munro Hamilton International Airport','Hamilton','Canada',-79.9349975586,43.1735992432,780,'YHM','CYHM');
INSERT INTO "airports" VALUES (71,'Montréal / Saint-Hubert Airport','Montreal','Canada',-73.4169006348,45.5175018311,90,'YHU','CYHU');
INSERT INTO "airports" VALUES (72,'Hay River / Merlyn Carter Airport','Hay River','Canada',-115.782997131,60.8396987915,541,'YHY','CYHY');
INSERT INTO "airports" VALUES (73,'Halifax / Stanfield International Airport','Halifax','Canada',-63.5085983276,44.8807983398,477,'YHZ','CYHZ');
INSERT INTO "airports" VALUES (74,'Atikokan Municipal Airport','Atikokan','Canada',-91.6386032104,48.7738990784,1408,'YIB','CYIB');
INSERT INTO "airports" VALUES (75,'Pond Inlet Airport','Pond Inlet','Canada',-77.9666976929,72.6832962036,181,'YIO','CYIO');
INSERT INTO "airports" VALUES (76,'St Jean Airport','St. Jean','Canada',-73.2810974121094,45.2943992614746,136,'YJN','CYJN');
INSERT INTO "airports" VALUES (77,'Stephenville Airport','Stephenville','Canada',-58.5499992370606,48.5442008972168,84,'YJT','CYJT');
INSERT INTO "airports" VALUES (78,'Kamloops Airport','Kamloops','Canada',-120.444000244,50.7022018433,1133,'YKA','CYKA');
INSERT INTO "airports" VALUES (79,'Waterloo Airport','Waterloo','Canada',-80.3786010742,43.4608001709,1055,'YKF','CYKF');
INSERT INTO "airports" VALUES (80,'Schefferville Airport','Schefferville','Canada',-66.8052978515625,54.8053016662598,1709,'YKL','CYKL');
INSERT INTO "airports" VALUES (81,'Kindersley Airport','Kindersley','Canada',-109.180999756,51.5175018311,2277,'YKY','CYKY');
INSERT INTO "airports" VALUES (82,'Buttonville Municipal Airport','Toronto','Canada',-79.370002746582,43.8622016906738,650,'YKZ','CYKZ');
INSERT INTO "airports" VALUES (83,'Chapleau Airport','Chapleau','Canada',-83.3467025756836,47.8199996948242,1470,'YLD','CYLD');
INSERT INTO "airports" VALUES (84,'Meadow Lake Airport','Meadow Lake','Canada',-108.523002624512,54.125301361084,1576,'YLJ','CYLJ');
INSERT INTO "airports" VALUES (85,'Lloydminster Airport','Lloydminster','Canada',-110.072998046875,53.3092002868652,2193,'YLL','CYLL');
INSERT INTO "airports" VALUES (86,'Alert Airport','Alert','Canada',-62.2806015015,82.5177993774,100,'YLT','CYLT');
INSERT INTO "airports" VALUES (87,'Kelowna International Airport','Kelowna','Canada',-119.377998352,49.9561004639,1421,'YLW','CYLW');
INSERT INTO "airports" VALUES (88,'Mayo Airport','Mayo','Canada',-135.86799621582,63.6164016723633,1653,'YMA','CYMA');
INSERT INTO "airports" VALUES (89,'Moose Jaw Air Vice Marshal C. M. McEwen Airport','Moose Jaw','Canada',-105.55899810791,50.3302993774414,1892,'YMJ','CYMJ');
INSERT INTO "airports" VALUES (90,'Fort McMurray Airport','Fort Mcmurray','Canada',-111.222000122,56.653301239,1211,'YMM','CYMM');
INSERT INTO "airports" VALUES (91,'Moosonee Airport','Moosonee','Canada',-80.6078033447266,51.2910995483398,30,'YMO','CYMO');
INSERT INTO "airports" VALUES (92,'Maniwaki Airport','Maniwaki','Canada',-75.9906005859,46.2728004456,656,'YMW','CYMW');
INSERT INTO "airports" VALUES (93,'Montreal International (Mirabel) Airport','Montreal','Canada',-74.0386962891,45.6795005798,270,'YMX','CYMX');
INSERT INTO "airports" VALUES (94,'Natashquan Airport','Natashquan','Canada',-61.7891998291016,50.189998626709,39,'YNA','CYNA');
INSERT INTO "airports" VALUES (95,'Ottawa / Gatineau Airport','Gatineau','Canada',-75.5635986328,45.5217018127,211,'YND','CYND');
INSERT INTO "airports" VALUES (96,'Matagami Airport','Matagami','Canada',-77.8028030395508,49.7616996765137,918,'YNM','CYNM');
INSERT INTO "airports" VALUES (97,'Old Crow Airport','Old Crow','Canada',-139.839004516602,67.5706024169922,824,'YOC','CYOC');
INSERT INTO "airports" VALUES (98,'CFB Cold Lake','Cold Lake','Canada',-110.278999328613,54.4049987792969,1775,'YOD','CYOD');
INSERT INTO "airports" VALUES (99,'High Level Airport','High Level','Canada',-117.165000915527,58.6213989257813,1110,'YOJ','CYOJ');
INSERT INTO "airports" VALUES (100,'Ottawa Macdonald-Cartier International Airport','Ottawa','Canada',-75.6691970825195,45.3224983215332,374,'YOW','CYOW');
INSERT INTO "airports" VALUES (101,'Prince Albert Glass Field','Prince Albert','Canada',-105.672996521,53.2141990662,1405,'YPA','CYPA');

INSERT INTO "airlines" VALUES (-1,'Unknown','-','N/A',NULL,NULL,'Y');
INSERT INTO "airlines" VALUES (1,'Private flight','-','N/A','','','Y');
INSERT INTO "airlines" VALUES (2,'135 Airways','','GNL','GENERAL','United States','N');
INSERT INTO "airlines" VALUES (3,'1Time Airline','1T','RNX','NEXTIME','South Africa','Y');
INSERT INTO "airlines" VALUES (4,'2 Sqn No 1 Elementary Flying Training School','','WYT','','United Kingdom','N');
INSERT INTO "airlines" VALUES (5,'213 Flight Unit','','TFU','','Russia','N');
INSERT INTO "airlines" VALUES (6,'223 Flight Unit State Airline','','CHD','CHKALOVSK-AVIA','Russia','N');
INSERT INTO "airlines" VALUES (7,'224th Flight Unit','','TTF','CARGO UNIT','Russia','N');
INSERT INTO "airlines" VALUES (8,'247 Jet Ltd','','TWF','CLOUD RUNNER','United Kingdom','N');
INSERT INTO "airlines" VALUES (9,'3D Aviation','','SEC','SECUREX','United States','N');
INSERT INTO "airlines" VALUES (10,'40-Mile Air','Q5','MLA','MILE-AIR','United States','Y');
INSERT INTO "airlines" VALUES (11,'4D Air','','QRT','QUARTET','Thailand','N');
INSERT INTO "airlines" VALUES (12,'611897 Alberta Limited','','THD','DONUT','Canada','N');
INSERT INTO "airlines" VALUES (13,'Ansett Australia','AN','AAA','ANSETT','Australia','Y');
INSERT INTO "airlines" VALUES (14,'Abacus International','1B','','','Singapore','Y');
INSERT INTO "airlines" VALUES (15,'Abelag Aviation','W9','AAB','ABG','Belgium','N');
INSERT INTO "airlines" VALUES (16,'Army Air Corps','','AAC','ARMYAIR','United Kingdom','N');
INSERT INTO "airlines" VALUES (17,'Aero Aviation Centre Ltd.','','AAD','SUNRISE','Canada','N');
INSERT INTO "airlines" VALUES (18,'Aero Servicios Ejecutivos Internacionales','','SII','ASEISA','Mexico','N');
INSERT INTO "airlines" VALUES (19,'Aero Biniza','','BZS','BINIZA','Mexico','N');
INSERT INTO "airlines" VALUES (20,'Aero Albatros','','ABM','ALBATROS ESPANA','Spain','N');
INSERT INTO "airlines" VALUES (21,'Aigle Azur','ZI','AAF','AIGLE AZUR','France','Y');
INSERT INTO "airlines" VALUES (22,'Aloha Airlines','AQ','AAH','ALOHA','United States','Y');
INSERT INTO "airlines" VALUES (23,'Alaska Island Air','','AAK','ALASKA ISLAND','United States','N');
INSERT INTO "airlines" VALUES (24,'American Airlines','AA','AAL','AMERICAN','United States','Y');
INSERT INTO "airlines" VALUES (25,'Aviation Management Corporation','','AAM','AM CORP','United States','N');
INSERT INTO "airlines" VALUES (26,'Atlantis Airlines (USA)','','AAO','ATLANTIS AIR','United States','N');
INSERT INTO "airlines" VALUES (27,'Aerovista Airlines','','AAP','AEROVISTA GROUP','United Arab Emirates','N');
INSERT INTO "airlines" VALUES (28,'Asiana Airlines','OZ','AAR','ASIANA','Republic of Korea','Y');
INSERT INTO "airlines" VALUES (29,'Askari Aviation','4K','AAS','AL-AAS','Pakistan','Y');
INSERT INTO "airlines" VALUES (30,'Australia Asia Airlines','','AAU','AUSTASIA','Australia','N');
INSERT INTO "airlines" VALUES (31,'Astro Air International','','AAV','ASTRO-PHIL','United States','N');
INSERT INTO "airlines" VALUES (32,'Afriqiyah Airways','8U','AAW','AFRIQIYAH','Libya','Y');
INSERT INTO "airlines" VALUES (33,'Afrinat International Airlines','Q9','AFU','','Gambia','N');
INSERT INTO "airlines" VALUES (34,'Afric''air Express','','AAX','AFREX','Ivory Coast','N');
INSERT INTO "airlines" VALUES (35,'Allegiant Air','G4','AAY','ALLEGIANT','United States','Y');
INSERT INTO "airlines" VALUES (36,'Angus Aviation','','AAZ','ANGUS','Canada','N');
INSERT INTO "airlines" VALUES (37,'Artem-Avia','','ABA','ARTEM-AVIA','Ukraine','N');
INSERT INTO "airlines" VALUES (38,'African Business and Transportations','','ABB','AFRICAN BUSINESS-','Democratic Republic of the Congo','N');
INSERT INTO "airlines" VALUES (39,'Aban Air','K5','ABE','ABAN','Iran','N');
INSERT INTO "airlines" VALUES (40,'Aerial Oy','','ABF','SKYWINGS','Finland','N');
INSERT INTO "airlines" VALUES (41,'Abakan-Avia','','ABG','ABAKAN-AVIA','Russia','N');
INSERT INTO "airlines" VALUES (42,'ABSA - Aerolinhas Brasileiras','M3','TUS','ABSA Cargo','Brazil','Y');
INSERT INTO "airlines" VALUES (43,'Abaet','','ABJ','Abaet','Brazil','N');
INSERT INTO "airlines" VALUES (44,'Alberta Citylink','','ABK','ALBERTA CITYLINK','Canada','N');
INSERT INTO "airlines" VALUES (45,'APSA Colombia','','ABO','AEROEXPRESO','Colombia','N');
INSERT INTO "airlines" VALUES (46,'Aerovias Bueno','','ABU','AEROBUENO','Colombia','N');
INSERT INTO "airlines" VALUES (47,'Aerocenter','','ACR',' Escuela de Formacion de Pioltos Privados de Avion','AEROCENTER','N');
INSERT INTO "airlines" VALUES (48,'Antrak Air','04','ABV','ANTRAK','Ghana','N');
INSERT INTO "airlines" VALUES (49,'Airborne Express','GB','ABX','ABEX','United States','N');
INSERT INTO "airlines" VALUES (50,'ABX Air','GB','ABX','ABEX','United States','N');
INSERT INTO "airlines" VALUES (51,'ATA Brasil','','ABZ','ATA-BRAZIL','Brazil','N');
INSERT INTO "airlines" VALUES (52,'Avcard Services','','ACC','','United Kingdom','N');
INSERT INTO "airlines" VALUES (53,'Academy Airlines','','ACD','ACADEMY','United States','N');
INSERT INTO "airlines" VALUES (54,'Aero Comondu','','ACO','AERO COMONDU','Mexico','N');
INSERT INTO "airlines" VALUES (55,'Astral Aviation','8V','ACP','ASTRAL CARGO','Kenya','Y');
INSERT INTO "airlines" VALUES (56,'Air Cess','','ACS','','Liberia','N');
INSERT INTO "airlines" VALUES (57,'Air Aurora','','AAI','BOrealIS','United States','N');
INSERT INTO "airlines" VALUES (58,'Air Cargo Transportation System','','ACU','AFRISPIRIT','Kenya','N');
INSERT INTO "airlines" VALUES (59,'Air Charter Service','','ACV','','United Kingdom','N');
INSERT INTO "airlines" VALUES (60,'Aero Asia International','E4','RSO','AERO ASIA','Pakistan','N');
INSERT INTO "airlines" VALUES (61,'Air Charters','','ACX','PARAIR','Canada','N');
INSERT INTO "airlines" VALUES (62,'Air Togo','YT','TGA','AIR TOGO','Togo','N');
INSERT INTO "airlines" VALUES (63,'Air Somalia','','RSM','AIR SOMALIA','Somali Republic','N');
INSERT INTO "airlines" VALUES (64,'Atlas Cargo Lines','','ACY','ATLAS CARGOLINES','Morocco','N');
INSERT INTO "airlines" VALUES (65,'Airservices Australia','','ADA','AUSCAL','Australia','N');
INSERT INTO "airlines" VALUES (66,'Advance Leasing Company','4G','','','United States','N');
INSERT INTO "airlines" VALUES (67,'Aztec Worldwide Airlines','7A','','','United States','N');
INSERT INTO "airlines" VALUES (68,'Air Tindi','8T','','','Canadian Territories','Y');
INSERT INTO "airlines" VALUES (69,'Antonov Airlines','','ADB','ANTONOV BUREAU','Ukraine','N');
INSERT INTO "airlines" VALUES (70,'Air Atlantic Dominicana','','ADC','ATLAN-DOMINICAN','Dominican Republic','N');
INSERT INTO "airlines" VALUES (71,'Advanced Air Co.','','ADD','','Japan','N');
INSERT INTO "airlines" VALUES (72,'Ada Air','ZY','ADE','ADA AIR','Albania','Y');
INSERT INTO "airlines" VALUES (73,'Aerea Flying Training Organization','','ADG','AEREA TRAINING','Spain','N');
INSERT INTO "airlines" VALUES (74,'Audeli Air','','ADI','AUDELI','Spain','N');
INSERT INTO "airlines" VALUES (75,'Abicar','','ADJ','ABICAR','Ivory Coast','N');
INSERT INTO "airlines" VALUES (76,'ADC Airlines','Z7','ADK','ADCO','Nigeria','N');
INSERT INTO "airlines" VALUES (77,'Aero Dynamics','','ADL','COTSWOLD','United Kingdom','N');
INSERT INTO "airlines" VALUES (78,'Aerolineas Dominicanas','','ADM','DOMINAIR','Dominican Republic','N');
INSERT INTO "airlines" VALUES (79,'Aerodienst GmbH','','ADN','AERODIENST','Germany','N');
INSERT INTO "airlines" VALUES (80,'Aerodiplomatic','','ADP','AERODIPLOMATIC','Mexico','N');
INSERT INTO "airlines" VALUES (81,'Aerodyne','','ADY','AERODYNE','United States','N');
INSERT INTO "airlines" VALUES (82,'Avion Taxi','','ADQ','AIR DATA','Canada','N');
INSERT INTO "airlines" VALUES (83,'Adria Airways','JP','ADR','ADRIA','Slovenia','Y');
INSERT INTO "airlines" VALUES (84,'Aviones de Sonora','','ADS','SONORAV','Mexico','N');
INSERT INTO "airlines" VALUES (85,'Air Dorval','','ADT','AIR DORVAL','Canada','N');
INSERT INTO "airlines" VALUES (86,'Airdeal Oy','','ADU','AIRDEAL','Finland','N');
INSERT INTO "airlines" VALUES (87,'Advance Air Charters','','ADV','ADVANCE','Canada','N');
INSERT INTO "airlines" VALUES (88,'Air Andaman','','ADW','AIR ANDAMAN','Thailand','N');
INSERT INTO "airlines" VALUES (89,'Anderson Aviation','','ADX','ANDAX','United States','N');
INSERT INTO "airlines" VALUES (90,'Air Europa','UX','AEA','EUROPA','Spain','Y');
INSERT INTO "airlines" VALUES (91,'Air Southwest Ltd.','','ASW','AIRSOUTHWEST','Canada','N');
INSERT INTO "airlines" VALUES (92,'Air Special','','ASX','AIRSPEC','Czech Republic','N');
INSERT INTO "airlines" VALUES (93,'Aero Benin','EM','AEB','AEROBEN','Benin','Y');
INSERT INTO "airlines" VALUES (94,'Aerocesar','','AEC',' Aerovias Del Cesar','AEROCESAR','N');
INSERT INTO "airlines" VALUES (95,'Aerotrans Airlines','','AED','','Russia','N');
INSERT INTO "airlines" VALUES (96,'Aegean Airlines','A3','AEE','AEGEAN','Greece','Y');
INSERT INTO "airlines" VALUES (97,'Aerofumigaciones Sam','','AEG','FUMIGACIONES SAM','Chile','N');
INSERT INTO "airlines" VALUES (98,'Aeroexpreso Interamericano','','AEI','INTERAM','Colombia','N');
INSERT INTO "airlines" VALUES (99,'Air Express','','AEJ','KHAKI EXPRESS','Tanzania','N');
INSERT INTO "airlines" VALUES (100,'Aerocon','','AEK','AEROCON','Bolivia','N');