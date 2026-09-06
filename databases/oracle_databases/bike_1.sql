CREATE TABLE "station" (
	"id"	NUMBER,
	"name"	VARCHAR2(255),
	"lat"	NUMBER,
	"long"	NUMBER,
	"dock_count"	NUMBER,
	"city"	VARCHAR2(255),
	"installation_integer"	VARCHAR2(255),
	PRIMARY KEY("id")
);
CREATE TABLE "status" (
	"station_id"	NUMBER,
	"bikes_available"	NUMBER,
	"docks_available"	NUMBER,
	"time"	VARCHAR2(255)
);
CREATE TABLE "trip" (
	"id"	NUMBER,
	"duration"	NUMBER,
	"start_integer"	VARCHAR2(255),
	"start_station_name"	VARCHAR2(255),
	"start_station_id"	NUMBER,
	"end_integer"	VARCHAR2(255),
	"end_station_name"	VARCHAR2(255),
	"end_station_id"	NUMBER,
	"bike_id"	NUMBER,
	"subscription_type"	VARCHAR2(255),
	"zip_code"	NUMBER,
	PRIMARY KEY("id")
);
CREATE TABLE "weather" (
	"NUMBER"	VARCHAR2(255),
	"max_temperature_f"	NUMBER,
	"mean_temperature_f"	NUMBER,
	"min_temperature_f"	NUMBER,
	"max_dew_point_f"	NUMBER,
	"mean_dew_point_f"	NUMBER,
	"min_dew_point_f"	NUMBER,
	"max_humidity"	NUMBER,
	"mean_humidity"	NUMBER,
	"min_humidity"	NUMBER,
	"max_sea_level_pressure_inches"	NUMBER,
	"mean_sea_level_pressure_inches"	NUMBER,
	"min_sea_level_pressure_inches"	NUMBER,
	"max_visibility_miles"	NUMBER,
	"mean_visibility_miles"	NUMBER,
	"min_visibility_miles"	NUMBER,
	"max_wind_Speed_mph"	NUMBER,
	"mean_wind_speed_mph"	NUMBER,
	"max_gust_speed_mph"	NUMBER,
	"precipitation_inches"	NUMBER,
	"cloud_cover"	NUMBER,
	"events"	VARCHAR2(255),
	"wind_dir_degrees"	NUMBER,
	"zip_code"	NUMBER
);

