CREATE TABLE "circuits" (
	"circuitId"	NUMBER,
	"circuitRef"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"location"	VARCHAR2(255),
	"country"	VARCHAR2(255),
	"lat"	NUMBER,
	"lng"	NUMBER,
	"alt"	VARCHAR2(255),
	"url"	VARCHAR2(255),
	PRIMARY KEY("circuitId")
);
CREATE TABLE "races" (
	"raceId"	NUMBER,
	"year"	NUMBER,
	"round"	NUMBER,
	"circuitId"	NUMBER,
	"name"	VARCHAR2(255),
	"NUMBER"	VARCHAR2(255),
	"time"	VARCHAR2(255),
	"url"	VARCHAR2(255),
	PRIMARY KEY("raceId")
);
CREATE TABLE "drivers" (
	"driverId"	NUMBER,
	"driverRef"	VARCHAR2(255),
	"number"	VARCHAR2(255),
	"code"	VARCHAR2(255),
	"forename"	VARCHAR2(255),
	"surname"	VARCHAR2(255),
	"dob"	VARCHAR2(255),
	"nationality"	VARCHAR2(255),
	"url"	VARCHAR2(255),
	PRIMARY KEY("driverId")
);
CREATE TABLE "status" (
	"statusId"	NUMBER,
	"status"	VARCHAR2(255),
	PRIMARY KEY("statusId")
);
CREATE TABLE "seasons" (
	"year"	NUMBER,
	"url"	VARCHAR2(255),
	PRIMARY KEY("year")
);
CREATE TABLE "constructors" (
	"constructorId"	NUMBER,
	"constructorRef"	VARCHAR2(255),
	"name"	VARCHAR2(255),
	"nationality"	VARCHAR2(255),
	"url"	VARCHAR2(255),
	PRIMARY KEY("constructorId")
);
CREATE TABLE "constructorStandings" (
	"constructorStandingsId"	NUMBER,
	"raceId"	NUMBER,
	"constructorId"	NUMBER,
	"points"	NUMBER,
	"position"	NUMBER,
	"positiontext"	VARCHAR2(255),
	"wins"	NUMBER,
	PRIMARY KEY("constructorStandingsId")
);
CREATE TABLE "results" (
	"resultId"	NUMBER,
	"raceId"	NUMBER,
	"driverId"	NUMBER,
	"constructorId"	NUMBER,
	"number"	NUMBER,
	"grid"	NUMBER,
	"position"	VARCHAR2(255),
	"positiontext"	VARCHAR2(255),
	"positionOrder"	NUMBER,
	"points"	NUMBER,
	"laps"	VARCHAR2(255),
	"time"	VARCHAR2(255),
	"milliseconds"	VARCHAR2(255),
	"fastestLap"	VARCHAR2(255),
	"rank"	VARCHAR2(255),
	"fastestLapTime"	VARCHAR2(255),
	"fastestLapSpeed"	VARCHAR2(255),
	"statusId"	NUMBER,
	PRIMARY KEY("resultId")
);
CREATE TABLE "driverStandings" (
	"driverStandingsId"	NUMBER,
	"raceId"	NUMBER,
	"driverId"	NUMBER,
	"points"	NUMBER,
	"position"	NUMBER,
	"positiontext"	VARCHAR2(255),
	"wins"	NUMBER,
	PRIMARY KEY("driverStandingsId")
);
CREATE TABLE "constructorResults" (
	"constructorResultsId"	NUMBER,
	"raceId"	NUMBER,
	"constructorId"	NUMBER,
	"points"	NUMBER,
	"status"	VARCHAR2(255),
	PRIMARY KEY("constructorResultsId")
);
CREATE TABLE "qualifying" (
	"qualifyId"	NUMBER,
	"raceId"	NUMBER,
	"driverId"	NUMBER,
	"constructorId"	NUMBER,
	"number"	NUMBER,
	"position"	NUMBER,
	"q1"	VARCHAR2(255),
	"q2"	VARCHAR2(255),
	"q3"	VARCHAR2(255),
	PRIMARY KEY("qualifyId")
);
CREATE TABLE "pitStops" (
	"raceId"	NUMBER,
	"driverId"	NUMBER,
	"stop"	NUMBER,
	"lap"	NUMBER,
	"time"	VARCHAR2(255),
	"duration"	VARCHAR2(255),
	"milliseconds"	NUMBER,
	PRIMARY KEY("raceId","driverId","stop")
);
CREATE TABLE "lapTimes" (
	"raceId"	NUMBER,
	"driverId"	NUMBER,
	"lap"	NUMBER,
	"position"	NUMBER,
	"time"	VARCHAR2(255),
	"milliseconds"	NUMBER,
	PRIMARY KEY("raceId","driverId","lap")
);

INSERT INTO "circuits" VALUES (1,'albert_park','Albert Park Grand Prix Circuit','Melbourne','Australia',-37.8497,144.968,'10','http://en.wikipedia.org/wiki/Melbourne_Grand_Prix_Circuit');
INSERT INTO "circuits" VALUES (2,'sepang','Sepang International Circuit','Kuala Lumpur','Malaysia',2.76083,101.738,'','http://en.wikipedia.org/wiki/Sepang_International_Circuit');
INSERT INTO "circuits" VALUES (3,'bahrain','Bahrain International Circuit','Sakhir','Bahrain',26.0325,50.5106,'','http://en.wikipedia.org/wiki/Bahrain_International_Circuit');
INSERT INTO "circuits" VALUES (4,'catalunya','Circuit de Barcelona-Catalunya','Montmel_','Spain',41.57,2.26111,'','http://en.wikipedia.org/wiki/Circuit_de_Barcelona-Catalunya');
INSERT INTO "circuits" VALUES (5,'istanbul','Istanbul Park','Istanbul','Turkey',40.9517,29.405,'','http://en.wikipedia.org/wiki/Istanbul_Park');
INSERT INTO "circuits" VALUES (6,'monaco','Circuit de Monaco','Monte-Carlo','Monaco',43.7347,7.42056,'','http://en.wikipedia.org/wiki/Circuit_de_Monaco');
INSERT INTO "circuits" VALUES (7,'villeneuve','Circuit Gilles Villeneuve','Montreal','Canada',45.5,-73.5228,'','http://en.wikipedia.org/wiki/Circuit_Gilles_Villeneuve');
INSERT INTO "circuits" VALUES (8,'magny_cours','Circuit de Nevers Magny-Cours','Magny Cours','France',46.8642,3.16361,'','http://en.wikipedia.org/wiki/Circuit_de_Nevers_Magny-Cours');
INSERT INTO "circuits" VALUES (9,'silverstone','Silverstone Circuit','Silverstone','UK',52.0786,-1.01694,'','http://en.wikipedia.org/wiki/Silverstone_Circuit');
INSERT INTO "circuits" VALUES (10,'hockenheimring','Hockenheimring','Hockenheim','Germany',49.3278,8.56583,'','http://en.wikipedia.org/wiki/Hockenheimring');
INSERT INTO "circuits" VALUES (11,'hungaroring','Hungaroring','Budapest','Hungary',47.5789,19.2486,'','http://en.wikipedia.org/wiki/Hungaroring');
INSERT INTO "circuits" VALUES (12,'valencia','Valencia Street Circuit','Valencia','Spain',39.4589,-0.331667,'','http://en.wikipedia.org/wiki/Valencia_Street_Circuit');
INSERT INTO "circuits" VALUES (13,'spa','Circuit de Spa-Francorchamps','Spa','Belgium',50.4372,5.97139,'','http://en.wikipedia.org/wiki/Circuit_de_Spa-Francorchamps');
INSERT INTO "circuits" VALUES (14,'monza','Autodromo Nazionale di Monza','Monza','Italy',45.6156,9.28111,'','http://en.wikipedia.org/wiki/Autodromo_Nazionale_Monza');
INSERT INTO "circuits" VALUES (15,'marina_bay','Marina Bay Street Circuit','Marina Bay','Singapore',1.2914,103.864,'','http://en.wikipedia.org/wiki/Marina_Bay_Street_Circuit');
INSERT INTO "circuits" VALUES (16,'fuji','Fuji Speedway','Oyama','Japan',35.3717,138.927,'','http://en.wikipedia.org/wiki/Fuji_Speedway');
INSERT INTO "circuits" VALUES (17,'shanghai','Shanghai International Circuit','Shanghai','China',31.3389,121.22,'','http://en.wikipedia.org/wiki/Shanghai_International_Circuit');
INSERT INTO "circuits" VALUES (18,'interlagos','Aut_dromo Jo Carlos Pace','Ṣo Paulo','Brazil',-23.7036,-46.6997,'','http://en.wikipedia.org/wiki/Aut%C3%B3dromo_Jos%C3%A9_Carlos_Pace');
INSERT INTO "circuits" VALUES (19,'indianapolis','Indianapolis Motor Speedway','Indianapolis','USA',39.795,-86.2347,'','http://en.wikipedia.org/wiki/Indianapolis_Motor_Speedway');
INSERT INTO "circuits" VALUES (20,'nurburgring','N_rburgring','N_rburg','Germany',50.3356,6.9475,'','http://en.wikipedia.org/wiki/N%C3%BCrburgring');
INSERT INTO "circuits" VALUES (21,'imola','Autodromo Enzo e Dino Ferrari','Imola','Italy',44.3439,11.7167,'','http://en.wikipedia.org/wiki/Autodromo_Enzo_e_Dino_Ferrari');
INSERT INTO "circuits" VALUES (22,'suzuka','Suzuka Circuit','Suzuka','Japan',34.8431,136.541,'','http://en.wikipedia.org/wiki/Suzuka_Circuit');
INSERT INTO "circuits" VALUES (23,'osterreichring','A1-Ring','Spielburg','Austria',47.2197,14.7647,'','http://en.wikipedia.org/wiki/A1-Ring');
INSERT INTO "circuits" VALUES (24,'yas_marina','Yas Marina Circuit','Abu Dhabi','UAE',24.4672,54.6031,'','http://en.wikipedia.org/wiki/Yas_Marina_Circuit');
INSERT INTO "circuits" VALUES (25,'galvez','Aut_dromo Juan y Oscar Glvez','Buenos Aires','Argentina',-34.6943,-58.4593,'','http://en.wikipedia.org/wiki/Aut%C3%B3dromo_Oscar_Alfredo_G%C3%A1lvez');
INSERT INTO "circuits" VALUES (26,'jerez','Circuito de Jerez','Jerez de la Frontera','Spain',36.7083,-6.03417,'','http://en.wikipedia.org/wiki/Circuito_Permanente_de_Jerez');
INSERT INTO "circuits" VALUES (27,'estoril','Aut_dromo do Estoril','Estoril','Portugal',38.7506,-9.39417,'','http://en.wikipedia.org/wiki/Aut%C3%B3dromo_do_Estoril');
INSERT INTO "circuits" VALUES (28,'okayama','Okayama International Circuit','Okayama','Japan',34.915,134.221,'','http://en.wikipedia.org/wiki/TI_Circuit');
INSERT INTO "circuits" VALUES (29,'adelaide','Adelaide Street Circuit','Adelaide','Australia',-34.9272,138.617,'','http://en.wikipedia.org/wiki/Adelaide_Street_Circuit');
INSERT INTO "circuits" VALUES (30,'kyalami','Kyalami','Midrand','South Africa',-25.9894,28.0767,'','http://en.wikipedia.org/wiki/Kyalami');
INSERT INTO "circuits" VALUES (31,'donington','Donington Park','Castle Donington','UK',52.8306,-1.37528,'','http://en.wikipedia.org/wiki/Donington_Park');
INSERT INTO "circuits" VALUES (32,'rodriguez','Aut_dromo Hermanos Rodr_guez','Mexico City','Mexico',19.4042,-99.0907,'','http://en.wikipedia.org/wiki/Aut%C3%B3dromo_Hermanos_Rodr%C3%ADguez');
INSERT INTO "circuits" VALUES (33,'phoenix','Phoenix street circuit','Phoenix','USA',33.4479,-112.075,'','http://en.wikipedia.org/wiki/Phoenix_street_circuit');
INSERT INTO "circuits" VALUES (34,'ricard','Circuit Paul Ricard','Le Castellet','France',43.2506,5.79167,'','http://en.wikipedia.org/wiki/Paul_Ricard_Circuit');
INSERT INTO "circuits" VALUES (35,'yeongam','Korean International Circuit','Yeongam County','Korea',34.7333,126.417,'','http://en.wikipedia.org/wiki/Korean_International_Circuit');
INSERT INTO "circuits" VALUES (36,'jacarepagua','Aut_dromo Internacional Nelson Piquet','Rio de Janeiro','Brazil',-22.9756,-43.395,'','http://en.wikipedia.org/wiki/Aut%C3%B3dromo_Internacional_Nelson_Piquet');
INSERT INTO "circuits" VALUES (37,'detroit','Detroit Street Circuit','Detroit','USA',42.3298,-83.0401,'','http://en.wikipedia.org/wiki/Detroit_street_circuit');
INSERT INTO "circuits" VALUES (38,'brands_hatch','Brands Hatch','Kent','UK',51.3569,0.263056,'','http://en.wikipedia.org/wiki/Brands_Hatch');
INSERT INTO "circuits" VALUES (39,'zandvoort','Circuit Park Zandvoort','Zandvoort','Netherlands',52.3888,4.54092,'','http://en.wikipedia.org/wiki/Circuit_Zandvoort');
INSERT INTO "circuits" VALUES (40,'zolder','Zolder','Heusden-Zolder','Belgium',50.9894,5.25694,'','http://en.wikipedia.org/wiki/Zolder');
INSERT INTO "circuits" VALUES (41,'dijon','Dijon-Prenois','Dijon','France',47.3625,4.89913,'','http://en.wikipedia.org/wiki/Dijon-Prenois');
INSERT INTO "circuits" VALUES (42,'dallas','Fair Park','Dallas','USA',32.7774,-96.7587,'','http://en.wikipedia.org/wiki/Fair_Park');
INSERT INTO "circuits" VALUES (43,'long_beach','Long Beach','California','USA',33.7651,-118.189,'','http://en.wikipedia.org/wiki/Long_Beach,_California');
INSERT INTO "circuits" VALUES (44,'las_vegas','Las Vegas Street Circuit','Nevada','USA',36.1162,-115.174,'','http://en.wikipedia.org/wiki/Las_Vegas,_Nevada');
INSERT INTO "circuits" VALUES (45,'jarama','Jarama','Madrid','Spain',40.6171,-3.58558,'','http://en.wikipedia.org/wiki/Circuito_Permanente_Del_Jarama');
INSERT INTO "circuits" VALUES (46,'watkins_glen','Watkins Glen','New York State','USA',42.3369,-76.9272,'','http://en.wikipedia.org/wiki/Watkins_Glen_International');
INSERT INTO "circuits" VALUES (47,'anderstorp','Scandinavian Raceway','Anderstorp','Sweden',57.2653,13.6042,'','http://en.wikipedia.org/wiki/Scandinavian_Raceway');
INSERT INTO "circuits" VALUES (48,'mosport','Mosport International Raceway','Ontario','Canada',44.0481,-78.6756,'','http://en.wikipedia.org/wiki/Mosport');
INSERT INTO "circuits" VALUES (49,'montjuic','Montjuc','Barcelona','Spain',41.3664,2.15167,'','http://en.wikipedia.org/wiki/Montju%C3%AFc_circuit');
INSERT INTO "circuits" VALUES (50,'nivelles','Nivelles-Baulers','Brussels','Belgium',50.6211,4.32694,'','http://en.wikipedia.org/wiki/Nivelles-Baulers');
INSERT INTO "circuits" VALUES (51,'charade','Charade Circuit','Clermont-Ferrand','France',45.7472,3.03889,'','http://en.wikipedia.org/wiki/Charade_Circuit');
INSERT INTO "circuits" VALUES (52,'tremblant','Circuit Mont-Tremblant','Quebec','Canada',46.1877,-74.6099,'','http://en.wikipedia.org/wiki/Circuit_Mont-Tremblant');
INSERT INTO "circuits" VALUES (53,'essarts','Rouen-Les-Essarts','Rouen','France',49.3306,1.00458,'','http://en.wikipedia.org/wiki/Rouen-Les-Essarts');
INSERT INTO "circuits" VALUES (54,'lemans','Le Mans','Le Mans','France',47.95,0.224231,'','http://en.wikipedia.org/wiki/Circuit_de_la_Sarthe#Bugatti_Circuit');
INSERT INTO "circuits" VALUES (55,'reims','Reims-Gueux','Reims','France',49.2542,3.93083,'','http://en.wikipedia.org/wiki/Reims-Gueux');
INSERT INTO "circuits" VALUES (56,'george','Prince George Circuit','Eastern Cape Province','South Africa',-33.0486,27.8736,'','http://en.wikipedia.org/wiki/Prince_George_Circuit');
INSERT INTO "circuits" VALUES (57,'zeltweg','Zeltweg','Styria','Austria',47.2039,14.7478,'','http://en.wikipedia.org/wiki/Zeltweg_Airfield');
INSERT INTO "circuits" VALUES (58,'aintree','Aintree','Liverpool','UK',53.4769,-2.94056,'','http://en.wikipedia.org/wiki/Aintree_Motor_Racing_Circuit');
INSERT INTO "circuits" VALUES (59,'boavista','Circuito da Boavista','Oporto','Portugal',41.1705,-8.67325,'','http://en.wikipedia.org/wiki/Circuito_da_Boavista');
INSERT INTO "circuits" VALUES (60,'riverside','Riverside International Raceway','California','USA',33.937,-117.273,'','http://en.wikipedia.org/wiki/Riverside_International_Raceway');
INSERT INTO "circuits" VALUES (61,'avus','AVUS','Berlin','Germany',52.4806,13.2514,'','http://en.wikipedia.org/wiki/AVUS');
INSERT INTO "circuits" VALUES (62,'monsanto','Monsanto Park Circuit','Lisbon','Portugal',38.7197,-9.20306,'','http://en.wikipedia.org/wiki/Monsanto_Park_Circuit');
INSERT INTO "circuits" VALUES (63,'sebring','Sebring International Raceway','Florida','USA',27.4547,-81.3483,'','http://en.wikipedia.org/wiki/Sebring_Raceway');
INSERT INTO "circuits" VALUES (64,'ain-diab','Ain Diab','Casablanca','Morocco',33.5786,-7.6875,'','http://en.wikipedia.org/wiki/Ain-Diab_Circuit');
INSERT INTO "circuits" VALUES (65,'pescara','Pescara Circuit','Pescara','Italy',42.475,14.1508,'','http://en.wikipedia.org/wiki/Pescara_Circuit');
INSERT INTO "circuits" VALUES (66,'bremgarten','Circuit Bremgarten','Bern','Switzerland',46.9589,7.40194,'','http://en.wikipedia.org/wiki/Circuit_Bremgarten');
INSERT INTO "circuits" VALUES (67,'pedralbes','Circuit de Pedralbes','Barcelona','Spain',41.3903,2.11667,'','http://en.wikipedia.org/wiki/Pedralbes_Circuit');
INSERT INTO "circuits" VALUES (68,'buddh','Buddh International Circuit','Uttar Pradesh','India',28.3487,77.5331,'','http://en.wikipedia.org/wiki/Buddh_International_Circuit');
INSERT INTO "circuits" VALUES (69,'americas','Circuit of the Americas','Austin','USA',30.1328,-97.6411,'','http://en.wikipedia.org/wiki/Circuit_of_the_Americas');
INSERT INTO "circuits" VALUES (70,'red_bull_ring','Red Bull Ring','Spielburg','Austria',47.2197,14.7647,'','http://en.wikipedia.org/wiki/Red_Bull_Ring');
INSERT INTO "circuits" VALUES (71,'sochi','Sochi Autodrom','Sochi','Russia',43.4057,39.9578,'','http://en.wikipedia.org/wiki/Sochi_Autodrom');
INSERT INTO "circuits" VALUES (72,'port_imperial','Port Imperial Street Circuit','New Jersey','USA',40.7769,-74.0111,'','http://en.wikipedia.org/wiki/Port_Imperial_Street_Circuit');
INSERT INTO "circuits" VALUES (73,'BAK','Baku City Circuit','Baku','Azerbaijan',40.3725,49.8533,'','http://en.wikipedia.org/wiki/Baku_City_Circuit');

