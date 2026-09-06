CREATE TABLE "city" (
	"ID"	NUMBER ,
	"Name"	VARCHAR2(255)  DEFAULT '',
	"CountryCode"	VARCHAR2(255)  DEFAULT '',
	"District"	VARCHAR2(255)  DEFAULT '',
	"Population"	NUMBER  DEFAULT '0',
	PRIMARY KEY("ID")
);
CREATE TABLE "country" (
	"Code"	VARCHAR2(255)  DEFAULT '',
	"Name"	VARCHAR2(255)  DEFAULT '',
	"Continent"	VARCHAR2(255)  DEFAULT 'Asia',
	"Region"	VARCHAR2(255)  DEFAULT '',
	"SurfaceArea"	NUMBER  DEFAULT '0.00',
	"IndepYear"	NUMBER DEFAULT NULL,
	"Population"	NUMBER  DEFAULT '0',
	"LifeExpectancy"	NUMBER DEFAULT NULL,
	"GNP"	NUMBER DEFAULT NULL,
	"GNPOld"	NUMBER DEFAULT NULL,
	"LocalName"	VARCHAR2(255)  DEFAULT '',
	"GovernmentForm"	VARCHAR2(255)  DEFAULT '',
	"HeadOfState"	VARCHAR2(255) DEFAULT NULL,
	"Capital"	NUMBER DEFAULT NULL,
	"Code2"	VARCHAR2(255)  DEFAULT '',
	PRIMARY KEY("Code")
);
CREATE TABLE "countrylanguage" (
	"CountryCode"	VARCHAR2(255)  DEFAULT '',
	"Language"	VARCHAR2(255)  DEFAULT '',
	"IsOfficial"	VARCHAR2(255)  DEFAULT 'F',
	"Percentage"	NUMBER  DEFAULT '0.0',
	PRIMARY KEY("CountryCode","Language")
);