INSERT INTO "station" VALUES (2,'San Jose Diridon Caltrain Station',37.329732,-121.901782,27,'San Jose','8/6/2013');
INSERT INTO "station" VALUES (3,'San Jose Civic Center',37.330698,-121.888979,15,'San Jose','8/5/2013');
INSERT INTO "station" VALUES (4,'Santa Clara at Almaden',37.333988,-121.894902,11,'San Jose','8/6/2013');
INSERT INTO "station" VALUES (5,'Adobe on Almaden',37.331415,-121.8932,19,'San Jose','8/5/2013');
INSERT INTO "station" VALUES (6,'San Pedro Square',37.336721,-121.894074,15,'San Jose','8/7/2013');
INSERT INTO "station" VALUES (7,'Paseo de San Antonio',37.333798,-121.886943,15,'San Jose','8/7/2013');
INSERT INTO "station" VALUES (8,'San Salvador at 1st',37.330165,-121.885831,15,'San Jose','8/5/2013');
INSERT INTO "station" VALUES (9,'Japantown',37.348742,-121.894715,15,'San Jose','8/5/2013');
INSERT INTO "station" VALUES (10,'San Jose City Hall',37.337391,-121.886995,15,'San Jose','8/6/2013');
INSERT INTO "station" VALUES (11,'MLK Library',37.335885,-121.88566,19,'San Jose','8/6/2013');
INSERT INTO "station" VALUES (12,'SJSU 4th at San Carlos',37.332808,-121.883891,19,'San Jose','8/7/2013');
INSERT INTO "station" VALUES (13,'St James Park',37.339301,-121.889937,15,'San Jose','8/6/2013');
INSERT INTO "station" VALUES (14,'Arena Green / SAP Center',37.332692,-121.900084,19,'San Jose','8/5/2013');
INSERT INTO "station" VALUES (16,'SJSU - San Salvador at 9th',37.333955,-121.877349,15,'San Jose','8/7/2013');
INSERT INTO "station" VALUES (21,'Franklin at Maple',37.481758,-122.226904,15,'Redwood City','8/12/2013');
INSERT INTO "station" VALUES (22,'Redwood City Caltrain Station',37.486078,-122.232089,25,'Redwood City','8/15/2013');
INSERT INTO "station" VALUES (23,'San Mateo County Center',37.487616,-122.229951,15,'Redwood City','8/15/2013');
INSERT INTO "station" VALUES (24,'Redwood City Public Library',37.484219,-122.227424,15,'Redwood City','8/12/2013');
INSERT INTO "station" VALUES (25,'Stanford in Redwood City',37.48537,-122.203288,15,'Redwood City','8/12/2013');
INSERT INTO "station" VALUES (26,'Redwood City Medical Center',37.487682,-122.223492,15,'Redwood City','8/12/2013');
INSERT INTO "station" VALUES (27,'Mountain View City Hall',37.389218,-122.081896,15,'Mountain View','8/16/2013');
INSERT INTO "station" VALUES (28,'Mountain View Caltrain Station',37.394358,-122.076713,23,'Mountain View','8/15/2013');
INSERT INTO "station" VALUES (29,'San Antonio Caltrain Station',37.40694,-122.106758,23,'Mountain View','8/15/2013');
INSERT INTO "station" VALUES (30,'Evelyn Park and Ride',37.390277,-122.066553,15,'Mountain View','8/16/2013');
INSERT INTO "station" VALUES (31,'San Antonio Shopping Center',37.400443,-122.108338,15,'Mountain View','12/31/2013');
INSERT INTO "station" VALUES (32,'Castro Street and El Camino NUMBER',37.385956,-122.083678,11,'Mountain View','12/31/2013');
INSERT INTO "station" VALUES (33,'Rengstorff Avenue / California Street',37.400241,-122.099076,15,'Mountain View','8/16/2013');
INSERT INTO "station" VALUES (34,'Palo Alto Caltrain Station',37.443988,-122.164759,23,'Palo Alto','8/14/2013');
INSERT INTO "station" VALUES (35,'University and Emerson',37.444521,-122.163093,11,'Palo Alto','8/15/2013');
INSERT INTO "station" VALUES (36,'California Ave Caltrain Station',37.429082,-122.142805,15,'Palo Alto','8/14/2013');
INSERT INTO "station" VALUES (37,'Cowper at University',37.448598,-122.159504,11,'Palo Alto','8/14/2013');
INSERT INTO "station" VALUES (38,'Park at Olive',37.4256839,-122.1377775,15,'Palo Alto','8/14/2013');
INSERT INTO "station" VALUES (39,'Powell Street BART',37.783871,-122.408433,19,'San Francisco','8/25/2013');
INSERT INTO "station" VALUES (41,'Clay at Battery',37.795001,-122.39997,15,'San Francisco','8/19/2013');
INSERT INTO "station" VALUES (42,'Davis at Jackson',37.79728,-122.398436,15,'San Francisco','8/19/2013');
INSERT INTO "station" VALUES (45,'Commercial at Montgomery',37.794231,-122.402923,15,'San Francisco','8/19/2013');
INSERT INTO "station" VALUES (46,'Washington at Kearney',37.795425,-122.404767,15,'San Francisco','8/19/2013');
INSERT INTO "station" VALUES (47,'Post at Kearney',37.788975,-122.403452,19,'San Francisco','8/19/2013');
INSERT INTO "station" VALUES (48,'Embarcadero at Vallejo',37.799953,-122.398525,15,'San Francisco','8/19/2013');
INSERT INTO "station" VALUES (49,'Spear at Folsom',37.790302,-122.390637,19,'San Francisco','8/20/2013');
INSERT INTO "station" VALUES (50,'Harry Bridges Plaza (Ferry Building)',37.795392,-122.394203,23,'San Francisco','8/20/2013');
INSERT INTO "station" VALUES (51,'Embarcadero at Folsom',37.791464,-122.391034,19,'San Francisco','8/20/2013');
INSERT INTO "station" VALUES (54,'Embarcadero at Bryant',37.787152,-122.388013,15,'San Francisco','8/20/2013');
INSERT INTO "station" VALUES (55,'Temporary Transbay Terminal (Howard at Beale)',37.789756,-122.394643,23,'San Francisco','8/20/2013');
INSERT INTO "station" VALUES (56,'Beale at Market',37.792251,-122.397086,19,'San Francisco','8/20/2013');
INSERT INTO "station" VALUES (57,'5th at Howard',37.781752,-122.405127,15,'San Francisco','8/21/2013');
INSERT INTO "station" VALUES (58,'San Francisco City Hall',37.77865,-122.418235,19,'San Francisco','8/21/2013');
INSERT INTO "station" VALUES (59,'Golden Gate at Polk',37.781332,-122.418603,23,'San Francisco','8/21/2013');
INSERT INTO "station" VALUES (60,'Embarcadero at Sansome',37.80477,-122.403234,15,'San Francisco','8/21/2013');
INSERT INTO "station" VALUES (61,'2nd at Townsend',37.780526,-122.390288,27,'San Francisco','8/22/2013');
INSERT INTO "station" VALUES (62,'2nd at Folsom',37.785299,-122.396236,19,'San Francisco','8/22/2013');
INSERT INTO "station" VALUES (63,'Howard at 2nd',37.786978,-122.398108,19,'San Francisco','8/22/2013');
INSERT INTO "station" VALUES (64,'2nd at South Park',37.782259,-122.392738,15,'San Francisco','8/22/2013');
INSERT INTO "station" VALUES (65,'Townsend at 7th',37.771058,-122.402717,15,'San Francisco','8/22/2013');
INSERT INTO "station" VALUES (66,'South Van Ness at Market',37.774814,-122.418954,19,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (67,'Market at 10th',37.776619,-122.417385,27,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (68,'Yerba Buena Center of the Arts (3rd @ Howard)',37.784878,-122.401014,19,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (69,'San Francisco Caltrain 2 (330 Townsend)',37.7766,-122.39547,23,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (70,'San Francisco Caltrain (Townsend at 4th)',37.776617,-122.39526,19,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (71,'Powell at Post (Union Square)',37.788446,-122.408499,19,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (72,'Civic Center BART (7th at Market)',37.781039,-122.411748,23,'San Francisco','8/23/2013');
INSERT INTO "station" VALUES (73,'Grant Avenue at Columbus Avenue',37.798522,-122.407245,15,'San Francisco','8/21/2013');
INSERT INTO "station" VALUES (74,'Steuart at Market',37.794139,-122.394434,23,'San Francisco','8/25/2013');
INSERT INTO "station" VALUES (75,'Mechanics Plaza (Market at Battery)',37.7913,-122.399051,19,'San Francisco','8/25/2013');
INSERT INTO "station" VALUES (76,'Market at 4th',37.786305,-122.404966,19,'San Francisco','8/25/2013');
INSERT INTO "station" VALUES (77,'Market at Sansome',37.789625,-122.400811,27,'San Francisco','8/25/2013');
INSERT INTO "station" VALUES (80,'Santa Clara County Civic Center',37.352601,-121.905733,15,'San Jose','12/31/2013');
INSERT INTO "station" VALUES (82,'Broadway St at Battery St',37.798541,-122.400862,15,'San Francisco','1/22/2014');
INSERT INTO "station" VALUES (83,'Mezes Park',37.491269,-122.236234,15,'Redwood City','2/20/2014');
INSERT INTO "station" VALUES (84,'Ryland Park',37.342725,-121.895617,15,'San Jose','4/9/2014');

INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:46:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:47:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:48:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:49:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:50:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:51:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:52:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:53:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:54:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:55:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:56:01');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:57:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:58:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 12:59:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:00:01');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:01:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:02:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:03:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:04:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:05:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:06:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:07:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:08:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:09:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:10:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:11:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:12:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:13:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:14:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:15:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:16:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:17:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:18:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:19:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:20:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:21:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:22:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:23:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:24:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:25:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:26:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:27:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:28:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:29:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:30:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:31:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:32:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:33:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:34:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:35:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:36:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:37:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:38:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:39:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:40:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:41:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:42:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:43:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:44:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:45:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:46:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:47:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:48:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:49:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:50:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:51:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:52:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:53:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:54:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:55:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:56:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:57:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:58:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 13:59:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:00:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:01:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:02:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:03:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:04:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:05:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:06:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:07:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:08:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:09:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:10:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:11:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:12:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:13:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:14:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:15:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:16:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:17:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:18:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:19:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:20:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:21:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:22:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:23:03');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:24:02');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:25:01');
INSERT INTO "status" VALUES (3,12,3,'2015-06-02 14:26:02');

INSERT INTO "trip" VALUES (900504,384,'8/21/2015 17:03','Howard at 2nd',63,'8/21/2015 17:10','San Francisco Caltrain 2 (330 Townsend)',69,454,'Subscriber',94041);
INSERT INTO "trip" VALUES (900505,588,'8/21/2015 17:03','South Van Ness at Market',66,'8/21/2015 17:13','San Francisco Caltrain 2 (330 Townsend)',69,574,'Subscriber',95119);
INSERT INTO "trip" VALUES (900506,196,'8/21/2015 17:04','Market at Sansome',77,'8/21/2015 17:07','Harry Bridges Plaza (Ferry Building)',50,636,'Subscriber',94925);
INSERT INTO "trip" VALUES (900507,823,'8/21/2015 17:04','Washington at Kearny',46,'8/21/2015 17:18','2nd at Townsend',61,187,'Subscriber',94103);
INSERT INTO "trip" VALUES (900508,1059,'8/21/2015 17:04','Beale at Market',56,'8/21/2015 17:22','San Francisco Caltrain (Townsend at 4th)',70,363,'Customer',94107);
INSERT INTO "trip" VALUES (900509,362,'8/21/2015 17:05','Clay at Battery',41,'8/21/2015 17:11','Howard at 2nd',63,16,'Subscriber',94107);
INSERT INTO "trip" VALUES (900511,528,'8/21/2015 17:05','Embarcadero at Vallejo',48,'8/21/2015 17:14','Temporary Transbay Terminal (Howard at Beale)',55,67,'Subscriber',94608);
INSERT INTO "trip" VALUES (900514,984,'8/21/2015 17:06','Davis at Jackson',42,'8/21/2015 17:22','San Francisco Caltrain (Townsend at 4th)',70,427,'Subscriber',94087);
INSERT INTO "trip" VALUES (900515,982,'8/21/2015 17:06','Davis at Jackson',42,'8/21/2015 17:22','San Francisco Caltrain 2 (330 Townsend)',69,603,'Subscriber',94107);
INSERT INTO "trip" VALUES (900518,422,'8/21/2015 17:07','Howard at 2nd',63,'8/21/2015 17:14','San Francisco Caltrain 2 (330 Townsend)',69,503,'Subscriber',94010);
INSERT INTO "trip" VALUES (900519,837,'8/21/2015 17:07','2nd at Townsend',61,'8/21/2015 17:21','Market at Sansome',77,351,'Subscriber',94609);
INSERT INTO "trip" VALUES (900520,710,'8/21/2015 17:07','Powell Street BART',39,'8/21/2015 17:19','Townsend at 7th',65,507,'Subscriber',94107);
INSERT INTO "trip" VALUES (900521,209,'8/21/2015 17:07','Temporary Transbay Terminal (Howard at Beale)',55,'8/21/2015 17:11','Harry Bridges Plaza (Ferry Building)',50,415,'Subscriber',94901);
INSERT INTO "trip" VALUES (900522,1155,'8/21/2015 17:07','Clay at Battery',41,'8/21/2015 17:26','San Francisco Caltrain 2 (330 Townsend)',69,29,'Subscriber',94061);
INSERT INTO "trip" VALUES (900523,841,'8/21/2015 17:08','Park at Olive',38,'8/21/2015 17:22','Palo Alto Caltrain Station',34,110,'Subscriber',94002);
INSERT INTO "trip" VALUES (900524,693,'8/21/2015 17:08','Market at Sansome',77,'8/21/2015 17:20','Market at 10th',67,343,'Subscriber',94117);
INSERT INTO "trip" VALUES (900527,614,'8/21/2015 17:08','2nd at South Park',64,'8/21/2015 17:19','Civic Center BART (7th at Market)',72,374,'Subscriber',94122);
INSERT INTO "trip" VALUES (900528,400,'8/21/2015 17:09','Embarcadero at Vallejo',48,'8/21/2015 17:15','Embarcadero at Folsom',51,520,'Subscriber',94547);
INSERT INTO "trip" VALUES (900529,787,'8/21/2015 17:08','Market at Sansome',77,'8/21/2015 17:22','Grant Avenue at Columbus Avenue',73,531,'Subscriber',94133);
INSERT INTO "trip" VALUES (900530,278,'8/21/2015 17:09','Market at Sansome',77,'8/21/2015 17:13','Market at 4th',76,521,'Subscriber',94107);
INSERT INTO "trip" VALUES (900531,804,'8/21/2015 17:09','Harry Bridges Plaza (Ferry Building)',50,'8/21/2015 17:22','5th at Howard',57,636,'Subscriber',94107);
INSERT INTO "trip" VALUES (900534,915,'8/21/2015 17:10','Steuart at Market',74,'8/21/2015 17:25','South Van Ness at Market',66,512,'Subscriber',94114);
INSERT INTO "trip" VALUES (900536,1131,'8/21/2015 17:10','Embarcadero at Sansome',60,'8/21/2015 17:29','San Francisco Caltrain 2 (330 Townsend)',69,275,'Subscriber',95111);
INSERT INTO "trip" VALUES (900537,535,'8/21/2015 17:10','Powell Street BART',39,'8/21/2015 17:19','Steuart at Market',74,137,'Subscriber',94941);
INSERT INTO "trip" VALUES (900538,419,'8/21/2015 17:10','5th at Howard',57,'8/21/2015 17:17','Temporary Transbay Terminal (Howard at Beale)',55,451,'Subscriber',94170);
INSERT INTO "trip" VALUES (900539,336,'8/21/2015 17:10','2nd at Townsend',61,'8/21/2015 17:16','Harry Bridges Plaza (Ferry Building)',50,259,'Subscriber',94901);
INSERT INTO "trip" VALUES (900540,673,'8/21/2015 17:11','Spear at Folsom',49,'8/21/2015 17:22','Townsend at 7th',65,537,'Subscriber',94105);
INSERT INTO "trip" VALUES (900541,693,'8/21/2015 17:11','South Van Ness at Market',66,'8/21/2015 17:23','San Francisco Caltrain 2 (330 Townsend)',69,563,'Subscriber',95118);
INSERT INTO "trip" VALUES (900542,404,'8/21/2015 17:11','Embarcadero at Sansome',60,'8/21/2015 17:18','Steuart at Market',74,425,'Subscriber',94102);
INSERT INTO "trip" VALUES (900543,785,'8/21/2015 17:11','San Francisco Caltrain (Townsend at 4th)',70,'8/21/2015 17:24','Powell at Post (Union Square)',71,266,'Subscriber',94070);
INSERT INTO "trip" VALUES (900544,251,'8/21/2015 17:12','Market at Sansome',77,'8/21/2015 17:16','Harry Bridges Plaza (Ferry Building)',50,538,'Subscriber',94925);
INSERT INTO "trip" VALUES (900545,680,'8/21/2015 17:12','Temporary Transbay Terminal (Howard at Beale)',55,'8/21/2015 17:23','San Francisco Caltrain 2 (330 Townsend)',69,285,'Subscriber',95110);
INSERT INTO "trip" VALUES (900546,222,'8/21/2015 17:12','2nd at South Park',64,'8/21/2015 17:16','San Francisco Caltrain 2 (330 Townsend)',69,434,'Subscriber',95014);
INSERT INTO "trip" VALUES (900547,319,'8/21/2015 17:12','Yerba Buena Center of the Arts (3rd @ Howard)',68,'8/21/2015 17:17','San Francisco Caltrain 2 (330 Townsend)',69,360,'Subscriber',94401);
INSERT INTO "trip" VALUES (900548,461,'8/21/2015 17:12','Embarcadero at Bryant',54,'8/21/2015 17:20','San Francisco Caltrain 2 (330 Townsend)',69,528,'Subscriber',94005);
INSERT INTO "trip" VALUES (900549,262,'8/21/2015 17:12','Market at 10th',67,'8/21/2015 17:17','Powell Street BART',39,193,'Subscriber',94103);
INSERT INTO "trip" VALUES (900550,803,'8/21/2015 17:12','Embarcadero at Folsom',51,'8/21/2015 17:26','2nd at Townsend',61,535,'Customer',94549);
INSERT INTO "trip" VALUES (900551,511,'8/21/2015 17:13','Yerba Buena Center of the Arts (3rd @ Howard)',68,'8/21/2015 17:22','San Francisco Caltrain (Townsend at 4th)',70,593,'Subscriber',95014);
INSERT INTO "trip" VALUES (900552,839,'8/21/2015 17:13','San Francisco Caltrain (Townsend at 4th)',70,'8/21/2015 17:27','Steuart at Market',74,448,'Subscriber',94609);
INSERT INTO "trip" VALUES (900553,705,'8/21/2015 17:13','Spear at Folsom',49,'8/21/2015 17:25','San Francisco Caltrain 2 (330 Townsend)',69,416,'Subscriber',94404);
INSERT INTO "trip" VALUES (900554,646,'8/21/2015 17:13','San Francisco Caltrain (Townsend at 4th)',70,'8/21/2015 17:24','Market at Sansome',77,687,'Subscriber',94549);
INSERT INTO "trip" VALUES (900555,810,'8/21/2015 17:13','Townsend at 7th',65,'8/21/2015 17:27','Harry Bridges Plaza (Ferry Building)',50,552,'Subscriber',94904);
INSERT INTO "trip" VALUES (900556,445,'8/21/2015 17:10','Market at 4th',76,'8/21/2015 17:18','San Francisco Caltrain (Townsend at 4th)',70,449,'Subscriber',94403);
INSERT INTO "trip" VALUES (900557,243,'8/21/2015 17:15','Mountain View City Hall',27,'8/21/2015 17:19','Mountain View Caltrain Station',28,90,'Subscriber',94107);
INSERT INTO "trip" VALUES (900558,389,'8/21/2015 17:16','5th at Howard',57,'8/21/2015 17:22','San Francisco Caltrain 2 (330 Townsend)',69,522,'Subscriber',94402);
INSERT INTO "trip" VALUES (900560,278,'8/21/2015 17:16','Beale at Market',56,'8/21/2015 17:21','Commercial at Montgomery',45,370,'Subscriber',94133);
INSERT INTO "trip" VALUES (900561,261,'8/21/2015 17:17','Mountain View City Hall',27,'8/21/2015 17:21','Mountain View Caltrain Station',28,94,'Subscriber',94040);
INSERT INTO "trip" VALUES (900562,647,'8/21/2015 17:17','Commercial at Montgomery',45,'8/21/2015 17:27','San Francisco Caltrain 2 (330 Townsend)',69,386,'Subscriber',94087);
INSERT INTO "trip" VALUES (900563,811,'8/21/2015 17:17','Market at Sansome',77,'8/21/2015 17:30','Market at 10th',67,260,'Subscriber',94110);
INSERT INTO "trip" VALUES (900564,234,'8/21/2015 17:17','Embarcadero at Vallejo',48,'8/21/2015 17:21','Steuart at Market',74,418,'Subscriber',94102);
INSERT INTO "trip" VALUES (900565,808,'8/21/2015 17:17','Embarcadero at Vallejo',48,'8/21/2015 17:30','San Francisco Caltrain 2 (330 Townsend)',69,359,'Subscriber',94103);
INSERT INTO "trip" VALUES (900566,685,'8/21/2015 17:17','San Francisco Caltrain 2 (330 Townsend)',69,'8/21/2015 17:29','Harry Bridges Plaza (Ferry Building)',50,405,'Subscriber',94965);
INSERT INTO "trip" VALUES (900567,607,'8/21/2015 17:17','2nd at Townsend',61,'8/21/2015 17:27','Davis at Jackson',42,598,'Subscriber',94111);
INSERT INTO "trip" VALUES (900568,679,'8/21/2015 17:17','Market at 10th',67,'8/21/2015 17:28','San Francisco Caltrain 2 (330 Townsend)',69,327,'Subscriber',94401);
INSERT INTO "trip" VALUES (900569,253,'8/21/2015 17:18','Mountain View Caltrain Station',28,'8/21/2015 17:23','Mountain View Caltrain Station',28,233,'Subscriber',94109);
INSERT INTO "trip" VALUES (900570,464,'8/21/2015 17:19','San Pedro Square',6,'8/21/2015 17:26','San Jose Diridon Caltrain Station',2,57,'Subscriber',95377);
INSERT INTO "trip" VALUES (900571,554,'8/21/2015 17:19','Golden Gate at Polk',59,'8/21/2015 17:28','Temporary Transbay Terminal (Howard at Beale)',55,672,'Subscriber',94610);
INSERT INTO "trip" VALUES (900572,509,'8/21/2015 17:19','2nd at Townsend',61,'8/21/2015 17:28','Market at Sansome',77,187,'Subscriber',94107);
INSERT INTO "trip" VALUES (900573,508,'8/21/2015 17:20','Townsend at 7th',65,'8/21/2015 17:28','2nd at Townsend',61,507,'Subscriber',94107);
INSERT INTO "trip" VALUES (900574,273,'8/21/2015 17:20','2nd at South Park',64,'8/21/2015 17:24','Howard at 2nd',63,441,'Subscriber',94108);
INSERT INTO "trip" VALUES (900576,201,'8/21/2015 17:20','Townsend at 7th',65,'8/21/2015 17:23','San Francisco Caltrain 2 (330 Townsend)',69,408,'Customer',94134);
INSERT INTO "trip" VALUES (900577,874,'8/21/2015 17:20','Beale at Market',56,'8/21/2015 17:35','Golden Gate at Polk',59,111,'Subscriber',94109);
INSERT INTO "trip" VALUES (900578,438,'8/21/2015 17:20','Market at 4th',76,'8/21/2015 17:28','San Francisco Caltrain 2 (330 Townsend)',69,625,'Subscriber',94107);
INSERT INTO "trip" VALUES (900579,447,'8/21/2015 17:21','Embarcadero at Folsom',51,'8/21/2015 17:28','San Francisco Caltrain 2 (330 Townsend)',69,628,'Subscriber',94303);
INSERT INTO "trip" VALUES (900580,406,'8/21/2015 17:21','Market at Sansome',77,'8/21/2015 17:28','2nd at South Park',64,351,'Subscriber',94121);
INSERT INTO "trip" VALUES (900581,614,'8/21/2015 17:21','2nd at South Park',64,'8/21/2015 17:31','Powell Street BART',39,392,'Subscriber',94612);
INSERT INTO "trip" VALUES (900583,767,'8/21/2015 17:22','San Francisco Caltrain (Townsend at 4th)',70,'8/21/2015 17:35','Spear at Folsom',49,449,'Subscriber',94061);
INSERT INTO "trip" VALUES (900584,341,'8/21/2015 17:22','2nd at South Park',64,'8/21/2015 17:28','Market at Sansome',77,361,'Subscriber',94610);
INSERT INTO "trip" VALUES (900585,222,'8/21/2015 17:19','Embarcadero at Vallejo',48,'8/21/2015 17:23','Steuart at Market',74,473,'Subscriber',94597);
INSERT INTO "trip" VALUES (900586,422,'8/21/2015 17:19','Embarcadero at Vallejo',48,'8/21/2015 17:26','Temporary Transbay Terminal (Howard at Beale)',55,279,'Subscriber',94611);
INSERT INTO "trip" VALUES (900587,71,'8/21/2015 17:23','2nd at South Park',64,'8/21/2015 17:24','2nd at South Park',64,282,'Subscriber',94901);
INSERT INTO "trip" VALUES (900588,834,'8/21/2015 17:23','Steuart at Market',74,'8/21/2015 17:37','San Francisco Caltrain 2 (330 Townsend)',69,575,'Subscriber',94404);
INSERT INTO "trip" VALUES (900589,279,'8/21/2015 17:22','Steuart at Market',74,'8/21/2015 17:26','Embarcadero at Bryant',54,590,'Subscriber',94105);
INSERT INTO "trip" VALUES (900590,265,'8/21/2015 17:24','Embarcadero at Vallejo',48,'8/21/2015 17:28','Steuart at Market',74,278,'Subscriber',94556);
INSERT INTO "trip" VALUES (900591,69,'8/21/2015 17:24','2nd at South Park',64,'8/21/2015 17:25','2nd at Townsend',61,282,'Subscriber',94107);
INSERT INTO "trip" VALUES (900592,479,'8/21/2015 17:24','Embarcadero at Folsom',51,'8/21/2015 17:32','Embarcadero at Sansome',60,422,'Subscriber',94133);
INSERT INTO "trip" VALUES (900594,371,'8/21/2015 17:26','Santa Clara at Almaden',4,'8/21/2015 17:32','San Jose Diridon Caltrain Station',2,20,'Subscriber',94306);
INSERT INTO "trip" VALUES (900598,768,'8/21/2015 17:27','Davis at Jackson',42,'8/21/2015 17:40','San Francisco Caltrain 2 (330 Townsend)',69,546,'Subscriber',94025);
INSERT INTO "trip" VALUES (900601,557,'8/21/2015 17:28','Steuart at Market',74,'8/21/2015 17:37','San Francisco Caltrain 2 (330 Townsend)',69,425,'Subscriber',94061);
INSERT INTO "trip" VALUES (900604,394,'8/21/2015 17:29','Civic Center BART (7th at Market)',72,'8/21/2015 17:35','Market at 4th',76,315,'Subscriber',94110);
INSERT INTO "trip" VALUES (900607,335,'8/21/2015 17:30','Embarcadero at Sansome',60,'8/21/2015 17:35','Harry Bridges Plaza (Ferry Building)',50,470,'Subscriber',94602);
INSERT INTO "trip" VALUES (900610,648,'8/21/2015 17:30','Steuart at Market',74,'8/21/2015 17:41','San Francisco Caltrain 2 (330 Townsend)',69,473,'Subscriber',94024);
INSERT INTO "trip" VALUES (900613,446,'8/21/2015 17:31','2nd at Folsom',62,'8/21/2015 17:38','Harry Bridges Plaza (Ferry Building)',50,289,'Subscriber',94949);
INSERT INTO "trip" VALUES (900616,202,'8/21/2015 17:32','Townsend at 7th',65,'8/21/2015 17:35','San Francisco Caltrain 2 (330 Townsend)',69,537,'Subscriber',94127);
INSERT INTO "trip" VALUES (900617,605,'8/21/2015 17:32','Civic Center BART (7th at Market)',72,'8/21/2015 17:42','Townsend at 7th',65,659,'Subscriber',94112);
INSERT INTO "trip" VALUES (900618,627,'8/21/2015 17:32','San Francisco City Hall',58,'8/21/2015 17:43','5th at Howard',57,292,'Subscriber',94103);
INSERT INTO "trip" VALUES (900619,557,'8/21/2015 17:33','Yerba Buena Center of the Arts (3rd @ Howard)',68,'8/21/2015 17:42','San Francisco Caltrain (Townsend at 4th)',70,602,'Subscriber',94402);
INSERT INTO "trip" VALUES (900620,622,'8/21/2015 17:33','San Francisco Caltrain 2 (330 Townsend)',69,'8/21/2015 17:44','Market at 10th',67,581,'Subscriber',94102);
INSERT INTO "trip" VALUES (900621,636,'8/21/2015 17:33','Embarcadero at Sansome',60,'8/21/2015 17:44','Post at Kearny',47,422,'Subscriber',94109);
INSERT INTO "trip" VALUES (900622,777,'8/21/2015 17:33','Temporary Transbay Terminal (Howard at Beale)',55,'8/21/2015 17:46','San Francisco Caltrain (Townsend at 4th)',70,573,'Subscriber',94030);
INSERT INTO "trip" VALUES (900623,453,'8/21/2015 17:34','Howard at 2nd',63,'8/21/2015 17:41','San Francisco Caltrain 2 (330 Townsend)',69,437,'Subscriber',94061);
INSERT INTO "trip" VALUES (900624,365,'8/21/2015 17:34','2nd at South Park',64,'8/21/2015 17:40','Market at Sansome',77,351,'Subscriber',94607);
INSERT INTO "trip" VALUES (900625,2146,'8/21/2015 17:34','Golden Gate at Polk',59,'8/21/2015 18:10','Davis at Jackson',42,417,'Subscriber',94530);
INSERT INTO "trip" VALUES (900626,348,'8/21/2015 17:35','Yerba Buena Center of the Arts (3rd @ Howard)',68,'8/21/2015 17:40','San Francisco Caltrain (Townsend at 4th)',70,578,'Subscriber',94087);
INSERT INTO "trip" VALUES (900629,530,'8/21/2015 17:36','2nd at Townsend',61,'8/21/2015 17:45','Townsend at 7th',65,535,'Subscriber',94103);
INSERT INTO "trip" VALUES (900631,712,'8/21/2015 17:33','Redwood City Medical Center',26,'8/21/2015 17:45','San Mateo County Center',23,299,'Subscriber',94040);
INSERT INTO "trip" VALUES (900632,410,'8/21/2015 17:37','Market at 4th',76,'8/21/2015 17:43','Temporary Transbay Terminal (Howard at Beale)',55,309,'Subscriber',94501);
INSERT INTO "trip" VALUES (900635,971,'8/21/2015 17:37','Spear at Folsom',49,'8/21/2015 17:53','Market at 4th',76,449,'Subscriber',94117);
INSERT INTO "trip" VALUES (900636,892,'8/21/2015 17:37','Embarcadero at Folsom',51,'8/21/2015 17:52','Civic Center BART (7th at Market)',72,494,'Subscriber',94080);
INSERT INTO "trip" VALUES (900639,427,'8/21/2015 17:38','Embarcadero at Folsom',51,'8/21/2015 17:45','2nd at Townsend',61,520,'Subscriber',94107);

INSERT INTO "weather" VALUES ('8/29/2013',74,68,61,61,58,56,93,75,57,30.07,30.02,29.97,10,10,10,23,11,28,0,4,'',286,94107);
INSERT INTO "weather" VALUES ('8/30/2013',78,69,60,61,58,56,90,70,50,30.05,30,29.93,10,10,7,29,13,35,0,2,'',291,94107);
INSERT INTO "weather" VALUES ('8/31/2013',71,64,57,57,56,54,93,75,57,30,29.96,29.92,10,10,10,26,15,31,0,4,'',284,94107);
INSERT INTO "weather" VALUES ('9/1/2013',74,66,58,60,56,53,87,68,49,29.96,29.93,29.91,10,10,10,25,13,29,0,4,'',284,94107);
INSERT INTO "weather" VALUES ('9/2/2013',75,69,62,61,60,58,93,77,61,29.97,29.94,29.9,10,10,6,23,12,30,0,6,'',277,94107);
INSERT INTO "weather" VALUES ('9/3/2013',73,67,60,59,56,51,84,65,46,30.02,29.98,29.95,10,10,10,24,15,31,0,2,'',276,94107);
INSERT INTO "weather" VALUES ('9/4/2013',74,68,61,59,57,56,90,72,53,30.05,30.01,29.97,10,10,10,29,19,35,0,4,'',269,94107);
INSERT INTO "weather" VALUES ('9/5/2013',72,66,60,57,56,54,90,74,57,30.04,30,29.97,10,10,10,31,21,37,0,3,'',270,94107);
INSERT INTO "weather" VALUES ('9/6/2013',85,71,56,57,51,45,86,58,29,30,29.92,29.83,10,10,10,24,8,28,0,0,'',287,94107);
INSERT INTO "weather" VALUES ('9/7/2013',88,73,58,64,54,46,86,59,31,29.88,29.85,29.81,10,10,10,21,8,25,0,1,'',305,94107);
INSERT INTO "weather" VALUES ('9/8/2013',74,65,56,58,54,52,86,70,53,29.88,29.83,29.76,10,10,10,26,11,31,0,2,'',299,94107);
INSERT INTO "weather" VALUES ('9/9/2013',76,66,55,58,55,52,90,70,50,29.82,29.77,29.72,10,10,10,26,11,30,0,1,'',303,94107);
INSERT INTO "weather" VALUES ('9/10/2013',74,66,57,59,56,54,93,73,53,29.91,29.82,29.76,10,10,10,17,8,21,0,1,'',230,94107);
INSERT INTO "weather" VALUES ('9/11/2013',74,68,62,57,55,54,78,68,57,30,29.97,29.91,10,10,10,18,9,23,0,5,'',219,94107);
INSERT INTO "weather" VALUES ('9/12/2013',71,65,59,58,57,55,84,73,61,29.99,29.95,29.91,10,10,9,25,11,30,0,7,'Fog',268,94107);
INSERT INTO "weather" VALUES ('9/13/2013',66,62,57,55,54,54,93,80,67,29.92,29.87,29.8,10,10,7,30,15,37,0,6,'',271,94107);
INSERT INTO "weather" VALUES ('9/14/2013',66,62,57,55,54,53,87,77,67,29.86,29.81,29.77,10,10,9,25,16,33,0,7,'',265,94107);
INSERT INTO "weather" VALUES ('9/15/2013',73,66,58,59,55,52,90,72,53,29.88,29.85,29.81,10,10,6,23,13,26,0,5,'',276,94107);
INSERT INTO "weather" VALUES ('9/16/2013',71,65,59,58,55,53,90,74,57,29.91,29.87,29.81,10,10,6,31,16,39,0,3,'',274,94107);
INSERT INTO "weather" VALUES ('9/17/2013',68,63,57,55,53,50,86,72,58,29.91,29.87,29.84,10,10,10,39,22,51,0,3,'',270,94107);
INSERT INTO "weather" VALUES ('9/18/2013',78,66,54,55,49,47,78,60,41,29.92,29.88,29.85,10,10,10,25,10,30,0,1,'',278,94107);
INSERT INTO "weather" VALUES ('9/19/2013',80,67,54,56,50,46,77,58,38,29.87,29.82,29.76,10,10,10,26,10,33,0,0,'',297,94107);
INSERT INTO "weather" VALUES ('9/20/2013',73,65,56,59,56,50,87,70,53,29.88,29.84,29.79,10,10,9,17,10,23,0,6,'',248,94107);
INSERT INTO "weather" VALUES ('9/22/2013',70,63,55,55,53,49,93,70,47,30.02,29.97,29.92,10,10,10,29,10,35,0,1,'',292,94107);
INSERT INTO "weather" VALUES ('9/23/2013',78,68,57,58,54,50,78,64,50,30.03,29.99,29.95,10,10,10,24,9,30,0,0,'',294,94107);
INSERT INTO "weather" VALUES ('9/24/2013',71,65,58,54,52,50,78,66,53,30.01,29.97,29.93,10,10,10,36,19,43,0,1,'',277,94107);
INSERT INTO "weather" VALUES ('9/25/2013',67,62,56,51,47,45,83,64,45,29.95,29.91,29.84,10,10,10,35,20,45,0,1,'',281,94107);
INSERT INTO "weather" VALUES ('9/26/2013',71,62,53,46,43,38,72,53,33,29.99,29.92,29.85,10,10,10,24,11,29,0,0,'',281,94107);
INSERT INTO "weather" VALUES ('9/27/2013',78,66,54,47,41,34,67,46,25,30.11,30.06,30,10,10,10,23,7,28,0,0,'',279,94107);
INSERT INTO "weather" VALUES ('9/28/2013',78,66,53,55,48,38,84,60,35,30.1,30.06,30.02,10,10,10,28,9,32,0,1,'',296,94107);
INSERT INTO "weather" VALUES ('9/29/2013',75,66,57,59,56,53,87,70,53,30.11,30.09,30.06,10,10,10,16,7,21,0,3,'',253,94107);
INSERT INTO "weather" VALUES ('10/1/2013',69,63,56,50,48,46,77,61,45,30.03,29.98,29.94,10,10,10,22,13,26,0,3,'',273,94107);
INSERT INTO "weather" VALUES ('10/2/2013',69,62,54,49,46,44,77,61,45,30.02,29.98,29.94,10,10,10,29,14,35,0,2,'',280,94107);
INSERT INTO "weather" VALUES ('10/3/2013',70,62,54,44,41,35,66,47,28,30.09,30.02,29.96,10,10,10,25,13,30,0,0,'',294,94107);
INSERT INTO "weather" VALUES ('10/4/2013',76,69,61,51,42,28,53,38,22,30.1,30.05,29.98,10,10,10,22,9,25,0,0,'',13,94107);
INSERT INTO "weather" VALUES ('10/5/2013',80,69,57,52,36,24,56,36,15,30.2,30.14,30.1,10,10,10,12,5,13,0,0,'',122,94107);
INSERT INTO "weather" VALUES ('10/6/2013',83,70,56,52,44,27,66,40,13,30.13,30.07,30,10,10,10,14,5,15,0.01,4,'',345,94107);
INSERT INTO "weather" VALUES ('10/7/2013',80,68,56,49,41,31,72,46,19,30,29.95,29.89,10,10,10,28,9,31,0,3,'',295,94107);
INSERT INTO "weather" VALUES ('10/8/2013',72,62,52,50,47,44,77,59,41,29.92,29.84,29.74,10,10,10,20,10,24,0,2,'',278,94107);
INSERT INTO "weather" VALUES ('10/9/2013',68,60,52,48,45,39,83,60,37,29.77,29.69,29.64,10,10,10,17,8,21,0,2,'',286,94107);
INSERT INTO "weather" VALUES ('10/10/2013',70,62,53,52,47,43,77,61,45,30.02,29.91,29.77,10,10,10,13,5,15,0,1,'',302,94107);
INSERT INTO "weather" VALUES ('10/11/2013',63,57,51,49,47,45,83,70,56,30.09,30.04,30,10,10,10,25,9,30,0,4,'',275,94107);
INSERT INTO "weather" VALUES ('10/12/2013',64,56,47,50,46,42,89,71,53,30.02,29.98,29.91,10,8,0,32,13,40,0,3,'Fog',252,94107);
INSERT INTO "weather" VALUES ('10/13/2013',73,62,51,51,47,40,89,60,31,30.07,30.01,29.94,10,10,10,22,7,26,0,1,'',286,94107);
INSERT INTO "weather" VALUES ('10/15/2013',80,67,53,50,37,31,61,40,18,30.05,30.01,29.96,10,10,10,21,5,22,0,0,'',294,94107);
INSERT INTO "weather" VALUES ('10/16/2013',80,67,53,54,42,32,63,41,19,30.09,30.05,30,10,10,10,13,4,14,0,1,'',305,94107);
INSERT INTO "weather" VALUES ('10/17/2013',81,68,54,53,45,35,72,56,39,30.09,30.03,29.97,10,10,10,20,7,24,0,0,'',306,94107);
INSERT INTO "weather" VALUES ('10/18/2013',68,60,51,52,48,46,83,66,48,30.06,30.02,29.99,10,10,10,23,10,25,0,1,'',294,94107);
INSERT INTO "weather" VALUES ('10/19/2013',74,62,49,52,48,45,86,65,44,30.09,30.04,30,10,10,10,21,9,23,0,0,'',301,94107);
INSERT INTO "weather" VALUES ('10/20/2013',64,57,49,52,47,45,93,77,60,30.03,29.99,29.92,10,8,0,22,11,26,0,2,'Fog',290,94107);
INSERT INTO "weather" VALUES ('10/21/2013',61,55,48,50,47,45,93,80,67,30.03,29.98,29.93,10,10,7,21,9,25,0,3,'',284,94107);
INSERT INTO "weather" VALUES ('10/22/2013',64,56,47,51,48,46,100,82,64,30.03,29.99,29.93,10,5,0,21,10,25,0,5,'Fog',281,94107);
INSERT INTO "weather" VALUES ('10/24/2013',60,57,53,48,47,45,83,73,62,30.12,30.05,29.99,10,10,8,15,9,20,0,6,'',269,94107);
INSERT INTO "weather" VALUES ('10/25/2013',67,59,50,50,47,45,86,69,52,30.18,30.13,30.09,10,10,10,21,9,24,0,4,'',263,94107);
INSERT INTO "weather" VALUES ('10/26/2013',70,60,49,53,48,43,89,67,44,30.15,30.09,30.02,10,10,10,22,9,25,0,1,'Fog',292,94107);
INSERT INTO "weather" VALUES ('10/28/2013',61,57,52,48,46,44,83,69,55,29.86,29.75,29.69,10,10,10,36,15,43,0,5,'',263,94107);
INSERT INTO "weather" VALUES ('10/29/2013',63,58,52,48,45,42,83,66,48,30.06,29.97,29.87,10,10,10,17,7,21,0,4,'',256,94107);
INSERT INTO "weather" VALUES ('10/30/2013',65,57,48,50,45,42,83,66,48,30.16,30.11,30.07,10,10,10,18,7,22,0,2,'',286,94107);
INSERT INTO "weather" VALUES ('11/1/2013',74,63,51,53,45,41,77,57,37,30.14,30.08,30.01,10,10,10,15,4,18,0,0,'',315,94107);
INSERT INTO "weather" VALUES ('11/2/2013',63,57,50,51,47,41,89,73,56,30.03,29.99,29.93,10,9,2,28,13,33,0,3,'',284,94107);
INSERT INTO "weather" VALUES ('11/3/2013',63,55,47,45,41,34,77,56,34,30.06,29.99,29.94,10,10,10,22,9,24,0,4,'',277,94107);
INSERT INTO "weather" VALUES ('11/4/2013',67,56,44,43,39,32,80,56,31,30.07,30,29.94,10,10,10,23,9,28,0,0,'',286,94107);
INSERT INTO "weather" VALUES ('11/5/2013',71,61,50,45,38,29,66,44,22,30.22,30.16,30.08,10,10,10,15,4,17,0,1,'',279,94107);
INSERT INTO "weather" VALUES ('11/6/2013',70,61,51,49,42,36,72,52,31,30.26,30.21,30.16,10,10,9,5,0,6,0,5,'',68,94107);
INSERT INTO "weather" VALUES ('11/7/2013',71,64,56,51,46,40,80,61,42,30.18,30.13,30.09,10,10,9,22,8,26,0,4,'',284,94107);
INSERT INTO "weather" VALUES ('11/8/2013',70,60,50,53,48,40,100,72,43,30.1,30.05,29.98,10,7,0,24,8,26,0,2,'Fog',269,94107);
INSERT INTO "weather" VALUES ('11/9/2013',66,57,48,53,47,40,80,64,48,30.05,30.01,29.97,10,10,9,12,3,14,0,1,'',334,94107);
INSERT INTO "weather" VALUES ('11/10/2013',64,58,51,51,48,45,83,72,60,30.13,30.09,30.04,10,10,9,13,5,16,0,3,'',269,94107);
INSERT INTO "weather" VALUES ('11/11/2013',62,58,54,51,49,46,83,72,60,30.17,30.13,30.09,10,9,6,12,5,15,0,7,'',76,94107);
INSERT INTO "weather" VALUES ('11/13/2013',68,60,52,55,51,47,93,77,60,30.25,30.18,30.12,10,10,9,23,8,26,0,3,'Fog',303,94107);
INSERT INTO "weather" VALUES ('11/14/2013',61,56,51,52,49,45,96,84,71,30.13,30.03,29.9,10,10,8,29,13,37,0,5,'',266,94107);
INSERT INTO "weather" VALUES ('11/15/2013',65,58,50,46,44,41,83,66,48,29.89,29.82,29.76,10,10,10,35,12,40,0,1,'',268,94107);
INSERT INTO "weather" VALUES ('11/16/2013',62,56,49,50,46,42,83,67,51,29.94,29.86,29.79,10,10,10,26,14,35,0,2,'',273,94107);
INSERT INTO "weather" VALUES ('11/17/2013',63,56,49,49,45,42,89,69,48,30.1,30.03,29.94,10,10,10,13,6,16,0,4,'',245,94107);
INSERT INTO "weather" VALUES ('11/18/2013',60,53,46,46,44,40,82,69,55,30.16,30.12,30.1,10,10,10,15,5,18,0,5,'',199,94107);
INSERT INTO "weather" VALUES ('11/19/2013',61,58,54,55,50,45,93,80,66,30.1,30.03,29.95,10,9,6,14,7,16,0.28,7,'Rain',131,94107);
INSERT INTO "weather" VALUES ('11/20/2013',59,55,51,56,53,47,93,90,86,29.94,29.9,29.85,10,9,4,22,7,24,0.63,7,'Rain',239,94107);
INSERT INTO "weather" VALUES ('11/22/2013',69,63,57,39,32,25,40,30,19,30.03,29.97,29.91,10,10,10,26,14,32,0,1,'',47,94107);
INSERT INTO "weather" VALUES ('11/23/2013',65,58,50,45,38,31,71,50,28,30.11,30.04,29.97,10,10,10,22,5,32,0,0,'',79,94107);
INSERT INTO "weather" VALUES ('11/24/2013',60,53,45,49,43,39,86,70,53,30.26,30.19,30.12,10,10,10,9,3,10,0,0,'',319,94107);
INSERT INTO "weather" VALUES ('11/25/2013',61,53,44,46,43,38,86,70,53,30.33,30.28,30.25,10,10,9,7,2,10,0,1,'',180,94107);
INSERT INTO "weather" VALUES ('11/26/2013',62,55,47,47,44,39,86,65,43,30.27,30.16,30.04,10,9,6,7,2,8,0,5,'',100,94107);
INSERT INTO "weather" VALUES ('11/27/2013',62,55,48,49,45,41,86,69,52,30.03,29.92,29.85,10,9,7,7,1,7,0,5,'',137,94107);
INSERT INTO "weather" VALUES ('11/28/2013',66,58,49,51,44,37,83,64,44,30.08,29.96,29.88,10,9,7,16,4,18,0,3,'',280,94107);
INSERT INTO "weather" VALUES ('11/29/2013',62,54,46,51,45,38,77,70,63,30.22,30.15,30.09,10,10,9,24,3,28,0,0,'Fog',316,94107);
INSERT INTO "weather" VALUES ('11/30/2013',63,54,45,51,47,41,93,79,65,30.28,30.25,30.19,10,6,0,15,4,20,0,3,'Fog',303,94107);
INSERT INTO "weather" VALUES ('12/1/2013',67,57,46,50,46,41,86,66,46,30.35,30.27,30.22,10,10,9,14,4,16,0,1,'',308,94107);
INSERT INTO "weather" VALUES ('12/3/2013',56,51,46,54,38,25,93,69,45,29.98,29.92,29.87,10,10,4,24,14,31,0,4,'',285,94107);
INSERT INTO "weather" VALUES ('12/4/2013',52,46,39,31,26,21,62,46,30,30.09,30.04,29.96,10,10,10,14,5,16,0,0,'',309,94107);
INSERT INTO "weather" VALUES ('12/5/2013',51,43,35,31,24,18,64,45,26,30.18,30.14,30.09,10,10,10,12,4,14,0,0,'',196,94107);
INSERT INTO "weather" VALUES ('12/6/2013',53,45,37,48,37,31,80,65,50,30.19,30.1,29.94,10,10,6,30,9,43,0.29,6,'Rain',180,94107);
INSERT INTO "weather" VALUES ('12/7/2013',52,45,38,48,32,24,89,63,36,30.25,30.09,29.94,10,10,3,29,13,36,0.06,3,'Rain',293,94107);