INSERT INTO "races" VALUES (1,2009,1,1,'Australian Grand Prix','2009-03-29','06:00:00','http://en.wikipedia.org/wiki/2009_Australian_Grand_Prix');
INSERT INTO "races" VALUES (2,2009,2,2,'Malaysian Grand Prix','2009-04-05','09:00:00','http://en.wikipedia.org/wiki/2009_Malaysian_Grand_Prix');
INSERT INTO "races" VALUES (3,2009,3,17,'Chinese Grand Prix','2009-04-19','07:00:00','http://en.wikipedia.org/wiki/2009_Chinese_Grand_Prix');
INSERT INTO "races" VALUES (4,2009,4,3,'Bahrain Grand Prix','2009-04-26','12:00:00','http://en.wikipedia.org/wiki/2009_Bahrain_Grand_Prix');
INSERT INTO "races" VALUES (5,2009,5,4,'Spanish Grand Prix','2009-05-10','12:00:00','http://en.wikipedia.org/wiki/2009_Spanish_Grand_Prix');
INSERT INTO "races" VALUES (6,2009,6,6,'Monaco Grand Prix','2009-05-24','12:00:00','http://en.wikipedia.org/wiki/2009_Monaco_Grand_Prix');
INSERT INTO "races" VALUES (7,2009,7,5,'Turkish Grand Prix','2009-06-07','12:00:00','http://en.wikipedia.org/wiki/2009_Turkish_Grand_Prix');
INSERT INTO "races" VALUES (8,2009,8,9,'British Grand Prix','2009-06-21','12:00:00','http://en.wikipedia.org/wiki/2009_British_Grand_Prix');
INSERT INTO "races" VALUES (9,2009,9,20,'German Grand Prix','2009-07-12','12:00:00','http://en.wikipedia.org/wiki/2009_German_Grand_Prix');
INSERT INTO "races" VALUES (10,2009,10,11,'Hungarian Grand Prix','2009-07-26','12:00:00','http://en.wikipedia.org/wiki/2009_Hungarian_Grand_Prix');
INSERT INTO "races" VALUES (11,2009,11,12,'European Grand Prix','2009-08-23','12:00:00','http://en.wikipedia.org/wiki/2009_European_Grand_Prix');
INSERT INTO "races" VALUES (12,2009,12,13,'Belgian Grand Prix','2009-08-30','12:00:00','http://en.wikipedia.org/wiki/2009_Belgian_Grand_Prix');
INSERT INTO "races" VALUES (13,2009,13,14,'Italian Grand Prix','2009-09-13','12:00:00','http://en.wikipedia.org/wiki/2009_Italian_Grand_Prix');
INSERT INTO "races" VALUES (14,2009,14,15,'Singapore Grand Prix','2009-09-27','12:00:00','http://en.wikipedia.org/wiki/2009_Singapore_Grand_Prix');
INSERT INTO "races" VALUES (15,2009,15,22,'Japanese Grand Prix','2009-10-04','05:00:00','http://en.wikipedia.org/wiki/2009_Japanese_Grand_Prix');
INSERT INTO "races" VALUES (16,2009,16,18,'Brazilian Grand Prix','2009-10-18','16:00:00','http://en.wikipedia.org/wiki/2009_Brazilian_Grand_Prix');
INSERT INTO "races" VALUES (17,2009,17,24,'Abu Dhabi Grand Prix','2009-11-01','11:00:00','http://en.wikipedia.org/wiki/2009_Abu_Dhabi_Grand_Prix');
INSERT INTO "races" VALUES (18,2008,1,1,'Australian Grand Prix','2008-03-16','04:30:00','http://en.wikipedia.org/wiki/2008_Australian_Grand_Prix');
INSERT INTO "races" VALUES (19,2008,2,2,'Malaysian Grand Prix','2008-03-23','07:00:00','http://en.wikipedia.org/wiki/2008_Malaysian_Grand_Prix');
INSERT INTO "races" VALUES (20,2008,3,3,'Bahrain Grand Prix','2008-04-06','11:30:00','http://en.wikipedia.org/wiki/2008_Bahrain_Grand_Prix');
INSERT INTO "races" VALUES (21,2008,4,4,'Spanish Grand Prix','2008-04-27','12:00:00','http://en.wikipedia.org/wiki/2008_Spanish_Grand_Prix');
INSERT INTO "races" VALUES (22,2008,5,5,'Turkish Grand Prix','2008-05-11','12:00:00','http://en.wikipedia.org/wiki/2008_Turkish_Grand_Prix');
INSERT INTO "races" VALUES (23,2008,6,6,'Monaco Grand Prix','2008-05-25','12:00:00','http://en.wikipedia.org/wiki/2008_Monaco_Grand_Prix');
INSERT INTO "races" VALUES (24,2008,7,7,'Canadian Grand Prix','2008-06-08','17:00:00','http://en.wikipedia.org/wiki/2008_Canadian_Grand_Prix');
INSERT INTO "races" VALUES (25,2008,8,8,'French Grand Prix','2008-06-22','12:00:00','http://en.wikipedia.org/wiki/2008_French_Grand_Prix');
INSERT INTO "races" VALUES (26,2008,9,9,'British Grand Prix','2008-07-06','12:00:00','http://en.wikipedia.org/wiki/2008_British_Grand_Prix');
INSERT INTO "races" VALUES (27,2008,10,10,'German Grand Prix','2008-07-20','12:00:00','http://en.wikipedia.org/wiki/2008_German_Grand_Prix');
INSERT INTO "races" VALUES (28,2008,11,11,'Hungarian Grand Prix','2008-08-03','12:00:00','http://en.wikipedia.org/wiki/2008_Hungarian_Grand_Prix');
INSERT INTO "races" VALUES (29,2008,12,12,'European Grand Prix','2008-08-24','12:00:00','http://en.wikipedia.org/wiki/2008_European_Grand_Prix');
INSERT INTO "races" VALUES (30,2008,13,13,'Belgian Grand Prix','2008-09-07','12:00:00','http://en.wikipedia.org/wiki/2008_Belgian_Grand_Prix');
INSERT INTO "races" VALUES (31,2008,14,14,'Italian Grand Prix','2008-09-14','12:00:00','http://en.wikipedia.org/wiki/2008_Italian_Grand_Prix');
INSERT INTO "races" VALUES (32,2008,15,15,'Singapore Grand Prix','2008-09-28','12:00:00','http://en.wikipedia.org/wiki/2008_Singapore_Grand_Prix');
INSERT INTO "races" VALUES (33,2008,16,16,'Japanese Grand Prix','2008-10-12','04:30:00','http://en.wikipedia.org/wiki/2008_Japanese_Grand_Prix');
INSERT INTO "races" VALUES (34,2008,17,17,'Chinese Grand Prix','2008-10-19','07:00:00','http://en.wikipedia.org/wiki/2008_Chinese_Grand_Prix');
INSERT INTO "races" VALUES (35,2008,18,18,'Brazilian Grand Prix','2008-11-02','17:00:00','http://en.wikipedia.org/wiki/2008_Brazilian_Grand_Prix');
INSERT INTO "races" VALUES (36,2007,1,1,'Australian Grand Prix','2007-03-18','03:00:00','http://en.wikipedia.org/wiki/2007_Australian_Grand_Prix');
INSERT INTO "races" VALUES (37,2007,2,2,'Malaysian Grand Prix','2007-04-08','07:00:00','http://en.wikipedia.org/wiki/2007_Malaysian_Grand_Prix');
INSERT INTO "races" VALUES (38,2007,3,3,'Bahrain Grand Prix','2007-04-15','11:30:00','http://en.wikipedia.org/wiki/2007_Bahrain_Grand_Prix');
INSERT INTO "races" VALUES (39,2007,4,4,'Spanish Grand Prix','2007-05-13','12:00:00','http://en.wikipedia.org/wiki/2007_Spanish_Grand_Prix');
INSERT INTO "races" VALUES (40,2007,5,6,'Monaco Grand Prix','2007-05-27','12:00:00','http://en.wikipedia.org/wiki/2007_Monaco_Grand_Prix');
INSERT INTO "races" VALUES (41,2007,6,7,'Canadian Grand Prix','2007-06-10','17:00:00','http://en.wikipedia.org/wiki/2007_Canadian_Grand_Prix');
INSERT INTO "races" VALUES (42,2007,7,19,'United States Grand Prix','2007-06-17','17:00:00','http://en.wikipedia.org/wiki/2007_United_States_Grand_Prix');
INSERT INTO "races" VALUES (43,2007,8,8,'French Grand Prix','2007-07-01','12:00:00','http://en.wikipedia.org/wiki/2007_French_Grand_Prix');
INSERT INTO "races" VALUES (44,2007,9,9,'British Grand Prix','2007-07-08','12:00:00','http://en.wikipedia.org/wiki/2007_British_Grand_Prix');
INSERT INTO "races" VALUES (45,2007,10,20,'European Grand Prix','2007-07-22','12:00:00','http://en.wikipedia.org/wiki/2007_European_Grand_Prix');
INSERT INTO "races" VALUES (46,2007,11,11,'Hungarian Grand Prix','2007-08-05','12:00:00','http://en.wikipedia.org/wiki/2007_Hungarian_Grand_Prix');
INSERT INTO "races" VALUES (47,2007,12,5,'Turkish Grand Prix','2007-08-26','12:00:00','http://en.wikipedia.org/wiki/2007_Turkish_Grand_Prix');
INSERT INTO "races" VALUES (48,2007,13,14,'Italian Grand Prix','2007-09-09','12:00:00','http://en.wikipedia.org/wiki/2007_Italian_Grand_Prix');
INSERT INTO "races" VALUES (49,2007,14,13,'Belgian Grand Prix','2007-09-16','12:00:00','http://en.wikipedia.org/wiki/2007_Belgian_Grand_Prix');
INSERT INTO "races" VALUES (50,2007,15,16,'Japanese Grand Prix','2007-09-30','04:30:00','http://en.wikipedia.org/wiki/2007_Japanese_Grand_Prix');
INSERT INTO "races" VALUES (51,2007,16,17,'Chinese Grand Prix','2007-10-07','06:00:00','http://en.wikipedia.org/wiki/2007_Chinese_Grand_Prix');
INSERT INTO "races" VALUES (52,2007,17,18,'Brazilian Grand Prix','2007-10-21','16:00:00','http://en.wikipedia.org/wiki/2007_Brazilian_Grand_Prix');
INSERT INTO "races" VALUES (53,2006,1,3,'Bahrain Grand Prix','2006-03-12','14:30:00','http://en.wikipedia.org/wiki/2006_Bahrain_Grand_Prix');
INSERT INTO "races" VALUES (54,2006,2,2,'Malaysian Grand Prix','2006-03-19','15:00:00','http://en.wikipedia.org/wiki/2006_Malaysian_Grand_Prix');
INSERT INTO "races" VALUES (55,2006,3,1,'Australian Grand Prix','2006-04-02','14:00:00','http://en.wikipedia.org/wiki/2006_Australian_Grand_Prix');
INSERT INTO "races" VALUES (56,2006,4,21,'San Marino Grand Prix','2006-04-23','14:00:00','http://en.wikipedia.org/wiki/2006_San_Marino_Grand_Prix');
INSERT INTO "races" VALUES (57,2006,5,20,'European Grand Prix','2006-05-07','14:00:00','http://en.wikipedia.org/wiki/2006_European_Grand_Prix');
INSERT INTO "races" VALUES (58,2006,6,4,'Spanish Grand Prix','2006-05-14','14:00:00','http://en.wikipedia.org/wiki/2006_Spanish_Grand_Prix');
INSERT INTO "races" VALUES (59,2006,7,6,'Monaco Grand Prix','2006-05-28','14:00:00','http://en.wikipedia.org/wiki/2006_Monaco_Grand_Prix');
INSERT INTO "races" VALUES (60,2006,8,9,'British Grand Prix','2006-06-11','12:00:00','http://en.wikipedia.org/wiki/2006_British_Grand_Prix');
INSERT INTO "races" VALUES (61,2006,9,7,'Canadian Grand Prix','2006-06-25','13:00:00','http://en.wikipedia.org/wiki/2006_Canadian_Grand_Prix');
INSERT INTO "races" VALUES (62,2006,10,19,'United States Grand Prix','2006-07-02','14:00:00','http://en.wikipedia.org/wiki/2006_United_States_Grand_Prix');
INSERT INTO "races" VALUES (63,2006,11,8,'French Grand Prix','2006-07-16','14:00:00','http://en.wikipedia.org/wiki/2006_French_Grand_Prix');
INSERT INTO "races" VALUES (64,2006,12,10,'German Grand Prix','2006-07-30','14:00:00','http://en.wikipedia.org/wiki/2006_German_Grand_Prix');
INSERT INTO "races" VALUES (65,2006,13,11,'Hungarian Grand Prix','2006-08-06','14:00:00','http://en.wikipedia.org/wiki/2006_Hungarian_Grand_Prix');
INSERT INTO "races" VALUES (66,2006,14,5,'Turkish Grand Prix','2006-08-27','15:00:00','http://en.wikipedia.org/wiki/2006_Turkish_Grand_Prix');
INSERT INTO "races" VALUES (67,2006,15,14,'Italian Grand Prix','2006-09-10','14:00:00','http://en.wikipedia.org/wiki/2006_Italian_Grand_Prix');
INSERT INTO "races" VALUES (68,2006,16,17,'Chinese Grand Prix','2006-10-01','14:00:00','http://en.wikipedia.org/wiki/2006_Chinese_Grand_Prix');
INSERT INTO "races" VALUES (69,2006,17,22,'Japanese Grand Prix','2006-10-08','14:00:00','http://en.wikipedia.org/wiki/2006_Japanese_Grand_Prix');
INSERT INTO "races" VALUES (70,2006,18,18,'Brazilian Grand Prix','2006-10-22','14:00:00','http://en.wikipedia.org/wiki/2006_Brazilian_Grand_Prix');
INSERT INTO "races" VALUES (71,2005,1,1,'Australian Grand Prix','2005-03-06','14:00:00','http://en.wikipedia.org/wiki/2005_Australian_Grand_Prix');
INSERT INTO "races" VALUES (72,2005,2,2,'Malaysian Grand Prix','2005-03-20','15:00:00','http://en.wikipedia.org/wiki/2005_Malaysian_Grand_Prix');
INSERT INTO "races" VALUES (73,2005,3,3,'Bahrain Grand Prix','2005-04-03','14:30:00','http://en.wikipedia.org/wiki/2005_Bahrain_Grand_Prix');
INSERT INTO "races" VALUES (74,2005,4,21,'San Marino Grand Prix','2005-04-24','14:00:00','http://en.wikipedia.org/wiki/2005_San_Marino_Grand_Prix');
INSERT INTO "races" VALUES (75,2005,5,4,'Spanish Grand Prix','2005-05-08','14:00:00','http://en.wikipedia.org/wiki/2005_Spanish_Grand_Prix');
INSERT INTO "races" VALUES (76,2005,6,6,'Monaco Grand Prix','2005-05-22','14:00:00','http://en.wikipedia.org/wiki/2005_Monaco_Grand_Prix');
INSERT INTO "races" VALUES (77,2005,7,20,'European Grand Prix','2005-05-29','14:00:00','http://en.wikipedia.org/wiki/2005_European_Grand_Prix');
INSERT INTO "races" VALUES (78,2005,8,7,'Canadian Grand Prix','2005-06-12','13:00:00','http://en.wikipedia.org/wiki/2005_Canadian_Grand_Prix');
INSERT INTO "races" VALUES (79,2005,9,19,'United States Grand Prix','2005-06-19','14:00:00','http://en.wikipedia.org/wiki/2005_United_States_Grand_Prix');
INSERT INTO "races" VALUES (80,2005,10,8,'French Grand Prix','2005-07-03','14:00:00','http://en.wikipedia.org/wiki/2005_French_Grand_Prix');
INSERT INTO "races" VALUES (81,2005,11,9,'British Grand Prix','2005-07-10','14:00:00','http://en.wikipedia.org/wiki/2005_British_Grand_Prix');
INSERT INTO "races" VALUES (82,2005,12,10,'German Grand Prix','2005-07-24','14:00:00','http://en.wikipedia.org/wiki/2005_German_Grand_Prix');
INSERT INTO "races" VALUES (83,2005,13,11,'Hungarian Grand Prix','2005-07-31','14:00:00','http://en.wikipedia.org/wiki/2005_Hungarian_Grand_Prix');
INSERT INTO "races" VALUES (84,2005,14,5,'Turkish Grand Prix','2005-08-21','15:00:00','http://en.wikipedia.org/wiki/2005_Turkish_Grand_Prix');
INSERT INTO "races" VALUES (85,2005,15,14,'Italian Grand Prix','2005-09-04','14:00:00','http://en.wikipedia.org/wiki/2005_Italian_Grand_Prix');
INSERT INTO "races" VALUES (86,2005,16,13,'Belgian Grand Prix','2005-09-11','14:00:00','http://en.wikipedia.org/wiki/2005_Belgian_Grand_Prix');
INSERT INTO "races" VALUES (87,2005,17,18,'Brazilian Grand Prix','2005-09-25','14:00:00','http://en.wikipedia.org/wiki/2005_Brazilian_Grand_Prix');
INSERT INTO "races" VALUES (88,2005,18,22,'Japanese Grand Prix','2005-10-09','14:00:00','http://en.wikipedia.org/wiki/2005_Japanese_Grand_Prix');
INSERT INTO "races" VALUES (89,2005,19,17,'Chinese Grand Prix','2005-10-16','14:00:00','http://en.wikipedia.org/wiki/2005_Chinese_Grand_Prix');
INSERT INTO "races" VALUES (90,2004,1,1,'Australian Grand Prix','2004-03-07','','http://en.wikipedia.org/wiki/2004_Australian_Grand_Prix');
INSERT INTO "races" VALUES (91,2004,2,2,'Malaysian Grand Prix','2004-03-21','','http://en.wikipedia.org/wiki/2004_Malaysian_Grand_Prix');
INSERT INTO "races" VALUES (92,2004,3,3,'Bahrain Grand Prix','2004-04-04','','http://en.wikipedia.org/wiki/2004_Bahrain_Grand_Prix');
INSERT INTO "races" VALUES (93,2004,4,21,'San Marino Grand Prix','2004-04-25','','http://en.wikipedia.org/wiki/2004_San_Marino_Grand_Prix');
INSERT INTO "races" VALUES (94,2004,5,4,'Spanish Grand Prix','2004-05-09','','http://en.wikipedia.org/wiki/2004_Spanish_Grand_Prix');
INSERT INTO "races" VALUES (95,2004,6,6,'Monaco Grand Prix','2004-05-23','','http://en.wikipedia.org/wiki/2004_Monaco_Grand_Prix');
INSERT INTO "races" VALUES (96,2004,7,20,'European Grand Prix','2004-05-30','','http://en.wikipedia.org/wiki/2004_European_Grand_Prix');
INSERT INTO "races" VALUES (97,2004,8,7,'Canadian Grand Prix','2004-06-13','','http://en.wikipedia.org/wiki/2004_Canadian_Grand_Prix');
INSERT INTO "races" VALUES (98,2004,9,19,'United States Grand Prix','2004-06-20','','http://en.wikipedia.org/wiki/2004_United_States_Grand_Prix');
INSERT INTO "races" VALUES (99,2004,10,8,'French Grand Prix','2004-07-04','','http://en.wikipedia.org/wiki/2004_French_Grand_Prix');
INSERT INTO "races" VALUES (100,2004,11,9,'British Grand Prix','2004-07-11','','http://en.wikipedia.org/wiki/2004_British_Grand_Prix');
INSERT INTO "races" VALUES (101,2004,12,10,'German Grand Prix','2004-07-25','','http://en.wikipedia.org/wiki/2004_German_Grand_Prix');

