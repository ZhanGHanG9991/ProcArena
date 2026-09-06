CREATE TABLE "albums" (
    "id" NUMBER NOT NULL,
    "title" VARCHAR2(255),
    "artist_id" NUMBER,
    PRIMARY KEY ("id")
);

CREATE TABLE "artists" (
    "id" NUMBER NOT NULL,
    "name" VARCHAR2(255),
    PRIMARY KEY ("id")
);

CREATE TABLE "customers" (
    "id" NUMBER NOT NULL,
    "first_name" VARCHAR2(255),
    "last_name" VARCHAR2(255),
    "company" VARCHAR2(255),
    "address" VARCHAR2(255),
    "city" VARCHAR2(255),
    "state" VARCHAR2(255),
    "country" VARCHAR2(255),
    "postal_code" VARCHAR2(255),
    "phone" VARCHAR2(255),
    "fax" VARCHAR2(255),
    "email" VARCHAR2(255),
    "support_rep_id" NUMBER,
    PRIMARY KEY ("id")
);

CREATE TABLE "employees" (
    "id" NUMBER NOT NULL,
    "last_name" VARCHAR2(255),
    "first_name" VARCHAR2(255),
    "title" VARCHAR2(255),
    "reports_to" NUMBER,
    "birth_integer" TIMESTAMP,
    "hire_integer" TIMESTAMP,
    "address" VARCHAR2(255),
    "city" VARCHAR2(255),
    "state" VARCHAR2(255),
    "country" VARCHAR2(255),
    "postal_code" VARCHAR2(255),
    "phone" VARCHAR2(255),
    "fax" VARCHAR2(255),
    "email" VARCHAR2(255),
    PRIMARY KEY ("id")
);

CREATE TABLE "genres" (
    "id" NUMBER NOT NULL,
    "name" VARCHAR2(255),
    PRIMARY KEY ("id")
);

CREATE TABLE "invoice_lines" (
    "id" NUMBER NOT NULL,
    "invoice_id" NUMBER,
    "track_id" NUMBER,
    "unit_price" NUMBER,
    "quantity" NUMBER,
    PRIMARY KEY ("id")
);

CREATE TABLE "invoices" (
    "id" NUMBER NOT NULL,
    "customer_id" NUMBER,
    "invoice_integer" TIMESTAMP,
    "billing_address" VARCHAR2(255),
    "billing_city" VARCHAR2(255),
    "billing_state" VARCHAR2(255),
    "billing_country" VARCHAR2(255),
    "billing_postal_code" VARCHAR2(255),
    "total" NUMBER,
    PRIMARY KEY ("id")
);

CREATE TABLE "media_types" (
    "id" NUMBER NOT NULL,
    "name" VARCHAR2(255),
    PRIMARY KEY ("id")
);

CREATE TABLE "playlist_tracks" (
    "playlist_id" NUMBER NOT NULL,
    "track_id" NUMBER NOT NULL,
    PRIMARY KEY ("playlist_id", "track_id")
);

CREATE TABLE "playlists" (
    "id" NUMBER NOT NULL,
    "name" VARCHAR2(255),
    PRIMARY KEY ("id")
);

CREATE TABLE "tracks" (
    "id" NUMBER NOT NULL,
    "name" VARCHAR2(255),
    "album_id" NUMBER,
    "media_type_id" NUMBER,
    "genre_id" NUMBER,
    "composer" VARCHAR2(255),
    "milliseconds" NUMBER,
    "bytes" NUMBER,
    "unit_price" NUMBER,
    PRIMARY KEY ("id")
);

INSERT INTO "albums" VALUES (1, 'For Those About To Rock We Salute You', 1);
INSERT INTO "albums" VALUES (2, 'Balls to the Wall', 2);
INSERT INTO "albums" VALUES (3, 'Restless and Wild', 2);
INSERT INTO "albums" VALUES (4, 'Let There Be Rock', 1);
INSERT INTO "albums" VALUES (5, 'Big Ones', 3);
INSERT INTO "albums" VALUES (6, 'Jagged Little Pill', 4);
INSERT INTO "albums" VALUES (7, 'Facelift', 5);
INSERT INTO "albums" VALUES (8, 'Warner 25 Anos', 6);
INSERT INTO "albums" VALUES (9, 'Plays Metallica By Four Cellos', 7);
INSERT INTO "albums" VALUES (10, 'Audioslave', 8);
INSERT INTO "albums" VALUES (11, 'Out Of Exile', 8);
INSERT INTO "albums" VALUES (12, 'BackBeat Soundtrack', 9);
INSERT INTO "albums" VALUES (13, 'The Best Of Billy Cobham', 10);
INSERT INTO "albums" VALUES (14, 'Alcohol Fueled Brewtality Live! [Disc 1]', 11);
INSERT INTO "albums" VALUES (15, 'Alcohol Fueled Brewtality Live! [Disc 2]', 11);
INSERT INTO "albums" VALUES (16, 'Black Sabbath', 12);
INSERT INTO "albums" VALUES (17, 'Black Sabbath Vol. 4 (Remaster)', 12);
INSERT INTO "albums" VALUES (18, 'Body Count', 13);
INSERT INTO "albums" VALUES (19, 'Chemical Wedding', 14);
INSERT INTO "albums" VALUES (20, 'The Best Of Buddy Guy - The Millenium Collection', 15);
INSERT INTO "albums" VALUES (21, 'Prenda Minha', 16);
INSERT INTO "albums" VALUES (22, 'Sozinho Remix Ao Vivo', 16);
INSERT INTO "albums" VALUES (23, 'Minha Historia', 17);
INSERT INTO "albums" VALUES (24, 'Afrociberdelia', 18);
INSERT INTO "albums" VALUES (25, 'Da Lama Ao Caos', 18);
INSERT INTO "albums" VALUES (26, 'Acústico MTV live', 19);
INSERT INTO "albums" VALUES (27, 'Cidade Negra - Hits', 19);
INSERT INTO "albums" VALUES (28, 'Na Pista', 20);
INSERT INTO "albums" VALUES (29, 'Axé Bahia 2001', 21);
INSERT INTO "albums" VALUES (30, 'BBC Sessions [Disc 1] live', 22);
INSERT INTO "albums" VALUES (31, 'Bongo Fury', 23);
INSERT INTO "albums" VALUES (32, 'Carnaval 2001', 21);
INSERT INTO "albums" VALUES (33, 'Chill: Brazil (Disc 1)', 24);
INSERT INTO "albums" VALUES (34, 'Chill: Brazil (Disc 2)', 6);
INSERT INTO "albums" VALUES (35, 'Garage Inc. (Disc 1)', 50);
INSERT INTO "albums" VALUES (36, 'Greatest Hits II', 51);
INSERT INTO "albums" VALUES (37, 'Greatest Kiss', 52);
INSERT INTO "albums" VALUES (38, 'Heart of the Night', 53);
INSERT INTO "albums" VALUES (39, 'International Superhits', 54);
INSERT INTO "albums" VALUES (40, 'Into The Light', 55);
INSERT INTO "albums" VALUES (41, 'Meus Momentos', 56);
INSERT INTO "albums" VALUES (42, 'Minha História', 57);
INSERT INTO "albums" VALUES (43, 'MK III The Final Concerts [Disc 1]', 58);
INSERT INTO "albums" VALUES (44, 'Physical Graffiti [Disc 1]', 22);
INSERT INTO "albums" VALUES (45, 'Sambas De Enredo 2001', 21);
INSERT INTO "albums" VALUES (46, 'Supernatural', 59);
INSERT INTO "albums" VALUES (47, 'The Best of Ed Motta', 37);
INSERT INTO "albums" VALUES (48, 'The Essential Miles Davis [Disc 1]', 68);
INSERT INTO "albums" VALUES (49, 'The Essential Miles Davis [Disc 2]', 68);
INSERT INTO "albums" VALUES (50, 'The Final Concerts (Disc 2)', 58);
INSERT INTO "albums" VALUES (51, 'Up An'' Atom', 69);
INSERT INTO "albums" VALUES (52, 'Vinícius De Moraes - Sem Limite', 70);
INSERT INTO "albums" VALUES (53, 'Vozes do MPB', 21);
INSERT INTO "albums" VALUES (54, 'Chronicle, Vol. 1', 76);
INSERT INTO "albums" VALUES (55, 'Chronicle, Vol. 2', 76);
INSERT INTO "albums" VALUES (56, 'Cássia Eller - Coleção Sem Limite [Disc 2]', 77);
INSERT INTO "albums" VALUES (57, 'Cássia Eller - Sem Limite [Disc 1]', 77);
INSERT INTO "albums" VALUES (58, 'Come Taste The Band', 58);
INSERT INTO "albums" VALUES (59, 'Deep Purple In Rock', 58);
INSERT INTO "albums" VALUES (60, 'Fireball', 58);
INSERT INTO "albums" VALUES (61, 'Knocking at Your Back Door: The Best Of Deep Purple in the 80''s', 58);
INSERT INTO "albums" VALUES (62, 'Machine Head', 58);
INSERT INTO "albums" VALUES (63, 'Purpendicular', 58);
INSERT INTO "albums" VALUES (64, 'Slaves And Masters', 58);
INSERT INTO "albums" VALUES (65, 'Stormbringer', 58);
INSERT INTO "albums" VALUES (66, 'The Battle Rages On', 58);
INSERT INTO "albums" VALUES (67, 'Vault: Def Leppard''s Greatest Hits', 78);
INSERT INTO "albums" VALUES (68, 'Outbreak', 79);
INSERT INTO "albums" VALUES (69, 'Djavan Ao Vivo - Vol. 02', 80);
INSERT INTO "albums" VALUES (70, 'Djavan Ao Vivo - Vol. 1', 80);
INSERT INTO "albums" VALUES (71, 'Elis Regina-Minha História', 41);
INSERT INTO "albums" VALUES (72, 'The Cream Of Clapton', 81);
INSERT INTO "albums" VALUES (73, 'Unplugged', 81);
INSERT INTO "albums" VALUES (74, 'Album Of The Year', 82);
INSERT INTO "albums" VALUES (75, 'Angel Dust', 82);
INSERT INTO "albums" VALUES (76, 'King For A Day Fool For A Lifetime', 82);
INSERT INTO "albums" VALUES (77, 'The real Thing', 82);
INSERT INTO "albums" VALUES (78, 'Deixa Entrar', 83);
INSERT INTO "albums" VALUES (79, 'In Your Honor [Disc 1]', 84);
INSERT INTO "albums" VALUES (80, 'In Your Honor [Disc 2]', 84);
INSERT INTO "albums" VALUES (81, 'One By One', 84);
INSERT INTO "albums" VALUES (82, 'The Colour And The Shape', 84);
INSERT INTO "albums" VALUES (83, 'My Way: The Best Of Frank Sinatra [Disc 1]', 85);
INSERT INTO "albums" VALUES (84, 'Roda De Funk', 86);
INSERT INTO "albums" VALUES (85, 'As Canções de Eu Tu Eles', 27);
INSERT INTO "albums" VALUES (86, 'Quanta Gente Veio Ver (Live)', 27);
INSERT INTO "albums" VALUES (87, 'Quanta Gente Veio ver--Bônus De Carnaval', 27);
INSERT INTO "albums" VALUES (88, 'Faceless', 87);
INSERT INTO "albums" VALUES (89, 'American Idiot', 54);
INSERT INTO "albums" VALUES (90, 'Appetite for Destruction', 88);
INSERT INTO "albums" VALUES (91, 'Use Your Illusion I', 88);
INSERT INTO "albums" VALUES (92, 'Use Your Illusion II', 88);
INSERT INTO "albums" VALUES (93, 'Blue Moods', 89);
INSERT INTO "albums" VALUES (94, 'A Matter of Life and Death', 90);
INSERT INTO "albums" VALUES (95, 'A real Dead One', 90);
INSERT INTO "albums" VALUES (96, 'A real Live One', 90);
INSERT INTO "albums" VALUES (97, 'Brave New World', 90);
INSERT INTO "albums" VALUES (98, 'Dance Of Death', 90);
INSERT INTO "albums" VALUES (99, 'Fear Of The Dark', 90);
INSERT INTO "albums" VALUES (100, 'Iron Maiden', 90);
INSERT INTO "albums" VALUES (101, 'Killers', 90);