INSERT INTO "city" VALUES (1,'Kabul','AFG','Kabol',1780000);
INSERT INTO "city" VALUES (2,'Qandahar','AFG','Qandahar',237500);
INSERT INTO "city" VALUES (3,'Herat','AFG','Herat',186800);
INSERT INTO "city" VALUES (4,'Mazar-e-Sharif','AFG','Balkh',127800);
INSERT INTO "city" VALUES (5,'Amsterdam','NLD','Noord-Holland',731200);
INSERT INTO "city" VALUES (6,'Rotterdam','NLD','Zuid-Holland',593321);
INSERT INTO "city" VALUES (7,'Haag','NLD','Zuid-Holland',440900);
INSERT INTO "city" VALUES (8,'Utrecht','NLD','Utrecht',234323);
INSERT INTO "city" VALUES (9,'Eindhoven','NLD','Noord-Brabant',201843);
INSERT INTO "city" VALUES (10,'Tilburg','NLD','Noord-Brabant',193238);
INSERT INTO "city" VALUES (11,'Groningen','NLD','Groningen',172701);
INSERT INTO "city" VALUES (12,'Breda','NLD','Noord-Brabant',160398);
INSERT INTO "city" VALUES (13,'Apeldoorn','NLD','Gelderland',153491);
INSERT INTO "city" VALUES (14,'Nijmegen','NLD','Gelderland',152463);
INSERT INTO "city" VALUES (15,'Enschede','NLD','Overijssel',149544);
INSERT INTO "city" VALUES (16,'Haarlem','NLD','Noord-Holland',148772);
INSERT INTO "city" VALUES (17,'Almere','NLD','Flevoland',142465);
INSERT INTO "city" VALUES (18,'Arnhem','NLD','Gelderland',138020);
INSERT INTO "city" VALUES (19,'Zaanstad','NLD','Noord-Holland',135621);
INSERT INTO "city" VALUES (20,'´s-Hertogenbosch','NLD','Noord-Brabant',129170);
INSERT INTO "city" VALUES (21,'Amersfoort','NLD','Utrecht',126270);
INSERT INTO "city" VALUES (22,'Maastricht','NLD','Limburg',122087);
INSERT INTO "city" VALUES (23,'Dordrecht','NLD','Zuid-Holland',119811);
INSERT INTO "city" VALUES (24,'Leiden','NLD','Zuid-Holland',117196);
INSERT INTO "city" VALUES (25,'Haarlemmermeer','NLD','Noord-Holland',110722);
INSERT INTO "city" VALUES (26,'Zoetermeer','NLD','Zuid-Holland',110214);
INSERT INTO "city" VALUES (27,'Emmen','NLD','Drenthe',105853);
INSERT INTO "city" VALUES (28,'Zwolle','NLD','Overijssel',105819);
INSERT INTO "city" VALUES (29,'Ede','NLD','Gelderland',101574);
INSERT INTO "city" VALUES (30,'Delft','NLD','Zuid-Holland',95268);
INSERT INTO "city" VALUES (31,'Heerlen','NLD','Limburg',95052);
INSERT INTO "city" VALUES (32,'Alkmaar','NLD','Noord-Holland',92713);
INSERT INTO "city" VALUES (33,'Willemstad','ANT','Curaçao',2345);
INSERT INTO "city" VALUES (34,'Tirana','ALB','Tirana',270000);
INSERT INTO "city" VALUES (35,'Alger','DZA','Alger',2168000);
INSERT INTO "city" VALUES (36,'Oran','DZA','Oran',609823);
INSERT INTO "city" VALUES (37,'Constantine','DZA','Constantine',443727);
INSERT INTO "city" VALUES (38,'Annaba','DZA','Annaba',222518);
INSERT INTO "city" VALUES (39,'Batna','DZA','Batna',183377);
INSERT INTO "city" VALUES (40,'Sétif','DZA','Sétif',179055);
INSERT INTO "city" VALUES (41,'Sidi Bel Abbès','DZA','Sidi Bel Abbès',153106);
INSERT INTO "city" VALUES (42,'Skikda','DZA','Skikda',128747);
INSERT INTO "city" VALUES (43,'Biskra','DZA','Biskra',128281);
INSERT INTO "city" VALUES (44,'Blida (el-Boulaida)','DZA','Blida',127284);
INSERT INTO "city" VALUES (45,'Béjaïa','DZA','Béjaïa',117162);
INSERT INTO "city" VALUES (46,'Mostaganem','DZA','Mostaganem',115212);
INSERT INTO "city" VALUES (47,'Tébessa','DZA','Tébessa',112007);
INSERT INTO "city" VALUES (48,'Tlemcen (Tilimsen)','DZA','Tlemcen',110242);
INSERT INTO "city" VALUES (49,'Béchar','DZA','Béchar',107311);
INSERT INTO "city" VALUES (50,'Tiaret','DZA','Tiaret',100118);
INSERT INTO "city" VALUES (51,'Ech-Chleff (el-Asnam)','DZA','Chlef',96794);
INSERT INTO "city" VALUES (52,'Ghardaïa','DZA','Ghardaïa',89415);
INSERT INTO "city" VALUES (53,'Tafuna','ASM','Tutuila',5200);
INSERT INTO "city" VALUES (54,'Fagatogo','ASM','Tutuila',2323);
INSERT INTO "city" VALUES (55,'Andorra la Vella','AND','Andorra la Vella',21189);
INSERT INTO "city" VALUES (56,'Luanda','AGO','Luanda',2022000);
INSERT INTO "city" VALUES (57,'Huambo','AGO','Huambo',163100);
INSERT INTO "city" VALUES (58,'Lobito','AGO','Benguela',130000);
INSERT INTO "city" VALUES (59,'Benguela','AGO','Benguela',128300);
INSERT INTO "city" VALUES (60,'Namibe','AGO','Namibe',118200);
INSERT INTO "city" VALUES (61,'South Hill','AIA','–',961);
INSERT INTO "city" VALUES (62,'The Valley','AIA','–',595);
INSERT INTO "city" VALUES (63,'Saint John´s','ATG','St John',24000);
INSERT INTO "city" VALUES (64,'Dubai','ARE','Dubai',669181);
INSERT INTO "city" VALUES (65,'Abu Dhabi','ARE','Abu Dhabi',398695);
INSERT INTO "city" VALUES (66,'Sharja','ARE','Sharja',320095);
INSERT INTO "city" VALUES (67,'al-Ayn','ARE','Abu Dhabi',225970);
INSERT INTO "city" VALUES (68,'Ajman','ARE','Ajman',114395);
INSERT INTO "city" VALUES (69,'Buenos Aires','ARG','Distrito Federal',2982146);
INSERT INTO "city" VALUES (70,'La Matanza','ARG','Buenos Aires',1266461);
INSERT INTO "city" VALUES (71,'Córdoba','ARG','Córdoba',1157507);
INSERT INTO "city" VALUES (72,'Rosario','ARG','Santa Fé',907718);
INSERT INTO "city" VALUES (73,'Lomas de Zamora','ARG','Buenos Aires',622013);
INSERT INTO "city" VALUES (74,'Quilmes','ARG','Buenos Aires',559249);
INSERT INTO "city" VALUES (75,'Almirante Brown','ARG','Buenos Aires',538918);
INSERT INTO "city" VALUES (76,'La Plata','ARG','Buenos Aires',521936);
INSERT INTO "city" VALUES (77,'Mar del Plata','ARG','Buenos Aires',512880);
INSERT INTO "city" VALUES (78,'San Miguel de Tucumán','ARG','Tucumán',470809);
INSERT INTO "city" VALUES (79,'Lanús','ARG','Buenos Aires',469735);
INSERT INTO "city" VALUES (80,'Merlo','ARG','Buenos Aires',463846);
INSERT INTO "city" VALUES (81,'General San Martín','ARG','Buenos Aires',422542);
INSERT INTO "city" VALUES (82,'Salta','ARG','Salta',367550);
INSERT INTO "city" VALUES (83,'Moreno','ARG','Buenos Aires',356993);
INSERT INTO "city" VALUES (84,'Santa Fé','ARG','Santa Fé',353063);
INSERT INTO "city" VALUES (85,'Avellaneda','ARG','Buenos Aires',353046);
INSERT INTO "city" VALUES (86,'Tres de Febrero','ARG','Buenos Aires',352311);
INSERT INTO "city" VALUES (87,'Morón','ARG','Buenos Aires',349246);
INSERT INTO "city" VALUES (88,'Florencio Varela','ARG','Buenos Aires',315432);
INSERT INTO "city" VALUES (89,'San Isidro','ARG','Buenos Aires',306341);
INSERT INTO "city" VALUES (90,'Tigre','ARG','Buenos Aires',296226);
INSERT INTO "city" VALUES (91,'Malvinas Argentinas','ARG','Buenos Aires',290335);
INSERT INTO "city" VALUES (92,'Vicente López','ARG','Buenos Aires',288341);
INSERT INTO "city" VALUES (93,'Berazategui','ARG','Buenos Aires',276916);
INSERT INTO "city" VALUES (94,'Corrientes','ARG','Corrientes',258103);
INSERT INTO "city" VALUES (95,'San Miguel','ARG','Buenos Aires',248700);
INSERT INTO "city" VALUES (96,'Bahía Blanca','ARG','Buenos Aires',239810);
INSERT INTO "city" VALUES (97,'Esteban Echeverría','ARG','Buenos Aires',235760);
INSERT INTO "city" VALUES (98,'Resistencia','ARG','Chaco',229212);
INSERT INTO "city" VALUES (99,'José C. Paz','ARG','Buenos Aires',221754);
INSERT INTO "city" VALUES (100,'Paraná','ARG','Entre Rios',207041);
INSERT INTO "city" VALUES (101,'Godoy Cruz','ARG','Mendoza',206998);