INSERT INTO "drivers" VALUES (1,'hamilton','44','HAM','Lewis','Hamilton','07/01/1985','British','http://en.wikipedia.org/wiki/Lewis_Hamilton');
INSERT INTO "drivers" VALUES (2,'heidfeld','','HEI','Nick','Heidfeld','10/05/1977','German','http://en.wikipedia.org/wiki/Nick_Heidfeld');
INSERT INTO "drivers" VALUES (3,'rosberg','6','ROS','Nico','Rosberg','27/06/1985','German','http://en.wikipedia.org/wiki/Nico_Rosberg');
INSERT INTO "drivers" VALUES (4,'alonso','14','ALO','Fernando','Alonso','29/07/1981','Spanish','http://en.wikipedia.org/wiki/Fernando_Alonso');
INSERT INTO "drivers" VALUES (5,'kovalainen','','KOV','Heikki','Kovalainen','19/10/1981','Finnish','http://en.wikipedia.org/wiki/Heikki_Kovalainen');
INSERT INTO "drivers" VALUES (6,'nakajima','','NAK','Kazuki','Nakajima','11/01/1985','Japanese','http://en.wikipedia.org/wiki/Kazuki_Nakajima');
INSERT INTO "drivers" VALUES (7,'bourdais','','BOU','S̩bastien','Bourdais','28/02/1979','French','http://en.wikipedia.org/wiki/S%C3%A9bastien_Bourdais');
INSERT INTO "drivers" VALUES (8,'raikkonen','7','RAI','Kimi','R�_ikk̦nen','17/10/1979','Finnish','http://en.wikipedia.org/wiki/Kimi_R%C3%A4ikk%C3%B6nen');
INSERT INTO "drivers" VALUES (9,'kubica','','KUB','Robert','Kubica','07/12/1984','Polish','http://en.wikipedia.org/wiki/Robert_Kubica');
INSERT INTO "drivers" VALUES (10,'glock','','GLO','Timo','Glock','18/03/1982','German','http://en.wikipedia.org/wiki/Timo_Glock');
INSERT INTO "drivers" VALUES (11,'sato','','SAT','Takuma','Sato','28/01/1977','Japanese','http://en.wikipedia.org/wiki/Takuma_Sato');
INSERT INTO "drivers" VALUES (12,'piquet_jr','','PIQ','Nelson','Piquet Jr.','25/07/1985','Brazilian','http://en.wikipedia.org/wiki/Nelson_Piquet,_Jr.');
INSERT INTO "drivers" VALUES (13,'massa','19','MAS','Felipe','Massa','25/04/1981','Brazilian','http://en.wikipedia.org/wiki/Felipe_Massa');
INSERT INTO "drivers" VALUES (14,'coulthard','','COU','David','Coulthard','27/03/1971','British','http://en.wikipedia.org/wiki/David_Coulthard');
INSERT INTO "drivers" VALUES (15,'trulli','','TRU','Jarno','Trulli','13/07/1974','Italian','http://en.wikipedia.org/wiki/Jarno_Trulli');
INSERT INTO "drivers" VALUES (16,'sutil','99','SUT','Adrian','Sutil','11/01/1983','German','http://en.wikipedia.org/wiki/Adrian_Sutil');
INSERT INTO "drivers" VALUES (17,'webber','','WEB','Mark','Webber','27/08/1976','Australian','http://en.wikipedia.org/wiki/Mark_Webber');
INSERT INTO "drivers" VALUES (18,'button','22','BUT','Jenson','Button','19/01/1980','British','http://en.wikipedia.org/wiki/Jenson_Button');
INSERT INTO "drivers" VALUES (19,'davidson','','DAV','Anthony','Davidson','18/04/1979','British','http://en.wikipedia.org/wiki/Anthony_Davidson');
INSERT INTO "drivers" VALUES (20,'vettel','5','VET','Sebastian','Vettel','03/07/1987','German','http://en.wikipedia.org/wiki/Sebastian_Vettel');
INSERT INTO "drivers" VALUES (21,'fisichella','','FIS','Giancarlo','Fisichella','14/01/1973','Italian','http://en.wikipedia.org/wiki/Giancarlo_Fisichella');
INSERT INTO "drivers" VALUES (22,'barrichello','','BAR','Rubens','Barrichello','23/05/1972','Brazilian','http://en.wikipedia.org/wiki/Rubens_Barrichello');
INSERT INTO "drivers" VALUES (23,'ralf_schumacher','','SCH','Ralf','Schumacher','30/06/1975','German','http://en.wikipedia.org/wiki/Ralf_Schumacher');
INSERT INTO "drivers" VALUES (24,'liuzzi','','LIU','Vitantonio','Liuzzi','06/08/1980','Italian','http://en.wikipedia.org/wiki/Vitantonio_Liuzzi');
INSERT INTO "drivers" VALUES (25,'wurz','','WUR','Alexander','Wurz','15/02/1974','Austrian','http://en.wikipedia.org/wiki/Alexander_Wurz');
INSERT INTO "drivers" VALUES (26,'speed','','SPE','Scott','Speed','24/01/1983','American','http://en.wikipedia.org/wiki/Scott_Speed');
INSERT INTO "drivers" VALUES (27,'albers','','ALB','Christijan','Albers','16/04/1979','Dutch','http://en.wikipedia.org/wiki/Christijan_Albers');
INSERT INTO "drivers" VALUES (28,'markus_winkelhock','','WIN','Markus','Winkelhock','13/06/1980','German','http://en.wikipedia.org/wiki/Markus_Winkelhock');
INSERT INTO "drivers" VALUES (29,'yamamoto','','YAM','Sakon','Yamamoto','09/07/1982','Japanese','http://en.wikipedia.org/wiki/Sakon_Yamamoto');
INSERT INTO "drivers" VALUES (30,'michael_schumacher','','MSC','Michael','Schumacher','03/01/1969','German','http://en.wikipedia.org/wiki/Michael_Schumacher');
INSERT INTO "drivers" VALUES (31,'montoya','','MON','Juan','Pablo Montoya','20/09/1975','Colombian','http://en.wikipedia.org/wiki/Juan_Pablo_Montoya');
INSERT INTO "drivers" VALUES (32,'klien','','KLI','Christian','Klien','07/02/1983','Austrian','http://en.wikipedia.org/wiki/Christian_Klien');
INSERT INTO "drivers" VALUES (33,'monteiro','','TMO','Tiago','Monteiro','24/07/1976','Portuguese','http://en.wikipedia.org/wiki/Tiago_Monteiro');
INSERT INTO "drivers" VALUES (34,'ide','','IDE','Yuji','Ide','21/01/1975','Japanese','http://en.wikipedia.org/wiki/Yuji_Ide');
INSERT INTO "drivers" VALUES (35,'villeneuve','','VIL','Jacques','Villeneuve','09/04/1971','Canadian','http://en.wikipedia.org/wiki/Jacques_Villeneuve');
INSERT INTO "drivers" VALUES (36,'montagny','','FMO','Franck','Montagny','05/01/1978','French','http://en.wikipedia.org/wiki/Franck_Montagny');
INSERT INTO "drivers" VALUES (37,'rosa','','DLR','Pedro','de la Rosa','24/02/1971','Spanish','http://en.wikipedia.org/wiki/Pedro_de_la_Rosa');
INSERT INTO "drivers" VALUES (38,'doornbos','','DOO','Robert','Doornbos','23/09/1981','Dutch','http://en.wikipedia.org/wiki/Robert_Doornbos');
INSERT INTO "drivers" VALUES (39,'karthikeyan','','KAR','Narain','Karthikeyan','14/01/1977','Indian','http://en.wikipedia.org/wiki/Narain_Karthikeyan');
INSERT INTO "drivers" VALUES (40,'friesacher','','FRI','Patrick','Friesacher','26/09/1980','Austrian','http://en.wikipedia.org/wiki/Patrick_Friesacher');
INSERT INTO "drivers" VALUES (41,'zonta','','ZON','Ricardo','Zonta','23/03/1976','Brazilian','http://en.wikipedia.org/wiki/Ricardo_Zonta');
INSERT INTO "drivers" VALUES (42,'pizzonia','','PIZ','Ant̫nio','Pizzonia','11/09/1980','Brazilian','http://en.wikipedia.org/wiki/Ant%C3%B4nio_Pizzonia');
INSERT INTO "drivers" VALUES (43,'matta','','','Cristiano','da Matta','19/09/1973','Brazilian','http://en.wikipedia.org/wiki/Cristiano_da_Matta');
INSERT INTO "drivers" VALUES (44,'panis','','','Olivier','Panis','02/09/1966','French','http://en.wikipedia.org/wiki/Olivier_Panis');
INSERT INTO "drivers" VALUES (45,'pantano','','','Giorgio','Pantano','04/02/1979','Italian','http://en.wikipedia.org/wiki/Giorgio_Pantano');
INSERT INTO "drivers" VALUES (46,'bruni','','','Gianmaria','Bruni','30/05/1981','Italian','http://en.wikipedia.org/wiki/Gianmaria_Bruni');
INSERT INTO "drivers" VALUES (47,'baumgartner','','','Zsolt','Baumgartner','01/01/1981','Hungarian','http://en.wikipedia.org/wiki/Zsolt_Baumgartner');
INSERT INTO "drivers" VALUES (48,'gene','','','Marc','Gen̩','29/03/1974','Spanish','http://en.wikipedia.org/wiki/Marc_Gen%C3%A9');
INSERT INTO "drivers" VALUES (49,'frentzen','','','Heinz-Harald','Frentzen','18/05/1967','German','http://en.wikipedia.org/wiki/Heinz-Harald_Frentzen');
INSERT INTO "drivers" VALUES (50,'verstappen','','','Jos','Verstappen','04/03/1972','Dutch','http://en.wikipedia.org/wiki/Jos_Verstappen');
INSERT INTO "drivers" VALUES (51,'wilson','','','Justin','Wilson','31/07/1978','British','http://en.wikipedia.org/wiki/Justin_Wilson_(racing_driver)');
INSERT INTO "drivers" VALUES (52,'firman','','','Ralph','Firman','20/05/1975','Irish','http://en.wikipedia.org/wiki/Ralph_Firman');
INSERT INTO "drivers" VALUES (53,'kiesa','','','Nicolas','Kiesa','03/03/1978','Danish','http://en.wikipedia.org/wiki/Nicolas_Kiesa');
INSERT INTO "drivers" VALUES (54,'burti','','','Luciano','Burti','05/03/1975','Brazilian','http://en.wikipedia.org/wiki/Luciano_Burti');
INSERT INTO "drivers" VALUES (55,'alesi','','','Jean','Alesi','11/06/1964','French','http://en.wikipedia.org/wiki/Jean_Alesi');
INSERT INTO "drivers" VALUES (56,'irvine','','','Eddie','Irvine','10/11/1965','British','http://en.wikipedia.org/wiki/Eddie_Irvine');
INSERT INTO "drivers" VALUES (57,'hakkinen','','','Mika','H�_kkinen','28/09/1968','Finnish','http://en.wikipedia.org/wiki/Mika_H%C3%A4kkinen');
INSERT INTO "drivers" VALUES (58,'marques','','','Tarso','Marques','19/01/1976','Brazilian','http://en.wikipedia.org/wiki/Tarso_Marques');
INSERT INTO "drivers" VALUES (59,'bernoldi','','','Enrique','Bernoldi','19/10/1978','Brazilian','http://en.wikipedia.org/wiki/Enrique_Bernoldi');
INSERT INTO "drivers" VALUES (60,'mazzacane','','','Gast�_n','Mazzacane','08/05/1975','Argentine','http://en.wikipedia.org/wiki/Gast%C3%B3n_Mazzacane');
INSERT INTO "drivers" VALUES (61,'enge','','','Tom����','Enge','11/09/1976','Czech','http://en.wikipedia.org/wiki/Tom%C3%A1%C5%A1_Enge');
INSERT INTO "drivers" VALUES (62,'yoong','','','Alex','Yoong','20/07/1976','Malaysian','http://en.wikipedia.org/wiki/Alex_Yoong');
INSERT INTO "drivers" VALUES (63,'salo','','','Mika','Salo','30/11/1966','Finnish','http://en.wikipedia.org/wiki/Mika_Salo');
INSERT INTO "drivers" VALUES (64,'diniz','','','Pedro','Diniz','22/05/1970','Brazilian','http://en.wikipedia.org/wiki/Pedro_Diniz');
INSERT INTO "drivers" VALUES (65,'herbert','','','Johnny','Herbert','25/06/1964','British','http://en.wikipedia.org/wiki/Johnny_Herbert');
INSERT INTO "drivers" VALUES (66,'mcnish','','','Allan','McNish','29/12/1969','British','http://en.wikipedia.org/wiki/Allan_McNish');
INSERT INTO "drivers" VALUES (67,'buemi','','BUE','S̩bastien','Buemi','31/10/1988','Swiss','http://en.wikipedia.org/wiki/S%C3%A9bastien_Buemi');
INSERT INTO "drivers" VALUES (68,'takagi','','','Toranosuke','Takagi','12/02/1974','Japanese','http://en.wikipedia.org/wiki/Toranosuke_Takagi');
INSERT INTO "drivers" VALUES (69,'badoer','','BAD','Luca','Badoer','25/01/1971','Italian','http://en.wikipedia.org/wiki/Luca_Badoer');
INSERT INTO "drivers" VALUES (70,'zanardi','','','Alessandro','Zanardi','23/10/1966','Italian','http://en.wikipedia.org/wiki/Alex_Zanardi');
INSERT INTO "drivers" VALUES (71,'damon_hill','','','Damon','Hill','17/09/1960','British','http://en.wikipedia.org/wiki/Damon_Hill');
INSERT INTO "drivers" VALUES (72,'sarrazin','','','St̩phane','Sarrazin','02/11/1975','French','http://en.wikipedia.org/wiki/St%C3%A9phane_Sarrazin');
INSERT INTO "drivers" VALUES (73,'rosset','','','Ricardo','Rosset','27/07/1968','Brazilian','http://en.wikipedia.org/wiki/Ricardo_Rosset');
INSERT INTO "drivers" VALUES (74,'tuero','','','Esteban','Tuero','22/04/1978','Argentine','http://en.wikipedia.org/wiki/Esteban_Tuero');
INSERT INTO "drivers" VALUES (75,'nakano','','','Shinji','Nakano','01/04/1971','Japanese','http://en.wikipedia.org/wiki/Shinji_Nakano');
INSERT INTO "drivers" VALUES (76,'magnussen','','MAG','Jan','Magnussen','04/07/1973','Danish','http://en.wikipedia.org/wiki/Jan_Magnussen');
INSERT INTO "drivers" VALUES (77,'berger','','','Gerhard','Berger','27/08/1959','Austrian','http://en.wikipedia.org/wiki/Gerhard_Berger');
INSERT INTO "drivers" VALUES (78,'larini','','','Nicola','Larini','19/03/1964','Italian','http://en.wikipedia.org/wiki/Nicola_Larini');
INSERT INTO "drivers" VALUES (79,'katayama','','','Ukyo','Katayama','29/05/1963','Japanese','http://en.wikipedia.org/wiki/Ukyo_Katayama');
INSERT INTO "drivers" VALUES (80,'sospiri','','','Vincenzo','Sospiri','07/10/1966','Italian','http://en.wikipedia.org/wiki/Vincenzo_Sospiri');
INSERT INTO "drivers" VALUES (81,'morbidelli','','','Gianni','Morbidelli','13/01/1968','Italian','http://en.wikipedia.org/wiki/Gianni_Morbidelli');
INSERT INTO "drivers" VALUES (82,'fontana','','','Norberto','Fontana','20/01/1975','Argentine','http://en.wikipedia.org/wiki/Norberto_Fontana');
INSERT INTO "drivers" VALUES (83,'lamy','','','Pedro','Lamy','20/03/1972','Portuguese','http://en.wikipedia.org/wiki/Pedro_Lamy');
INSERT INTO "drivers" VALUES (84,'brundle','','','Martin','Brundle','01/06/1959','British','http://en.wikipedia.org/wiki/Martin_Brundle');
INSERT INTO "drivers" VALUES (85,'montermini','','','Andrea','Montermini','30/05/1964','Italian','http://en.wikipedia.org/wiki/Andrea_Montermini');
INSERT INTO "drivers" VALUES (86,'lavaggi','','','Giovanni','Lavaggi','18/02/1958','Italian','http://en.wikipedia.org/wiki/Giovanni_Lavaggi');
INSERT INTO "drivers" VALUES (87,'blundell','','','Mark','Blundell','08/04/1966','British','http://en.wikipedia.org/wiki/Mark_Blundell');
INSERT INTO "drivers" VALUES (88,'suzuki','','','Aguri','Suzuki','08/09/1960','Japanese','http://en.wikipedia.org/wiki/Aguri_Suzuki');
INSERT INTO "drivers" VALUES (89,'inoue','','','Taki','Inoue','05/09/1963','Japanese','http://en.wikipedia.org/wiki/Taki_Inoue');
INSERT INTO "drivers" VALUES (90,'moreno','','','Roberto','Moreno','11/02/1959','Brazilian','http://en.wikipedia.org/wiki/Roberto_Moreno');
INSERT INTO "drivers" VALUES (91,'wendlinger','','','Karl','Wendlinger','20/12/1968','Austrian','http://en.wikipedia.org/wiki/Karl_Wendlinger');
INSERT INTO "drivers" VALUES (92,'gachot','','','Bertrand','Gachot','23/12/1962','Belgian','http://en.wikipedia.org/wiki/Bertrand_Gachot');
INSERT INTO "drivers" VALUES (93,'schiattarella','','','Domenico','Schiattarella','17/11/1967','Italian','http://en.wikipedia.org/wiki/Domenico_Schiattarella');
INSERT INTO "drivers" VALUES (94,'martini','','','Pierluigi','Martini','23/04/1961','Italian','http://en.wikipedia.org/wiki/Pierluigi_Martini');
INSERT INTO "drivers" VALUES (95,'mansell','','','Nigel','Mansell','08/08/1953','British','http://en.wikipedia.org/wiki/Nigel_Mansell');
INSERT INTO "drivers" VALUES (96,'boullion','','','Jean-Christophe','Boullion','27/12/1969','French','http://en.wikipedia.org/wiki/Jean-Christophe_Boullion');
INSERT INTO "drivers" VALUES (97,'papis','','','Massimiliano','Papis','03/10/1969','Italian','http://en.wikipedia.org/wiki/Massimiliano_Papis');
INSERT INTO "drivers" VALUES (98,'deletraz','','','Jean-Denis','D̩l̩traz','01/10/1963','Swiss','http://en.wikipedia.org/wiki/Jean-Denis_Deletraz');
INSERT INTO "drivers" VALUES (99,'tarquini','','','Gabriele','Tarquini','02/03/1962','Italian','http://en.wikipedia.org/wiki/Gabriele_Tarquini');
INSERT INTO "drivers" VALUES (100,'comas','','','��rik','Comas','28/09/1963','French','http://en.wikipedia.org/wiki/%C3%89rik_Comas');
INSERT INTO "drivers" VALUES (101,'brabham','','','David','Brabham','05/09/1965','Australian','http://en.wikipedia.org/wiki/David_Brabham');