INSERT INTO "artists" VALUES (1, 'AC/DC');
INSERT INTO "artists" VALUES (2, 'Accept');
INSERT INTO "artists" VALUES (3, 'Aerosmith');
INSERT INTO "artists" VALUES (4, 'Alanis Morissette');
INSERT INTO "artists" VALUES (5, 'Alice In Chains');
INSERT INTO "artists" VALUES (6, 'Antônio Carlos Jobim');
INSERT INTO "artists" VALUES (7, 'Apocalyptica');
INSERT INTO "artists" VALUES (8, 'Audioslave');
INSERT INTO "artists" VALUES (9, 'BackBeat');
INSERT INTO "artists" VALUES (10, 'Billy Cobham');
INSERT INTO "artists" VALUES (11, 'Black Label Society');
INSERT INTO "artists" VALUES (12, 'Black Sabbath');
INSERT INTO "artists" VALUES (13, 'Body Count');
INSERT INTO "artists" VALUES (14, 'Bruce Dickinson');
INSERT INTO "artists" VALUES (15, 'Buddy Guy');
INSERT INTO "artists" VALUES (16, 'Caetano Veloso');
INSERT INTO "artists" VALUES (17, 'Chico Buarque');
INSERT INTO "artists" VALUES (18, 'Chico Science & Nação Zumbi');
INSERT INTO "artists" VALUES (19, 'Cidade Negra');
INSERT INTO "artists" VALUES (20, 'Cláudio Zoli');
INSERT INTO "artists" VALUES (21, 'Various Artists');
INSERT INTO "artists" VALUES (22, 'Led Zeppelin');
INSERT INTO "artists" VALUES (23, 'Frank Zappa & Captain Beefheart');
INSERT INTO "artists" VALUES (24, 'Marcos Valle');
INSERT INTO "artists" VALUES (25, 'Milton Nascimento & Bebeto');
INSERT INTO "artists" VALUES (26, 'Azymuth');
INSERT INTO "artists" VALUES (27, 'Gilberto Gil');
INSERT INTO "artists" VALUES (28, 'João Gilberto');
INSERT INTO "artists" VALUES (29, 'Bebel Gilberto');
INSERT INTO "artists" VALUES (30, 'Jorge Vercilo');
INSERT INTO "artists" VALUES (31, 'Baby Consuelo');
INSERT INTO "artists" VALUES (32, 'Ney Matogrosso');
INSERT INTO "artists" VALUES (33, 'Luiz Melodia');
INSERT INTO "artists" VALUES (34, 'Nando Reis');
INSERT INTO "artists" VALUES (35, 'Pedro Luís & A Parede');
INSERT INTO "artists" VALUES (36, 'O Rappa');
INSERT INTO "artists" VALUES (37, 'Ed Motta');
INSERT INTO "artists" VALUES (38, 'Banda Black Rio');
INSERT INTO "artists" VALUES (39, 'Fernanda Porto');
INSERT INTO "artists" VALUES (40, 'Os Cariocas');
INSERT INTO "artists" VALUES (41, 'Elis Regina');
INSERT INTO "artists" VALUES (42, 'Milton Nascimento');
INSERT INTO "artists" VALUES (43, 'A Cor Do Som');
INSERT INTO "artists" VALUES (44, 'Kid Abelha');
INSERT INTO "artists" VALUES (45, 'Sandra De Sá');
INSERT INTO "artists" VALUES (46, 'Jorge Ben');
INSERT INTO "artists" VALUES (47, 'Hermeto Pascoal');
INSERT INTO "artists" VALUES (48, 'Barão Vermelho');
INSERT INTO "artists" VALUES (49, 'Edson, DJ Marky & DJ Patife Featuring Fernanda Porto');
INSERT INTO "artists" VALUES (50, 'Metallica');
INSERT INTO "artists" VALUES (51, 'Queen');
INSERT INTO "artists" VALUES (52, 'Kiss');
INSERT INTO "artists" VALUES (53, 'Spyro Gyra');
INSERT INTO "artists" VALUES (54, 'Green Day');
INSERT INTO "artists" VALUES (55, 'David Coverdale');
INSERT INTO "artists" VALUES (56, 'Gonzaguinha');
INSERT INTO "artists" VALUES (57, 'Os Mutantes');
INSERT INTO "artists" VALUES (58, 'Deep Purple');
INSERT INTO "artists" VALUES (59, 'Santana');
INSERT INTO "artists" VALUES (60, 'Santana Feat. Dave Matthews');
INSERT INTO "artists" VALUES (61, 'Santana Feat. Everlast');
INSERT INTO "artists" VALUES (62, 'Santana Feat. Rob Thomas');
INSERT INTO "artists" VALUES (63, 'Santana Feat. Lauryn Hill & Cee-Lo');
INSERT INTO "artists" VALUES (64, 'Santana Feat. The Project G&B');
INSERT INTO "artists" VALUES (65, 'Santana Feat. Maná');
INSERT INTO "artists" VALUES (66, 'Santana Feat. Eagle-Eye Cherry');
INSERT INTO "artists" VALUES (67, 'Santana Feat. Eric Clapton');
INSERT INTO "artists" VALUES (68, 'Miles Davis');
INSERT INTO "artists" VALUES (69, 'Gene Krupa');
INSERT INTO "artists" VALUES (70, 'Toquinho & Vinícius');
INSERT INTO "artists" VALUES (71, 'Vinícius De Moraes & Baden Powell');
INSERT INTO "artists" VALUES (72, 'Vinícius De Moraes');
INSERT INTO "artists" VALUES (73, 'Vinícius E Qurteto Em Cy');
INSERT INTO "artists" VALUES (74, 'Vinícius E Odette Lara');
INSERT INTO "artists" VALUES (75, 'Vinicius, Toquinho & Quarteto Em Cy');
INSERT INTO "artists" VALUES (76, 'Creedence Clearwater Revival');
INSERT INTO "artists" VALUES (77, 'Cássia Eller');
INSERT INTO "artists" VALUES (78, 'Def Leppard');
INSERT INTO "artists" VALUES (79, 'Dennis Chambers');
INSERT INTO "artists" VALUES (80, 'Djavan');
INSERT INTO "artists" VALUES (81, 'Eric Clapton');
INSERT INTO "artists" VALUES (82, 'Faith No More');
INSERT INTO "artists" VALUES (83, 'Falamansa');
INSERT INTO "artists" VALUES (84, 'Foo Fighters');
INSERT INTO "artists" VALUES (85, 'Frank Sinatra');
INSERT INTO "artists" VALUES (86, 'Funk Como Le Gusta');
INSERT INTO "artists" VALUES (87, 'Godsmack');
INSERT INTO "artists" VALUES (88, 'Guns N'' Roses');
INSERT INTO "artists" VALUES (89, 'Incognito');
INSERT INTO "artists" VALUES (90, 'Iron Maiden');
INSERT INTO "artists" VALUES (91, 'James Brown');
INSERT INTO "artists" VALUES (92, 'Jamiroquai');
INSERT INTO "artists" VALUES (93, 'JET');
INSERT INTO "artists" VALUES (94, 'Jimi Hendrix');
INSERT INTO "artists" VALUES (95, 'Joe Satriani');
INSERT INTO "artists" VALUES (96, 'Jota Quest');
INSERT INTO "artists" VALUES (97, 'João Suplicy');
INSERT INTO "artists" VALUES (98, 'Judas Priest');
INSERT INTO "artists" VALUES (99, 'Legião Urbana');
INSERT INTO "artists" VALUES (100, 'Lenny Kravitz');
INSERT INTO "artists" VALUES (101, 'Lulu Santos');