INSERT INTO "country" VALUES ('ABW','Aruba','North America','Caribbean',193.0,NULL,103000,78.4,828.0,793.0,'Aruba','Nonmetropolitan Territory of The Netherlands','Beatrix',129,'AW');
INSERT INTO "country" VALUES ('AFG','Afghanistan','Asia','Southern and Central Asia',652090.0,1919,22720000,45.9,5976.0,NULL,'Afganistan/Afqanestan','Islamic Emirate','Mohammad Omar',1,'AF');
INSERT INTO "country" VALUES ('AGO','Angola','Africa','Central Africa',1246700.0,1975,12878000,38.3,6648.0,7984.0,'Angola','Republic','José Eduardo dos Santos',56,'AO');
INSERT INTO "country" VALUES ('AIA','Anguilla','North America','Caribbean',96.0,NULL,8000,76.1,63.2,NULL,'Anguilla','Dependent Territory of the UK','Elisabeth II',62,'AI');
INSERT INTO "country" VALUES ('ALB','Albania','Europe','Southern Europe',28748.0,1912,3401200,71.6,3205.0,2500.0,'Shqipëria','Republic','Rexhep Mejdani',34,'AL');
INSERT INTO "country" VALUES ('AND','Andorra','Europe','Southern Europe',468.0,1278,78000,83.5,1630.0,NULL,'Andorra','Parliamentary Coprincipality','',55,'AD');
INSERT INTO "country" VALUES ('ANT','Netherlands Antilles','North America','Caribbean',800.0,NULL,217000,74.7,1941.0,NULL,'Nederlandse Antillen','Nonmetropolitan Territory of The Netherlands','Beatrix',33,'AN');
INSERT INTO "country" VALUES ('ARE','United Arab Emirates','Asia','Middle East',83600.0,1971,2441000,74.1,37966.0,36846.0,'Al-Imarat al-´Arabiya al-Muttahida','Emirate Federation','Zayid bin Sultan al-Nahayan',65,'AE');
INSERT INTO "country" VALUES ('ARG','Argentina','South America','South America',2780400.0,1816,37032000,75.1,340238.0,323310.0,'Argentina','Federal Republic','Fernando de la Rúa',69,'AR');
INSERT INTO "country" VALUES ('ARM','Armenia','Asia','Middle East',29800.0,1991,3520000,66.4,1813.0,1627.0,'Hajastan','Republic','Robert Kotšarjan',126,'AM');
INSERT INTO "country" VALUES ('ASM','American Samoa','Oceania','Polynesia',199.0,NULL,68000,75.1,334.0,NULL,'Amerika Samoa','US Territory','George W. Bush',54,'AS');
INSERT INTO "country" VALUES ('ATA','Antarctica','Antarctica','Antarctica',13120000.0,NULL,0,NULL,0.0,NULL,'–','Co-administrated','',NULL,'AQ');
INSERT INTO "country" VALUES ('ATF','French Southern territories','Antarctica','Antarctica',7780.0,NULL,0,NULL,0.0,NULL,'Terres australes françaises','Nonmetropolitan Territory of France','Jacques Chirac',NULL,'TF');
INSERT INTO "country" VALUES ('ATG','Antigua and Barbuda','North America','Caribbean',442.0,1981,68000,70.5,612.0,584.0,'Antigua and Barbuda','Constitutional Monarchy','Elisabeth II',63,'AG');
INSERT INTO "country" VALUES ('AUS','Australia','Oceania','Australia and New Zealand',7741220.0,1901,18886000,79.8,351182.0,392911.0,'Australia','Constitutional Monarchy, Federation','Elisabeth II',135,'AU');
INSERT INTO "country" VALUES ('AUT','Austria','Europe','Western Europe',83859.0,1918,8091800,77.7,211860.0,206025.0,'Österreich','Federal Republic','Thomas Klestil',1523,'AT');
INSERT INTO "country" VALUES ('AZE','Azerbaijan','Asia','Middle East',86600.0,1991,7734000,62.9,4127.0,4100.0,'Azärbaycan','Federal Republic','Heydär Äliyev',144,'AZ');
INSERT INTO "country" VALUES ('BDI','Burundi','Africa','Eastern Africa',27834.0,1962,6695000,46.2,903.0,982.0,'Burundi/Uburundi','Republic','Pierre Buyoya',552,'BI');
INSERT INTO "country" VALUES ('BEL','Belgium','Europe','Western Europe',30518.0,1830,10239000,77.8,249704.0,243948.0,'België/Belgique','Constitutional Monarchy, Federation','Albert II',179,'BE');
INSERT INTO "country" VALUES ('BEN','Benin','Africa','Western Africa',112622.0,1960,6097000,50.2,2357.0,2141.0,'Bénin','Republic','Mathieu Kérékou',187,'BJ');
INSERT INTO "country" VALUES ('BFA','Burkina Faso','Africa','Western Africa',274000.0,1960,11937000,46.7,2425.0,2201.0,'Burkina Faso','Republic','Blaise Compaoré',549,'BF');
INSERT INTO "country" VALUES ('BGD','Bangladesh','Asia','Southern and Central Asia',143998.0,1971,129155000,60.2,32852.0,31966.0,'Bangladesh','Republic','Shahabuddin Ahmad',150,'BD');
INSERT INTO "country" VALUES ('BGR','Bulgaria','Europe','Eastern Europe',110994.0,1908,8190900,70.9,12178.0,10169.0,'Balgarija','Republic','Petar Stojanov',539,'BG');
INSERT INTO "country" VALUES ('BHR','Bahrain','Asia','Middle East',694.0,1971,617000,73.0,6366.0,6097.0,'Al-Bahrayn','Monarchy (Emirate)','Hamad ibn Isa al-Khalifa',149,'BH');
INSERT INTO "country" VALUES ('BHS','Bahamas','North America','Caribbean',13878.0,1973,307000,71.1,3527.0,3347.0,'The Bahamas','Constitutional Monarchy','Elisabeth II',148,'BS');
INSERT INTO "country" VALUES ('BIH','Bosnia and Herzegovina','Europe','Southern Europe',51197.0,1992,3972000,71.5,2841.0,NULL,'Bosna i Hercegovina','Federal Republic','Ante Jelavic',201,'BA');
INSERT INTO "country" VALUES ('BLR','Belarus','Europe','Eastern Europe',207600.0,1991,10236000,68.0,13714.0,NULL,'Belarus','Republic','Aljaksandr Lukašenka',3520,'BY');
INSERT INTO "country" VALUES ('BLZ','Belize','North America','Central America',22696.0,1981,241000,70.9,630.0,616.0,'Belize','Constitutional Monarchy','Elisabeth II',185,'BZ');
INSERT INTO "country" VALUES ('BMU','Bermuda','North America','North America',53.0,NULL,65000,76.9,2328.0,2190.0,'Bermuda','Dependent Territory of the UK','Elisabeth II',191,'BM');
INSERT INTO "country" VALUES ('BOL','Bolivia','South America','South America',1098581.0,1825,8329000,63.7,8571.0,7967.0,'Bolivia','Republic','Hugo Bánzer Suárez',194,'BO');
INSERT INTO "country" VALUES ('BRA','Brazil','South America','South America',8547403.0,1822,170115000,62.9,776739.0,804108.0,'Brasil','Federal Republic','Fernando Henrique Cardoso',211,'BR');
INSERT INTO "country" VALUES ('BRB','Barbados','North America','Caribbean',430.0,1966,270000,73.0,2223.0,2186.0,'Barbados','Constitutional Monarchy','Elisabeth II',174,'BB');
INSERT INTO "country" VALUES ('BRN','Brunei','Asia','Southeast Asia',5765.0,1984,328000,73.6,11705.0,12460.0,'Brunei Darussalam','Monarchy (Sultanate)','Haji Hassan al-Bolkiah',538,'BN');
INSERT INTO "country" VALUES ('BTN','Bhutan','Asia','Southern and Central Asia',47000.0,1910,2124000,52.4,372.0,383.0,'Druk-Yul','Monarchy','Jigme Singye Wangchuk',192,'BT');
INSERT INTO "country" VALUES ('BVT','Bouvet Island','Antarctica','Antarctica',59.0,NULL,0,NULL,0.0,NULL,'Bouvetøya','Dependent Territory of Norway','Harald V',NULL,'BV');
INSERT INTO "country" VALUES ('BWA','Botswana','Africa','Southern Africa',581730.0,1966,1622000,39.3,4834.0,4935.0,'Botswana','Republic','Festus G. Mogae',204,'BW');
INSERT INTO "country" VALUES ('CAF','Central African Republic','Africa','Central Africa',622984.0,1960,3615000,44.0,1054.0,993.0,'Centrafrique/Bê-Afrîka','Republic','Ange-Félix Patassé',1889,'CF');
INSERT INTO "country" VALUES ('CAN','Canada','North America','North America',9970610.0,1867,31147000,79.4,598862.0,625626.0,'Canada','Constitutional Monarchy, Federation','Elisabeth II',1822,'CA');
INSERT INTO "country" VALUES ('CCK','Cocos (Keeling) Islands','Oceania','Australia and New Zealand',14.0,NULL,600,NULL,0.0,NULL,'Cocos (Keeling) Islands','Territory of Australia','Elisabeth II',2317,'CC');
INSERT INTO "country" VALUES ('CHE','Switzerland','Europe','Western Europe',41284.0,1499,7160400,79.6,264478.0,256092.0,'Schweiz/Suisse/Svizzera/Svizra','Federation','Adolf Ogi',3248,'CH');
INSERT INTO "country" VALUES ('CHL','Chile','South America','South America',756626.0,1810,15211000,75.7,72949.0,75780.0,'Chile','Republic','Ricardo Lagos Escobar',554,'CL');
INSERT INTO "country" VALUES ('CHN','China','Asia','Eastern Asia',9572900.0,-1523,1277558000,71.4,982268.0,917719.0,'Zhongquo','People''sRepublic','Jiang Zemin',1891,'CN');
INSERT INTO "country" VALUES ('CIV','Côte d’Ivoire','Africa','Western Africa',322463.0,1960,14786000,45.2,11345.0,10285.0,'Côte d’Ivoire','Republic','Laurent Gbagbo',2814,'CI');
INSERT INTO "country" VALUES ('CMR','Cameroon','Africa','Central Africa',475442.0,1960,15085000,54.8,9174.0,8596.0,'Cameroun/Cameroon','Republic','Paul Biya',1804,'CM');
INSERT INTO "country" VALUES ('COD','Congo, The Democratic Republic of the','Africa','Central Africa',2344858.0,1960,51654000,48.8,6964.0,2474.0,'République Démocratique du Congo','Republic','Joseph Kabila',2298,'CD');
INSERT INTO "country" VALUES ('COG','Congo','Africa','Central Africa',342000.0,1960,2943000,47.4,2108.0,2287.0,'Congo','Republic','Denis Sassou-Nguesso',2296,'CG');
INSERT INTO "country" VALUES ('COK','Cook Islands','Oceania','Polynesia',236.0,NULL,20000,71.1,100.0,NULL,'The Cook Islands','Nonmetropolitan Territory of New Zealand','Elisabeth II',583,'CK');
INSERT INTO "country" VALUES ('COL','Colombia','South America','South America',1138914.0,1810,42321000,70.3,102896.0,105116.0,'Colombia','Republic','Andrés Pastrana Arango',2257,'CO');
INSERT INTO "country" VALUES ('COM','Comoros','Africa','Eastern Africa',1862.0,1975,578000,60.0,4401.0,4361.0,'Komori/Comores','Republic','Azali Assoumani',2295,'KM');
INSERT INTO "country" VALUES ('CPV','Cape Verde','Africa','Western Africa',4033.0,1975,428000,68.9,435.0,420.0,'Cabo Verde','Republic','António Mascarenhas Monteiro',1859,'CV');
INSERT INTO "country" VALUES ('CRI','Costa Rica','North America','Central America',51100.0,1821,4023000,75.8,10226.0,9757.0,'Costa Rica','Republic','Miguel Ángel Rodríguez Echeverría',584,'CR');
INSERT INTO "country" VALUES ('CUB','Cuba','North America','Caribbean',110861.0,1902,11201000,76.2,17843.0,18862.0,'Cuba','Socialistic Republic','Fidel Castro Ruz',2413,'CU');
INSERT INTO "country" VALUES ('CXR','Christmas Island','Oceania','Australia and New Zealand',135.0,NULL,2500,NULL,0.0,NULL,'Christmas Island','Territory of Australia','Elisabeth II',1791,'CX');
INSERT INTO "country" VALUES ('CYM','Cayman Islands','North America','Caribbean',264.0,NULL,38000,78.9,1263.0,1186.0,'Cayman Islands','Dependent Territory of the UK','Elisabeth II',553,'KY');
INSERT INTO "country" VALUES ('CYP','Cyprus','Asia','Middle East',9251.0,1960,754700,76.7,9333.0,8246.0,'Kýpros/Kibris','Republic','Glafkos Klerides',2430,'CY');
INSERT INTO "country" VALUES ('CZE','Czech Republic','Europe','Eastern Europe',78866.0,1993,10278100,74.5,55017.0,52037.0,'¸esko','Republic','Václav Havel',3339,'CZ');
INSERT INTO "country" VALUES ('DEU','Germany','Europe','Western Europe',357022.0,1955,82164700,77.4,2133367.0,2102826.0,'Deutschland','Federal Republic','Johannes Rau',3068,'DE');
INSERT INTO "country" VALUES ('DJI','Djibouti','Africa','Eastern Africa',23200.0,1977,638000,50.8,382.0,373.0,'Djibouti/Jibuti','Republic','Ismail Omar Guelleh',585,'DJ');
INSERT INTO "country" VALUES ('DMA','Dominica','North America','Caribbean',751.0,1978,71000,73.4,256.0,243.0,'Dominica','Republic','Vernon Shaw',586,'DM');
INSERT INTO "country" VALUES ('DNK','Denmark','Europe','Nordic Countries',43094.0,800,5330000,76.5,174099.0,169264.0,'Danmark','Constitutional Monarchy','Margrethe II',3315,'DK');
INSERT INTO "country" VALUES ('DOM','Dominican Republic','North America','Caribbean',48511.0,1844,8495000,73.2,15846.0,15076.0,'República Dominicana','Republic','Hipólito Mejía Domínguez',587,'DO');
INSERT INTO "country" VALUES ('DZA','Algeria','Africa','Northern Africa',2381741.0,1962,31471000,69.7,49982.0,46966.0,'Al-Jaza’ir/Algérie','Republic','Abdelaziz Bouteflika',35,'DZ');
INSERT INTO "country" VALUES ('ECU','Ecuador','South America','South America',283561.0,1822,12646000,71.1,19770.0,19769.0,'Ecuador','Republic','Gustavo Noboa Bejarano',594,'EC');
INSERT INTO "country" VALUES ('EGY','Egypt','Africa','Northern Africa',1001449.0,1922,68470000,63.3,82710.0,75617.0,'Misr','Republic','Hosni Mubarak',608,'EG');
INSERT INTO "country" VALUES ('ERI','Eritrea','Africa','Eastern Africa',117600.0,1993,3850000,55.8,650.0,755.0,'Ertra','Republic','Isayas Afewerki [Isaias Afwerki]',652,'ER');
INSERT INTO "country" VALUES ('ESH','Western Sahara','Africa','Northern Africa',266000.0,NULL,293000,49.8,60.0,NULL,'As-Sahrawiya','Occupied by Marocco','Mohammed Abdel Aziz',2453,'EH');
INSERT INTO "country" VALUES ('ESP','Spain','Europe','Southern Europe',505992.0,1492,39441700,78.8,553233.0,532031.0,'España','Constitutional Monarchy','Juan Carlos I',653,'ES');
INSERT INTO "country" VALUES ('EST','Estonia','Europe','Baltic Countries',45227.0,1991,1439200,69.5,5328.0,3371.0,'Eesti','Republic','Lennart Meri',3791,'EE');
INSERT INTO "country" VALUES ('ETH','Ethiopia','Africa','Eastern Africa',1104300.0,-1000,62565000,45.2,6353.0,6180.0,'YeItyop´iya','Republic','Negasso Gidada',756,'ET');
INSERT INTO "country" VALUES ('FIN','Finland','Europe','Nordic Countries',338145.0,1917,5171300,77.4,121914.0,119833.0,'Suomi','Republic','Tarja Halonen',3236,'FI');
INSERT INTO "country" VALUES ('FJI','Fiji Islands','Oceania','Melanesia',18274.0,1970,817000,67.9,1536.0,2149.0,'Fiji Islands','Republic','Josefa Iloilo',764,'FJ');
INSERT INTO "country" VALUES ('FLK','Falkland Islands','South America','South America',12173.0,NULL,2000,NULL,0.0,NULL,'Falkland Islands','Dependent Territory of the UK','Elisabeth II',763,'FK');
INSERT INTO "country" VALUES ('FRA','France','Europe','Western Europe',551500.0,843,59225700,78.8,1424285.0,1392448.0,'France','Republic','Jacques Chirac',2974,'FR');
INSERT INTO "country" VALUES ('FRO','Faroe Islands','Europe','Nordic Countries',1399.0,NULL,43000,78.4,0.0,NULL,'Føroyar','Part of Denmark','Margrethe II',901,'FO');
INSERT INTO "country" VALUES ('FSM','Micronesia, Federated States of','Oceania','Micronesia',702.0,1990,119000,68.6,212.0,NULL,'Micronesia','Federal Republic','Leo A. Falcam',2689,'FM');
INSERT INTO "country" VALUES ('GAB','Gabon','Africa','Central Africa',267668.0,1960,1226000,50.1,5493.0,5279.0,'Le Gabon','Republic','Omar Bongo',902,'GA');
INSERT INTO "country" VALUES ('GBR','United Kingdom','Europe','British Islands',242900.0,1066,59623400,77.7,1378330.0,1296830.0,'United Kingdom','Constitutional Monarchy','Elisabeth II',456,'GB');
INSERT INTO "country" VALUES ('GEO','Georgia','Asia','Middle East',69700.0,1991,4968000,64.5,6064.0,5924.0,'Sakartvelo','Republic','Eduard Ševardnadze',905,'GE');
INSERT INTO "country" VALUES ('GHA','Ghana','Africa','Western Africa',238533.0,1957,20212000,57.4,7137.0,6884.0,'Ghana','Republic','John Kufuor',910,'GH');
INSERT INTO "country" VALUES ('GIB','Gibraltar','Europe','Southern Europe',6.0,NULL,25000,79.0,258.0,NULL,'Gibraltar','Dependent Territory of the UK','Elisabeth II',915,'GI');
INSERT INTO "country" VALUES ('GIN','Guinea','Africa','Western Africa',245857.0,1958,7430000,45.6,2352.0,2383.0,'Guinée','Republic','Lansana Conté',926,'GN');
INSERT INTO "country" VALUES ('GLP','Guadeloupe','North America','Caribbean',1705.0,NULL,456000,77.0,3501.0,NULL,'Guadeloupe','Overseas Department of France','Jacques Chirac',919,'GP');
INSERT INTO "country" VALUES ('GMB','Gambia','Africa','Western Africa',11295.0,1965,1305000,53.2,320.0,325.0,'The Gambia','Republic','Yahya Jammeh',904,'GM');
INSERT INTO "country" VALUES ('GNB','Guinea-Bissau','Africa','Western Africa',36125.0,1974,1213000,49.0,293.0,272.0,'Guiné-Bissau','Republic','Kumba Ialá',927,'GW');
INSERT INTO "country" VALUES ('GNQ','Equatorial Guinea','Africa','Central Africa',28051.0,1968,453000,53.6,283.0,542.0,'Guinea Ecuatorial','Republic','Teodoro Obiang Nguema Mbasogo',2972,'GQ');
INSERT INTO "country" VALUES ('GRC','Greece','Europe','Southern Europe',131626.0,1830,10545700,78.4,120724.0,119946.0,'Elláda','Republic','Kostis Stefanopoulos',2401,'GR');
INSERT INTO "country" VALUES ('GRD','Grenada','North America','Caribbean',344.0,1974,94000,64.5,318.0,NULL,'Grenada','Constitutional Monarchy','Elisabeth II',916,'GD');
INSERT INTO "country" VALUES ('GRL','Greenland','North America','North America',2166090.0,NULL,56000,68.1,0.0,NULL,'Kalaallit Nunaat/Grønland','Part of Denmark','Margrethe II',917,'GL');
INSERT INTO "country" VALUES ('GTM','Guatemala','North America','Central America',108889.0,1821,11385000,66.2,19008.0,17797.0,'Guatemala','Republic','Alfonso Portillo Cabrera',922,'GT');
INSERT INTO "country" VALUES ('GUF','French Guiana','South America','South America',90000.0,NULL,181000,76.1,681.0,NULL,'Guyane française','Overseas Department of France','Jacques Chirac',3014,'GF');
INSERT INTO "country" VALUES ('GUM','Guam','Oceania','Micronesia',549.0,NULL,168000,77.8,1197.0,1136.0,'Guam','US Territory','George W. Bush',921,'GU');
INSERT INTO "country" VALUES ('GUY','Guyana','South America','South America',214969.0,1966,861000,64.0,722.0,743.0,'Guyana','Republic','Bharrat Jagdeo',928,'GY');
INSERT INTO "country" VALUES ('HKG','Hong Kong','Asia','Eastern Asia',1075.0,NULL,6782000,79.5,166448.0,173610.0,'Xianggang/Hong Kong','Special Administrative Region of China','Jiang Zemin',937,'HK');
INSERT INTO "country" VALUES ('HMD','Heard Island and McDonald Islands','Antarctica','Antarctica',359.0,NULL,0,NULL,0.0,NULL,'Heard and McDonald Islands','Territory of Australia','Elisabeth II',NULL,'HM');
INSERT INTO "country" VALUES ('HND','Honduras','North America','Central America',112088.0,1838,6485000,69.9,5333.0,4697.0,'Honduras','Republic','Carlos Roberto Flores Facussé',933,'HN');
INSERT INTO "country" VALUES ('HRV','Croatia','Europe','Southern Europe',56538.0,1991,4473000,73.7,20208.0,19300.0,'Hrvatska','Republic','Štipe Mesic',2409,'HR');
INSERT INTO "country" VALUES ('HTI','Haiti','North America','Caribbean',27750.0,1804,8222000,49.2,3459.0,3107.0,'Haïti/Dayti','Republic','Jean-Bertrand Aristide',929,'HT');
INSERT INTO "country" VALUES ('HUN','Hungary','Europe','Eastern Europe',93030.0,1918,10043200,71.4,48267.0,45914.0,'Magyarország','Republic','Ferenc Mádl',3483,'HU');
INSERT INTO "country" VALUES ('IDN','Indonesia','Asia','Southeast Asia',1904569.0,1945,212107000,68.0,84982.0,215002.0,'Indonesia','Republic','Abdurrahman Wahid',939,'ID');
INSERT INTO "country" VALUES ('IND','India','Asia','Southern and Central Asia',3287263.0,1947,1013662000,62.5,447114.0,430572.0,'Bharat/India','Federal Republic','Kocheril Raman Narayanan',1109,'IN');
INSERT INTO "country" VALUES ('IOT','British Indian Ocean Territory','Africa','Eastern Africa',78.0,NULL,0,NULL,0.0,NULL,'British Indian Ocean Territory','Dependent Territory of the UK','Elisabeth II',NULL,'IO');