INSERT INTO "status" VALUES (1,'Finished');
INSERT INTO "status" VALUES (2,'Disqualified');
INSERT INTO "status" VALUES (3,'Accident');
INSERT INTO "status" VALUES (4,'Collision');
INSERT INTO "status" VALUES (5,'Engine');
INSERT INTO "status" VALUES (6,'Gearbox');
INSERT INTO "status" VALUES (7,'Transmission');
INSERT INTO "status" VALUES (8,'Clutch');
INSERT INTO "status" VALUES (9,'Hydraulics');
INSERT INTO "status" VALUES (10,'Electrical');
INSERT INTO "status" VALUES (11,'+1 Lap');
INSERT INTO "status" VALUES (12,'+2 Laps');
INSERT INTO "status" VALUES (13,'+3 Laps');
INSERT INTO "status" VALUES (14,'+4 Laps');
INSERT INTO "status" VALUES (15,'+5 Laps');
INSERT INTO "status" VALUES (16,'+6 Laps');
INSERT INTO "status" VALUES (17,'+7 Laps');
INSERT INTO "status" VALUES (18,'+8 Laps');
INSERT INTO "status" VALUES (19,'+9 Laps');
INSERT INTO "status" VALUES (20,'Spun off');
INSERT INTO "status" VALUES (21,'Radiator');
INSERT INTO "status" VALUES (22,'Suspension');
INSERT INTO "status" VALUES (23,'Brakes');
INSERT INTO "status" VALUES (24,'Differential');
INSERT INTO "status" VALUES (25,'Overheating');
INSERT INTO "status" VALUES (26,'Mechanical');
INSERT INTO "status" VALUES (27,'Tyre');
INSERT INTO "status" VALUES (28,'Driver Seat');
INSERT INTO "status" VALUES (29,'Puncture');
INSERT INTO "status" VALUES (30,'Driveshaft');
INSERT INTO "status" VALUES (31,'Retired');
INSERT INTO "status" VALUES (32,'Fuel pressure');
INSERT INTO "status" VALUES (33,'Front wing');
INSERT INTO "status" VALUES (34,'Water pressure');
INSERT INTO "status" VALUES (35,'Refuelling');
INSERT INTO "status" VALUES (36,'Wheel');
INSERT INTO "status" VALUES (37,'Throttle');
INSERT INTO "status" VALUES (38,'Steering');
INSERT INTO "status" VALUES (39,'Technical');
INSERT INTO "status" VALUES (40,'Electronics');
INSERT INTO "status" VALUES (41,'Broken wing');
INSERT INTO "status" VALUES (42,'Heat shield fire');
INSERT INTO "status" VALUES (43,'Exhaust');
INSERT INTO "status" VALUES (44,'Oil leak');
INSERT INTO "status" VALUES (45,'+11 Laps');
INSERT INTO "status" VALUES (46,'Wheel rim');
INSERT INTO "status" VALUES (47,'Water leak');
INSERT INTO "status" VALUES (48,'Fuel pump');
INSERT INTO "status" VALUES (49,'Track rod');
INSERT INTO "status" VALUES (50,'+17 Laps');
INSERT INTO "status" VALUES (51,'Oil pressure');
INSERT INTO "status" VALUES (53,'+13 Laps');
INSERT INTO "status" VALUES (54,'Withdrew');
INSERT INTO "status" VALUES (55,'+12 Laps');
INSERT INTO "status" VALUES (56,'Engine fire');
INSERT INTO "status" VALUES (58,'+26 Laps');
INSERT INTO "status" VALUES (59,'Tyre puncture');
INSERT INTO "status" VALUES (60,'Out of fuel');
INSERT INTO "status" VALUES (61,'Wheel nut');
INSERT INTO "status" VALUES (62,'Not classified');
INSERT INTO "status" VALUES (63,'Pneumatics');
INSERT INTO "status" VALUES (64,'Handling');
INSERT INTO "status" VALUES (65,'Rear wing');
INSERT INTO "status" VALUES (66,'Fire');
INSERT INTO "status" VALUES (67,'Wheel bearing');
INSERT INTO "status" VALUES (68,'Physical');
INSERT INTO "status" VALUES (69,'Fuel system');
INSERT INTO "status" VALUES (70,'Oil line');
INSERT INTO "status" VALUES (71,'Fuel rig');
INSERT INTO "status" VALUES (72,'Launch control');
INSERT INTO "status" VALUES (73,'Injured');
INSERT INTO "status" VALUES (74,'Fuel');
INSERT INTO "status" VALUES (75,'Power loss');
INSERT INTO "status" VALUES (76,'Vibrations');
INSERT INTO "status" VALUES (77,'107% Rule');
INSERT INTO "status" VALUES (78,'Safety');
INSERT INTO "status" VALUES (79,'Drivetrain');
INSERT INTO "status" VALUES (80,'Ignition');
INSERT INTO "status" VALUES (81,'Did not qualify');
INSERT INTO "status" VALUES (82,'Injury');
INSERT INTO "status" VALUES (83,'Chassis');
INSERT INTO "status" VALUES (84,'Battery');
INSERT INTO "status" VALUES (85,'Stalled');
INSERT INTO "status" VALUES (86,'Halfshaft');
INSERT INTO "status" VALUES (87,'Crankshaft');
INSERT INTO "status" VALUES (88,'+10 Laps');
INSERT INTO "status" VALUES (89,'Safety concerns');
INSERT INTO "status" VALUES (90,'Not restarted');
INSERT INTO "status" VALUES (91,'Alternator');
INSERT INTO "status" VALUES (92,'Underweight');
INSERT INTO "status" VALUES (93,'Safety belt');
INSERT INTO "status" VALUES (94,'Oil pump');
INSERT INTO "status" VALUES (95,'Fuel leak');
INSERT INTO "status" VALUES (96,'Excluded');
INSERT INTO "status" VALUES (97,'Did not prequalify');
INSERT INTO "status" VALUES (98,'Injection');
INSERT INTO "status" VALUES (99,'Distributor');
INSERT INTO "status" VALUES (100,'Driver unwell');
INSERT INTO "status" VALUES (101,'Turbo');
INSERT INTO "status" VALUES (102,'CV joint');
INSERT INTO "status" VALUES (103,'Water pump');