INSERT INTO "customers" VALUES (1, 'Luís', 'Gonçalves', 'Embraer - Empresa Brasileira de Aeronáutica S.A.', 'Av. Brigadeiro Faria Lima, 2170', 'São José dos Campos', 'SP', 'Brazil', '12227-000', '+55 (12) 3923-5555', '+55 (12) 3923-5566', 'luisg@embraer.com.br', 3);
INSERT INTO "customers" VALUES (2, 'Leonie', 'Köhler', NULL, 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', '+49 0711 2842222', NULL, 'leonekohler@surfeu.de', 5);
INSERT INTO "customers" VALUES (3, 'François', 'Tremblay', NULL, '1498 rue Bélanger', 'Montréal', 'QC', 'Canada', 'H2G 1A7', '+1 (514) 721-4711', NULL, 'ftremblay@gmail.com', 3);
INSERT INTO "customers" VALUES (4, 'Bjørn', 'Hansen', NULL, 'Ullevålsveien 14', 'Oslo', NULL, 'Norway', '0171', '+47 22 44 22 22', NULL, 'bjorn.hansen@yahoo.no', 4);
INSERT INTO "customers" VALUES (5, 'František', 'Wichterlová', 'JetBrains s.r.o.', 'Klanova 9/506', 'Prague', NULL, 'Czech Republic', '14700', '+420 2 4172 5555', '+420 2 4172 5555', 'frantisekw@jetbrains.com', 4);
INSERT INTO "customers" VALUES (6, 'Helena', 'Holý', NULL, 'Rilská 3174/6', 'Prague', NULL, 'Czech Republic', '14300', '+420 2 4177 0449', NULL, 'hholy@gmail.com', 5);
INSERT INTO "customers" VALUES (7, 'Astrid', 'Gruber', NULL, 'Rotenturmstraße 4, 1010 Innere Stadt', 'Vienne', NULL, 'Austria', '1010', '+43 01 5134505', NULL, 'astrid.gruber@apple.at', 5);
INSERT INTO "customers" VALUES (8, 'Daan', 'Peeters', NULL, 'Grétrystraat 63', 'Brussels', NULL, 'Belgium', '1000', '+32 02 219 03 03', NULL, 'daan_peeters@apple.be', 4);
INSERT INTO "customers" VALUES (9, 'Kara', 'Nielsen', NULL, 'Sønder Boulevard 51', 'Copenhagen', NULL, 'Denmark', '1720', '+453 3331 9991', NULL, 'kara.nielsen@jubii.dk', 4);
INSERT INTO "customers" VALUES (10, 'Eduardo', 'Martins', 'Woodstock Discos', 'Rua Dr. Falcão Filho, 155', 'São Paulo', 'SP', 'Brazil', '01007-010', '+55 (11) 3033-5446', '+55 (11) 3033-4564', 'eduardo@woodstock.com.br', 4);
INSERT INTO "customers" VALUES (11, 'Alexandre', 'Rocha', 'Banco do Brasil S.A.', 'Av. Paulista, 2022', 'São Paulo', 'SP', 'Brazil', '01310-200', '+55 (11) 3055-3278', '+55 (11) 3055-8131', 'alero@uol.com.br', 5);
INSERT INTO "customers" VALUES (12, 'Roberto', 'Almeida', 'Riotur', 'Praça Pio X, 119', 'Rio de Janeiro', 'RJ', 'Brazil', '20040-020', '+55 (21) 2271-7000', '+55 (21) 2271-7070', 'roberto.almeida@riotur.gov.br', 3);
INSERT INTO "customers" VALUES (13, 'Fernanda', 'Ramos', NULL, 'Qe 7 Bloco G', 'Brasília', 'DF', 'Brazil', '71020-677', '+55 (61) 3363-5547', '+55 (61) 3363-7855', 'fernadaramos4@uol.com.br', 4);
INSERT INTO "customers" VALUES (14, 'Mark', 'Philips', 'Telus', '8210 111 ST NW', 'Edmonton', 'AB', 'Canada', 'T6G 2C7', '+1 (780) 434-4554', '+1 (780) 434-5565', 'mphilips12@shaw.ca', 5);
INSERT INTO "customers" VALUES (15, 'Jennifer', 'Peterson', 'Rogers Canada', '700 W Pender Street', 'Vancouver', 'BC', 'Canada', 'V6C 1G8', '+1 (604) 688-2255', '+1 (604) 688-8756', 'jenniferp@rogers.ca', 3);
INSERT INTO "customers" VALUES (16, 'Frank', 'Harris', 'Google Inc.', '1600 Amphitheatre Parkway', 'Mountain View', 'CA', 'USA', '94043-1351', '+1 (650) 253-0000', '+1 (650) 253-0000', 'fharris@google.com', 4);
INSERT INTO "customers" VALUES (17, 'Jack', 'Smith', 'Microsoft Corporation', '1 Microsoft Way', 'Redmond', 'WA', 'USA', '98052-8300', '+1 (425) 882-8080', '+1 (425) 882-8081', 'jacksmith@microsoft.com', 5);
INSERT INTO "customers" VALUES (18, 'Michelle', 'Brooks', NULL, '627 Broadway', 'New York', 'NY', 'USA', '10012-2612', '+1 (212) 221-3546', '+1 (212) 221-4679', 'michelleb@aol.com', 3);
INSERT INTO "customers" VALUES (19, 'Tim', 'Goyer', 'Apple Inc.', '1 Infinite Loop', 'Cupertino', 'CA', 'USA', '95014', '+1 (408) 996-1010', '+1 (408) 996-1011', 'tgoyer@apple.com', 3);
INSERT INTO "customers" VALUES (20, 'Dan', 'Miller', NULL, '541 Del Medio Avenue', 'Mountain View', 'CA', 'USA', '94040-111', '+1 (650) 644-3358', NULL, 'dmiller@comcast.com', 4);
INSERT INTO "customers" VALUES (21, 'Kathy', 'Chase', NULL, '801 W 4th Street', 'Reno', 'NV', 'USA', '89503', '+1 (775) 223-7665', NULL, 'kachase@hotmail.com', 5);
INSERT INTO "customers" VALUES (22, 'Heather', 'Leacock', NULL, '120 S Orange Ave', 'Orlando', 'FL', 'USA', '32801', '+1 (407) 999-7788', NULL, 'hleacock@gmail.com', 4);
INSERT INTO "customers" VALUES (23, 'John', 'Gordon', NULL, '69 Salem Street', 'Boston', 'MA', 'USA', '2113', '+1 (617) 522-1333', NULL, 'johngordon22@yahoo.com', 4);
INSERT INTO "customers" VALUES (24, 'Frank', 'Ralston', NULL, '162 E Superior Street', 'Chicago', 'IL', 'USA', '60611', '+1 (312) 332-3232', NULL, 'fralston@gmail.com', 3);
INSERT INTO "customers" VALUES (25, 'Victor', 'Stevens', NULL, '319 N. Frances Street', 'Madison', 'WI', 'USA', '53703', '+1 (608) 257-0597', NULL, 'vstevens@yahoo.com', 5);
INSERT INTO "customers" VALUES (26, 'Richard', 'Cunningham', NULL, '2211 W Berry Street', 'Fort Worth', 'TX', 'USA', '76110', '+1 (817) 924-7272', NULL, 'ricunningham@hotmail.com', 4);
INSERT INTO "customers" VALUES (27, 'Patrick', 'Gray', NULL, '1033 N Park Ave', 'Tucson', 'AZ', 'USA', '85719', '+1 (520) 622-4200', NULL, 'patrick.gray@aol.com', 4);
INSERT INTO "customers" VALUES (28, 'Julia', 'Barnett', NULL, '302 S 700 E', 'Salt Lake City', 'UT', 'USA', '84102', '+1 (801) 531-7272', NULL, 'jubarnett@gmail.com', 5);
INSERT INTO "customers" VALUES (29, 'Robert', 'Brown', NULL, '796 Dundas Street West', 'Toronto', 'ON', 'Canada', 'M6J 1V1', '+1 (416) 363-8888', NULL, 'robbrown@shaw.ca', 3);
INSERT INTO "customers" VALUES (30, 'Edward', 'Francis', NULL, '230 Elgin Street', 'Ottawa', 'ON', 'Canada', 'K2P 1L7', '+1 (613) 234-3322', NULL, 'edfrancis@yachoo.ca', 3);
INSERT INTO "customers" VALUES (31, 'Martha', 'Silk', NULL, '194A Chain Lake Drive', 'Halifax', 'NS', 'Canada', 'B3S 1C5', '+1 (902) 450-0450', NULL, 'marthasilk@gmail.com', 5);
INSERT INTO "customers" VALUES (32, 'Aaron', 'Mitchell', NULL, '696 Osborne Street', 'Winnipeg', 'MB', 'Canada', 'R3L 2B9', '+1 (204) 452-6452', NULL, 'aaronmitchell@yahoo.ca', 4);
INSERT INTO "customers" VALUES (33, 'Ellie', 'Sullivan', NULL, '5112 48 Street', 'Yellowknife', 'NT', 'Canada', 'X1A 1N6', '+1 (867) 920-2233', NULL, 'ellie.sullivan@shaw.ca', 3);
INSERT INTO "customers" VALUES (34, 'João', 'Fernandes', NULL, 'Rua da Assunção 53', 'Lisbon', NULL, 'Portugal', NULL, '+351 (213) 466-111', NULL, 'jfernandes@yahoo.pt', 4);
INSERT INTO "customers" VALUES (35, 'Madalena', 'Sampaio', NULL, 'Rua dos Campeões Europeus de Viena, 4350', 'Porto', NULL, 'Portugal', NULL, '+351 (225) 022-448', NULL, 'masampaio@sapo.pt', 4);
INSERT INTO "customers" VALUES (36, 'Hannah', 'Schneider', NULL, 'Tauentzienstraße 8', 'Berlin', NULL, 'Germany', '10789', '+49 030 26550280', NULL, 'hannah.schneider@yahoo.de', 5);
INSERT INTO "customers" VALUES (37, 'Fynn', 'Zimmermann', NULL, 'Berger Straße 10', 'Frankfurt', NULL, 'Germany', '60316', '+49 069 40598889', NULL, 'fzimmermann@yahoo.de', 3);
INSERT INTO "customers" VALUES (38, 'Niklas', 'Schröder', NULL, 'Barbarossastraße 19', 'Berlin', NULL, 'Germany', '10779', '+49 030 2141444', NULL, 'nschroder@surfeu.de', 3);
INSERT INTO "customers" VALUES (39, 'Camille', 'Bernard', NULL, '4, Rue Milton', 'Paris', NULL, 'France', '75009', '+33 01 49 70 65 65', NULL, 'camille.bernard@yahoo.fr', 4);
INSERT INTO "customers" VALUES (40, 'Dominique', 'Lefebvre', NULL, '8, Rue Hanovre', 'Paris', NULL, 'France', '75002', '+33 01 47 42 71 71', NULL, 'dominiquelefebvre@gmail.com', 4);
INSERT INTO "customers" VALUES (41, 'Marc', 'Dubois', NULL, '11, Place Bellecour', 'Lyon', NULL, 'France', '69002', '+33 04 78 30 30 30', NULL, 'marc.dubois@hotmail.com', 5);
INSERT INTO "customers" VALUES (42, 'Wyatt', 'Girard', NULL, '9, Place Louis Barthou', 'Bordeaux', NULL, 'France', '33000', '+33 05 56 96 96 96', NULL, 'wyatt.girard@yahoo.fr', 3);
INSERT INTO "customers" VALUES (43, 'Isabelle', 'Mercier', NULL, '68, Rue Jouvence', 'Dijon', NULL, 'France', '21000', '+33 03 80 73 66 99', NULL, 'isabelle_mercier@apple.fr', 3);
INSERT INTO "customers" VALUES (44, 'Terhi', 'Hämäläinen', NULL, 'Porthaninkatu 9', 'Helsinki', NULL, 'Finland', '00530', '+358 09 870 2000', NULL, 'terhi.hamalainen@apple.fi', 3);
INSERT INTO "customers" VALUES (45, 'Ladislav', 'Kovács', NULL, 'Erzsébet krt. 58.', 'Budapest', NULL, 'Hungary', 'H-1073', NULL, NULL, 'ladislav_kovacs@apple.hu', 3);
INSERT INTO "customers" VALUES (46, 'Hugh', 'O''Reilly', NULL, '3 Chatham Street', 'Dublin', 'Dublin', 'Ireland', NULL, '+353 01 6792424', NULL, 'hughoreilly@apple.ie', 3);
INSERT INTO "customers" VALUES (47, 'Lucas', 'Mancini', NULL, 'Via Degli Scipioni, 43', 'Rome', 'RM', 'Italy', '00192', '+39 06 39733434', NULL, 'lucas.mancini@yahoo.it', 5);
INSERT INTO "customers" VALUES (48, 'Johannes', 'Van der Berg', NULL, 'Lijnbaansgracht 120bg', 'Amsterdam', 'VV', 'Netherlands', '1016', '+31 020 6223130', NULL, 'johavanderberg@yahoo.nl', 5);
INSERT INTO "customers" VALUES (49, 'Stanisław', 'Wójcik', NULL, 'Ordynacka 10', 'Warsaw', NULL, 'Poland', '00-358', '+48 22 828 37 39', NULL, 'stanisław.wójcik@wp.pl', 4);
INSERT INTO "customers" VALUES (50, 'Enrique', 'Muñoz', NULL, 'C/ San Bernardo 85', 'Madrid', NULL, 'Spain', '28015', '+34 914 454 454', NULL, 'enrique_munoz@yahoo.es', 5);
INSERT INTO "customers" VALUES (51, 'Joakim', 'Johansson', NULL, 'Celsiusg. 9', 'Stockholm', NULL, 'Sweden', '11230', '+46 08-651 52 52', NULL, 'joakim.johansson@yahoo.se', 5);
INSERT INTO "customers" VALUES (52, 'Emma', 'Jones', NULL, '202 Hoxton Street', 'London', NULL, 'United Kingdom', 'N1 5LH', '+44 020 7707 0707', NULL, 'emma_jones@hotmail.com', 3);
INSERT INTO "customers" VALUES (53, 'Phil', 'Hughes', NULL, '113 Lupus St', 'London', NULL, 'United Kingdom', 'SW1V 3EN', '+44 020 7976 5722', NULL, 'phil.hughes@gmail.com', 3);
INSERT INTO "customers" VALUES (54, 'Steve', 'Murray', NULL, '110 Raeburn Pl', 'Edinburgh ', NULL, 'United Kingdom', 'EH4 1HH', '+44 0131 315 3300', NULL, 'steve.murray@yahoo.uk', 5);
INSERT INTO "customers" VALUES (55, 'Mark', 'Taylor', NULL, '421 Bourke Street', 'Sidney', 'NSW', 'Australia', '2010', '+61 (02) 9332 3633', NULL, 'mark.taylor@yahoo.au', 4);
INSERT INTO "customers" VALUES (56, 'Diego', 'Gutiérrez', NULL, '307 Macacha Güemes', 'Buenos Aires', NULL, 'Argentina', '1106', '+54 (0)11 4311 4333', NULL, 'diego.gutierrez@yahoo.ar', 4);
INSERT INTO "customers" VALUES (57, 'Luis', 'Rojas', NULL, 'Calle Lira, 198', 'Santiago', NULL, 'Chile', NULL, '+56 (0)2 635 4444', NULL, 'luisrojas@yahoo.cl', 5);
INSERT INTO "customers" VALUES (58, 'Manoj', 'Pareek', NULL, '12,Community Centre', 'Delhi', NULL, 'India', '110017', '+91 0124 39883988', NULL, 'manoj.pareek@rediff.com', 3);
INSERT INTO "customers" VALUES (59, 'Puja', 'Srivastava', NULL, '3,Raj Bhavan Road', 'Bangalore', NULL, 'India', '560001', '+91 080 22289999', NULL, 'puja_srivastava@yahoo.in', 3);

INSERT INTO "employees" VALUES (1, 'Adams', 'Andrew', 'General Manager', NULL, TO_TIMESTAMP('1962-02-18 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2002-08-14 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '11120 Jasper Ave NW', 'Edmonton', 'AB', 'Canada', 'T5K 2N1', '+1 (780) 428-9482', '+1 (780) 428-3457', 'andrew@chinookcorp.com');
INSERT INTO "employees" VALUES (2, 'Edwards', 'Nancy', 'Sales Manager', 1, TO_TIMESTAMP('1958-12-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2002-05-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '825 8 Ave SW', 'Calgary', 'AB', 'Canada', 'T2P 2T3', '+1 (403) 262-3443', '+1 (403) 262-3322', 'nancy@chinookcorp.com');
INSERT INTO "employees" VALUES (3, 'Peacock', 'Jane', 'Sales Support Agent', 2, TO_TIMESTAMP('1973-08-29 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2002-04-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1111 6 Ave SW', 'Calgary', 'AB', 'Canada', 'T2P 5M5', '+1 (403) 262-3443', '+1 (403) 262-6712', 'jane@chinookcorp.com');
INSERT INTO "employees" VALUES (4, 'Park', 'Margaret', 'Sales Support Agent', 2, TO_TIMESTAMP('1947-09-19 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2003-05-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '683 10 Street SW', 'Calgary', 'AB', 'Canada', 'T2P 5G3', '+1 (403) 263-4423', '+1 (403) 263-4289', 'margaret@chinookcorp.com');
INSERT INTO "employees" VALUES (5, 'Johnson', 'Steve', 'Sales Support Agent', 2, TO_TIMESTAMP('1965-03-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2003-10-17 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '7727B 41 Ave', 'Calgary', 'AB', 'Canada', 'T3B 1Y7', '1 (780) 836-9987', '1 (780) 836-9543', 'steve@chinookcorp.com');
INSERT INTO "employees" VALUES (6, 'Mitchell', 'Michael', 'IT Manager', 1, TO_TIMESTAMP('1973-07-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2003-10-17 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '5827 Bowness Road NW', 'Calgary', 'AB', 'Canada', 'T3B 0C5', '+1 (403) 246-9887', '+1 (403) 246-9899', 'michael@chinookcorp.com');
INSERT INTO "employees" VALUES (7, 'King', 'Robert', 'IT Staff', 6, TO_TIMESTAMP('1970-05-29 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2004-01-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '590 Columbia Boulevard West', 'Lethbridge', 'AB', 'Canada', 'T1K 5N8', '+1 (403) 456-9986', '+1 (403) 456-8485', 'robert@chinookcorp.com');
INSERT INTO "employees" VALUES (8, 'Callahan', 'Laura', 'IT Staff', 6, TO_TIMESTAMP('1968-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2004-03-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '923 7 ST NW', 'Lethbridge', 'AB', 'Canada', 'T1H 1Y8', '+1 (403) 467-3351', '+1 (403) 467-8772', 'laura@chinookcorp.com');

INSERT INTO "genres" VALUES (1, 'Rock');
INSERT INTO "genres" VALUES (2, 'Jazz');
INSERT INTO "genres" VALUES (3, 'Metal');
INSERT INTO "genres" VALUES (4, 'Alternative & Punk');
INSERT INTO "genres" VALUES (5, 'Rock And Roll');
INSERT INTO "genres" VALUES (6, 'Blues');
INSERT INTO "genres" VALUES (7, 'Latin');
INSERT INTO "genres" VALUES (8, 'Reggae');
INSERT INTO "genres" VALUES (9, 'Pop');
INSERT INTO "genres" VALUES (10, 'Soundtrack');
INSERT INTO "genres" VALUES (11, 'Bossa Nova');
INSERT INTO "genres" VALUES (12, 'Easy Listening');
INSERT INTO "genres" VALUES (13, 'Heavy Metal');
INSERT INTO "genres" VALUES (14, 'R&B/Soul');
INSERT INTO "genres" VALUES (15, 'Electronica/Dance');
INSERT INTO "genres" VALUES (16, 'World');
INSERT INTO "genres" VALUES (17, 'Hip Hop/Rap');
INSERT INTO "genres" VALUES (18, 'Science Fiction');
INSERT INTO "genres" VALUES (19, 'TV Shows');
INSERT INTO "genres" VALUES (20, 'Sci Fi & Fantasy');
INSERT INTO "genres" VALUES (21, 'Drama');
INSERT INTO "genres" VALUES (22, 'Comedy');
INSERT INTO "genres" VALUES (23, 'Alternative');
INSERT INTO "genres" VALUES (24, 'Classical');
INSERT INTO "genres" VALUES (25, 'Opera');

INSERT INTO "invoice_lines" VALUES (1, 1, 2, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (2, 1, 4, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (3, 2, 6, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (4, 2, 8, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (5, 2, 10, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (6, 2, 12, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (7, 3, 16, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (8, 3, 20, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (9, 3, 24, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (10, 3, 28, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (11, 3, 32, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (12, 3, 36, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (13, 4, 42, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (14, 4, 48, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (15, 4, 54, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (16, 4, 60, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (17, 4, 66, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (18, 4, 72, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (19, 4, 78, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (20, 4, 84, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (21, 4, 90, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (22, 5, 99, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (23, 5, 108, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (24, 5, 117, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (25, 5, 126, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (26, 5, 135, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (27, 5, 144, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (28, 5, 153, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (29, 5, 162, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (30, 5, 171, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (31, 5, 180, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (32, 5, 189, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (33, 5, 198, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (34, 5, 207, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (35, 5, 216, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (36, 6, 230, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (37, 7, 231, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (38, 7, 232, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (39, 8, 234, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (40, 8, 236, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (41, 9, 238, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (42, 9, 240, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (43, 9, 242, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (44, 9, 244, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (45, 10, 248, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (46, 10, 252, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (47, 10, 256, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (48, 10, 260, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (49, 10, 264, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (50, 10, 268, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (51, 11, 274, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (52, 11, 280, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (53, 11, 286, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (54, 11, 292, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (55, 11, 298, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (56, 11, 304, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (57, 11, 310, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (58, 11, 316, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (59, 11, 322, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (60, 12, 331, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (61, 12, 340, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (62, 12, 349, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (63, 12, 358, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (64, 12, 367, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (65, 12, 376, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (66, 12, 385, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (67, 12, 394, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (68, 12, 403, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (69, 12, 412, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (70, 12, 421, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (71, 12, 430, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (72, 12, 439, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (73, 12, 448, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (74, 13, 462, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (75, 14, 463, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (76, 14, 464, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (77, 15, 466, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (78, 15, 468, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (79, 16, 470, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (80, 16, 472, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (81, 16, 474, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (82, 16, 476, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (83, 17, 480, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (84, 17, 484, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (85, 17, 488, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (86, 17, 492, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (87, 17, 496, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (88, 17, 500, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (89, 18, 506, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (90, 18, 512, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (91, 18, 518, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (92, 18, 524, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (93, 18, 530, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (94, 18, 536, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (95, 18, 542, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (96, 18, 548, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (97, 18, 554, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (98, 19, 563, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (99, 19, 572, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (100, 19, 581, 0.99, 1);
INSERT INTO "invoice_lines" VALUES (101, 19, 590, 0.99, 1);

INSERT INTO "invoices" VALUES (1, 2, TO_TIMESTAMP('2007-01-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', 1.98);
INSERT INTO "invoices" VALUES (2, 4, TO_TIMESTAMP('2007-01-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Ullevålsveien 14', 'Oslo', NULL, 'Norway', '0171', 3.96);
INSERT INTO "invoices" VALUES (3, 8, TO_TIMESTAMP('2007-01-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Grétrystraat 63', 'Brussels', NULL, 'Belgium', '1000', 5.94);
INSERT INTO "invoices" VALUES (4, 14, TO_TIMESTAMP('2007-01-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '8210 111 ST NW', 'Edmonton', 'AB', 'Canada', 'T6G 2C7', 8.91);
INSERT INTO "invoices" VALUES (5, 23, TO_TIMESTAMP('2007-01-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '69 Salem Street', 'Boston', 'MA', 'USA', '2113', 13.86);
INSERT INTO "invoices" VALUES (6, 37, TO_TIMESTAMP('2007-01-19 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Berger Straße 10', 'Frankfurt', NULL, 'Germany', '60316', 0.99);
INSERT INTO "invoices" VALUES (7, 38, TO_TIMESTAMP('2007-02-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Barbarossastraße 19', 'Berlin', NULL, 'Germany', '10779', 1.98);
INSERT INTO "invoices" VALUES (8, 40, TO_TIMESTAMP('2007-02-01 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '8, Rue Hanovre', 'Paris', NULL, 'France', '75002', 1.98);
INSERT INTO "invoices" VALUES (9, 42, TO_TIMESTAMP('2007-02-02 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '9, Place Louis Barthou', 'Bordeaux', NULL, 'France', '33000', 3.96);
INSERT INTO "invoices" VALUES (10, 46, TO_TIMESTAMP('2007-02-03 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '3 Chatham Street', 'Dublin', 'Dublin', 'Ireland', NULL, 5.94);
INSERT INTO "invoices" VALUES (11, 52, TO_TIMESTAMP('2007-02-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '202 Hoxton Street', 'London', NULL, 'United Kingdom', 'N1 5LH', 8.91);
INSERT INTO "invoices" VALUES (12, 2, TO_TIMESTAMP('2007-02-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', 13.86);
INSERT INTO "invoices" VALUES (13, 16, TO_TIMESTAMP('2007-02-19 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1600 Amphitheatre Parkway', 'Mountain View', 'CA', 'USA', '94043-1351', 0.99);
INSERT INTO "invoices" VALUES (14, 17, TO_TIMESTAMP('2007-03-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1 Microsoft Way', 'Redmond', 'WA', 'USA', '98052-8300', 1.98);
INSERT INTO "invoices" VALUES (15, 19, TO_TIMESTAMP('2007-03-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1 Infinite Loop', 'Cupertino', 'CA', 'USA', '95014', 1.98);
INSERT INTO "invoices" VALUES (16, 21, TO_TIMESTAMP('2007-03-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '801 W 4th Street', 'Reno', 'NV', 'USA', '89503', 3.96);
INSERT INTO "invoices" VALUES (17, 25, TO_TIMESTAMP('2007-03-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '319 N. Frances Street', 'Madison', 'WI', 'USA', '53703', 5.94);
INSERT INTO "invoices" VALUES (18, 31, TO_TIMESTAMP('2007-03-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '194A Chain Lake Drive', 'Halifax', 'NS', 'Canada', 'B3S 1C5', 8.91);
INSERT INTO "invoices" VALUES (19, 40, TO_TIMESTAMP('2007-03-14 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '8, Rue Hanovre', 'Paris', NULL, 'France', '75002', 13.86);
INSERT INTO "invoices" VALUES (20, 54, TO_TIMESTAMP('2007-03-22 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '110 Raeburn Pl', 'Edinburgh ', NULL, 'United Kingdom', 'EH4 1HH', 0.99);
INSERT INTO "invoices" VALUES (21, 55, TO_TIMESTAMP('2007-04-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '421 Bourke Street', 'Sidney', 'NSW', 'Australia', '2010', 1.98);
INSERT INTO "invoices" VALUES (22, 57, TO_TIMESTAMP('2007-04-04 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Calle Lira, 198', 'Santiago', NULL, 'Chile', NULL, 1.98);
INSERT INTO "invoices" VALUES (23, 59, TO_TIMESTAMP('2007-04-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '3,Raj Bhavan Road', 'Bangalore', NULL, 'India', '560001', 3.96);
INSERT INTO "invoices" VALUES (24, 4, TO_TIMESTAMP('2007-04-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Ullevålsveien 14', 'Oslo', NULL, 'Norway', '0171', 5.94);
INSERT INTO "invoices" VALUES (25, 10, TO_TIMESTAMP('2007-04-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rua Dr. Falcão Filho, 155', 'São Paulo', 'SP', 'Brazil', '01007-010', 8.91);
INSERT INTO "invoices" VALUES (26, 19, TO_TIMESTAMP('2007-04-14 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1 Infinite Loop', 'Cupertino', 'CA', 'USA', '95014', 13.86);
INSERT INTO "invoices" VALUES (27, 33, TO_TIMESTAMP('2007-04-22 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '5112 48 Street', 'Yellowknife', 'NT', 'Canada', 'X1A 1N6', 0.99);
INSERT INTO "invoices" VALUES (28, 34, TO_TIMESTAMP('2007-05-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rua da Assunção 53', 'Lisbon', NULL, 'Portugal', NULL, 1.98);
INSERT INTO "invoices" VALUES (29, 36, TO_TIMESTAMP('2007-05-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Tauentzienstraße 8', 'Berlin', NULL, 'Germany', '10789', 1.98);
INSERT INTO "invoices" VALUES (30, 38, TO_TIMESTAMP('2007-05-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Barbarossastraße 19', 'Berlin', NULL, 'Germany', '10779', 3.96);
INSERT INTO "invoices" VALUES (31, 42, TO_TIMESTAMP('2007-05-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '9, Place Louis Barthou', 'Bordeaux', NULL, 'France', '33000', 5.94);
INSERT INTO "invoices" VALUES (32, 48, TO_TIMESTAMP('2007-05-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Lijnbaansgracht 120bg', 'Amsterdam', 'VV', 'Netherlands', '1016', 8.91);
INSERT INTO "invoices" VALUES (33, 57, TO_TIMESTAMP('2007-05-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Calle Lira, 198', 'Santiago', NULL, 'Chile', NULL, 13.86);
INSERT INTO "invoices" VALUES (34, 12, TO_TIMESTAMP('2007-05-23 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Praça Pio X, 119', 'Rio de Janeiro', 'RJ', 'Brazil', '20040-020', 0.99);
INSERT INTO "invoices" VALUES (35, 13, TO_TIMESTAMP('2007-06-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Qe 7 Bloco G', 'Brasília', 'DF', 'Brazil', '71020-677', 1.98);
INSERT INTO "invoices" VALUES (36, 15, TO_TIMESTAMP('2007-06-05 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '700 W Pender Street', 'Vancouver', 'BC', 'Canada', 'V6C 1G8', 1.98);
INSERT INTO "invoices" VALUES (37, 17, TO_TIMESTAMP('2007-06-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1 Microsoft Way', 'Redmond', 'WA', 'USA', '98052-8300', 3.96);
INSERT INTO "invoices" VALUES (38, 21, TO_TIMESTAMP('2007-06-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '801 W 4th Street', 'Reno', 'NV', 'USA', '89503', 5.94);
INSERT INTO "invoices" VALUES (39, 27, TO_TIMESTAMP('2007-06-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1033 N Park Ave', 'Tucson', 'AZ', 'USA', '85719', 8.91);
INSERT INTO "invoices" VALUES (40, 36, TO_TIMESTAMP('2007-06-15 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Tauentzienstraße 8', 'Berlin', NULL, 'Germany', '10789', 13.86);
INSERT INTO "invoices" VALUES (41, 50, TO_TIMESTAMP('2007-06-23 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'C/ San Bernardo 85', 'Madrid', NULL, 'Spain', '28015', 0.99);
INSERT INTO "invoices" VALUES (42, 51, TO_TIMESTAMP('2007-07-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Celsiusg. 9', 'Stockholm', NULL, 'Sweden', '11230', 1.98);
INSERT INTO "invoices" VALUES (43, 53, TO_TIMESTAMP('2007-07-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '113 Lupus St', 'London', NULL, 'United Kingdom', 'SW1V 3EN', 1.98);
INSERT INTO "invoices" VALUES (44, 55, TO_TIMESTAMP('2007-07-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '421 Bourke Street', 'Sidney', 'NSW', 'Australia', '2010', 3.96);
INSERT INTO "invoices" VALUES (45, 59, TO_TIMESTAMP('2007-07-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '3,Raj Bhavan Road', 'Bangalore', NULL, 'India', '560001', 5.94);
INSERT INTO "invoices" VALUES (46, 6, TO_TIMESTAMP('2007-07-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rilská 3174/6', 'Prague', NULL, 'Czech Republic', '14300', 8.91);
INSERT INTO "invoices" VALUES (47, 15, TO_TIMESTAMP('2007-07-16 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '700 W Pender Street', 'Vancouver', 'BC', 'Canada', 'V6C 1G8', 13.86);
INSERT INTO "invoices" VALUES (48, 29, TO_TIMESTAMP('2007-07-24 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '796 Dundas Street West', 'Toronto', 'ON', 'Canada', 'M6J 1V1', 0.99);
INSERT INTO "invoices" VALUES (49, 30, TO_TIMESTAMP('2007-08-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '230 Elgin Street', 'Ottawa', 'ON', 'Canada', 'K2P 1L7', 1.98);
INSERT INTO "invoices" VALUES (50, 32, TO_TIMESTAMP('2007-08-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '696 Osborne Street', 'Winnipeg', 'MB', 'Canada', 'R3L 2B9', 1.98);
INSERT INTO "invoices" VALUES (51, 34, TO_TIMESTAMP('2007-08-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rua da Assunção 53', 'Lisbon', NULL, 'Portugal', NULL, 3.96);
INSERT INTO "invoices" VALUES (52, 38, TO_TIMESTAMP('2007-08-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Barbarossastraße 19', 'Berlin', NULL, 'Germany', '10779', 5.94);
INSERT INTO "invoices" VALUES (53, 44, TO_TIMESTAMP('2007-08-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Porthaninkatu 9', 'Helsinki', NULL, 'Finland', '00530', 8.91);
INSERT INTO "invoices" VALUES (54, 53, TO_TIMESTAMP('2007-08-16 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '113 Lupus St', 'London', NULL, 'United Kingdom', 'SW1V 3EN', 13.86);
INSERT INTO "invoices" VALUES (55, 8, TO_TIMESTAMP('2007-08-24 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Grétrystraat 63', 'Brussels', NULL, 'Belgium', '1000', 0.99);
INSERT INTO "invoices" VALUES (56, 9, TO_TIMESTAMP('2007-09-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Sønder Boulevard 51', 'Copenhagen', NULL, 'Denmark', '1720', 1.98);
INSERT INTO "invoices" VALUES (57, 11, TO_TIMESTAMP('2007-09-06 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Av. Paulista, 2022', 'São Paulo', 'SP', 'Brazil', '01310-200', 1.98);
INSERT INTO "invoices" VALUES (58, 13, TO_TIMESTAMP('2007-09-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Qe 7 Bloco G', 'Brasília', 'DF', 'Brazil', '71020-677', 3.96);
INSERT INTO "invoices" VALUES (59, 17, TO_TIMESTAMP('2007-09-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1 Microsoft Way', 'Redmond', 'WA', 'USA', '98052-8300', 5.94);
INSERT INTO "invoices" VALUES (60, 23, TO_TIMESTAMP('2007-09-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '69 Salem Street', 'Boston', 'MA', 'USA', '2113', 8.91);
INSERT INTO "invoices" VALUES (61, 32, TO_TIMESTAMP('2007-09-16 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '696 Osborne Street', 'Winnipeg', 'MB', 'Canada', 'R3L 2B9', 13.86);
INSERT INTO "invoices" VALUES (62, 46, TO_TIMESTAMP('2007-09-24 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '3 Chatham Street', 'Dublin', 'Dublin', 'Ireland', NULL, 0.99);
INSERT INTO "invoices" VALUES (63, 47, TO_TIMESTAMP('2007-10-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Via Degli Scipioni, 43', 'Rome', 'RM', 'Italy', '00192', 1.98);
INSERT INTO "invoices" VALUES (64, 49, TO_TIMESTAMP('2007-10-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Ordynacka 10', 'Warsaw', NULL, 'Poland', '00-358', 1.98);
INSERT INTO "invoices" VALUES (65, 51, TO_TIMESTAMP('2007-10-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Celsiusg. 9', 'Stockholm', NULL, 'Sweden', '11230', 3.96);
INSERT INTO "invoices" VALUES (66, 55, TO_TIMESTAMP('2007-10-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '421 Bourke Street', 'Sidney', 'NSW', 'Australia', '2010', 5.94);
INSERT INTO "invoices" VALUES (67, 2, TO_TIMESTAMP('2007-10-12 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Theodor-Heuss-Straße 34', 'Stuttgart', NULL, 'Germany', '70174', 8.91);
INSERT INTO "invoices" VALUES (68, 11, TO_TIMESTAMP('2007-10-17 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Av. Paulista, 2022', 'São Paulo', 'SP', 'Brazil', '01310-200', 13.86);
INSERT INTO "invoices" VALUES (69, 25, TO_TIMESTAMP('2007-10-25 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '319 N. Frances Street', 'Madison', 'WI', 'USA', '53703', 0.99);
INSERT INTO "invoices" VALUES (70, 26, TO_TIMESTAMP('2007-11-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2211 W Berry Street', 'Fort Worth', 'TX', 'USA', '76110', 1.98);
INSERT INTO "invoices" VALUES (71, 28, TO_TIMESTAMP('2007-11-07 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '302 S 700 E', 'Salt Lake City', 'UT', 'USA', '84102', 1.98);
INSERT INTO "invoices" VALUES (72, 30, TO_TIMESTAMP('2007-11-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '230 Elgin Street', 'Ottawa', 'ON', 'Canada', 'K2P 1L7', 3.96);
INSERT INTO "invoices" VALUES (73, 34, TO_TIMESTAMP('2007-11-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rua da Assunção 53', 'Lisbon', NULL, 'Portugal', NULL, 5.94);
INSERT INTO "invoices" VALUES (74, 40, TO_TIMESTAMP('2007-11-12 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '8, Rue Hanovre', 'Paris', NULL, 'France', '75002', 8.91);
INSERT INTO "invoices" VALUES (75, 49, TO_TIMESTAMP('2007-11-17 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Ordynacka 10', 'Warsaw', NULL, 'Poland', '00-358', 13.86);
INSERT INTO "invoices" VALUES (76, 4, TO_TIMESTAMP('2007-11-25 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Ullevålsveien 14', 'Oslo', NULL, 'Norway', '0171', 0.99);
INSERT INTO "invoices" VALUES (77, 5, TO_TIMESTAMP('2007-12-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Klanova 9/506', 'Prague', NULL, 'Czech Republic', '14700', 1.98);
INSERT INTO "invoices" VALUES (78, 7, TO_TIMESTAMP('2007-12-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rotenturmstraße 4, 1010 Innere Stadt', 'Vienne', NULL, 'Austria', '1010', 1.98);
INSERT INTO "invoices" VALUES (79, 9, TO_TIMESTAMP('2007-12-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Sønder Boulevard 51', 'Copenhagen', NULL, 'Denmark', '1720', 3.96);
INSERT INTO "invoices" VALUES (80, 13, TO_TIMESTAMP('2007-12-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Qe 7 Bloco G', 'Brasília', 'DF', 'Brazil', '71020-677', 5.94);
INSERT INTO "invoices" VALUES (81, 19, TO_TIMESTAMP('2007-12-13 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1 Infinite Loop', 'Cupertino', 'CA', 'USA', '95014', 8.91);
INSERT INTO "invoices" VALUES (82, 28, TO_TIMESTAMP('2007-12-18 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '302 S 700 E', 'Salt Lake City', 'UT', 'USA', '84102', 13.86);
INSERT INTO "invoices" VALUES (83, 42, TO_TIMESTAMP('2007-12-26 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '9, Place Louis Barthou', 'Bordeaux', NULL, 'France', '33000', 0.99);
INSERT INTO "invoices" VALUES (84, 43, TO_TIMESTAMP('2008-01-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '68, Rue Jouvence', 'Dijon', NULL, 'France', '21000', 1.98);
INSERT INTO "invoices" VALUES (85, 45, TO_TIMESTAMP('2008-01-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Erzsébet krt. 58.', 'Budapest', NULL, 'Hungary', 'H-1073', 1.98);
INSERT INTO "invoices" VALUES (86, 47, TO_TIMESTAMP('2008-01-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Via Degli Scipioni, 43', 'Rome', 'RM', 'Italy', '00192', 3.96);
INSERT INTO "invoices" VALUES (87, 51, TO_TIMESTAMP('2008-01-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Celsiusg. 9', 'Stockholm', NULL, 'Sweden', '11230', 6.94);
INSERT INTO "invoices" VALUES (88, 57, TO_TIMESTAMP('2008-01-13 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Calle Lira, 198', 'Santiago', NULL, 'Chile', NULL, 17.91);
INSERT INTO "invoices" VALUES (89, 7, TO_TIMESTAMP('2008-01-18 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Rotenturmstraße 4, 1010 Innere Stadt', 'Vienne', NULL, 'Austria', '1010', 18.86);
INSERT INTO "invoices" VALUES (90, 21, TO_TIMESTAMP('2008-01-26 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '801 W 4th Street', 'Reno', 'NV', 'USA', '89503', 0.99);
INSERT INTO "invoices" VALUES (91, 22, TO_TIMESTAMP('2008-02-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '120 S Orange Ave', 'Orlando', 'FL', 'USA', '32801', 1.98);
INSERT INTO "invoices" VALUES (92, 24, TO_TIMESTAMP('2008-02-08 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '162 E Superior Street', 'Chicago', 'IL', 'USA', '60611', 1.98);
INSERT INTO "invoices" VALUES (93, 26, TO_TIMESTAMP('2008-02-09 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '2211 W Berry Street', 'Fort Worth', 'TX', 'USA', '76110', 3.96);
INSERT INTO "invoices" VALUES (94, 30, TO_TIMESTAMP('2008-02-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '230 Elgin Street', 'Ottawa', 'ON', 'Canada', 'K2P 1L7', 5.94);
INSERT INTO "invoices" VALUES (95, 36, TO_TIMESTAMP('2008-02-13 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Tauentzienstraße 8', 'Berlin', NULL, 'Germany', '10789', 8.91);
INSERT INTO "invoices" VALUES (96, 45, TO_TIMESTAMP('2008-02-18 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Erzsébet krt. 58.', 'Budapest', NULL, 'Hungary', 'H-1073', 21.86);
INSERT INTO "invoices" VALUES (97, 59, TO_TIMESTAMP('2008-02-26 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '3,Raj Bhavan Road', 'Bangalore', NULL, 'India', '560001', 1.99);
INSERT INTO "invoices" VALUES (98, 1, TO_TIMESTAMP('2008-03-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Av. Brigadeiro Faria Lima, 2170', 'São José dos Campos', 'SP', 'Brazil', '12227-000', 3.98);
INSERT INTO "invoices" VALUES (99, 3, TO_TIMESTAMP('2008-03-10 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), '1498 rue Bélanger', 'Montréal', 'QC', 'Canada', 'H2G 1A7', 3.98);
INSERT INTO "invoices" VALUES (100, 5, TO_TIMESTAMP('2008-03-11 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Klanova 9/506', 'Prague', NULL, 'Czech Republic', '14700', 3.96);
INSERT INTO "invoices" VALUES (101, 9, TO_TIMESTAMP('2008-03-12 00:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'Sønder Boulevard 51', 'Copenhagen', NULL, 'Denmark', '1720', 5.94);

INSERT INTO "media_types" VALUES (1, 'MPEG audio file');
INSERT INTO "media_types" VALUES (2, 'Protected AAC audio file');
INSERT INTO "media_types" VALUES (3, 'Protected MPEG-4 video file');
INSERT INTO "media_types" VALUES (4, 'Purchased AAC audio file');
INSERT INTO "media_types" VALUES (5, 'AAC audio file');

INSERT INTO "playlist_tracks" VALUES (1, 3402);
INSERT INTO "playlist_tracks" VALUES (1, 3389);
INSERT INTO "playlist_tracks" VALUES (1, 3390);
INSERT INTO "playlist_tracks" VALUES (1, 3391);
INSERT INTO "playlist_tracks" VALUES (1, 3392);
INSERT INTO "playlist_tracks" VALUES (1, 3393);
INSERT INTO "playlist_tracks" VALUES (1, 3394);
INSERT INTO "playlist_tracks" VALUES (1, 3395);
INSERT INTO "playlist_tracks" VALUES (1, 3396);
INSERT INTO "playlist_tracks" VALUES (1, 3397);
INSERT INTO "playlist_tracks" VALUES (1, 3398);
INSERT INTO "playlist_tracks" VALUES (1, 3399);
INSERT INTO "playlist_tracks" VALUES (1, 3400);
INSERT INTO "playlist_tracks" VALUES (1, 3401);
INSERT INTO "playlist_tracks" VALUES (1, 3336);
INSERT INTO "playlist_tracks" VALUES (1, 3478);
INSERT INTO "playlist_tracks" VALUES (1, 3375);
INSERT INTO "playlist_tracks" VALUES (1, 3376);
INSERT INTO "playlist_tracks" VALUES (1, 3377);
INSERT INTO "playlist_tracks" VALUES (1, 3378);
INSERT INTO "playlist_tracks" VALUES (1, 3379);
INSERT INTO "playlist_tracks" VALUES (1, 3380);
INSERT INTO "playlist_tracks" VALUES (1, 3381);
INSERT INTO "playlist_tracks" VALUES (1, 3382);
INSERT INTO "playlist_tracks" VALUES (1, 3383);
INSERT INTO "playlist_tracks" VALUES (1, 3384);
INSERT INTO "playlist_tracks" VALUES (1, 3385);
INSERT INTO "playlist_tracks" VALUES (1, 3386);
INSERT INTO "playlist_tracks" VALUES (1, 3387);
INSERT INTO "playlist_tracks" VALUES (1, 3388);
INSERT INTO "playlist_tracks" VALUES (1, 3365);
INSERT INTO "playlist_tracks" VALUES (1, 3366);
INSERT INTO "playlist_tracks" VALUES (1, 3367);
INSERT INTO "playlist_tracks" VALUES (1, 3368);
INSERT INTO "playlist_tracks" VALUES (1, 3369);
INSERT INTO "playlist_tracks" VALUES (1, 3370);
INSERT INTO "playlist_tracks" VALUES (1, 3371);
INSERT INTO "playlist_tracks" VALUES (1, 3372);
INSERT INTO "playlist_tracks" VALUES (1, 3373);
INSERT INTO "playlist_tracks" VALUES (1, 3374);
INSERT INTO "playlist_tracks" VALUES (1, 99);
INSERT INTO "playlist_tracks" VALUES (1, 100);
INSERT INTO "playlist_tracks" VALUES (1, 101);
INSERT INTO "playlist_tracks" VALUES (1, 102);
INSERT INTO "playlist_tracks" VALUES (1, 103);
INSERT INTO "playlist_tracks" VALUES (1, 104);
INSERT INTO "playlist_tracks" VALUES (1, 105);
INSERT INTO "playlist_tracks" VALUES (1, 106);
INSERT INTO "playlist_tracks" VALUES (1, 107);
INSERT INTO "playlist_tracks" VALUES (1, 108);
INSERT INTO "playlist_tracks" VALUES (1, 109);
INSERT INTO "playlist_tracks" VALUES (1, 110);
INSERT INTO "playlist_tracks" VALUES (1, 166);
INSERT INTO "playlist_tracks" VALUES (1, 167);
INSERT INTO "playlist_tracks" VALUES (1, 168);
INSERT INTO "playlist_tracks" VALUES (1, 169);
INSERT INTO "playlist_tracks" VALUES (1, 170);
INSERT INTO "playlist_tracks" VALUES (1, 171);
INSERT INTO "playlist_tracks" VALUES (1, 172);
INSERT INTO "playlist_tracks" VALUES (1, 173);
INSERT INTO "playlist_tracks" VALUES (1, 174);
INSERT INTO "playlist_tracks" VALUES (1, 175);
INSERT INTO "playlist_tracks" VALUES (1, 176);
INSERT INTO "playlist_tracks" VALUES (1, 177);
INSERT INTO "playlist_tracks" VALUES (1, 178);
INSERT INTO "playlist_tracks" VALUES (1, 179);
INSERT INTO "playlist_tracks" VALUES (1, 180);
INSERT INTO "playlist_tracks" VALUES (1, 181);
INSERT INTO "playlist_tracks" VALUES (1, 182);
INSERT INTO "playlist_tracks" VALUES (1, 2591);
INSERT INTO "playlist_tracks" VALUES (1, 2592);
INSERT INTO "playlist_tracks" VALUES (1, 2593);
INSERT INTO "playlist_tracks" VALUES (1, 2594);
INSERT INTO "playlist_tracks" VALUES (1, 2595);
INSERT INTO "playlist_tracks" VALUES (1, 2596);
INSERT INTO "playlist_tracks" VALUES (1, 2597);
INSERT INTO "playlist_tracks" VALUES (1, 2598);
INSERT INTO "playlist_tracks" VALUES (1, 2599);
INSERT INTO "playlist_tracks" VALUES (1, 2600);
INSERT INTO "playlist_tracks" VALUES (1, 2601);
INSERT INTO "playlist_tracks" VALUES (1, 2602);
INSERT INTO "playlist_tracks" VALUES (1, 2603);
INSERT INTO "playlist_tracks" VALUES (1, 2604);
INSERT INTO "playlist_tracks" VALUES (1, 2605);
INSERT INTO "playlist_tracks" VALUES (1, 2606);
INSERT INTO "playlist_tracks" VALUES (1, 2607);
INSERT INTO "playlist_tracks" VALUES (1, 2608);
INSERT INTO "playlist_tracks" VALUES (1, 923);
INSERT INTO "playlist_tracks" VALUES (1, 924);
INSERT INTO "playlist_tracks" VALUES (1, 925);
INSERT INTO "playlist_tracks" VALUES (1, 926);
INSERT INTO "playlist_tracks" VALUES (1, 927);
INSERT INTO "playlist_tracks" VALUES (1, 928);
INSERT INTO "playlist_tracks" VALUES (1, 929);
INSERT INTO "playlist_tracks" VALUES (1, 930);
INSERT INTO "playlist_tracks" VALUES (1, 931);
INSERT INTO "playlist_tracks" VALUES (1, 932);
INSERT INTO "playlist_tracks" VALUES (1, 933);
INSERT INTO "playlist_tracks" VALUES (1, 934);
INSERT INTO "playlist_tracks" VALUES (1, 935);
INSERT INTO "playlist_tracks" VALUES (1, 936);

INSERT INTO "playlists" VALUES (1, 'Music');
INSERT INTO "playlists" VALUES (2, 'Movies');
INSERT INTO "playlists" VALUES (3, 'TV Shows');
INSERT INTO "playlists" VALUES (4, 'Audiobooks');
INSERT INTO "playlists" VALUES (5, '90’s Music');
INSERT INTO "playlists" VALUES (6, 'Audiobooks');
INSERT INTO "playlists" VALUES (7, 'Movies');
INSERT INTO "playlists" VALUES (8, 'Music');
INSERT INTO "playlists" VALUES (9, 'Music Videos');
INSERT INTO "playlists" VALUES (10, 'TV Shows');
INSERT INTO "playlists" VALUES (11, 'Brazilian Music');
INSERT INTO "playlists" VALUES (12, 'Classical');
INSERT INTO "playlists" VALUES (13, 'Classical 101 - Deep Cuts');
INSERT INTO "playlists" VALUES (14, 'Classical 101 - Next Steps');
INSERT INTO "playlists" VALUES (15, 'Classical 101 - The Basics');
INSERT INTO "playlists" VALUES (16, 'Grunge');
INSERT INTO "playlists" VALUES (17, 'Heavy Metal Classic');
INSERT INTO "playlists" VALUES (18, 'On-The-Go 1');

INSERT INTO "tracks" VALUES (1, 'For Those About To Rock (We Salute You)', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 343719, 11170334, 0.99);
INSERT INTO "tracks" VALUES (2, 'Balls to the Wall', 2, 2, 1, NULL, 342562, 5510424, 0.99);
INSERT INTO "tracks" VALUES (3, 'Fast As a Shark', 3, 2, 1, 'F. Baltes, S. Kaufman, U. Dirkscneider & W. Hoffman', 230619, 3990994, 0.99);
INSERT INTO "tracks" VALUES (4, 'Restless and Wild', 3, 2, 1, 'F. Baltes, R.A. Smith-Diesel, S. Kaufman, U. Dirkscneider & W. Hoffman', 252051, 4331779, 0.99);
INSERT INTO "tracks" VALUES (5, 'Princess of the Dawn', 3, 2, 1, 'Deaffy & R.A. Smith-Diesel', 375418, 6290521, 0.99);
INSERT INTO "tracks" VALUES (6, 'Put The Finger On You', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 205662, 6713451, 0.99);
INSERT INTO "tracks" VALUES (7, 'Let''s Get It Up', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 233926, 7636561, 0.99);
INSERT INTO "tracks" VALUES (8, 'Inject The Venom', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 210834, 6852860, 0.99);
INSERT INTO "tracks" VALUES (9, 'Snowballed', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 203102, 6599424, 0.99);
INSERT INTO "tracks" VALUES (10, 'Evil Walks', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 263497, 8611245, 0.99);
INSERT INTO "tracks" VALUES (11, 'C.O.D.', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 199836, 6566314, 0.99);
INSERT INTO "tracks" VALUES (12, 'Breaking The Rules', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 263288, 8596840, 0.99);
INSERT INTO "tracks" VALUES (13, 'Night Of The Long Knives', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 205688, 6706347, 0.99);
INSERT INTO "tracks" VALUES (14, 'Spellbound', 1, 1, 1, 'Angus Young, Malcolm Young, Brian Johnson', 270863, 8817038, 0.99);
INSERT INTO "tracks" VALUES (15, 'Go Down', 4, 1, 1, 'AC/DC', 331180, 10847611, 0.99);
INSERT INTO "tracks" VALUES (16, 'Dog Eat Dog', 4, 1, 1, 'AC/DC', 215196, 7032162, 0.99);
INSERT INTO "tracks" VALUES (17, 'Let There Be Rock', 4, 1, 1, 'AC/DC', 366654, 12021261, 0.99);
INSERT INTO "tracks" VALUES (18, 'Bad Boy Boogie', 4, 1, 1, 'AC/DC', 267728, 8776140, 0.99);
INSERT INTO "tracks" VALUES (19, 'Problem Child', 4, 1, 1, 'AC/DC', 325041, 10617116, 0.99);
INSERT INTO "tracks" VALUES (20, 'Overdose', 4, 1, 1, 'AC/DC', 369319, 12066294, 0.99);
INSERT INTO "tracks" VALUES (21, 'Hell Ain''t A Bad Place To Be', 4, 1, 1, 'AC/DC', 254380, 8331286, 0.99);
INSERT INTO "tracks" VALUES (22, 'Whole Lotta Rosie', 4, 1, 1, 'AC/DC', 323761, 10547154, 0.99);
INSERT INTO "tracks" VALUES (23, 'Walk On Water', 5, 1, 1, 'Steven Tyler, Joe Perry, Jack Blades, Tommy Shaw', 295680, 9719579, 0.99);
INSERT INTO "tracks" VALUES (24, 'Love In An Elevator', 5, 1, 1, 'Steven Tyler, Joe Perry', 321828, 10552051, 0.99);
INSERT INTO "tracks" VALUES (25, 'Rag Doll', 5, 1, 1, 'Steven Tyler, Joe Perry, Jim Vallance, Holly Knight', 264698, 8675345, 0.99);
INSERT INTO "tracks" VALUES (26, 'What It Takes', 5, 1, 1, 'Steven Tyler, Joe Perry, Desmond Child', 310622, 10144730, 0.99);
INSERT INTO "tracks" VALUES (27, 'Dude (Looks Like A Lady)', 5, 1, 1, 'Steven Tyler, Joe Perry, Desmond Child', 264855, 8679940, 0.99);
INSERT INTO "tracks" VALUES (28, 'Janie''s Got A Gun', 5, 1, 1, 'Steven Tyler, Tom Hamilton', 330736, 10869391, 0.99);
INSERT INTO "tracks" VALUES (29, 'Cryin''', 5, 1, 1, 'Steven Tyler, Joe Perry, Taylor Rhodes', 309263, 10056995, 0.99);
INSERT INTO "tracks" VALUES (30, 'Amazing', 5, 1, 1, 'Steven Tyler, Richie Supa', 356519, 11616195, 0.99);
INSERT INTO "tracks" VALUES (31, 'Blind Man', 5, 1, 1, 'Steven Tyler, Joe Perry, Taylor Rhodes', 240718, 7877453, 0.99);
INSERT INTO "tracks" VALUES (32, 'Deuces Are Wild', 5, 1, 1, 'Steven Tyler, Jim Vallance', 215875, 7074167, 0.99);
INSERT INTO "tracks" VALUES (33, 'The Other Side', 5, 1, 1, 'Steven Tyler, Jim Vallance', 244375, 7983270, 0.99);
INSERT INTO "tracks" VALUES (34, 'Crazy', 5, 1, 1, 'Steven Tyler, Joe Perry, Desmond Child', 316656, 10402398, 0.99);
INSERT INTO "tracks" VALUES (35, 'Eat The Rich', 5, 1, 1, 'Steven Tyler, Joe Perry, Jim Vallance', 251036, 8262039, 0.99);
INSERT INTO "tracks" VALUES (36, 'Angel', 5, 1, 1, 'Steven Tyler, Desmond Child', 307617, 9989331, 0.99);
INSERT INTO "tracks" VALUES (37, 'Livin'' On The Edge', 5, 1, 1, 'Steven Tyler, Joe Perry, Mark Hudson', 381231, 12374569, 0.99);
INSERT INTO "tracks" VALUES (38, 'All I really Want', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 284891, 9375567, 0.99);
INSERT INTO "tracks" VALUES (39, 'You Oughta Know', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 249234, 8196916, 0.99);
INSERT INTO "tracks" VALUES (40, 'Perfect', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 188133, 6145404, 0.99);
INSERT INTO "tracks" VALUES (41, 'Hand In My Pocket', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 221570, 7224246, 0.99);
INSERT INTO "tracks" VALUES (42, 'Right Through You', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 176117, 5793082, 0.99);
INSERT INTO "tracks" VALUES (43, 'Forgiven', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 300355, 9753256, 0.99);
INSERT INTO "tracks" VALUES (44, 'You Learn', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 239699, 7824837, 0.99);
INSERT INTO "tracks" VALUES (45, 'Head Over Feet', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 267493, 8758008, 0.99);
INSERT INTO "tracks" VALUES (46, 'Mary Jane', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 280607, 9163588, 0.99);
INSERT INTO "tracks" VALUES (47, 'Ironic', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 229825, 7598866, 0.99);
INSERT INTO "tracks" VALUES (48, 'Not The Doctor', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 227631, 7604601, 0.99);
INSERT INTO "tracks" VALUES (49, 'Wake Up', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 293485, 9703359, 0.99);
INSERT INTO "tracks" VALUES (50, 'You Oughta Know (Alternate)', 6, 1, 1, 'Alanis Morissette & Glenn Ballard', 491885, 16008629, 0.99);
INSERT INTO "tracks" VALUES (51, 'We Die Young', 7, 1, 1, 'Jerry Cantrell', 152084, 4925362, 0.99);
INSERT INTO "tracks" VALUES (52, 'Man In The Box', 7, 1, 1, 'Jerry Cantrell, Layne Staley', 286641, 9310272, 0.99);
INSERT INTO "tracks" VALUES (53, 'Sea Of Sorrow', 7, 1, 1, 'Jerry Cantrell', 349831, 11316328, 0.99);
INSERT INTO "tracks" VALUES (54, 'Bleed The Freak', 7, 1, 1, 'Jerry Cantrell', 241946, 7847716, 0.99);
INSERT INTO "tracks" VALUES (55, 'I Can''t Remember', 7, 1, 1, 'Jerry Cantrell, Layne Staley', 222955, 7302550, 0.99);
INSERT INTO "tracks" VALUES (56, 'Love, Hate, Love', 7, 1, 1, 'Jerry Cantrell, Layne Staley', 387134, 12575396, 0.99);
INSERT INTO "tracks" VALUES (57, 'It Ain''t Like That', 7, 1, 1, 'Jerry Cantrell, Michael Starr, Sean Kinney', 277577, 8993793, 0.99);
INSERT INTO "tracks" VALUES (58, 'Sunshine', 7, 1, 1, 'Jerry Cantrell', 284969, 9216057, 0.99);
INSERT INTO "tracks" VALUES (59, 'Put You Down', 7, 1, 1, 'Jerry Cantrell', 196231, 6420530, 0.99);
INSERT INTO "tracks" VALUES (60, 'Confusion', 7, 1, 1, 'Jerry Cantrell, Michael Starr, Layne Staley', 344163, 11183647, 0.99);
INSERT INTO "tracks" VALUES (61, 'I Know Somethin (Bout You)', 7, 1, 1, 'Jerry Cantrell', 261955, 8497788, 0.99);
INSERT INTO "tracks" VALUES (62, 'real Thing', 7, 1, 1, 'Jerry Cantrell, Layne Staley', 243879, 7937731, 0.99);
INSERT INTO "tracks" VALUES (63, 'Desafinado', 8, 1, 2, NULL, 185338, 5990473, 0.99);
INSERT INTO "tracks" VALUES (64, 'Garota De Ipanema', 8, 1, 2, NULL, 285048, 9348428, 0.99);
INSERT INTO "tracks" VALUES (65, 'Samba De Uma Nota Só (One Note Samba)', 8, 1, 2, NULL, 137273, 4535401, 0.99);
INSERT INTO "tracks" VALUES (66, 'Por Causa De Você', 8, 1, 2, NULL, 169900, 5536496, 0.99);
INSERT INTO "tracks" VALUES (67, 'Ligia', 8, 1, 2, NULL, 251977, 8226934, 0.99);
INSERT INTO "tracks" VALUES (68, 'Fotografia', 8, 1, 2, NULL, 129227, 4198774, 0.99);
INSERT INTO "tracks" VALUES (69, 'Dindi (Dindi)', 8, 1, 2, NULL, 253178, 8149148, 0.99);
INSERT INTO "tracks" VALUES (70, 'Se Todos Fossem Iguais A Você (Instrumental)', 8, 1, 2, NULL, 134948, 4393377, 0.99);
INSERT INTO "tracks" VALUES (71, 'Falando De Amor', 8, 1, 2, NULL, 219663, 7121735, 0.99);
INSERT INTO "tracks" VALUES (72, 'Angela', 8, 1, 2, NULL, 169508, 5574957, 0.99);
INSERT INTO "tracks" VALUES (73, 'Corcovado (Quiet Nights Of Quiet Stars)', 8, 1, 2, NULL, 205662, 6687994, 0.99);
INSERT INTO "tracks" VALUES (74, 'Outra Vez', 8, 1, 2, NULL, 126511, 4110053, 0.99);
INSERT INTO "tracks" VALUES (75, 'O Boto (Bôto)', 8, 1, 2, NULL, 366837, 12089673, 0.99);
INSERT INTO "tracks" VALUES (76, 'Canta, Canta Mais', 8, 1, 2, NULL, 271856, 8719426, 0.99);
INSERT INTO "tracks" VALUES (77, 'Enter Sandman', 9, 1, 3, 'Apocalyptica', 221701, 7286305, 0.99);
INSERT INTO "tracks" VALUES (78, 'Master Of Puppets', 9, 1, 3, 'Apocalyptica', 436453, 14375310, 0.99);
INSERT INTO "tracks" VALUES (79, 'Harvester Of Sorrow', 9, 1, 3, 'Apocalyptica', 374543, 12372536, 0.99);
INSERT INTO "tracks" VALUES (80, 'The Unforgiven', 9, 1, 3, 'Apocalyptica', 322925, 10422447, 0.99);
INSERT INTO "tracks" VALUES (81, 'Sad But True', 9, 1, 3, 'Apocalyptica', 288208, 9405526, 0.99);
INSERT INTO "tracks" VALUES (82, 'Creeping Death', 9, 1, 3, 'Apocalyptica', 308035, 10110980, 0.99);
INSERT INTO "tracks" VALUES (83, 'Wherever I May Roam', 9, 1, 3, 'Apocalyptica', 369345, 12033110, 0.99);
INSERT INTO "tracks" VALUES (84, 'Welcome Home (Sanitarium)', 9, 1, 3, 'Apocalyptica', 350197, 11406431, 0.99);
INSERT INTO "tracks" VALUES (85, 'Cochise', 10, 1, 1, 'Audioslave/Chris Cornell', 222380, 5339931, 0.99);
INSERT INTO "tracks" VALUES (86, 'Show Me How to Live', 10, 1, 1, 'Audioslave/Chris Cornell', 277890, 6672176, 0.99);
INSERT INTO "tracks" VALUES (87, 'Gasoline', 10, 1, 1, 'Audioslave/Chris Cornell', 279457, 6709793, 0.99);
INSERT INTO "tracks" VALUES (88, 'What You Are', 10, 1, 1, 'Audioslave/Chris Cornell', 249391, 5988186, 0.99);
INSERT INTO "tracks" VALUES (89, 'Like a Stone', 10, 1, 1, 'Audioslave/Chris Cornell', 294034, 7059624, 0.99);
INSERT INTO "tracks" VALUES (90, 'Set It Off', 10, 1, 1, 'Audioslave/Chris Cornell', 263262, 6321091, 0.99);
INSERT INTO "tracks" VALUES (91, 'Shadow on the Sun', 10, 1, 1, 'Audioslave/Chris Cornell', 343457, 8245793, 0.99);
INSERT INTO "tracks" VALUES (92, 'I am the Highway', 10, 1, 1, 'Audioslave/Chris Cornell', 334942, 8041411, 0.99);
INSERT INTO "tracks" VALUES (93, 'Exploder', 10, 1, 1, 'Audioslave/Chris Cornell', 206053, 4948095, 0.99);
INSERT INTO "tracks" VALUES (94, 'Hypnotize', 10, 1, 1, 'Audioslave/Chris Cornell', 206628, 4961887, 0.99);
INSERT INTO "tracks" VALUES (95, 'Bring''em Back Alive', 10, 1, 1, 'Audioslave/Chris Cornell', 329534, 7911634, 0.99);
INSERT INTO "tracks" VALUES (96, 'Light My Way', 10, 1, 1, 'Audioslave/Chris Cornell', 303595, 7289084, 0.99);
INSERT INTO "tracks" VALUES (97, 'Getaway Car', 10, 1, 1, 'Audioslave/Chris Cornell', 299598, 7193162, 0.99);
INSERT INTO "tracks" VALUES (98, 'The Last Remaining Light', 10, 1, 1, 'Audioslave/Chris Cornell', 317492, 7622615, 0.99);
INSERT INTO "tracks" VALUES (99, 'Your Time Has Come', 11, 1, 4, 'Cornell, Commerford, Morello, Wilk', 255529, 8273592, 0.99);
INSERT INTO "tracks" VALUES (100, 'Out Of Exile', 11, 1, 4, 'Cornell, Commerford, Morello, Wilk', 291291, 9506571, 0.99);
INSERT INTO "tracks" VALUES (101, 'Be Yourself', 11, 1, 4, 'Cornell, Commerford, Morello, Wilk', 279484, 9106160, 0.99);