INSERT INTO "countrylanguage" VALUES ('ABW','Dutch','T',5.3);
INSERT INTO "countrylanguage" VALUES ('ABW','English','F',9.5);
INSERT INTO "countrylanguage" VALUES ('ABW','Papiamento','F',76.7);
INSERT INTO "countrylanguage" VALUES ('ABW','Spanish','F',7.4);
INSERT INTO "countrylanguage" VALUES ('AFG','Balochi','F',0.9);
INSERT INTO "countrylanguage" VALUES ('AFG','Dari','T',32.1);
INSERT INTO "countrylanguage" VALUES ('AFG','Pashto','T',52.4);
INSERT INTO "countrylanguage" VALUES ('AFG','Turkmenian','F',1.9);
INSERT INTO "countrylanguage" VALUES ('AFG','Uzbek','F',8.8);
INSERT INTO "countrylanguage" VALUES ('AGO','Ambo','F',2.4);
INSERT INTO "countrylanguage" VALUES ('AGO','Chokwe','F',4.2);
INSERT INTO "countrylanguage" VALUES ('AGO','Kongo','F',13.2);
INSERT INTO "countrylanguage" VALUES ('AGO','Luchazi','F',2.4);
INSERT INTO "countrylanguage" VALUES ('AGO','Luimbe-nganguela','F',5.4);
INSERT INTO "countrylanguage" VALUES ('AGO','Luvale','F',3.6);
INSERT INTO "countrylanguage" VALUES ('AGO','Mbundu','F',21.6);
INSERT INTO "countrylanguage" VALUES ('AGO','Nyaneka-nkhumbi','F',5.4);
INSERT INTO "countrylanguage" VALUES ('AGO','Ovimbundu','F',37.2);
INSERT INTO "countrylanguage" VALUES ('AIA','English','T',0.0);
INSERT INTO "countrylanguage" VALUES ('ALB','Albaniana','T',97.9);
INSERT INTO "countrylanguage" VALUES ('ALB','Greek','F',1.8);
INSERT INTO "countrylanguage" VALUES ('ALB','Macedonian','F',0.1);
INSERT INTO "countrylanguage" VALUES ('AND','Catalan','T',32.3);
INSERT INTO "countrylanguage" VALUES ('AND','French','F',6.2);
INSERT INTO "countrylanguage" VALUES ('AND','Portuguese','F',10.8);
INSERT INTO "countrylanguage" VALUES ('AND','Spanish','F',44.6);
INSERT INTO "countrylanguage" VALUES ('ANT','Dutch','T',0.0);
INSERT INTO "countrylanguage" VALUES ('ANT','English','F',7.8);
INSERT INTO "countrylanguage" VALUES ('ANT','Papiamento','T',86.2);
INSERT INTO "countrylanguage" VALUES ('ARE','Arabic','T',42.0);
INSERT INTO "countrylanguage" VALUES ('ARE','Hindi','F',0.0);
INSERT INTO "countrylanguage" VALUES ('ARG','Indian Languages','F',0.3);
INSERT INTO "countrylanguage" VALUES ('ARG','Italian','F',1.7);
INSERT INTO "countrylanguage" VALUES ('ARG','Spanish','T',96.8);
INSERT INTO "countrylanguage" VALUES ('ARM','Armenian','T',93.4);
INSERT INTO "countrylanguage" VALUES ('ARM','Azerbaijani','F',2.6);
INSERT INTO "countrylanguage" VALUES ('ASM','English','T',3.1);
INSERT INTO "countrylanguage" VALUES ('ASM','Samoan','T',90.6);
INSERT INTO "countrylanguage" VALUES ('ASM','Tongan','F',3.1);
INSERT INTO "countrylanguage" VALUES ('ATG','Creole English','F',95.7);
INSERT INTO "countrylanguage" VALUES ('ATG','English','T',0.0);
INSERT INTO "countrylanguage" VALUES ('AUS','Arabic','F',1.0);
INSERT INTO "countrylanguage" VALUES ('AUS','Canton Chinese','F',1.1);
INSERT INTO "countrylanguage" VALUES ('AUS','English','T',81.2);
INSERT INTO "countrylanguage" VALUES ('AUS','German','F',0.6);
INSERT INTO "countrylanguage" VALUES ('AUS','Greek','F',1.6);
INSERT INTO "countrylanguage" VALUES ('AUS','Italian','F',2.2);
INSERT INTO "countrylanguage" VALUES ('AUS','Serbo-Croatian','F',0.6);
INSERT INTO "countrylanguage" VALUES ('AUS','Vietnamese','F',0.8);
INSERT INTO "countrylanguage" VALUES ('AUT','Czech','F',0.2);
INSERT INTO "countrylanguage" VALUES ('AUT','German','T',92.0);
INSERT INTO "countrylanguage" VALUES ('AUT','Hungarian','F',0.4);
INSERT INTO "countrylanguage" VALUES ('AUT','Polish','F',0.2);
INSERT INTO "countrylanguage" VALUES ('AUT','Romanian','F',0.2);
INSERT INTO "countrylanguage" VALUES ('AUT','Serbo-Croatian','F',2.2);
INSERT INTO "countrylanguage" VALUES ('AUT','Slovene','F',0.4);
INSERT INTO "countrylanguage" VALUES ('AUT','Turkish','F',1.5);
INSERT INTO "countrylanguage" VALUES ('AZE','Armenian','F',2.0);
INSERT INTO "countrylanguage" VALUES ('AZE','Azerbaijani','T',89.0);
INSERT INTO "countrylanguage" VALUES ('AZE','Lezgian','F',2.3);
INSERT INTO "countrylanguage" VALUES ('AZE','Russian','F',3.0);
INSERT INTO "countrylanguage" VALUES ('BDI','French','T',0.0);
INSERT INTO "countrylanguage" VALUES ('BDI','Kirundi','T',98.1);
INSERT INTO "countrylanguage" VALUES ('BDI','Swahili','F',0.0);
INSERT INTO "countrylanguage" VALUES ('BEL','Arabic','F',1.6);
INSERT INTO "countrylanguage" VALUES ('BEL','Dutch','T',59.2);
INSERT INTO "countrylanguage" VALUES ('BEL','French','T',32.6);
INSERT INTO "countrylanguage" VALUES ('BEL','German','T',1.0);
INSERT INTO "countrylanguage" VALUES ('BEL','Italian','F',2.4);
INSERT INTO "countrylanguage" VALUES ('BEL','Turkish','F',0.9);
INSERT INTO "countrylanguage" VALUES ('BEN','Adja','F',11.1);
INSERT INTO "countrylanguage" VALUES ('BEN','Aizo','F',8.7);
INSERT INTO "countrylanguage" VALUES ('BEN','Bariba','F',8.7);
INSERT INTO "countrylanguage" VALUES ('BEN','Fon','F',39.8);
INSERT INTO "countrylanguage" VALUES ('BEN','Ful','F',5.6);
INSERT INTO "countrylanguage" VALUES ('BEN','Joruba','F',12.2);
INSERT INTO "countrylanguage" VALUES ('BEN','Somba','F',6.7);
INSERT INTO "countrylanguage" VALUES ('BFA','Busansi','F',3.5);
INSERT INTO "countrylanguage" VALUES ('BFA','Dagara','F',3.1);
INSERT INTO "countrylanguage" VALUES ('BFA','Dyula','F',2.6);
INSERT INTO "countrylanguage" VALUES ('BFA','Ful','F',9.7);
INSERT INTO "countrylanguage" VALUES ('BFA','Gurma','F',5.7);
INSERT INTO "countrylanguage" VALUES ('BFA','Mossi','F',50.2);
INSERT INTO "countrylanguage" VALUES ('BGD','Bengali','T',97.7);
INSERT INTO "countrylanguage" VALUES ('BGD','Chakma','F',0.4);
INSERT INTO "countrylanguage" VALUES ('BGD','Garo','F',0.1);
INSERT INTO "countrylanguage" VALUES ('BGD','Khasi','F',0.1);
INSERT INTO "countrylanguage" VALUES ('BGD','Marma','F',0.2);
INSERT INTO "countrylanguage" VALUES ('BGD','Santhali','F',0.1);
INSERT INTO "countrylanguage" VALUES ('BGD','Tripuri','F',0.1);
INSERT INTO "countrylanguage" VALUES ('BGR','Bulgariana','T',83.2);
INSERT INTO "countrylanguage" VALUES ('BGR','Macedonian','F',2.6);
INSERT INTO "countrylanguage" VALUES ('BGR','Romani','F',3.7);
INSERT INTO "countrylanguage" VALUES ('BGR','Turkish','F',9.4);
INSERT INTO "countrylanguage" VALUES ('BHR','Arabic','T',67.7);
INSERT INTO "countrylanguage" VALUES ('BHR','English','F',0.0);
INSERT INTO "countrylanguage" VALUES ('BHS','Creole English','F',89.7);
INSERT INTO "countrylanguage" VALUES ('BHS','Creole French','F',10.3);
INSERT INTO "countrylanguage" VALUES ('BIH','Serbo-Croatian','T',99.2);
INSERT INTO "countrylanguage" VALUES ('BLR','Belorussian','T',65.6);
INSERT INTO "countrylanguage" VALUES ('BLR','Polish','F',0.6);