INSERT INTO "seasons" VALUES (1950,'http://en.wikipedia.org/wiki/1950_Formula_One_season');
INSERT INTO "seasons" VALUES (1951,'http://en.wikipedia.org/wiki/1951_Formula_One_season');
INSERT INTO "seasons" VALUES (1952,'http://en.wikipedia.org/wiki/1952_Formula_One_season');
INSERT INTO "seasons" VALUES (1953,'http://en.wikipedia.org/wiki/1953_Formula_One_season');
INSERT INTO "seasons" VALUES (1954,'http://en.wikipedia.org/wiki/1954_Formula_One_season');
INSERT INTO "seasons" VALUES (1955,'http://en.wikipedia.org/wiki/1955_Formula_One_season');
INSERT INTO "seasons" VALUES (1956,'http://en.wikipedia.org/wiki/1956_Formula_One_season');
INSERT INTO "seasons" VALUES (1957,'http://en.wikipedia.org/wiki/1957_Formula_One_season');
INSERT INTO "seasons" VALUES (1958,'http://en.wikipedia.org/wiki/1958_Formula_One_season');
INSERT INTO "seasons" VALUES (1959,'http://en.wikipedia.org/wiki/1959_Formula_One_season');
INSERT INTO "seasons" VALUES (1960,'http://en.wikipedia.org/wiki/1960_Formula_One_season');
INSERT INTO "seasons" VALUES (1961,'http://en.wikipedia.org/wiki/1961_Formula_One_season');
INSERT INTO "seasons" VALUES (1962,'http://en.wikipedia.org/wiki/1962_Formula_One_season');
INSERT INTO "seasons" VALUES (1963,'http://en.wikipedia.org/wiki/1963_Formula_One_season');
INSERT INTO "seasons" VALUES (1964,'http://en.wikipedia.org/wiki/1964_Formula_One_season');
INSERT INTO "seasons" VALUES (1965,'http://en.wikipedia.org/wiki/1965_Formula_One_season');
INSERT INTO "seasons" VALUES (1966,'http://en.wikipedia.org/wiki/1966_Formula_One_season');
INSERT INTO "seasons" VALUES (1967,'http://en.wikipedia.org/wiki/1967_Formula_One_season');
INSERT INTO "seasons" VALUES (1968,'http://en.wikipedia.org/wiki/1968_Formula_One_season');
INSERT INTO "seasons" VALUES (1969,'http://en.wikipedia.org/wiki/1969_Formula_One_season');
INSERT INTO "seasons" VALUES (1970,'http://en.wikipedia.org/wiki/1970_Formula_One_season');
INSERT INTO "seasons" VALUES (1971,'http://en.wikipedia.org/wiki/1971_Formula_One_season');
INSERT INTO "seasons" VALUES (1972,'http://en.wikipedia.org/wiki/1972_Formula_One_season');
INSERT INTO "seasons" VALUES (1973,'http://en.wikipedia.org/wiki/1973_Formula_One_season');
INSERT INTO "seasons" VALUES (1974,'http://en.wikipedia.org/wiki/1974_Formula_One_season');
INSERT INTO "seasons" VALUES (1975,'http://en.wikipedia.org/wiki/1975_Formula_One_season');
INSERT INTO "seasons" VALUES (1976,'http://en.wikipedia.org/wiki/1976_Formula_One_season');
INSERT INTO "seasons" VALUES (1977,'http://en.wikipedia.org/wiki/1977_Formula_One_season');
INSERT INTO "seasons" VALUES (1978,'http://en.wikipedia.org/wiki/1978_Formula_One_season');
INSERT INTO "seasons" VALUES (1979,'http://en.wikipedia.org/wiki/1979_Formula_One_season');
INSERT INTO "seasons" VALUES (1980,'http://en.wikipedia.org/wiki/1980_Formula_One_season');
INSERT INTO "seasons" VALUES (1981,'http://en.wikipedia.org/wiki/1981_Formula_One_season');
INSERT INTO "seasons" VALUES (1982,'http://en.wikipedia.org/wiki/1982_Formula_One_season');
INSERT INTO "seasons" VALUES (1983,'http://en.wikipedia.org/wiki/1983_Formula_One_season');
INSERT INTO "seasons" VALUES (1984,'http://en.wikipedia.org/wiki/1984_Formula_One_season');
INSERT INTO "seasons" VALUES (1985,'http://en.wikipedia.org/wiki/1985_Formula_One_season');
INSERT INTO "seasons" VALUES (1986,'http://en.wikipedia.org/wiki/1986_Formula_One_season');
INSERT INTO "seasons" VALUES (1987,'http://en.wikipedia.org/wiki/1987_Formula_One_season');
INSERT INTO "seasons" VALUES (1988,'http://en.wikipedia.org/wiki/1988_Formula_One_season');
INSERT INTO "seasons" VALUES (1989,'http://en.wikipedia.org/wiki/1989_Formula_One_season');
INSERT INTO "seasons" VALUES (1990,'http://en.wikipedia.org/wiki/1990_Formula_One_season');
INSERT INTO "seasons" VALUES (1991,'http://en.wikipedia.org/wiki/1991_Formula_One_season');
INSERT INTO "seasons" VALUES (1992,'http://en.wikipedia.org/wiki/1992_Formula_One_season');
INSERT INTO "seasons" VALUES (1993,'http://en.wikipedia.org/wiki/1993_Formula_One_season');
INSERT INTO "seasons" VALUES (1994,'http://en.wikipedia.org/wiki/1994_Formula_One_season');
INSERT INTO "seasons" VALUES (1995,'http://en.wikipedia.org/wiki/1995_Formula_One_season');
INSERT INTO "seasons" VALUES (1996,'http://en.wikipedia.org/wiki/1996_Formula_One_season');
INSERT INTO "seasons" VALUES (1997,'http://en.wikipedia.org/wiki/1997_Formula_One_season');
INSERT INTO "seasons" VALUES (1998,'http://en.wikipedia.org/wiki/1998_Formula_One_season');
INSERT INTO "seasons" VALUES (1999,'http://en.wikipedia.org/wiki/1999_Formula_One_season');
INSERT INTO "seasons" VALUES (2000,'http://en.wikipedia.org/wiki/2000_Formula_One_season');
INSERT INTO "seasons" VALUES (2001,'http://en.wikipedia.org/wiki/2001_Formula_One_season');
INSERT INTO "seasons" VALUES (2002,'http://en.wikipedia.org/wiki/2002_Formula_One_season');
INSERT INTO "seasons" VALUES (2003,'http://en.wikipedia.org/wiki/2003_Formula_One_season');
INSERT INTO "seasons" VALUES (2004,'http://en.wikipedia.org/wiki/2004_Formula_One_season');
INSERT INTO "seasons" VALUES (2005,'http://en.wikipedia.org/wiki/2005_Formula_One_season');
INSERT INTO "seasons" VALUES (2006,'http://en.wikipedia.org/wiki/2006_Formula_One_season');
INSERT INTO "seasons" VALUES (2007,'http://en.wikipedia.org/wiki/2007_Formula_One_season');
INSERT INTO "seasons" VALUES (2008,'http://en.wikipedia.org/wiki/2008_Formula_One_season');
INSERT INTO "seasons" VALUES (2009,'http://en.wikipedia.org/wiki/2009_Formula_One_season');
INSERT INTO "seasons" VALUES (2010,'http://en.wikipedia.org/wiki/2010_Formula_One_season');
INSERT INTO "seasons" VALUES (2011,'http://en.wikipedia.org/wiki/2011_Formula_One_season');
INSERT INTO "seasons" VALUES (2012,'http://en.wikipedia.org/wiki/2012_Formula_One_season');
INSERT INTO "seasons" VALUES (2013,'http://en.wikipedia.org/wiki/2013_Formula_One_season');
INSERT INTO "seasons" VALUES (2014,'http://en.wikipedia.org/wiki/2014_Formula_One_season');
INSERT INTO "seasons" VALUES (2015,'http://en.wikipedia.org/wiki/2015_Formula_One_season');
INSERT INTO "seasons" VALUES (2016,'https://en.wikipedia.org/wiki/2016_Formula_One_season');
INSERT INTO "seasons" VALUES (2017,'https://en.wikipedia.org/wiki/2017_Formula_One_season');
INSERT INTO "seasons" VALUES (2018,'http://en.wikipedia.org/wiki/2018_FIA_Formula_One_World_Championship');

INSERT INTO "constructors" VALUES (1,'mclaren','McLaren','British','http://en.wikipedia.org/wiki/McLaren');
INSERT INTO "constructors" VALUES (2,'bmw_sauber','BMW Sauber','German','http://en.wikipedia.org/wiki/BMW_Sauber');
INSERT INTO "constructors" VALUES (3,'williams','Williams','British','http://en.wikipedia.org/wiki/Williams_Grand_Prix_Engineering');
INSERT INTO "constructors" VALUES (4,'renault','Renault','French','http://en.wikipedia.org/wiki/Renault_F1');
INSERT INTO "constructors" VALUES (5,'toro_rosso','Toro Rosso','Italian','http://en.wikipedia.org/wiki/Scuderia_Toro_Rosso');
INSERT INTO "constructors" VALUES (6,'ferrari','Ferrari','Italian','http://en.wikipedia.org/wiki/Scuderia_Ferrari');
INSERT INTO "constructors" VALUES (7,'toyota','Toyota','Japanese','http://en.wikipedia.org/wiki/Toyota_Racing');
INSERT INTO "constructors" VALUES (8,'super_aguri','Super Aguri','Japanese','http://en.wikipedia.org/wiki/Super_Aguri_F1');
INSERT INTO "constructors" VALUES (9,'red_bull','Red Bull','Austrian','http://en.wikipedia.org/wiki/Red_Bull_Racing');
INSERT INTO "constructors" VALUES (10,'force_india','Force India','Indian','http://en.wikipedia.org/wiki/Force_India');
INSERT INTO "constructors" VALUES (11,'honda','Honda','Japanese','http://en.wikipedia.org/wiki/Honda_Racing_F1');
INSERT INTO "constructors" VALUES (12,'spyker','Spyker','Dutch','http://en.wikipedia.org/wiki/Spyker_F1');
INSERT INTO "constructors" VALUES (13,'mf1','MF1','Russian','http://en.wikipedia.org/wiki/Midland_F1_Racing');
INSERT INTO "constructors" VALUES (14,'spyker_mf1','Spyker MF1','Dutch','http://en.wikipedia.org/wiki/Midland_F1_Racing');
INSERT INTO "constructors" VALUES (15,'sauber','Sauber','Swiss','http://en.wikipedia.org/wiki/Sauber');
INSERT INTO "constructors" VALUES (16,'bar','BAR','British','http://en.wikipedia.org/wiki/British_American_Racing');
INSERT INTO "constructors" VALUES (17,'jordan','Jordan','Irish','http://en.wikipedia.org/wiki/Jordan_Grand_Prix');
INSERT INTO "constructors" VALUES (18,'minardi','Minardi','Italian','http://en.wikipedia.org/wiki/Minardi');
INSERT INTO "constructors" VALUES (19,'jaguar','Jaguar','British','http://en.wikipedia.org/wiki/Jaguar_Racing');
INSERT INTO "constructors" VALUES (20,'prost','Prost','French','http://en.wikipedia.org/wiki/Prost_Grand_Prix');
INSERT INTO "constructors" VALUES (21,'arrows','Arrows','British','http://en.wikipedia.org/wiki/Arrows_Grand_Prix_International');
INSERT INTO "constructors" VALUES (22,'benetton','Benetton','Italian','http://en.wikipedia.org/wiki/Benetton_Formula');
INSERT INTO "constructors" VALUES (23,'brawn','Brawn','British','http://en.wikipedia.org/wiki/Brawn_GP');
INSERT INTO "constructors" VALUES (24,'stewart','Stewart','British','http://en.wikipedia.org/wiki/Stewart_Grand_Prix');
INSERT INTO "constructors" VALUES (25,'tyrrell','Tyrrell','British','http://en.wikipedia.org/wiki/Tyrrell_Racing');
INSERT INTO "constructors" VALUES (26,'lola','Lola','British','http://en.wikipedia.org/wiki/MasterCard_Lola');
INSERT INTO "constructors" VALUES (27,'ligier','Ligier','French','http://en.wikipedia.org/wiki/Ligier');
INSERT INTO "constructors" VALUES (28,'forti','Forti','Italian','http://en.wikipedia.org/wiki/Forti');
INSERT INTO "constructors" VALUES (29,'footwork','Footwork','British','http://en.wikipedia.org/wiki/Footwork_Arrows');
INSERT INTO "constructors" VALUES (30,'pacific','Pacific','British','http://en.wikipedia.org/wiki/Pacific_Racing');
INSERT INTO "constructors" VALUES (31,'simtek','Simtek','British','http://en.wikipedia.org/wiki/Simtek');
INSERT INTO "constructors" VALUES (32,'team_lotus','Team Lotus','British','http://en.wikipedia.org/wiki/Team_Lotus');
INSERT INTO "constructors" VALUES (33,'larrousse','Larrousse','French','http://en.wikipedia.org/wiki/Larrousse');
INSERT INTO "constructors" VALUES (34,'brabham','Brabham','British','http://en.wikipedia.org/wiki/Brabham');
INSERT INTO "constructors" VALUES (35,'dallara','Dallara','Italian','http://en.wikipedia.org/wiki/Dallara');
INSERT INTO "constructors" VALUES (36,'fondmetal','Fondmetal','Italian','http://en.wikipedia.org/wiki/Fondmetal');
INSERT INTO "constructors" VALUES (37,'march','March','British','http://en.wikipedia.org/wiki/March_Engineering');
INSERT INTO "constructors" VALUES (38,'moda','Andrea Moda','Italian','http://en.wikipedia.org/wiki/Andrea_Moda_Formula');
INSERT INTO "constructors" VALUES (39,'ags','AGS','French','http://en.wikipedia.org/wiki/Automobiles_Gonfaronnaises_Sportives');
INSERT INTO "constructors" VALUES (40,'lambo','Lambo','Italian','http://en.wikipedia.org/wiki/Modena_(racing_team)');
INSERT INTO "constructors" VALUES (41,'leyton','Leyton House','British','http://en.wikipedia.org/wiki/Leyton_House');
INSERT INTO "constructors" VALUES (42,'coloni','Coloni','Italian','http://en.wikipedia.org/wiki/Enzo_Coloni_Racing_Car_Systems');
INSERT INTO "constructors" VALUES (44,'eurobrun','Euro Brun','Italian','http://en.wikipedia.org/wiki/Euro_Brun');
INSERT INTO "constructors" VALUES (45,'osella','Osella','Italian','http://en.wikipedia.org/wiki/Osella');
INSERT INTO "constructors" VALUES (46,'onyx','Onyx','British','http://en.wikipedia.org/wiki/Onyx_(racing_team)');
INSERT INTO "constructors" VALUES (47,'life','Life','Italian','http://en.wikipedia.org/wiki/Life_(Racing_Team)');
INSERT INTO "constructors" VALUES (48,'rial','Rial','German','http://en.wikipedia.org/wiki/Rial_%28racing_team%29');
INSERT INTO "constructors" VALUES (49,'zakspeed','Zakspeed','German','http://en.wikipedia.org/wiki/Zakspeed');
INSERT INTO "constructors" VALUES (50,'ram','RAM','British','http://en.wikipedia.org/wiki/RAM_Racing');
INSERT INTO "constructors" VALUES (51,'alfa','Alfa Romeo','Italian','http://en.wikipedia.org/wiki/Alfa_Romeo_(Formula_One)');
INSERT INTO "constructors" VALUES (52,'spirit','Spirit','British','http://en.wikipedia.org/wiki/Spirit_(racing_team)');
INSERT INTO "constructors" VALUES (53,'toleman','Toleman','British','http://en.wikipedia.org/wiki/Toleman');
INSERT INTO "constructors" VALUES (54,'ats','ATS','Italian','http://en.wikipedia.org/wiki/ATS_(wheels)');
INSERT INTO "constructors" VALUES (55,'theodore','Theodore','Hong Kong','http://en.wikipedia.org/wiki/Theodore_Racing');
INSERT INTO "constructors" VALUES (56,'fittipaldi','Fittipaldi','Brazilian','http://en.wikipedia.org/wiki/Fittipaldi_%28constructor%29');
INSERT INTO "constructors" VALUES (57,'ensign','Ensign','British','http://en.wikipedia.org/wiki/Ensign_%28racing_team%29');
INSERT INTO "constructors" VALUES (58,'shadow','Shadow','British','http://en.wikipedia.org/wiki/Shadow_Racing_Cars');
INSERT INTO "constructors" VALUES (59,'wolf','Wolf','Canadian','http://en.wikipedia.org/wiki/Walter_Wolf_Racing');
INSERT INTO "constructors" VALUES (60,'merzario','Merzario','Italian','http://en.wikipedia.org/wiki/Merzario');
INSERT INTO "constructors" VALUES (61,'kauhsen','Kauhsen','German','http://en.wikipedia.org/wiki/Kauhsen');
INSERT INTO "constructors" VALUES (62,'rebaque','Rebaque','Mexican','http://en.wikipedia.org/wiki/Rebaque');
INSERT INTO "constructors" VALUES (63,'surtees','Surtees','British','http://en.wikipedia.org/wiki/Surtees');
INSERT INTO "constructors" VALUES (64,'hesketh','Hesketh','British','http://en.wikipedia.org/wiki/Hesketh_Racing');
INSERT INTO "constructors" VALUES (65,'martini','Martini','French','http://en.wikipedia.org/wiki/Martini_(cars)');
INSERT INTO "constructors" VALUES (66,'brm','BRM','British','http://en.wikipedia.org/wiki/BRM');
INSERT INTO "constructors" VALUES (67,'penske','Penske','American','http://en.wikipedia.org/wiki/Penske_Racing');
INSERT INTO "constructors" VALUES (68,'lec','LEC','British','http://en.wikipedia.org/wiki/LEC_(Formula_One)');
INSERT INTO "constructors" VALUES (69,'mcguire','McGuire','Australian','http://en.wikipedia.org/wiki/McGuire_(Formula_One)');
INSERT INTO "constructors" VALUES (70,'boro','Boro','Dutch','http://en.wikipedia.org/wiki/Boro_(Formula_One)');
INSERT INTO "constructors" VALUES (71,'apollon','Apollon','Swiss','http://en.wikipedia.org/wiki/Apollon_(Formula_One)');
INSERT INTO "constructors" VALUES (72,'kojima','Kojima','Japanese','http://en.wikipedia.org/wiki/Kojima_Engineering');
INSERT INTO "constructors" VALUES (73,'parnelli','Parnelli','American','http://en.wikipedia.org/wiki/Parnelli');
INSERT INTO "constructors" VALUES (74,'maki','Maki','Japanese','http://en.wikipedia.org/wiki/Maki_(cars)');
INSERT INTO "constructors" VALUES (75,'hill','Embassy Hill','British','http://en.wikipedia.org/wiki/Hill_(constructor)');
INSERT INTO "constructors" VALUES (76,'lyncar','Lyncar','British','http://en.wikipedia.org/wiki/Lyncar');
INSERT INTO "constructors" VALUES (77,'trojan','Trojan','British','http://en.wikipedia.org/wiki/Trojan_(Racing_team)');
INSERT INTO "constructors" VALUES (78,'amon','Amon','New Zealand','http://en.wikipedia.org/wiki/Amon_(Formula_One_team)');
INSERT INTO "constructors" VALUES (79,'token','Token','British','http://en.wikipedia.org/wiki/Token_(Racing_team)');
INSERT INTO "constructors" VALUES (80,'iso_marlboro','Iso Marlboro','British','http://en.wikipedia.org/wiki/Iso_Marlboro');
INSERT INTO "constructors" VALUES (81,'tecno','Tecno','Italian','http://en.wikipedia.org/wiki/Tecno');
INSERT INTO "constructors" VALUES (82,'matra','Matra','French','http://en.wikipedia.org/wiki/Matra');
INSERT INTO "constructors" VALUES (83,'politoys','Politoys','British','http://en.wikipedia.org/wiki/Frank_Williams_Racing_Cars');
INSERT INTO "constructors" VALUES (84,'connew','Connew','British','http://en.wikipedia.org/wiki/Connew');
INSERT INTO "constructors" VALUES (85,'bellasi','Bellasi','Swiss','http://en.wikipedia.org/wiki/Bellasi');
INSERT INTO "constructors" VALUES (86,'tomaso','De Tomaso','Italian','http://en.wikipedia.org/wiki/De_Tomaso');
INSERT INTO "constructors" VALUES (87,'cooper','Cooper','British','http://en.wikipedia.org/wiki/Cooper_Car_Company');
INSERT INTO "constructors" VALUES (88,'eagle','Eagle','American','http://en.wikipedia.org/wiki/Anglo_American_Racers');
INSERT INTO "constructors" VALUES (89,'lds','LDS','South African','http://en.wikipedia.org/wiki/LDS_(automobile)');
INSERT INTO "constructors" VALUES (90,'protos','Protos','British','http://en.wikipedia.org/wiki/Protos_(constructor)');
INSERT INTO "constructors" VALUES (91,'shannon','Shannon','British','http://en.wikipedia.org/wiki/Shannon_(Formula_One)');
INSERT INTO "constructors" VALUES (92,'scirocco','Scirocco','British','http://en.wikipedia.org/wiki/Scirocco-Powell');
INSERT INTO "constructors" VALUES (93,'re','RE','Rhodesian','http://en.wikipedia.org/wiki/RE_%28automobile%29');
INSERT INTO "constructors" VALUES (94,'brp','BRP','British','http://en.wikipedia.org/wiki/British_Racing_Partnership');
INSERT INTO "constructors" VALUES (95,'porsche','Porsche','German','http://en.wikipedia.org/wiki/Porsche_in_Formula_One');
INSERT INTO "constructors" VALUES (96,'derrington','Derrington','British','http://en.wikipedia.org/wiki/Derrington-Francis');
INSERT INTO "constructors" VALUES (97,'gilby','Gilby','British','http://en.wikipedia.org/wiki/Gilby');
INSERT INTO "constructors" VALUES (98,'stebro','Stebro','Canadian','http://en.wikipedia.org/wiki/Stebro');
INSERT INTO "constructors" VALUES (99,'emeryson','Emeryson','British','http://en.wikipedia.org/wiki/Emeryson');
INSERT INTO "constructors" VALUES (100,'enb','ENB','Belgium','http://en.wikipedia.org/wiki/Ecurie_Nationale_Belge');
INSERT INTO "constructors" VALUES (101,'jbw','JBW','British','http://en.wikipedia.org/wiki/JBW');
INSERT INTO "constructors" VALUES (102,'ferguson','Ferguson','British','http://en.wikipedia.org/wiki/Ferguson_Research_Ltd.');

INSERT INTO "constructorStandings" VALUES (1,18,1,14.0,1,'1',1);
INSERT INTO "constructorStandings" VALUES (2,18,2,8.0,3,'3',0);
INSERT INTO "constructorStandings" VALUES (3,18,3,9.0,2,'2',0);
INSERT INTO "constructorStandings" VALUES (4,18,4,5.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (5,18,5,2.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (6,18,6,1.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (7,19,1,24.0,1,'1',1);
INSERT INTO "constructorStandings" VALUES (8,19,2,19.0,2,'2',0);
INSERT INTO "constructorStandings" VALUES (9,19,3,9.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (10,19,4,6.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (11,19,5,2.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (12,19,6,11.0,3,'3',1);
INSERT INTO "constructorStandings" VALUES (13,19,7,5.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (14,19,9,2.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (15,19,11,0.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (16,19,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (17,19,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (18,20,1,28.0,3,'3',1);
INSERT INTO "constructorStandings" VALUES (19,20,2,30.0,1,'1',0);
INSERT INTO "constructorStandings" VALUES (20,20,3,10.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (21,20,4,6.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (22,20,5,2.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (23,20,6,29.0,2,'2',2);
INSERT INTO "constructorStandings" VALUES (24,20,7,8.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (25,20,9,4.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (26,20,11,0.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (27,20,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (28,20,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (29,21,1,34.0,3,'3',1);
INSERT INTO "constructorStandings" VALUES (30,21,2,35.0,2,'2',0);
INSERT INTO "constructorStandings" VALUES (31,21,3,12.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (32,21,4,6.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (33,21,5,2.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (34,21,6,47.0,1,'1',3);
INSERT INTO "constructorStandings" VALUES (35,21,7,9.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (36,21,9,8.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (37,21,11,3.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (38,21,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (39,21,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (40,22,1,42.0,3,'3',1);
INSERT INTO "constructorStandings" VALUES (41,22,2,44.0,2,'2',0);
INSERT INTO "constructorStandings" VALUES (42,22,3,13.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (43,22,4,9.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (44,22,5,2.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (45,22,6,63.0,1,'1',4);
INSERT INTO "constructorStandings" VALUES (46,22,7,9.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (47,22,9,10.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (48,22,11,3.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (49,22,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (50,22,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (51,23,1,53.0,2,'2',2);
INSERT INTO "constructorStandings" VALUES (52,23,2,52.0,3,'3',0);
INSERT INTO "constructorStandings" VALUES (53,23,3,15.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (54,23,4,9.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (55,23,5,6.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (56,23,6,69.0,1,'1',4);
INSERT INTO "constructorStandings" VALUES (57,23,7,9.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (58,23,9,15.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (59,23,11,6.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (60,23,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (61,23,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (62,24,1,53.0,3,'3',2);
INSERT INTO "constructorStandings" VALUES (63,24,2,70.0,2,'2',1);
INSERT INTO "constructorStandings" VALUES (64,24,3,15.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (65,24,4,9.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (66,24,5,7.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (67,24,6,73.0,1,'1',4);
INSERT INTO "constructorStandings" VALUES (68,24,7,17.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (69,24,9,21.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (70,24,11,8.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (71,24,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (72,24,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (73,25,1,58.0,3,'3',2);
INSERT INTO "constructorStandings" VALUES (74,25,2,74.0,2,'2',1);
INSERT INTO "constructorStandings" VALUES (75,25,3,15.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (76,25,4,12.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (77,25,5,7.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (78,25,6,91.0,1,'1',5);
INSERT INTO "constructorStandings" VALUES (79,25,7,23.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (80,25,9,24.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (81,25,11,8.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (82,25,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (83,25,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (84,26,1,72.0,3,'3',3);
INSERT INTO "constructorStandings" VALUES (85,26,2,82.0,2,'2',1);
INSERT INTO "constructorStandings" VALUES (86,26,3,16.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (87,26,4,15.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (88,26,5,7.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (89,26,6,96.0,1,'1',5);
INSERT INTO "constructorStandings" VALUES (90,26,7,25.0,4,'4',0);
INSERT INTO "constructorStandings" VALUES (91,26,9,24.0,5,'5',0);
INSERT INTO "constructorStandings" VALUES (92,26,11,14.0,8,'8',0);
INSERT INTO "constructorStandings" VALUES (93,26,10,0.0,10,'10',0);
INSERT INTO "constructorStandings" VALUES (94,26,8,0.0,11,'11',0);
INSERT INTO "constructorStandings" VALUES (95,27,1,86.0,3,'3',4);
INSERT INTO "constructorStandings" VALUES (96,27,2,89.0,2,'2',1);
INSERT INTO "constructorStandings" VALUES (97,27,3,16.0,7,'7',0);
INSERT INTO "constructorStandings" VALUES (98,27,4,23.0,6,'6',0);
INSERT INTO "constructorStandings" VALUES (99,27,5,8.0,9,'9',0);
INSERT INTO "constructorStandings" VALUES (100,27,6,105.0,1,'1',5);
INSERT INTO "constructorStandings" VALUES (101,27,7,25.0,4,'4',0);

INSERT INTO "results" VALUES (1,18,1,1,22,1,'1','1',1,10.0,'58','34:50.6','5690616','39','2','01:27.5','218.3',1);
INSERT INTO "results" VALUES (2,18,2,2,3,5,'2','2',2,8.0,'58','5.478','5696094','41','3','01:27.7','217.586',1);
INSERT INTO "results" VALUES (3,18,3,3,7,7,'3','3',3,6.0,'58','8.163','5698779','41','5','01:28.1','216.719',1);
INSERT INTO "results" VALUES (4,18,4,4,5,11,'4','4',4,5.0,'58','17.181','5707797','58','7','01:28.6','215.464',1);
INSERT INTO "results" VALUES (5,18,5,1,23,3,'5','5',5,4.0,'58','18.014','5708630','43','1','01:27.4','218.385',1);
INSERT INTO "results" VALUES (6,18,6,3,8,13,'6','6',6,3.0,'57','','','50','14','01:29.6','212.974',11);
INSERT INTO "results" VALUES (7,18,7,5,14,17,'7','7',7,2.0,'55','','','22','12','01:29.5','213.224',5);
INSERT INTO "results" VALUES (8,18,8,6,1,15,'8','8',8,1.0,'53','','','20','4','01:27.9','217.18',5);
INSERT INTO "results" VALUES (9,18,9,2,4,2,'','R',9,0.0,'47','','','15','9','01:28.8','215.1',4);
INSERT INTO "results" VALUES (10,18,10,7,12,18,'','R',10,0.0,'43','','','23','13','01:29.6','213.166',3);
INSERT INTO "results" VALUES (11,18,11,8,18,19,'','R',11,0.0,'32','','','24','15','01:30.9','210.038',7);
INSERT INTO "results" VALUES (12,18,12,4,6,20,'','R',12,0.0,'30','','','20','16','01:31.4','208.907',8);
INSERT INTO "results" VALUES (13,18,13,6,2,4,'','R',13,0.0,'29','','','23','6','01:28.2','216.51',5);
INSERT INTO "results" VALUES (14,18,14,9,9,8,'','R',14,0.0,'25','','','21','11','01:29.5','213.3',4);
INSERT INTO "results" VALUES (15,18,15,7,11,6,'','R',15,0.0,'19','','','18','10','01:29.3','213.758',10);
INSERT INTO "results" VALUES (16,18,16,10,20,22,'','R',16,0.0,'8','','','8','17','01:32.0','207.461',9);
INSERT INTO "results" VALUES (17,18,17,9,10,14,'','R',17,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (18,18,18,11,16,12,'','R',18,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (19,18,19,8,19,21,'','R',19,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (20,18,20,5,15,9,'','R',20,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (21,18,21,10,21,16,'','R',21,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (22,18,22,11,17,10,'','D',22,0.0,'58','','','44','8','01:28.7','215.141',2);
INSERT INTO "results" VALUES (23,19,8,6,1,2,'1','1',1,10.0,'56','31:18.6','5478555','37','2','01:35.4','209.158',1);
INSERT INTO "results" VALUES (24,19,9,2,4,4,'2','2',2,8.0,'56','19.57','5498125','39','6','01:35.9','208.033',1);
INSERT INTO "results" VALUES (25,19,5,1,23,8,'3','3',3,6.0,'56','38.45','5517005','19','7','01:35.9','208.031',1);
INSERT INTO "results" VALUES (26,19,15,7,11,3,'4','4',4,5.0,'56','45.832','5524387','53','8','01:36.1','207.715',1);
INSERT INTO "results" VALUES (27,19,1,1,22,9,'5','5',5,4.0,'56','46.548','5525103','53','3','01:35.5','209.033',1);
INSERT INTO "results" VALUES (28,19,2,2,3,5,'6','6',6,3.0,'56','49.833','5528388','55','1','01:35.4','209.244',1);
INSERT INTO "results" VALUES (29,19,17,9,10,6,'7','7',7,2.0,'56','+1:08.130','5546685','53','12','01:36.7','206.366',1);
INSERT INTO "results" VALUES (30,19,4,4,5,7,'8','8',8,1.0,'56','+1:10.041','5548596','40','10','01:36.3','207.24',1);
INSERT INTO "results" VALUES (31,19,14,9,9,12,'9','9',9,0.0,'56','+1:16.220','5554775','55','9','01:36.2','207.417',1);
INSERT INTO "results" VALUES (32,19,18,11,16,11,'10','10',10,0.0,'56','+1:26.214','5564769','56','4','01:35.7','208.481',1);
INSERT INTO "results" VALUES (33,19,12,4,6,13,'11','11',11,0.0,'56','+1:32.202','5570757','52','15','01:37.0','205.812',1);
INSERT INTO "results" VALUES (34,19,21,10,21,17,'12','12',12,0.0,'55','','','52','16','01:37.0','205.8',11);
INSERT INTO "results" VALUES (35,19,22,11,17,14,'13','13',13,0.0,'55','','','55','11','01:36.7','206.372',11);
INSERT INTO "results" VALUES (36,19,3,3,7,16,'14','14',14,0.0,'55','','','55','13','01:36.8','206.182',11);
INSERT INTO "results" VALUES (37,19,19,8,19,21,'15','15',15,0.0,'55','','','55','18','01:38.2','203.265',11);
INSERT INTO "results" VALUES (38,19,11,8,18,19,'16','16',16,0.0,'54','','','53','19','01:38.5','202.578',12);
INSERT INTO "results" VALUES (39,19,6,3,8,22,'17','17',17,0.0,'54','','','19','17','01:37.7','204.222',12);
INSERT INTO "results" VALUES (40,19,20,5,15,15,'','R',18,0.0,'39','','','37','14','01:36.9','205.995',5);
INSERT INTO "results" VALUES (41,19,13,6,2,1,'','R',19,0.0,'30','','','15','5','01:35.9','208.048',20);
INSERT INTO "results" VALUES (42,19,16,10,20,20,'','R',20,0.0,'5','','','3','20','01:40.3','198.891',9);
INSERT INTO "results" VALUES (43,19,10,7,12,10,'','R',21,0.0,'1','','','','','','',4);
INSERT INTO "results" VALUES (44,19,7,5,14,18,'','R',22,0.0,'0','','','','','','',20);
INSERT INTO "results" VALUES (45,20,13,6,2,2,'1','1',1,10.0,'57','31:07.0','5466970','38','3','01:33.6','208.153',1);
INSERT INTO "results" VALUES (46,20,8,6,1,4,'2','2',2,8.0,'57','3.339','5470309','35','4','01:33.7','207.911',1);
INSERT INTO "results" VALUES (47,20,9,2,4,1,'3','3',3,6.0,'57','4.998','5471968','55','5','01:33.8','207.765',1);
INSERT INTO "results" VALUES (48,20,2,2,3,6,'4','4',4,5.0,'57','8.409','5475379','48','2','01:33.6','208.231',1);
INSERT INTO "results" VALUES (49,20,5,1,23,5,'5','5',5,4.0,'57','26.789','5493759','49','1','01:33.2','209.062',1);
INSERT INTO "results" VALUES (50,20,15,7,11,7,'6','6',6,3.0,'57','41.314','5508284','45','7','01:34.2','206.819',1);
INSERT INTO "results" VALUES (51,20,17,9,10,11,'7','7',7,2.0,'57','45.473','5512443','51','8','01:34.3','206.597',1);
INSERT INTO "results" VALUES (52,20,3,3,7,8,'8','8',8,1.0,'57','55.889','5522859','57','6','01:34.1','207.109',1);
INSERT INTO "results" VALUES (53,20,10,7,12,13,'9','9',9,0.0,'57','+1:09.500','5536470','56','9','01:34.8','205.503',1);
INSERT INTO "results" VALUES (54,20,4,4,5,10,'10','10',10,0.0,'57','+1:17.181','5544151','35','13','01:35.2','204.668',1);
INSERT INTO "results" VALUES (55,20,22,11,17,12,'11','11',11,0.0,'57','+1:17.862','5544832','40','10','01:34.9','205.399',1);
INSERT INTO "results" VALUES (56,20,21,10,21,18,'12','12',12,0.0,'56','','','56','11','01:35.1','204.963',11);
INSERT INTO "results" VALUES (57,20,1,1,22,3,'13','13',13,0.0,'56','','','25','19','01:35.5','203.969',11);
INSERT INTO "results" VALUES (58,20,6,3,8,16,'14','14',14,0.0,'56','','','30','17','01:35.4','204.155',11);
INSERT INTO "results" VALUES (59,20,7,5,14,15,'15','15',15,0.0,'56','','','33','15','01:35.3','204.369',11);
INSERT INTO "results" VALUES (60,20,19,8,19,21,'16','16',16,0.0,'56','','','45','14','01:35.3','204.389',11);
INSERT INTO "results" VALUES (61,20,11,8,18,22,'17','17',17,0.0,'56','','','56','20','01:35.9','203.18',11);
INSERT INTO "results" VALUES (62,20,14,9,9,17,'18','18',18,0.0,'56','','','43','16','01:35.4','204.331',11);
INSERT INTO "results" VALUES (63,20,16,10,20,20,'19','19',19,0.0,'56','','','55','18','01:35.4','204.136',12);
INSERT INTO "results" VALUES (64,20,12,4,6,14,'','R',20,0.0,'40','','','31','12','01:35.1','204.808',6);
INSERT INTO "results" VALUES (65,20,18,11,16,9,'','R',21,0.0,'19','','','11','21','01:36.1','202.686',4);
INSERT INTO "results" VALUES (66,20,20,5,15,19,'','R',22,0.0,'0','','','','','','',5);
INSERT INTO "results" VALUES (67,21,8,6,1,1,'1','1',1,10.0,'66','38:19.1','5899051','46','1','01:21.7','205.191',1);
INSERT INTO "results" VALUES (68,21,13,6,2,3,'2','2',2,8.0,'66','3.228','5902279','45','2','01:21.8','204.863',1);
INSERT INTO "results" VALUES (69,21,1,1,22,5,'3','3',3,6.0,'66','4.187','5903238','20','3','01:22.0','204.323',1);
INSERT INTO "results" VALUES (70,21,9,2,4,4,'4','4',4,5.0,'66','5.694','5904745','20','4','01:22.1','204.102',1);
INSERT INTO "results" VALUES (71,21,17,9,10,7,'5','5',5,4.0,'66','35.938','5934989','19','8','01:22.6','202.969',1);
INSERT INTO "results" VALUES (72,21,18,11,16,13,'6','6',6,3.0,'66','53.01','5952061','66','5','01:22.4','203.489',1);
INSERT INTO "results" VALUES (73,21,6,3,8,12,'7','7',7,2.0,'66','58.244','5957295','48','15','01:23.5','200.576',1);
INSERT INTO "results" VALUES (74,21,15,7,11,8,'8','8',8,1.0,'66','59.435','5958486','45','10','01:22.8','202.494',1);
INSERT INTO "results" VALUES (75,21,2,2,3,9,'9','9',9,0.0,'66','+1:03.073','5962124','21','7','01:22.5','203.08',1);
INSERT INTO "results" VALUES (76,21,21,10,21,19,'10','10',10,0.0,'65','','','40','14','01:23.4','200.841',11);
INSERT INTO "results" VALUES (77,21,10,7,12,14,'11','11',11,0.0,'65','','','57','12','01:23.0','201.886',11);
INSERT INTO "results" VALUES (78,21,14,9,9,17,'12','12',12,0.0,'65','','','57','11','01:22.8','202.288',11);
INSERT INTO "results" VALUES (79,21,11,8,18,22,'13','13',13,0.0,'65','','','34','17','01:24.6','198.045',11);
INSERT INTO "results" VALUES (80,21,3,3,7,15,'','R',14,0.0,'41','','','20','13','01:23.3','201.13',5);
INSERT INTO "results" VALUES (81,21,4,4,5,2,'','R',15,0.0,'34','','','15','9','01:22.7','202.677',5);
INSERT INTO "results" VALUES (82,21,22,11,17,11,'','R',16,0.0,'34','','','21','16','01:23.9','199.837',4);
INSERT INTO "results" VALUES (83,21,5,1,23,6,'','R',17,0.0,'21','','','19','6','01:22.5','203.243',3);
INSERT INTO "results" VALUES (84,21,19,8,19,21,'','R',18,0.0,'8','','','6','20','01:26.9','192.922',21);
INSERT INTO "results" VALUES (85,21,7,5,14,16,'','R',19,0.0,'7','','','6','19','01:26.0','194.862',4);
INSERT INTO "results" VALUES (86,21,12,4,6,10,'','R',20,0.0,'6','','','6','18','01:25.4','196.128',4);
INSERT INTO "results" VALUES (87,21,16,10,20,20,'','R',21,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (88,21,20,5,15,18,'','R',22,0.0,'0','','','','','','',4);
INSERT INTO "results" VALUES (89,22,13,6,2,1,'1','1',1,10.0,'58','26:49.5','5209451','16','3','01:26.7','221.734',1);
INSERT INTO "results" VALUES (90,22,1,1,22,3,'2','2',2,8.0,'58','3.779','5213230','31','2','01:26.5','222.085',1);
INSERT INTO "results" VALUES (91,22,8,6,1,4,'3','3',3,6.0,'58','4.271','5213722','20','1','01:26.5','222.144',1);
INSERT INTO "results" VALUES (92,22,9,2,4,5,'4','4',4,5.0,'58','21.945','5231396','17','4','01:26.8','221.442',1);
INSERT INTO "results" VALUES (93,22,2,2,3,9,'5','5',5,4.0,'58','38.741','5248192','20','5','01:27.2','220.328',1);
INSERT INTO "results" VALUES (94,22,4,4,5,7,'6','6',6,3.0,'58','53.724','5263175','57','6','01:27.3','220.174',1);
INSERT INTO "results" VALUES (95,22,17,9,10,6,'7','7',7,2.0,'58','+1:04.229','5273680','14','7','01:27.6','219.294',1);
INSERT INTO "results" VALUES (96,22,3,3,7,11,'8','8',8,1.0,'58','+1:11.406','5280857','55','9','01:27.8','218.882',1);
INSERT INTO "results" VALUES (97,22,14,9,9,10,'9','9',9,0.0,'58','+1:15.270','5284721','41','12','01:28.0','218.457',1);
INSERT INTO "results" VALUES (98,22,15,7,11,8,'10','10',10,0.0,'58','+1:16.344','5285795','52','11','01:27.9','218.556',1);
INSERT INTO "results" VALUES (99,22,18,11,16,13,'11','11',11,0.0,'57','','','57','13','01:28.0','218.377',11);
INSERT INTO "results" VALUES (100,22,5,1,23,2,'12','12',12,0.0,'57','','','55','8','01:27.6','219.269',11);
INSERT INTO "results" VALUES (101,22,10,7,12,15,'13','13',13,0.0,'57','','','28','16','01:28.3','217.623',11);

INSERT INTO "driverStandings" VALUES (1,18,1,10.0,1,'1',1);
INSERT INTO "driverStandings" VALUES (2,18,2,8.0,2,'2',0);
INSERT INTO "driverStandings" VALUES (3,18,3,6.0,3,'3',0);
INSERT INTO "driverStandings" VALUES (4,18,4,5.0,4,'4',0);
INSERT INTO "driverStandings" VALUES (5,18,5,4.0,5,'5',0);
INSERT INTO "driverStandings" VALUES (6,18,6,3.0,6,'6',0);
INSERT INTO "driverStandings" VALUES (7,18,7,2.0,7,'7',0);
INSERT INTO "driverStandings" VALUES (8,18,8,1.0,8,'8',0);
INSERT INTO "driverStandings" VALUES (9,19,1,14.0,1,'1',1);
INSERT INTO "driverStandings" VALUES (10,19,2,11.0,3,'3',0);
INSERT INTO "driverStandings" VALUES (11,19,3,6.0,6,'6',0);
INSERT INTO "driverStandings" VALUES (12,19,4,6.0,7,'7',0);
INSERT INTO "driverStandings" VALUES (13,19,5,10.0,4,'4',0);
INSERT INTO "driverStandings" VALUES (14,19,6,3.0,9,'9',0);
INSERT INTO "driverStandings" VALUES (15,19,7,2.0,10,'10',0);
INSERT INTO "driverStandings" VALUES (16,19,8,11.0,2,'2',1);
INSERT INTO "driverStandings" VALUES (17,19,9,8.0,5,'5',0);
INSERT INTO "driverStandings" VALUES (18,19,15,5.0,8,'8',0);
INSERT INTO "driverStandings" VALUES (19,19,17,2.0,11,'11',0);
INSERT INTO "driverStandings" VALUES (20,19,14,0.0,12,'12',0);
INSERT INTO "driverStandings" VALUES (21,19,18,0.0,13,'13',0);
INSERT INTO "driverStandings" VALUES (22,19,12,0.0,14,'14',0);
INSERT INTO "driverStandings" VALUES (23,19,21,0.0,15,'15',0);
INSERT INTO "driverStandings" VALUES (24,19,22,0.0,16,'16',0);
INSERT INTO "driverStandings" VALUES (25,19,19,0.0,17,'17',0);
INSERT INTO "driverStandings" VALUES (26,19,11,0.0,18,'18',0);
INSERT INTO "driverStandings" VALUES (27,20,1,14.0,3,'3',1);
INSERT INTO "driverStandings" VALUES (28,20,2,16.0,2,'2',0);
INSERT INTO "driverStandings" VALUES (29,20,3,7.0,8,'8',0);
INSERT INTO "driverStandings" VALUES (30,20,4,6.0,9,'9',0);
INSERT INTO "driverStandings" VALUES (31,20,5,14.0,5,'5',0);
INSERT INTO "driverStandings" VALUES (32,20,6,3.0,11,'11',0);
INSERT INTO "driverStandings" VALUES (33,20,7,2.0,12,'12',0);
INSERT INTO "driverStandings" VALUES (34,20,8,19.0,1,'1',1);
INSERT INTO "driverStandings" VALUES (35,20,9,14.0,4,'4',0);
INSERT INTO "driverStandings" VALUES (36,20,15,8.0,7,'7',0);
INSERT INTO "driverStandings" VALUES (37,20,17,4.0,10,'10',0);
INSERT INTO "driverStandings" VALUES (38,20,14,0.0,13,'13',0);
INSERT INTO "driverStandings" VALUES (39,20,18,0.0,15,'15',0);
INSERT INTO "driverStandings" VALUES (40,20,12,0.0,17,'17',0);
INSERT INTO "driverStandings" VALUES (41,20,21,0.0,18,'18',0);
INSERT INTO "driverStandings" VALUES (42,20,22,0.0,16,'16',0);
INSERT INTO "driverStandings" VALUES (43,20,19,0.0,19,'19',0);
INSERT INTO "driverStandings" VALUES (44,20,11,0.0,20,'20',0);
INSERT INTO "driverStandings" VALUES (45,20,13,10.0,6,'6',1);
INSERT INTO "driverStandings" VALUES (46,20,10,0.0,14,'14',0);
INSERT INTO "driverStandings" VALUES (47,20,16,0.0,21,'21',0);
INSERT INTO "driverStandings" VALUES (48,21,1,20.0,2,'2',1);
INSERT INTO "driverStandings" VALUES (49,21,2,16.0,5,'5',0);
INSERT INTO "driverStandings" VALUES (50,21,3,7.0,9,'9',0);
INSERT INTO "driverStandings" VALUES (51,21,4,6.0,10,'10',0);
INSERT INTO "driverStandings" VALUES (52,21,5,14.0,6,'6',0);
INSERT INTO "driverStandings" VALUES (53,21,6,5.0,11,'11',0);
INSERT INTO "driverStandings" VALUES (54,21,7,2.0,13,'13',0);
INSERT INTO "driverStandings" VALUES (55,21,8,29.0,1,'1',2);
INSERT INTO "driverStandings" VALUES (56,21,9,19.0,3,'3',0);
INSERT INTO "driverStandings" VALUES (57,21,15,9.0,7,'7',0);
INSERT INTO "driverStandings" VALUES (58,21,17,8.0,8,'8',0);
INSERT INTO "driverStandings" VALUES (59,21,14,0.0,15,'15',0);
INSERT INTO "driverStandings" VALUES (60,21,18,3.0,12,'12',0);
INSERT INTO "driverStandings" VALUES (61,21,12,0.0,18,'18',0);
INSERT INTO "driverStandings" VALUES (62,21,21,0.0,16,'16',0);
INSERT INTO "driverStandings" VALUES (63,21,22,0.0,17,'17',0);
INSERT INTO "driverStandings" VALUES (64,21,19,0.0,20,'20',0);
INSERT INTO "driverStandings" VALUES (65,21,11,0.0,19,'19',0);
INSERT INTO "driverStandings" VALUES (66,21,13,18.0,4,'4',1);
INSERT INTO "driverStandings" VALUES (67,21,10,0.0,14,'14',0);
INSERT INTO "driverStandings" VALUES (68,21,16,0.0,21,'21',0);
INSERT INTO "driverStandings" VALUES (69,22,1,28.0,3,'3',1);
INSERT INTO "driverStandings" VALUES (70,22,2,20.0,5,'5',0);
INSERT INTO "driverStandings" VALUES (71,22,3,8.0,10,'10',0);
INSERT INTO "driverStandings" VALUES (72,22,4,9.0,8,'8',0);
INSERT INTO "driverStandings" VALUES (73,22,5,14.0,6,'6',0);
INSERT INTO "driverStandings" VALUES (74,22,6,5.0,11,'11',0);
INSERT INTO "driverStandings" VALUES (75,22,7,2.0,13,'13',0);
INSERT INTO "driverStandings" VALUES (76,22,8,35.0,1,'1',2);
INSERT INTO "driverStandings" VALUES (77,22,9,24.0,4,'4',0);
INSERT INTO "driverStandings" VALUES (78,22,15,9.0,9,'9',0);
INSERT INTO "driverStandings" VALUES (79,22,17,10.0,7,'7',0);
INSERT INTO "driverStandings" VALUES (80,22,14,0.0,14,'14',0);
INSERT INTO "driverStandings" VALUES (81,22,18,3.0,12,'12',0);
INSERT INTO "driverStandings" VALUES (82,22,12,0.0,18,'18',0);
INSERT INTO "driverStandings" VALUES (83,22,21,0.0,16,'16',0);
INSERT INTO "driverStandings" VALUES (84,22,22,0.0,17,'17',0);
INSERT INTO "driverStandings" VALUES (85,22,19,0.0,20,'20',0);
INSERT INTO "driverStandings" VALUES (86,22,11,0.0,19,'19',0);
INSERT INTO "driverStandings" VALUES (87,22,13,28.0,2,'2',2);
INSERT INTO "driverStandings" VALUES (88,22,10,0.0,15,'15',0);
INSERT INTO "driverStandings" VALUES (89,22,16,0.0,21,'21',0);
INSERT INTO "driverStandings" VALUES (90,22,20,0.0,22,'22',0);
INSERT INTO "driverStandings" VALUES (91,23,1,38.0,1,'1',2);
INSERT INTO "driverStandings" VALUES (92,23,2,20.0,5,'5',0);
INSERT INTO "driverStandings" VALUES (93,23,3,8.0,10,'10',0);
INSERT INTO "driverStandings" VALUES (94,23,4,9.0,8,'8',0);
INSERT INTO "driverStandings" VALUES (95,23,5,15.0,6,'6',0);
INSERT INTO "driverStandings" VALUES (96,23,6,7.0,11,'11',0);
INSERT INTO "driverStandings" VALUES (97,23,7,2.0,15,'15',0);
INSERT INTO "driverStandings" VALUES (98,23,8,35.0,2,'2',2);
INSERT INTO "driverStandings" VALUES (99,23,9,32.0,4,'4',0);
INSERT INTO "driverStandings" VALUES (100,23,15,9.0,9,'9',0);
INSERT INTO "driverStandings" VALUES (101,23,17,15.0,7,'7',0);

INSERT INTO "constructorResults" VALUES (1,18,1,14.0,'NULL');
INSERT INTO "constructorResults" VALUES (2,18,2,8.0,'NULL');
INSERT INTO "constructorResults" VALUES (3,18,3,9.0,'NULL');
INSERT INTO "constructorResults" VALUES (4,18,4,5.0,'NULL');
INSERT INTO "constructorResults" VALUES (5,18,5,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (6,18,6,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (7,18,7,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (8,18,8,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (9,18,9,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (10,18,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (11,18,11,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (12,19,6,10.0,'NULL');
INSERT INTO "constructorResults" VALUES (13,19,2,11.0,'NULL');
INSERT INTO "constructorResults" VALUES (14,19,1,10.0,'NULL');
INSERT INTO "constructorResults" VALUES (15,19,7,5.0,'NULL');
INSERT INTO "constructorResults" VALUES (16,19,9,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (17,19,4,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (18,19,11,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (19,19,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (20,19,3,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (21,19,8,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (22,19,5,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (23,20,6,18.0,'NULL');
INSERT INTO "constructorResults" VALUES (24,20,2,11.0,'NULL');
INSERT INTO "constructorResults" VALUES (25,20,1,4.0,'NULL');
INSERT INTO "constructorResults" VALUES (26,20,7,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (27,20,9,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (28,20,3,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (29,20,4,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (30,20,11,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (31,20,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (32,20,5,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (33,20,8,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (34,21,6,18.0,'NULL');
INSERT INTO "constructorResults" VALUES (35,21,1,6.0,'NULL');
INSERT INTO "constructorResults" VALUES (36,21,2,5.0,'NULL');
INSERT INTO "constructorResults" VALUES (37,21,9,4.0,'NULL');
INSERT INTO "constructorResults" VALUES (38,21,11,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (39,21,3,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (40,21,7,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (41,21,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (42,21,8,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (43,21,4,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (44,21,5,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (45,22,6,16.0,'NULL');
INSERT INTO "constructorResults" VALUES (46,22,1,8.0,'NULL');
INSERT INTO "constructorResults" VALUES (47,22,2,9.0,'NULL');
INSERT INTO "constructorResults" VALUES (48,22,4,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (49,22,9,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (50,22,3,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (51,22,7,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (52,22,11,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (53,22,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (54,22,5,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (55,23,1,11.0,'NULL');
INSERT INTO "constructorResults" VALUES (56,23,2,8.0,'NULL');
INSERT INTO "constructorResults" VALUES (57,23,6,6.0,'NULL');
INSERT INTO "constructorResults" VALUES (58,23,9,5.0,'NULL');
INSERT INTO "constructorResults" VALUES (59,23,5,4.0,'NULL');
INSERT INTO "constructorResults" VALUES (60,23,11,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (61,23,3,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (62,23,4,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (63,23,7,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (64,23,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (65,24,2,18.0,'NULL');
INSERT INTO "constructorResults" VALUES (66,24,9,6.0,'NULL');
INSERT INTO "constructorResults" VALUES (67,24,7,8.0,'NULL');
INSERT INTO "constructorResults" VALUES (68,24,6,4.0,'NULL');
INSERT INTO "constructorResults" VALUES (69,24,11,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (70,24,5,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (71,24,1,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (72,24,3,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (73,24,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (74,24,4,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (75,25,6,18.0,'NULL');
INSERT INTO "constructorResults" VALUES (76,25,7,6.0,'NULL');
INSERT INTO "constructorResults" VALUES (77,25,1,5.0,'NULL');
INSERT INTO "constructorResults" VALUES (78,25,2,4.0,'NULL');
INSERT INTO "constructorResults" VALUES (79,25,9,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (80,25,4,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (81,25,5,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (82,25,11,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (83,25,3,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (84,25,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (85,26,1,14.0,'NULL');
INSERT INTO "constructorResults" VALUES (86,26,2,8.0,'NULL');
INSERT INTO "constructorResults" VALUES (87,26,11,6.0,'NULL');
INSERT INTO "constructorResults" VALUES (88,26,6,5.0,'NULL');
INSERT INTO "constructorResults" VALUES (89,26,4,3.0,'NULL');
INSERT INTO "constructorResults" VALUES (90,26,7,2.0,'NULL');
INSERT INTO "constructorResults" VALUES (91,26,3,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (92,26,9,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (93,26,5,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (94,26,10,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (95,27,1,14.0,'NULL');
INSERT INTO "constructorResults" VALUES (96,27,4,8.0,'NULL');
INSERT INTO "constructorResults" VALUES (97,27,6,9.0,'NULL');
INSERT INTO "constructorResults" VALUES (98,27,2,7.0,'NULL');
INSERT INTO "constructorResults" VALUES (99,27,5,1.0,'NULL');
INSERT INTO "constructorResults" VALUES (100,27,7,0.0,'NULL');
INSERT INTO "constructorResults" VALUES (101,27,3,0.0,'NULL');

INSERT INTO "qualifying" VALUES (1,18,1,1,22,1,'1:26.572','1:25.187','1:26.714');
INSERT INTO "qualifying" VALUES (2,18,9,2,4,2,'1:26.103','1:25.315','1:26.869');
INSERT INTO "qualifying" VALUES (3,18,5,1,23,3,'1:25.664','1:25.452','1:27.079');
INSERT INTO "qualifying" VALUES (4,18,13,6,2,4,'1:25.994','1:25.691','1:27.178');
INSERT INTO "qualifying" VALUES (5,18,2,2,3,5,'1:25.960','1:25.518','1:27.236');
INSERT INTO "qualifying" VALUES (6,18,15,7,11,6,'1:26.427','1:26.101','1:28.527');
INSERT INTO "qualifying" VALUES (7,18,3,3,7,7,'1:26.295','1:26.059','1:28.687');
INSERT INTO "qualifying" VALUES (8,18,14,9,9,8,'1:26.381','1:26.063','1:29.041');
INSERT INTO "qualifying" VALUES (9,18,10,7,12,9,'1:26.919','1:26.164','1:29.593');
INSERT INTO "qualifying" VALUES (10,18,20,5,15,10,'1:26.702','1:25.842','NULL');
INSERT INTO "qualifying" VALUES (11,18,22,11,17,11,'1:26.369','1:26.173','NULL');
INSERT INTO "qualifying" VALUES (12,18,4,4,5,12,'1:26.907','1:26.188','NULL');
INSERT INTO "qualifying" VALUES (13,18,18,11,16,13,'1:26.712','1:26.259','NULL');
INSERT INTO "qualifying" VALUES (14,18,6,3,8,14,'1:26.891','1:26.413','NULL');
INSERT INTO "qualifying" VALUES (15,18,17,9,10,15,'1:26.914','','NULL');
INSERT INTO "qualifying" VALUES (16,18,8,6,1,16,'1:26.140','','NULL');
INSERT INTO "qualifying" VALUES (17,18,21,10,21,17,'1:27.207','','NULL');
INSERT INTO "qualifying" VALUES (18,18,7,5,14,18,'1:27.446','','NULL');
INSERT INTO "qualifying" VALUES (19,18,16,10,20,19,'1:27.859','','NULL');
INSERT INTO "qualifying" VALUES (20,18,11,8,18,20,'1:28.208','','NULL');
INSERT INTO "qualifying" VALUES (21,18,12,4,6,21,'1:28.330','','NULL');
INSERT INTO "qualifying" VALUES (22,18,19,8,19,22,'1:29.059','','NULL');
INSERT INTO "qualifying" VALUES (23,19,13,6,2,1,'1:35.347','1:34.412','1:35.748');
INSERT INTO "qualifying" VALUES (24,19,8,6,1,2,'1:35.645','1:34.188','1:36.230');
INSERT INTO "qualifying" VALUES (25,19,5,1,23,3,'1:35.227','1:34.759','1:36.613');
INSERT INTO "qualifying" VALUES (26,19,1,1,22,4,'1:35.392','1:34.627','1:36.709');
INSERT INTO "qualifying" VALUES (27,19,15,7,11,5,'1:35.205','1:34.960','1:36.711');
INSERT INTO "qualifying" VALUES (28,19,9,2,4,6,'1:35.794','1:34.811','1:36.727');
INSERT INTO "qualifying" VALUES (29,19,2,2,3,7,'1:35.729','1:34.648','1:36.753');
INSERT INTO "qualifying" VALUES (30,19,17,9,10,8,'1:35.440','1:34.967','1:37.009');
INSERT INTO "qualifying" VALUES (31,19,4,4,5,9,'1:35.983','1:35.140','1:38.450');
INSERT INTO "qualifying" VALUES (32,19,10,7,12,10,'1:35.891','1:35.000','1:39.656');
INSERT INTO "qualifying" VALUES (33,19,18,11,16,11,'1:35.847','1:35.208','NULL');
INSERT INTO "qualifying" VALUES (34,19,14,9,9,12,'1:36.058','1:35.408','NULL');
INSERT INTO "qualifying" VALUES (35,19,12,4,6,13,'1:36.074','1:35.562','NULL');
INSERT INTO "qualifying" VALUES (36,19,22,11,17,14,'1:36.198','1:35.622','NULL');
INSERT INTO "qualifying" VALUES (37,19,20,5,15,15,'1:36.111','1:35.648','NULL');
INSERT INTO "qualifying" VALUES (38,19,3,3,7,16,'1:35.843','1:35.670','NULL');
INSERT INTO "qualifying" VALUES (39,19,21,10,21,17,'1:36.240','','NULL');
INSERT INTO "qualifying" VALUES (40,19,6,3,8,18,'1:36.388','','NULL');
INSERT INTO "qualifying" VALUES (41,19,7,5,14,19,'1:36.677','','NULL');
INSERT INTO "qualifying" VALUES (42,19,11,8,18,20,'1:37.087','','NULL');
INSERT INTO "qualifying" VALUES (43,19,16,10,20,21,'1:37.101','','NULL');
INSERT INTO "qualifying" VALUES (44,19,19,8,19,22,'1:37.481','','NULL');
INSERT INTO "qualifying" VALUES (45,20,9,2,4,1,'1:32.893','1:31.745','1:33.096');
INSERT INTO "qualifying" VALUES (46,20,13,6,2,2,'1:31.937','1:31.188','1:33.123');
INSERT INTO "qualifying" VALUES (47,20,1,1,22,3,'1:32.750','1:31.922','1:33.292');
INSERT INTO "qualifying" VALUES (48,20,8,6,1,4,'1:32.652','1:31.933','1:33.418');
INSERT INTO "qualifying" VALUES (49,20,5,1,23,5,'1:33.057','1:31.718','1:33.488');
INSERT INTO "qualifying" VALUES (50,20,2,2,3,6,'1:33.137','1:31.909','1:33.737');
INSERT INTO "qualifying" VALUES (51,20,15,7,11,7,'1:32.493','1:32.159','1:33.994');
INSERT INTO "qualifying" VALUES (52,20,3,3,7,8,'1:32.903','1:32.185','1:34.015');
INSERT INTO "qualifying" VALUES (53,20,18,11,16,9,'1:32.793','1:32.362','1:35.057');
INSERT INTO "qualifying" VALUES (54,20,4,4,5,10,'1:32.947','1:32.345','1:35.115');
INSERT INTO "qualifying" VALUES (55,20,17,9,10,11,'1:33.194','1:32.371','NULL');
INSERT INTO "qualifying" VALUES (56,20,22,11,17,12,'1:32.944','1:32.508','NULL');
INSERT INTO "qualifying" VALUES (57,20,10,7,12,13,'1:32.800','1:32.528','NULL');
INSERT INTO "qualifying" VALUES (58,20,12,4,6,14,'1:32.975','1:32.790','NULL');
INSERT INTO "qualifying" VALUES (59,20,7,5,14,15,'1:33.415','1:32.915','NULL');
INSERT INTO "qualifying" VALUES (60,20,6,3,8,16,'1:33.386','1:32.943','NULL');
INSERT INTO "qualifying" VALUES (61,20,14,9,9,17,'1:33.433','','NULL');
INSERT INTO "qualifying" VALUES (62,20,21,10,21,18,'1:33.501','','NULL');
INSERT INTO "qualifying" VALUES (63,20,20,5,15,19,'1:34.127','','NULL');
INSERT INTO "qualifying" VALUES (64,20,16,10,20,20,'1:33.562','','NULL');
INSERT INTO "qualifying" VALUES (65,20,19,8,19,21,'1:34.140','','NULL');
INSERT INTO "qualifying" VALUES (66,20,11,8,18,22,'1:35.725','','NULL');
INSERT INTO "qualifying" VALUES (67,21,8,6,1,1,'1:20.701','1:20.784','1:21.813');
INSERT INTO "qualifying" VALUES (68,21,4,4,5,2,'1:21.347','1:20.804','1:21.904');
INSERT INTO "qualifying" VALUES (69,21,13,6,2,3,'1:21.528','1:20.584','1:22.058');
INSERT INTO "qualifying" VALUES (70,21,9,2,4,4,'1:21.423','1:20.597','1:22.065');
INSERT INTO "qualifying" VALUES (71,21,1,1,22,5,'1:21.366','1:20.825','1:22.096');
INSERT INTO "qualifying" VALUES (72,21,5,1,23,6,'1:21.430','1:20.817','1:22.231');
INSERT INTO "qualifying" VALUES (73,21,17,9,10,7,'1:21.494','1:20.984','1:22.429');
INSERT INTO "qualifying" VALUES (74,21,15,7,11,8,'1:21.158','1:20.907','1:22.529');
INSERT INTO "qualifying" VALUES (75,21,2,2,3,9,'1:21.466','1:20.815','1:22.542');
INSERT INTO "qualifying" VALUES (76,21,12,4,6,10,'1:21.409','1:20.894','1:22.699');
INSERT INTO "qualifying" VALUES (77,21,22,11,17,11,'1:21.548','1:21.049','NULL');
INSERT INTO "qualifying" VALUES (78,21,6,3,8,12,'1:21.690','1:21.117','NULL');
INSERT INTO "qualifying" VALUES (79,21,18,11,16,13,'1:21.757','1:21.211','NULL');
INSERT INTO "qualifying" VALUES (80,21,10,7,12,14,'1:21.427','1:21.230','NULL');
INSERT INTO "qualifying" VALUES (81,21,3,3,7,15,'1:21.472','1:21.349','NULL');
INSERT INTO "qualifying" VALUES (82,21,7,5,14,16,'1:21.540','1:21.724','NULL');
INSERT INTO "qualifying" VALUES (83,21,14,9,9,17,'1:21.810','','NULL');
INSERT INTO "qualifying" VALUES (84,21,20,5,15,18,'1:22.108','','NULL');
INSERT INTO "qualifying" VALUES (85,21,21,10,21,19,'1:22.516','','NULL');
INSERT INTO "qualifying" VALUES (86,21,16,10,20,20,'1:23.224','','NULL');
INSERT INTO "qualifying" VALUES (87,21,19,8,19,21,'1:23.318','','NULL');
INSERT INTO "qualifying" VALUES (88,21,11,8,18,22,'1:23.496','','NULL');
INSERT INTO "qualifying" VALUES (89,22,13,6,2,1,'1:25.994','1:26.192','1:27.617');
INSERT INTO "qualifying" VALUES (90,22,5,1,23,2,'1:26.736','1:26.290','1:27.808');
INSERT INTO "qualifying" VALUES (91,22,1,1,22,3,'1:26.192','1:26.477','1:27.923');
INSERT INTO "qualifying" VALUES (92,22,8,6,1,4,'1:26.457','1:26.050','1:27.936');
INSERT INTO "qualifying" VALUES (93,22,9,2,4,5,'1:26.761','1:26.129','1:28.390');
INSERT INTO "qualifying" VALUES (94,22,17,9,10,6,'1:26.773','1:26.466','1:28.417');
INSERT INTO "qualifying" VALUES (95,22,4,4,5,7,'1:26.836','1:26.522','1:28.422');
INSERT INTO "qualifying" VALUES (96,22,15,7,11,8,'1:26.695','1:26.822','1:28.836');
INSERT INTO "qualifying" VALUES (97,22,2,2,3,9,'1:27.107','1:27.607','1:28.882');
INSERT INTO "qualifying" VALUES (98,22,14,9,9,10,'1:26.939','1:26.520','1:29.959');
INSERT INTO "qualifying" VALUES (99,22,3,3,7,11,'1:27.367','1:27.012','NULL');
INSERT INTO "qualifying" VALUES (100,22,22,11,17,12,'1:27.355','1:27.219','NULL');
INSERT INTO "qualifying" VALUES (101,22,18,11,16,13,'1:27.428','1:27.298','NULL');