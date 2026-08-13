CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location VARCHAR(50),
    head_doctor VARCHAR(50),
    budget DECIMAL(12,2),
    established_year INT,
    building VARCHAR(30),
    floor_no INT
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(60),
    gender VARCHAR(10),
    age INT,
    specialization VARCHAR(50),
    qualification VARCHAR(50),
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2),
    experience INT,
    joining_date DATE,
    shift VARCHAR(20),
    consultation_fee DECIMAL(10,2),
    rating DECIMAL(3,1),
    department_id INT REFERENCES Departments(department_id)
);

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(60),
    gender VARCHAR(10),
    age INT,
    city VARCHAR(50),
    blood_group VARCHAR(5),
    disease VARCHAR(50),
    admission_date DATE,
    discharge_date DATE,
    admission_time TIME,
    discharge_time TIME,
    bill_amount DECIMAL(10,2),
    insurance_provider VARCHAR(40),
    payment_status VARCHAR(20),
    doctor_id INT REFERENCES Doctors(doctor_id)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT REFERENCES Patients(patient_id),
    doctor_id INT REFERENCES Doctors(doctor_id),
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(20),
    consultation_fee DECIMAL(10,2),
    follow_up VARCHAR(5),
    room_no INT,
    booking_source VARCHAR(20)
);

INSERT INTO Departments VALUES (1,'Cardiology 1','Kolkata','Head Doctor 1',510000,2001,'Block 1',1);
INSERT INTO Departments VALUES (2,'Neurology 2','Delhi','Head Doctor 2',520000,2002,'Block 2',2);
INSERT INTO Departments VALUES (3,'Orthopedics 3','Mumbai','Head Doctor 3',530000,2003,'Block 3',3);
INSERT INTO Departments VALUES (4,'Pediatrics 4','Chennai','Head Doctor 4',540000,2004,'Block 4',4);
INSERT INTO Departments VALUES (5,'Oncology 5','Hyderabad','Head Doctor 5',550000,2005,'Block 5',5);
INSERT INTO Departments VALUES (6,'Dermatology 6','Kolkata','Head Doctor 6',560000,2006,'Block 1',6);
INSERT INTO Departments VALUES (7,'ENT 7','Delhi','Head Doctor 7',570000,2007,'Block 2',7);
INSERT INTO Departments VALUES (8,'Radiology 8','Mumbai','Head Doctor 8',580000,2008,'Block 3',8);
INSERT INTO Departments VALUES (9,'Emergency 9','Chennai','Head Doctor 9',590000,2009,'Block 4',1);
INSERT INTO Departments VALUES (10,'General Medicine 10','Hyderabad','Head Doctor 10',600000,2010,'Block 5',2);
INSERT INTO Departments VALUES (11,'Cardiology 11','Kolkata','Head Doctor 11',610000,2011,'Block 1',3);
INSERT INTO Departments VALUES (12,'Neurology 12','Delhi','Head Doctor 12',620000,2012,'Block 2',4);
INSERT INTO Departments VALUES (13,'Orthopedics 13','Mumbai','Head Doctor 13',630000,2013,'Block 3',5);
INSERT INTO Departments VALUES (14,'Pediatrics 14','Chennai','Head Doctor 14',640000,2014,'Block 4',6);
INSERT INTO Departments VALUES (15,'Oncology 15','Hyderabad','Head Doctor 15',650000,2015,'Block 5',7);
INSERT INTO Departments VALUES (16,'Dermatology 16','Kolkata','Head Doctor 16',660000,2016,'Block 1',8);
INSERT INTO Departments VALUES (17,'ENT 17','Delhi','Head Doctor 17',670000,2017,'Block 2',1);
INSERT INTO Departments VALUES (18,'Radiology 18','Mumbai','Head Doctor 18',680000,2018,'Block 3',2);
INSERT INTO Departments VALUES (19,'Emergency 19','Chennai','Head Doctor 19',690000,2019,'Block 4',3);
INSERT INTO Departments VALUES (20,'General Medicine 20','Hyderabad','Head Doctor 20',700000,2000,'Block 5',4);
INSERT INTO Departments VALUES (21,'Cardiology 21','Kolkata','Head Doctor 21',710000,2001,'Block 1',5);
INSERT INTO Departments VALUES (22,'Neurology 22','Delhi','Head Doctor 22',720000,2002,'Block 2',6);
INSERT INTO Departments VALUES (23,'Orthopedics 23','Mumbai','Head Doctor 23',730000,2003,'Block 3',7);
INSERT INTO Departments VALUES (24,'Pediatrics 24','Chennai','Head Doctor 24',740000,2004,'Block 4',8);
INSERT INTO Departments VALUES (25,'Oncology 25','Hyderabad','Head Doctor 25',750000,2005,'Block 5',1);
INSERT INTO Departments VALUES (26,'Dermatology 26','Kolkata','Head Doctor 26',760000,2006,'Block 1',2);
INSERT INTO Departments VALUES (27,'ENT 27','Delhi','Head Doctor 27',770000,2007,'Block 2',3);
INSERT INTO Departments VALUES (28,'Radiology 28','Mumbai','Head Doctor 28',780000,2008,'Block 3',4);
INSERT INTO Departments VALUES (29,'Emergency 29','Chennai','Head Doctor 29',790000,2009,'Block 4',5);
INSERT INTO Departments VALUES (30,'General Medicine 30','Hyderabad','Head Doctor 30',800000,2010,'Block 5',6);
INSERT INTO Departments VALUES (31,'Cardiology 31','Kolkata','Head Doctor 31',810000,2011,'Block 1',7);
INSERT INTO Departments VALUES (32,'Neurology 32','Delhi','Head Doctor 32',820000,2012,'Block 2',8);
INSERT INTO Departments VALUES (33,'Orthopedics 33','Mumbai','Head Doctor 33',830000,2013,'Block 3',1);
INSERT INTO Departments VALUES (34,'Pediatrics 34','Chennai','Head Doctor 34',840000,2014,'Block 4',2);
INSERT INTO Departments VALUES (35,'Oncology 35','Hyderabad','Head Doctor 35',850000,2015,'Block 5',3);
INSERT INTO Departments VALUES (36,'Dermatology 36','Kolkata','Head Doctor 36',860000,2016,'Block 1',4);
INSERT INTO Departments VALUES (37,'ENT 37','Delhi','Head Doctor 37',870000,2017,'Block 2',5);
INSERT INTO Departments VALUES (38,'Radiology 38','Mumbai','Head Doctor 38',880000,2018,'Block 3',6);
INSERT INTO Departments VALUES (39,'Emergency 39','Chennai','Head Doctor 39',890000,2019,'Block 4',7);
INSERT INTO Departments VALUES (40,'General Medicine 40','Hyderabad','Head Doctor 40',900000,2000,'Block 5',8);
INSERT INTO Departments VALUES (41,'Cardiology 41','Kolkata','Head Doctor 41',910000,2001,'Block 1',1);
INSERT INTO Departments VALUES (42,'Neurology 42','Delhi','Head Doctor 42',920000,2002,'Block 2',2);
INSERT INTO Departments VALUES (43,'Orthopedics 43','Mumbai','Head Doctor 43',930000,2003,'Block 3',3);
INSERT INTO Departments VALUES (44,'Pediatrics 44','Chennai','Head Doctor 44',940000,2004,'Block 4',4);
INSERT INTO Departments VALUES (45,'Oncology 45','Hyderabad','Head Doctor 45',950000,2005,'Block 5',5);
INSERT INTO Departments VALUES (46,'Dermatology 46','Kolkata','Head Doctor 46',960000,2006,'Block 1',6);
INSERT INTO Departments VALUES (47,'ENT 47','Delhi','Head Doctor 47',970000,2007,'Block 2',7);
INSERT INTO Departments VALUES (48,'Radiology 48','Mumbai','Head Doctor 48',980000,2008,'Block 3',8);
INSERT INTO Departments VALUES (49,'Emergency 49','Chennai','Head Doctor 49',990000,2009,'Block 4',1);
INSERT INTO Departments VALUES (50,'General Medicine 50','Hyderabad','Head Doctor 50',1000000,2010,'Block 5',2);
INSERT INTO Departments VALUES (51,'Cardiology 51','Kolkata','Head Doctor 51',1010000,2011,'Block 1',3);
INSERT INTO Departments VALUES (52,'Neurology 52','Delhi','Head Doctor 52',1020000,2012,'Block 2',4);
INSERT INTO Departments VALUES (53,'Orthopedics 53','Mumbai','Head Doctor 53',1030000,2013,'Block 3',5);
INSERT INTO Departments VALUES (54,'Pediatrics 54','Chennai','Head Doctor 54',1040000,2014,'Block 4',6);
INSERT INTO Departments VALUES (55,'Oncology 55','Hyderabad','Head Doctor 55',1050000,2015,'Block 5',7);
INSERT INTO Departments VALUES (56,'Dermatology 56','Kolkata','Head Doctor 56',1060000,2016,'Block 1',8);
INSERT INTO Departments VALUES (57,'ENT 57','Delhi','Head Doctor 57',1070000,2017,'Block 2',1);
INSERT INTO Departments VALUES (58,'Radiology 58','Mumbai','Head Doctor 58',1080000,2018,'Block 3',2);
INSERT INTO Departments VALUES (59,'Emergency 59','Chennai','Head Doctor 59',1090000,2019,'Block 4',3);
INSERT INTO Departments VALUES (60,'General Medicine 60','Hyderabad','Head Doctor 60',1100000,2000,'Block 5',4);
INSERT INTO Departments VALUES (61,'Cardiology 61','Kolkata','Head Doctor 61',1110000,2001,'Block 1',5);
INSERT INTO Departments VALUES (62,'Neurology 62','Delhi','Head Doctor 62',1120000,2002,'Block 2',6);
INSERT INTO Departments VALUES (63,'Orthopedics 63','Mumbai','Head Doctor 63',1130000,2003,'Block 3',7);
INSERT INTO Departments VALUES (64,'Pediatrics 64','Chennai','Head Doctor 64',1140000,2004,'Block 4',8);
INSERT INTO Departments VALUES (65,'Oncology 65','Hyderabad','Head Doctor 65',1150000,2005,'Block 5',1);
INSERT INTO Departments VALUES (66,'Dermatology 66','Kolkata','Head Doctor 66',1160000,2006,'Block 1',2);
INSERT INTO Departments VALUES (67,'ENT 67','Delhi','Head Doctor 67',1170000,2007,'Block 2',3);
INSERT INTO Departments VALUES (68,'Radiology 68','Mumbai','Head Doctor 68',1180000,2008,'Block 3',4);
INSERT INTO Departments VALUES (69,'Emergency 69','Chennai','Head Doctor 69',1190000,2009,'Block 4',5);
INSERT INTO Departments VALUES (70,'General Medicine 70','Hyderabad','Head Doctor 70',1200000,2010,'Block 5',6);
INSERT INTO Departments VALUES (71,'Cardiology 71','Kolkata','Head Doctor 71',1210000,2011,'Block 1',7);
INSERT INTO Departments VALUES (72,'Neurology 72','Delhi','Head Doctor 72',1220000,2012,'Block 2',8);
INSERT INTO Departments VALUES (73,'Orthopedics 73','Mumbai','Head Doctor 73',1230000,2013,'Block 3',1);
INSERT INTO Departments VALUES (74,'Pediatrics 74','Chennai','Head Doctor 74',1240000,2014,'Block 4',2);
INSERT INTO Departments VALUES (75,'Oncology 75','Hyderabad','Head Doctor 75',1250000,2015,'Block 5',3);
INSERT INTO Departments VALUES (76,'Dermatology 76','Kolkata','Head Doctor 76',1260000,2016,'Block 1',4);
INSERT INTO Departments VALUES (77,'ENT 77','Delhi','Head Doctor 77',1270000,2017,'Block 2',5);
INSERT INTO Departments VALUES (78,'Radiology 78','Mumbai','Head Doctor 78',1280000,2018,'Block 3',6);
INSERT INTO Departments VALUES (79,'Emergency 79','Chennai','Head Doctor 79',1290000,2019,'Block 4',7);
INSERT INTO Departments VALUES (80,'General Medicine 80','Hyderabad','Head Doctor 80',1300000,2000,'Block 5',8);
INSERT INTO Departments VALUES (81,'Cardiology 81','Kolkata','Head Doctor 81',1310000,2001,'Block 1',1);
INSERT INTO Departments VALUES (82,'Neurology 82','Delhi','Head Doctor 82',1320000,2002,'Block 2',2);
INSERT INTO Departments VALUES (83,'Orthopedics 83','Mumbai','Head Doctor 83',1330000,2003,'Block 3',3);
INSERT INTO Departments VALUES (84,'Pediatrics 84','Chennai','Head Doctor 84',1340000,2004,'Block 4',4);
INSERT INTO Departments VALUES (85,'Oncology 85','Hyderabad','Head Doctor 85',1350000,2005,'Block 5',5);
INSERT INTO Departments VALUES (86,'Dermatology 86','Kolkata','Head Doctor 86',1360000,2006,'Block 1',6);
INSERT INTO Departments VALUES (87,'ENT 87','Delhi','Head Doctor 87',1370000,2007,'Block 2',7);
INSERT INTO Departments VALUES (88,'Radiology 88','Mumbai','Head Doctor 88',1380000,2008,'Block 3',8);
INSERT INTO Departments VALUES (89,'Emergency 89','Chennai','Head Doctor 89',1390000,2009,'Block 4',1);
INSERT INTO Departments VALUES (90,'General Medicine 90','Hyderabad','Head Doctor 90',1400000,2010,'Block 5',2);
INSERT INTO Departments VALUES (91,'Cardiology 91','Kolkata','Head Doctor 91',1410000,2011,'Block 1',3);
INSERT INTO Departments VALUES (92,'Neurology 92','Delhi','Head Doctor 92',1420000,2012,'Block 2',4);
INSERT INTO Departments VALUES (93,'Orthopedics 93','Mumbai','Head Doctor 93',1430000,2013,'Block 3',5);
INSERT INTO Departments VALUES (94,'Pediatrics 94','Chennai','Head Doctor 94',1440000,2014,'Block 4',6);
INSERT INTO Departments VALUES (95,'Oncology 95','Hyderabad','Head Doctor 95',1450000,2015,'Block 5',7);
INSERT INTO Departments VALUES (96,'Dermatology 96','Kolkata','Head Doctor 96',1460000,2016,'Block 1',8);
INSERT INTO Departments VALUES (97,'ENT 97','Delhi','Head Doctor 97',1470000,2017,'Block 2',1);
INSERT INTO Departments VALUES (98,'Radiology 98','Mumbai','Head Doctor 98',1480000,2018,'Block 3',2);
INSERT INTO Departments VALUES (99,'Emergency 99','Chennai','Head Doctor 99',1490000,2019,'Block 4',3);
INSERT INTO Departments VALUES (100,'General Medicine 100','Hyderabad','Head Doctor 100',1500000,2000,'Block 5',4);


INSERT INTO Doctors VALUES (1,'Doctor 1','Female',31,'Cardiology','MD',71200,5050,2,'2011-02-02','Evening',510,3.6,1);
INSERT INTO Doctors VALUES (2,'Doctor 2','Male',32,'Neurology','MS',72400,5100,3,'2012-03-03','Night',520,3.7,2);
INSERT INTO Doctors VALUES (3,'Doctor 3','Female',33,'Orthopedics','DM',73600,5150,4,'2013-04-04','Morning',530,3.8,3);
INSERT INTO Doctors VALUES (4,'Doctor 4','Male',34,'Pediatrics','MBBS',74800,5200,5,'2014-05-05','Evening',540,3.9,4);
INSERT INTO Doctors VALUES (5,'Doctor 5','Female',35,'Oncology','MD',76000,5250,6,'2015-06-06','Night',550,4.0,5);
INSERT INTO Doctors VALUES (6,'Doctor 6','Male',36,'ENT','MS',77200,5300,7,'2016-07-07','Morning',560,4.1,6);
INSERT INTO Doctors VALUES (7,'Doctor 7','Female',37,'Dermatology','DM',78400,5350,8,'2017-08-08','Evening',570,4.2,7);
INSERT INTO Doctors VALUES (8,'Doctor 8','Male',38,'Radiology','MBBS',79600,5400,9,'2018-09-09','Night',580,4.3,8);
INSERT INTO Doctors VALUES (9,'Doctor 9','Female',39,'General Medicine','MD',80800,5450,10,'2019-10-10','Morning',590,4.4,9);
INSERT INTO Doctors VALUES (10,'Doctor 10','Male',40,'Emergency','MS',82000,5500,11,'2020-11-11','Evening',600,4.5,10);
INSERT INTO Doctors VALUES (11,'Doctor 11','Female',41,'Cardiology','DM',83200,5550,12,'2021-12-12','Night',610,4.6,11);
INSERT INTO Doctors VALUES (12,'Doctor 12','Male',42,'Neurology','MBBS',84400,5600,13,'2022-01-13','Morning',620,4.7,12);
INSERT INTO Doctors VALUES (13,'Doctor 13','Female',43,'Orthopedics','MD',85600,5650,14,'2023-02-14','Evening',630,4.8,13);
INSERT INTO Doctors VALUES (14,'Doctor 14','Male',44,'Pediatrics','MS',86800,5700,15,'2010-03-15','Night',640,4.9,14);
INSERT INTO Doctors VALUES (15,'Doctor 15','Female',45,'Oncology','DM',88000,5750,16,'2011-04-16','Morning',650,3.5,15);
INSERT INTO Doctors VALUES (16,'Doctor 16','Male',46,'ENT','MBBS',89200,5800,17,'2012-05-17','Evening',660,3.6,16);
INSERT INTO Doctors VALUES (17,'Doctor 17','Female',47,'Dermatology','MD',90400,5850,18,'2013-06-18','Night',670,3.7,17);
INSERT INTO Doctors VALUES (18,'Doctor 18','Male',48,'Radiology','MS',91600,5900,19,'2014-07-19','Morning',680,3.8,18);
INSERT INTO Doctors VALUES (19,'Doctor 19','Female',49,'General Medicine','DM',92800,5950,20,'2015-08-20','Evening',690,3.9,19);
INSERT INTO Doctors VALUES (20,'Doctor 20','Male',50,'Emergency','MBBS',94000,6000,1,'2016-09-21','Night',700,4.0,20);
INSERT INTO Doctors VALUES (21,'Doctor 21','Female',51,'Cardiology','MD',95200,6050,2,'2017-10-22','Morning',710,4.1,21);
INSERT INTO Doctors VALUES (22,'Doctor 22','Male',52,'Neurology','MS',96400,6100,3,'2018-11-23','Evening',720,4.2,22);
INSERT INTO Doctors VALUES (23,'Doctor 23','Female',53,'Orthopedics','DM',97600,6150,4,'2019-12-24','Night',730,4.3,23);
INSERT INTO Doctors VALUES (24,'Doctor 24','Male',54,'Pediatrics','MBBS',98800,6200,5,'2020-01-25','Morning',740,4.4,24);
INSERT INTO Doctors VALUES (25,'Doctor 25','Female',30,'Oncology','MD',100000,6250,6,'2021-02-26','Evening',750,4.5,25);
INSERT INTO Doctors VALUES (26,'Doctor 26','Male',31,'ENT','MS',101200,6300,7,'2022-03-27','Night',760,4.6,26);
INSERT INTO Doctors VALUES (27,'Doctor 27','Female',32,'Dermatology','DM',102400,6350,8,'2023-04-28','Morning',770,4.7,27);
INSERT INTO Doctors VALUES (28,'Doctor 28','Male',33,'Radiology','MBBS',103600,6400,9,'2010-05-01','Evening',780,4.8,28);
INSERT INTO Doctors VALUES (29,'Doctor 29','Female',34,'General Medicine','MD',104800,6450,10,'2011-06-02','Night',790,4.9,29);
INSERT INTO Doctors VALUES (30,'Doctor 30','Male',35,'Emergency','MS',106000,6500,11,'2012-07-03','Morning',800,3.5,30);
INSERT INTO Doctors VALUES (31,'Doctor 31','Female',36,'Cardiology','DM',107200,6550,12,'2013-08-04','Evening',810,3.6,31);
INSERT INTO Doctors VALUES (32,'Doctor 32','Male',37,'Neurology','MBBS',108400,6600,13,'2014-09-05','Night',820,3.7,32);
INSERT INTO Doctors VALUES (33,'Doctor 33','Female',38,'Orthopedics','MD',109600,6650,14,'2015-10-06','Morning',830,3.8,33);
INSERT INTO Doctors VALUES (34,'Doctor 34','Male',39,'Pediatrics','MS',110800,6700,15,'2016-11-07','Evening',840,3.9,34);
INSERT INTO Doctors VALUES (35,'Doctor 35','Female',40,'Oncology','DM',112000,6750,16,'2017-12-08','Night',850,4.0,35);
INSERT INTO Doctors VALUES (36,'Doctor 36','Male',41,'ENT','MBBS',113200,6800,17,'2018-01-09','Morning',860,4.1,36);
INSERT INTO Doctors VALUES (37,'Doctor 37','Female',42,'Dermatology','MD',114400,6850,18,'2019-02-10','Evening',870,4.2,37);
INSERT INTO Doctors VALUES (38,'Doctor 38','Male',43,'Radiology','MS',115600,6900,19,'2020-03-11','Night',880,4.3,38);
INSERT INTO Doctors VALUES (39,'Doctor 39','Female',44,'General Medicine','DM',116800,6950,20,'2021-04-12','Morning',890,4.4,39);
INSERT INTO Doctors VALUES (40,'Doctor 40','Male',45,'Emergency','MBBS',118000,7000,1,'2022-05-13','Evening',900,4.5,40);
INSERT INTO Doctors VALUES (41,'Doctor 41','Female',46,'Cardiology','MD',119200,7050,2,'2023-06-14','Night',910,4.6,41);
INSERT INTO Doctors VALUES (42,'Doctor 42','Male',47,'Neurology','MS',120400,7100,3,'2010-07-15','Morning',920,4.7,42);
INSERT INTO Doctors VALUES (43,'Doctor 43','Female',48,'Orthopedics','DM',121600,7150,4,'2011-08-16','Evening',930,4.8,43);
INSERT INTO Doctors VALUES (44,'Doctor 44','Male',49,'Pediatrics','MBBS',122800,7200,5,'2012-09-17','Night',940,4.9,44);
INSERT INTO Doctors VALUES (45,'Doctor 45','Female',50,'Oncology','MD',124000,7250,6,'2013-10-18','Morning',950,3.5,45);
INSERT INTO Doctors VALUES (46,'Doctor 46','Male',51,'ENT','MS',125200,7300,7,'2014-11-19','Evening',960,3.6,46);
INSERT INTO Doctors VALUES (47,'Doctor 47','Female',52,'Dermatology','DM',126400,7350,8,'2015-12-20','Night',970,3.7,47);
INSERT INTO Doctors VALUES (48,'Doctor 48','Male',53,'Radiology','MBBS',127600,7400,9,'2016-01-21','Morning',980,3.8,48);
INSERT INTO Doctors VALUES (49,'Doctor 49','Female',54,'General Medicine','MD',128800,7450,10,'2017-02-22','Evening',990,3.9,49);
INSERT INTO Doctors VALUES (50,'Doctor 50','Male',30,'Emergency','MS',130000,7500,11,'2018-03-23','Night',1000,4.0,50);
INSERT INTO Doctors VALUES (51,'Doctor 51','Female',31,'Cardiology','DM',131200,7550,12,'2019-04-24','Morning',1010,4.1,51);
INSERT INTO Doctors VALUES (52,'Doctor 52','Male',32,'Neurology','MBBS',132400,7600,13,'2020-05-25','Evening',1020,4.2,52);
INSERT INTO Doctors VALUES (53,'Doctor 53','Female',33,'Orthopedics','MD',133600,7650,14,'2021-06-26','Night',1030,4.3,53);
INSERT INTO Doctors VALUES (54,'Doctor 54','Male',34,'Pediatrics','MS',134800,7700,15,'2022-07-27','Morning',1040,4.4,54);
INSERT INTO Doctors VALUES (55,'Doctor 55','Female',35,'Oncology','DM',136000,7750,16,'2023-08-28','Evening',1050,4.5,55);
INSERT INTO Doctors VALUES (56,'Doctor 56','Male',36,'ENT','MBBS',137200,7800,17,'2010-09-01','Night',1060,4.6,56);
INSERT INTO Doctors VALUES (57,'Doctor 57','Female',37,'Dermatology','MD',138400,7850,18,'2011-10-02','Morning',1070,4.7,57);
INSERT INTO Doctors VALUES (58,'Doctor 58','Male',38,'Radiology','MS',139600,7900,19,'2012-11-03','Evening',1080,4.8,58);
INSERT INTO Doctors VALUES (59,'Doctor 59','Female',39,'General Medicine','DM',140800,7950,20,'2013-12-04','Night',1090,4.9,59);
INSERT INTO Doctors VALUES (60,'Doctor 60','Male',40,'Emergency','MBBS',142000,8000,1,'2014-01-05','Morning',1100,3.5,60);
INSERT INTO Doctors VALUES (61,'Doctor 61','Female',41,'Cardiology','MD',143200,8050,2,'2015-02-06','Evening',1110,3.6,61);
INSERT INTO Doctors VALUES (62,'Doctor 62','Male',42,'Neurology','MS',144400,8100,3,'2016-03-07','Night',1120,3.7,62);
INSERT INTO Doctors VALUES (63,'Doctor 63','Female',43,'Orthopedics','DM',145600,8150,4,'2017-04-08','Morning',1130,3.8,63);
INSERT INTO Doctors VALUES (64,'Doctor 64','Male',44,'Pediatrics','MBBS',146800,8200,5,'2018-05-09','Evening',1140,3.9,64);
INSERT INTO Doctors VALUES (65,'Doctor 65','Female',45,'Oncology','MD',148000,8250,6,'2019-06-10','Night',1150,4.0,65);
INSERT INTO Doctors VALUES (66,'Doctor 66','Male',46,'ENT','MS',149200,8300,7,'2020-07-11','Morning',1160,4.1,66);
INSERT INTO Doctors VALUES (67,'Doctor 67','Female',47,'Dermatology','DM',150400,8350,8,'2021-08-12','Evening',1170,4.2,67);
INSERT INTO Doctors VALUES (68,'Doctor 68','Male',48,'Radiology','MBBS',151600,8400,9,'2022-09-13','Night',1180,4.3,68);
INSERT INTO Doctors VALUES (69,'Doctor 69','Female',49,'General Medicine','MD',152800,8450,10,'2023-10-14','Morning',1190,4.4,69);
INSERT INTO Doctors VALUES (70,'Doctor 70','Male',50,'Emergency','MS',154000,8500,11,'2010-11-15','Evening',1200,4.5,70);
INSERT INTO Doctors VALUES (71,'Doctor 71','Female',51,'Cardiology','DM',155200,8550,12,'2011-12-16','Night',1210,4.6,71);
INSERT INTO Doctors VALUES (72,'Doctor 72','Male',52,'Neurology','MBBS',156400,8600,13,'2012-01-17','Morning',1220,4.7,72);
INSERT INTO Doctors VALUES (73,'Doctor 73','Female',53,'Orthopedics','MD',157600,8650,14,'2013-02-18','Evening',1230,4.8,73);
INSERT INTO Doctors VALUES (74,'Doctor 74','Male',54,'Pediatrics','MS',158800,8700,15,'2014-03-19','Night',1240,4.9,74);
INSERT INTO Doctors VALUES (75,'Doctor 75','Female',30,'Oncology','DM',160000,8750,16,'2015-04-20','Morning',1250,3.5,75);
INSERT INTO Doctors VALUES (76,'Doctor 76','Male',31,'ENT','MBBS',161200,8800,17,'2016-05-21','Evening',1260,3.6,76);
INSERT INTO Doctors VALUES (77,'Doctor 77','Female',32,'Dermatology','MD',162400,8850,18,'2017-06-22','Night',1270,3.7,77);
INSERT INTO Doctors VALUES (78,'Doctor 78','Male',33,'Radiology','MS',163600,8900,19,'2018-07-23','Morning',1280,3.8,78);
INSERT INTO Doctors VALUES (79,'Doctor 79','Female',34,'General Medicine','DM',164800,8950,20,'2019-08-24','Evening',1290,3.9,79);
INSERT INTO Doctors VALUES (80,'Doctor 80','Male',35,'Emergency','MBBS',166000,9000,1,'2020-09-25','Night',1300,4.0,80);
INSERT INTO Doctors VALUES (81,'Doctor 81','Female',36,'Cardiology','MD',167200,9050,2,'2021-10-26','Morning',1310,4.1,81);
INSERT INTO Doctors VALUES (82,'Doctor 82','Male',37,'Neurology','MS',168400,9100,3,'2022-11-27','Evening',1320,4.2,82);
INSERT INTO Doctors VALUES (83,'Doctor 83','Female',38,'Orthopedics','DM',169600,9150,4,'2023-12-28','Night',1330,4.3,83);
INSERT INTO Doctors VALUES (84,'Doctor 84','Male',39,'Pediatrics','MBBS',170800,9200,5,'2010-01-01','Morning',1340,4.4,84);
INSERT INTO Doctors VALUES (85,'Doctor 85','Female',40,'Oncology','MD',172000,9250,6,'2011-02-02','Evening',1350,4.5,85);
INSERT INTO Doctors VALUES (86,'Doctor 86','Male',41,'ENT','MS',173200,9300,7,'2012-03-03','Night',1360,4.6,86);
INSERT INTO Doctors VALUES (87,'Doctor 87','Female',42,'Dermatology','DM',174400,9350,8,'2013-04-04','Morning',1370,4.7,87);
INSERT INTO Doctors VALUES (88,'Doctor 88','Male',43,'Radiology','MBBS',175600,9400,9,'2014-05-05','Evening',1380,4.8,88);
INSERT INTO Doctors VALUES (89,'Doctor 89','Female',44,'General Medicine','MD',176800,9450,10,'2015-06-06','Night',1390,4.9,89);
INSERT INTO Doctors VALUES (90,'Doctor 90','Male',45,'Emergency','MS',178000,9500,11,'2016-07-07','Morning',1400,3.5,90);
INSERT INTO Doctors VALUES (91,'Doctor 91','Female',46,'Cardiology','DM',179200,9550,12,'2017-08-08','Evening',1410,3.6,91);
INSERT INTO Doctors VALUES (92,'Doctor 92','Male',47,'Neurology','MBBS',180400,9600,13,'2018-09-09','Night',1420,3.7,92);
INSERT INTO Doctors VALUES (93,'Doctor 93','Female',48,'Orthopedics','MD',181600,9650,14,'2019-10-10','Morning',1430,3.8,93);
INSERT INTO Doctors VALUES (94,'Doctor 94','Male',49,'Pediatrics','MS',182800,9700,15,'2020-11-11','Evening',1440,3.9,94);
INSERT INTO Doctors VALUES (95,'Doctor 95','Female',50,'Oncology','DM',184000,9750,16,'2021-12-12','Night',1450,4.0,95);
INSERT INTO Doctors VALUES (96,'Doctor 96','Male',51,'ENT','MBBS',185200,9800,17,'2022-01-13','Morning',1460,4.1,96);
INSERT INTO Doctors VALUES (97,'Doctor 97','Female',52,'Dermatology','MD',186400,9850,18,'2023-02-14','Evening',1470,4.2,97);
INSERT INTO Doctors VALUES (98,'Doctor 98','Male',53,'Radiology','MS',187600,9900,19,'2010-03-15','Night',1480,4.3,98);
INSERT INTO Doctors VALUES (99,'Doctor 99','Female',54,'General Medicine','DM',188800,9950,20,'2011-04-16','Morning',1490,4.4,99);
INSERT INTO Doctors VALUES (100,'Doctor 100','Male',30,'Emergency','MBBS',190000,10000,1,'2012-05-17','Evening',1500,4.5,100);


INSERT INTO Patients VALUES (3,'Patient 3','Female',21,'Mumbai','B+','Fracture','2024-04-04','2024-04-07','11:21:00','17:33:00',11050,'ICICI','Pending',3);
INSERT INTO Patients VALUES (4,'Patient 4','Male',22,'Pune','B-','Asthma','2024-05-05','2024-05-08','08:28:00','18:44:00',11400,'Niva','Paid',4);
INSERT INTO Patients VALUES (5,'Patient 5','Female',23,'Bangalore','O+','Covid','2024-06-06','2024-06-09','09:35:00','19:55:00',11750,'None','Pending',5);
INSERT INTO Patients VALUES (6,'Patient 6','Male',24,'Hyderabad','O-','Migraine','2024-07-07','2024-07-10','10:42:00','17:06:00',12100,'Star','Paid',6);
INSERT INTO Patients VALUES (7,'Patient 7','Female',25,'Chennai','AB+','Cancer','2024-08-08','2024-08-11','11:49:00','18:17:00',12450,'HDFC Ergo','Pending',7);
INSERT INTO Patients VALUES (8,'Patient 8','Male',26,'Jaipur','AB-','Allergy','2024-09-09','2024-09-12','08:56:00','19:28:00',12800,'ICICI','Paid',8);
INSERT INTO Patients VALUES (9,'Patient 9','Female',27,'Noida','A+','Flu','2024-10-10','2024-10-13','09:03:00','17:39:00',13150,'Niva','Pending',9);
INSERT INTO Patients VALUES (10,'Patient 10','Male',28,'Lucknow','A-','Infection','2024-11-11','2024-11-14','10:10:00','18:50:00',13500,'None','Paid',10);
INSERT INTO Patients VALUES (11,'Patient 11','Female',29,'Kolkata','B+','Fever','2024-12-12','2024-12-15','11:17:00','19:01:00',13850,'Star','Pending',11);
INSERT INTO Patients VALUES (12,'Patient 12','Male',30,'Delhi','B-','Diabetes','2024-01-13','2024-01-16','08:24:00','17:12:00',14200,'HDFC Ergo','Paid',12);
INSERT INTO Patients VALUES (13,'Patient 13','Female',31,'Mumbai','O+','Fracture','2024-02-14','2024-02-17','09:31:00','18:23:00',14550,'ICICI','Pending',13);
INSERT INTO Patients VALUES (14,'Patient 14','Male',32,'Pune','O-','Asthma','2024-03-15','2024-03-18','10:38:00','19:34:00',14900,'Niva','Paid',14);
INSERT INTO Patients VALUES (15,'Patient 15','Female',33,'Bangalore','AB+','Covid','2024-04-16','2024-04-19','11:45:00','17:45:00',15250,'None','Pending',15);
INSERT INTO Patients VALUES (16,'Patient 16','Male',34,'Hyderabad','AB-','Migraine','2024-05-17','2024-05-20','08:52:00','18:56:00',15600,'Star','Paid',16);
INSERT INTO Patients VALUES (17,'Patient 17','Female',35,'Chennai','A+','Cancer','2024-06-18','2024-06-21','09:59:00','19:07:00',15950,'HDFC Ergo','Pending',17);
INSERT INTO Patients VALUES (18,'Patient 18','Male',36,'Jaipur','A-','Allergy','2024-07-19','2024-07-22','10:06:00','17:18:00',16300,'ICICI','Paid',18);
INSERT INTO Patients VALUES (19,'Patient 19','Female',37,'Noida','B+','Flu','2024-08-20','2024-08-23','11:13:00','18:29:00',16650,'Niva','Pending',19);
INSERT INTO Patients VALUES (20,'Patient 20','Male',38,'Lucknow','B-','Infection','2024-09-21','2024-09-24','08:20:00','19:40:00',17000,'None','Paid',20);
INSERT INTO Patients VALUES (21,'Patient 21','Female',39,'Kolkata','O+','Fever','2024-10-22','2024-10-25','09:27:00','17:51:00',17350,'Star','Pending',21);
INSERT INTO Patients VALUES (22,'Patient 22','Male',40,'Delhi','O-','Diabetes','2024-11-23','2024-11-26','10:34:00','18:02:00',17700,'HDFC Ergo','Paid',22);
INSERT INTO Patients VALUES (23,'Patient 23','Female',41,'Mumbai','AB+','Fracture','2024-12-24','2024-12-27','11:41:00','19:13:00',18050,'ICICI','Pending',23);
INSERT INTO Patients VALUES (24,'Patient 24','Male',42,'Pune','AB-','Asthma','2024-01-25','2024-01-28','08:48:00','17:24:00',18400,'Niva','Paid',24);
INSERT INTO Patients VALUES (25,'Patient 25','Female',43,'Bangalore','A+','Covid','2024-02-26','2024-02-28','09:55:00','18:35:00',18750,'None','Pending',25);
INSERT INTO Patients VALUES (26,'Patient 26','Male',44,'Hyderabad','A-','Migraine','2024-03-27','2024-03-28','10:02:00','19:46:00',19100,'Star','Paid',26);
INSERT INTO Patients VALUES (27,'Patient 27','Female',45,'Chennai','B+','Cancer','2024-04-28','2024-04-28','11:09:00','17:57:00',19450,'HDFC Ergo','Pending',27);
INSERT INTO Patients VALUES (28,'Patient 28','Male',46,'Jaipur','B-','Allergy','2024-05-01','2024-05-04','08:16:00','18:08:00',19800,'ICICI','Paid',28);
INSERT INTO Patients VALUES (29,'Patient 29','Female',47,'Noida','O+','Flu','2024-06-02','2024-06-05','09:23:00','19:19:00',20150,'Niva','Pending',29);
INSERT INTO Patients VALUES (30,'Patient 30','Male',48,'Lucknow','O-','Infection','2024-07-03','2024-07-06','10:30:00','17:30:00',20500,'None','Paid',30);
INSERT INTO Patients VALUES (31,'Patient 31','Female',49,'Kolkata','AB+','Fever','2024-08-04','2024-08-07','11:37:00','18:41:00',20850,'Star','Pending',31);
INSERT INTO Patients VALUES (32,'Patient 32','Male',50,'Delhi','AB-','Diabetes','2024-09-05','2024-09-08','08:44:00','19:52:00',21200,'HDFC Ergo','Paid',32);
INSERT INTO Patients VALUES (33,'Patient 33','Female',51,'Mumbai','A+','Fracture','2024-10-06','2024-10-09','09:51:00','17:03:00',21550,'ICICI','Pending',33);
INSERT INTO Patients VALUES (34,'Patient 34','Male',52,'Pune','A-','Asthma','2024-11-07','2024-11-10','10:58:00','18:14:00',21900,'Niva','Paid',34);
INSERT INTO Patients VALUES (35,'Patient 35','Female',53,'Bangalore','B+','Covid','2024-12-08','2024-12-11','11:05:00','19:25:00',22250,'None','Pending',35);
INSERT INTO Patients VALUES (36,'Patient 36','Male',54,'Hyderabad','B-','Migraine','2024-01-09','2024-01-12','08:12:00','17:36:00',22600,'Star','Paid',36);
INSERT INTO Patients VALUES (37,'Patient 37','Female',55,'Chennai','O+','Cancer','2024-02-10','2024-02-13','09:19:00','18:47:00',22950,'HDFC Ergo','Pending',37);
INSERT INTO Patients VALUES (38,'Patient 38','Male',56,'Jaipur','O-','Allergy','2024-03-11','2024-03-14','10:26:00','19:58:00',23300,'ICICI','Paid',38);
INSERT INTO Patients VALUES (39,'Patient 39','Female',57,'Noida','AB+','Flu','2024-04-12','2024-04-15','11:33:00','17:09:00',23650,'Niva','Pending',39);
INSERT INTO Patients VALUES (40,'Patient 40','Male',58,'Lucknow','AB-','Infection','2024-05-13','2024-05-16','08:40:00','18:20:00',24000,'None','Paid',40);
INSERT INTO Patients VALUES (41,'Patient 41','Female',59,'Kolkata','A+','Fever','2024-06-14','2024-06-17','09:47:00','19:31:00',24350,'Star','Pending',41);
INSERT INTO Patients VALUES (42,'Patient 42','Male',60,'Delhi','A-','Diabetes','2024-07-15','2024-07-18','10:54:00','17:42:00',24700,'HDFC Ergo','Paid',42);
INSERT INTO Patients VALUES (43,'Patient 43','Female',61,'Mumbai','B+','Fracture','2024-08-16','2024-08-19','11:01:00','18:53:00',25050,'ICICI','Pending',43);
INSERT INTO Patients VALUES (44,'Patient 44','Male',62,'Pune','B-','Asthma','2024-09-17','2024-09-20','08:08:00','19:04:00',25400,'Niva','Paid',44);
INSERT INTO Patients VALUES (45,'Patient 45','Female',63,'Bangalore','O+','Covid','2024-10-18','2024-10-21','09:15:00','17:15:00',25750,'None','Pending',45);
INSERT INTO Patients VALUES (46,'Patient 46','Male',64,'Hyderabad','O-','Migraine','2024-11-19','2024-11-22','10:22:00','18:26:00',26100,'Star','Paid',46);
INSERT INTO Patients VALUES (47,'Patient 47','Female',65,'Chennai','AB+','Cancer','2024-12-20','2024-12-23','11:29:00','19:37:00',26450,'HDFC Ergo','Pending',47);
INSERT INTO Patients VALUES (48,'Patient 48','Male',66,'Jaipur','AB-','Allergy','2024-01-21','2024-01-24','08:36:00','17:48:00',26800,'ICICI','Paid',48);
INSERT INTO Patients VALUES (49,'Patient 49','Female',67,'Noida','A+','Flu','2024-02-22','2024-02-25','09:43:00','18:59:00',27150,'Niva','Pending',49);
INSERT INTO Patients VALUES (50,'Patient 50','Male',68,'Lucknow','A-','Infection','2024-03-23','2024-03-26','10:50:00','19:10:00',27500,'None','Paid',50);
INSERT INTO Patients VALUES (51,'Patient 51','Female',69,'Kolkata','B+','Fever','2024-04-24','2024-04-27','11:57:00','17:21:00',27850,'Star','Pending',51);
INSERT INTO Patients VALUES (52,'Patient 52','Male',70,'Delhi','B-','Diabetes','2024-05-25','2024-05-28','08:04:00','18:32:00',28200,'HDFC Ergo','Paid',52);
INSERT INTO Patients VALUES (53,'Patient 53','Female',71,'Mumbai','O+','Fracture','2024-06-26','2024-06-28','09:11:00','19:43:00',28550,'ICICI','Pending',53);
INSERT INTO Patients VALUES (54,'Patient 54','Male',72,'Pune','O-','Asthma','2024-07-27','2024-07-28','10:18:00','17:54:00',28900,'Niva','Paid',54);
INSERT INTO Patients VALUES (55,'Patient 55','Female',73,'Bangalore','AB+','Covid','2024-08-28','2024-08-28','11:25:00','18:05:00',29250,'None','Pending',55);
INSERT INTO Patients VALUES (56,'Patient 56','Male',74,'Hyderabad','AB-','Migraine','2024-09-01','2024-09-04','08:32:00','19:16:00',29600,'Star','Paid',56);
INSERT INTO Patients VALUES (57,'Patient 57','Female',75,'Chennai','A+','Cancer','2024-10-02','2024-10-05','09:39:00','17:27:00',29950,'HDFC Ergo','Pending',57);
INSERT INTO Patients VALUES (58,'Patient 58','Male',76,'Jaipur','A-','Allergy','2024-11-03','2024-11-06','10:46:00','18:38:00',30300,'ICICI','Paid',58);
INSERT INTO Patients VALUES (59,'Patient 59','Female',77,'Noida','B+','Flu','2024-12-04','2024-12-07','11:53:00','19:49:00',30650,'Niva','Pending',59);
INSERT INTO Patients VALUES (60,'Patient 60','Male',18,'Lucknow','B-','Infection','2024-01-05','2024-01-08','08:00:00','17:00:00',31000,'None','Paid',60);
INSERT INTO Patients VALUES (61,'Patient 61','Female',19,'Kolkata','O+','Fever','2024-02-06','2024-02-09','09:07:00','18:11:00',31350,'Star','Pending',61);
INSERT INTO Patients VALUES (62,'Patient 62','Male',20,'Delhi','O-','Diabetes','2024-03-07','2024-03-10','10:14:00','19:22:00',31700,'HDFC Ergo','Paid',62);
INSERT INTO Patients VALUES (63,'Patient 63','Female',21,'Mumbai','AB+','Fracture','2024-04-08','2024-04-11','11:21:00','17:33:00',32050,'ICICI','Pending',63);
INSERT INTO Patients VALUES (64,'Patient 64','Male',22,'Pune','AB-','Asthma','2024-05-09','2024-05-12','08:28:00','18:44:00',32400,'Niva','Paid',64);
INSERT INTO Patients VALUES (65,'Patient 65','Female',23,'Bangalore','A+','Covid','2024-06-10','2024-06-13','09:35:00','19:55:00',32750,'None','Pending',65);
INSERT INTO Patients VALUES (66,'Patient 66','Male',24,'Hyderabad','A-','Migraine','2024-07-11','2024-07-14','10:42:00','17:06:00',33100,'Star','Paid',66);
INSERT INTO Patients VALUES (67,'Patient 67','Female',25,'Chennai','B+','Cancer','2024-08-12','2024-08-15','11:49:00','18:17:00',33450,'HDFC Ergo','Pending',67);
INSERT INTO Patients VALUES (68,'Patient 68','Male',26,'Jaipur','B-','Allergy','2024-09-13','2024-09-16','08:56:00','19:28:00',33800,'ICICI','Paid',68);
INSERT INTO Patients VALUES (69,'Patient 69','Female',27,'Noida','O+','Flu','2024-10-14','2024-10-17','09:03:00','17:39:00',34150,'Niva','Pending',69);
INSERT INTO Patients VALUES (70,'Patient 70','Male',28,'Lucknow','O-','Infection','2024-11-15','2024-11-18','10:10:00','18:50:00',34500,'None','Paid',70);
INSERT INTO Patients VALUES (71,'Patient 71','Female',29,'Kolkata','AB+','Fever','2024-12-16','2024-12-19','11:17:00','19:01:00',34850,'Star','Pending',71);
INSERT INTO Patients VALUES (72,'Patient 72','Male',30,'Delhi','AB-','Diabetes','2024-01-17','2024-01-20','08:24:00','17:12:00',35200,'HDFC Ergo','Paid',72);
INSERT INTO Patients VALUES (73,'Patient 73','Female',31,'Mumbai','A+','Fracture','2024-02-18','2024-02-21','09:31:00','18:23:00',35550,'ICICI','Pending',73);
INSERT INTO Patients VALUES (74,'Patient 74','Male',32,'Pune','A-','Asthma','2024-03-19','2024-03-22','10:38:00','19:34:00',35900,'Niva','Paid',74);
INSERT INTO Patients VALUES (75,'Patient 75','Female',33,'Bangalore','B+','Covid','2024-04-20','2024-04-23','11:45:00','17:45:00',36250,'None','Pending',75);
INSERT INTO Patients VALUES (76,'Patient 76','Male',34,'Hyderabad','B-','Migraine','2024-05-21','2024-05-24','08:52:00','18:56:00',36600,'Star','Paid',76);
INSERT INTO Patients VALUES (77,'Patient 77','Female',35,'Chennai','O+','Cancer','2024-06-22','2024-06-25','09:59:00','19:07:00',36950,'HDFC Ergo','Pending',77);
INSERT INTO Patients VALUES (78,'Patient 78','Male',36,'Jaipur','O-','Allergy','2024-07-23','2024-07-26','10:06:00','17:18:00',37300,'ICICI','Paid',78);
INSERT INTO Patients VALUES (79,'Patient 79','Female',37,'Noida','AB+','Flu','2024-08-24','2024-08-27','11:13:00','18:29:00',37650,'Niva','Pending',79);
INSERT INTO Patients VALUES (80,'Patient 80','Male',38,'Lucknow','AB-','Infection','2024-09-25','2024-09-28','08:20:00','19:40:00',38000,'None','Paid',80);
INSERT INTO Patients VALUES (81,'Patient 81','Female',39,'Kolkata','A+','Fever','2024-10-26','2024-10-28','09:27:00','17:51:00',38350,'Star','Pending',81);
INSERT INTO Patients VALUES (82,'Patient 82','Male',40,'Delhi','A-','Diabetes','2024-11-27','2024-11-28','10:34:00','18:02:00',38700,'HDFC Ergo','Paid',82);
INSERT INTO Patients VALUES (83,'Patient 83','Female',41,'Mumbai','B+','Fracture','2024-12-28','2024-12-28','11:41:00','19:13:00',39050,'ICICI','Pending',83);
INSERT INTO Patients VALUES (84,'Patient 84','Male',42,'Pune','B-','Asthma','2024-01-01','2024-01-04','08:48:00','17:24:00',39400,'Niva','Paid',84);
INSERT INTO Patients VALUES (85,'Patient 85','Female',43,'Bangalore','O+','Covid','2024-02-02','2024-02-05','09:55:00','18:35:00',39750,'None','Pending',85);
INSERT INTO Patients VALUES (86,'Patient 86','Male',44,'Hyderabad','O-','Migraine','2024-03-03','2024-03-06','10:02:00','19:46:00',40100,'Star','Paid',86);
INSERT INTO Patients VALUES (87,'Patient 87','Female',45,'Chennai','AB+','Cancer','2024-04-04','2024-04-07','11:09:00','17:57:00',40450,'HDFC Ergo','Pending',87);
INSERT INTO Patients VALUES (88,'Patient 88','Male',46,'Jaipur','AB-','Allergy','2024-05-05','2024-05-08','08:16:00','18:08:00',40800,'ICICI','Paid',88);
INSERT INTO Patients VALUES (89,'Patient 89','Female',47,'Noida','A+','Flu','2024-06-06','2024-06-09','09:23:00','19:19:00',41150,'Niva','Pending',89);
INSERT INTO Patients VALUES (90,'Patient 90','Male',48,'Lucknow','A-','Infection','2024-07-07','2024-07-10','10:30:00','17:30:00',41500,'None','Paid',90);
INSERT INTO Patients VALUES (91,'Patient 91','Female',49,'Kolkata','B+','Fever','2024-08-08','2024-08-11','11:37:00','18:41:00',41850,'Star','Pending',91);
INSERT INTO Patients VALUES (92,'Patient 92','Male',50,'Delhi','B-','Diabetes','2024-09-09','2024-09-12','08:44:00','19:52:00',42200,'HDFC Ergo','Paid',92);
INSERT INTO Patients VALUES (93,'Patient 93','Female',51,'Mumbai','O+','Fracture','2024-10-10','2024-10-13','09:51:00','17:03:00',42550,'ICICI','Pending',93);
INSERT INTO Patients VALUES (94,'Patient 94','Male',52,'Pune','O-','Asthma','2024-11-11','2024-11-14','10:58:00','18:14:00',42900,'Niva','Paid',94);
INSERT INTO Patients VALUES (95,'Patient 95','Female',53,'Bangalore','AB+','Covid','2024-12-12','2024-12-15','11:05:00','19:25:00',43250,'None','Pending',95);
INSERT INTO Patients VALUES (96,'Patient 96','Male',54,'Hyderabad','AB-','Migraine','2024-01-13','2024-01-16','08:12:00','17:36:00',43600,'Star','Paid',96);
INSERT INTO Patients VALUES (97,'Patient 97','Female',55,'Chennai','A+','Cancer','2024-02-14','2024-02-17','09:19:00','18:47:00',43950,'HDFC Ergo','Pending',97);
INSERT INTO Patients VALUES (98,'Patient 98','Male',56,'Jaipur','A-','Allergy','2024-03-15','2024-03-18','10:26:00','19:58:00',44300,'ICICI','Paid',98);
INSERT INTO Patients VALUES (99,'Patient 99','Female',57,'Noida','B+','Flu','2024-04-16','2024-04-19','11:33:00','17:09:00',44650,'Niva','Pending',99);
INSERT INTO Patients VALUES (100,'Patient 100','Male',58,'Lucknow','B-','Infection','2024-05-17','2024-05-20','08:40:00','18:20:00',45000,'None','Paid',100);





INSERT INTO Appointments VALUES (3,3,3,'2024-04-04','12:27:00','Completed',530,'No',103,'Online');
INSERT INTO Appointments VALUES (4,4,4,'2024-05-05','13:36:00','Scheduled',540,'Yes',104,'Walk-in');
INSERT INTO Appointments VALUES (5,5,5,'2024-06-06','09:45:00','Cancelled',550,'No',105,'Phone');
INSERT INTO Appointments VALUES (6,6,6,'2024-07-07','10:54:00','Completed',560,'Yes',106,'Online');
INSERT INTO Appointments VALUES (7,7,7,'2024-08-08','11:03:00','Scheduled',570,'No',107,'Walk-in');
INSERT INTO Appointments VALUES (8,8,8,'2024-09-09','12:12:00','Cancelled',580,'Yes',108,'Phone');
INSERT INTO Appointments VALUES (9,9,9,'2024-10-10','13:21:00','Completed',590,'No',109,'Online');
INSERT INTO Appointments VALUES (10,10,10,'2024-11-11','09:30:00','Scheduled',600,'Yes',110,'Walk-in');
INSERT INTO Appointments VALUES (11,11,11,'2024-12-12','10:39:00','Cancelled',610,'No',111,'Phone');
INSERT INTO Appointments VALUES (12,12,12,'2024-01-13','11:48:00','Completed',620,'Yes',112,'Online');
INSERT INTO Appointments VALUES (13,13,13,'2024-02-14','12:57:00','Scheduled',630,'No',113,'Walk-in');
INSERT INTO Appointments VALUES (14,14,14,'2024-03-15','13:06:00','Cancelled',640,'Yes',114,'Phone');
INSERT INTO Appointments VALUES (15,15,15,'2024-04-16','09:15:00','Completed',650,'No',115,'Online');
INSERT INTO Appointments VALUES (16,16,16,'2024-05-17','10:24:00','Scheduled',660,'Yes',116,'Walk-in');
INSERT INTO Appointments VALUES (17,17,17,'2024-06-18','11:33:00','Cancelled',670,'No',117,'Phone');
INSERT INTO Appointments VALUES (18,18,18,'2024-07-19','12:42:00','Completed',680,'Yes',118,'Online');
INSERT INTO Appointments VALUES (19,19,19,'2024-08-20','13:51:00','Scheduled',690,'No',119,'Walk-in');
INSERT INTO Appointments VALUES (20,20,20,'2024-09-21','09:00:00','Cancelled',700,'Yes',100,'Phone');
INSERT INTO Appointments VALUES (21,21,21,'2024-10-22','10:09:00','Completed',710,'No',101,'Online');
INSERT INTO Appointments VALUES (22,22,22,'2024-11-23','11:18:00','Scheduled',720,'Yes',102,'Walk-in');
INSERT INTO Appointments VALUES (23,23,23,'2024-12-24','12:27:00','Cancelled',730,'No',103,'Phone');
INSERT INTO Appointments VALUES (24,24,24,'2024-01-25','13:36:00','Completed',740,'Yes',104,'Online');
INSERT INTO Appointments VALUES (25,25,25,'2024-02-26','09:45:00','Scheduled',750,'No',105,'Walk-in');
INSERT INTO Appointments VALUES (26,26,26,'2024-03-27','10:54:00','Cancelled',760,'Yes',106,'Phone');
INSERT INTO Appointments VALUES (27,27,27,'2024-04-28','11:03:00','Completed',770,'No',107,'Online');
INSERT INTO Appointments VALUES (28,28,28,'2024-05-01','12:12:00','Scheduled',780,'Yes',108,'Walk-in');
INSERT INTO Appointments VALUES (29,29,29,'2024-06-02','13:21:00','Cancelled',790,'No',109,'Phone');
INSERT INTO Appointments VALUES (30,30,30,'2024-07-03','09:30:00','Completed',800,'Yes',110,'Online');
INSERT INTO Appointments VALUES (31,31,31,'2024-08-04','10:39:00','Scheduled',810,'No',111,'Walk-in');
INSERT INTO Appointments VALUES (32,32,32,'2024-09-05','11:48:00','Cancelled',820,'Yes',112,'Phone');
INSERT INTO Appointments VALUES (33,33,33,'2024-10-06','12:57:00','Completed',830,'No',113,'Online');
INSERT INTO Appointments VALUES (34,34,34,'2024-11-07','13:06:00','Scheduled',840,'Yes',114,'Walk-in');
INSERT INTO Appointments VALUES (35,35,35,'2024-12-08','09:15:00','Cancelled',850,'No',115,'Phone');
INSERT INTO Appointments VALUES (36,36,36,'2024-01-09','10:24:00','Completed',860,'Yes',116,'Online');
INSERT INTO Appointments VALUES (37,37,37,'2024-02-10','11:33:00','Scheduled',870,'No',117,'Walk-in');
INSERT INTO Appointments VALUES (38,38,38,'2024-03-11','12:42:00','Cancelled',880,'Yes',118,'Phone');
INSERT INTO Appointments VALUES (39,39,39,'2024-04-12','13:51:00','Completed',890,'No',119,'Online');
INSERT INTO Appointments VALUES (40,40,40,'2024-05-13','09:00:00','Scheduled',900,'Yes',100,'Walk-in');
INSERT INTO Appointments VALUES (41,41,41,'2024-06-14','10:09:00','Cancelled',910,'No',101,'Phone');
INSERT INTO Appointments VALUES (42,42,42,'2024-07-15','11:18:00','Completed',920,'Yes',102,'Online');
INSERT INTO Appointments VALUES (43,43,43,'2024-08-16','12:27:00','Scheduled',930,'No',103,'Walk-in');
INSERT INTO Appointments VALUES (44,44,44,'2024-09-17','13:36:00','Cancelled',940,'Yes',104,'Phone');
INSERT INTO Appointments VALUES (45,45,45,'2024-10-18','09:45:00','Completed',950,'No',105,'Online');
INSERT INTO Appointments VALUES (46,46,46,'2024-11-19','10:54:00','Scheduled',960,'Yes',106,'Walk-in');
INSERT INTO Appointments VALUES (47,47,47,'2024-12-20','11:03:00','Cancelled',970,'No',107,'Phone');
INSERT INTO Appointments VALUES (48,48,48,'2024-01-21','12:12:00','Completed',980,'Yes',108,'Online');
INSERT INTO Appointments VALUES (49,49,49,'2024-02-22','13:21:00','Scheduled',990,'No',109,'Walk-in');
INSERT INTO Appointments VALUES (50,50,50,'2024-03-23','09:30:00','Cancelled',1000,'Yes',110,'Phone');
INSERT INTO Appointments VALUES (51,51,51,'2024-04-24','10:39:00','Completed',1010,'No',111,'Online');
INSERT INTO Appointments VALUES (52,52,52,'2024-05-25','11:48:00','Scheduled',1020,'Yes',112,'Walk-in');
INSERT INTO Appointments VALUES (53,53,53,'2024-06-26','12:57:00','Cancelled',1030,'No',113,'Phone');
INSERT INTO Appointments VALUES (54,54,54,'2024-07-27','13:06:00','Completed',1040,'Yes',114,'Online');
INSERT INTO Appointments VALUES (55,55,55,'2024-08-28','09:15:00','Scheduled',1050,'No',115,'Walk-in');
INSERT INTO Appointments VALUES (56,56,56,'2024-09-01','10:24:00','Cancelled',1060,'Yes',116,'Phone');
INSERT INTO Appointments VALUES (57,57,57,'2024-10-02','11:33:00','Completed',1070,'No',117,'Online');
INSERT INTO Appointments VALUES (58,58,58,'2024-11-03','12:42:00','Scheduled',1080,'Yes',118,'Walk-in');
INSERT INTO Appointments VALUES (59,59,59,'2024-12-04','13:51:00','Cancelled',1090,'No',119,'Phone');
INSERT INTO Appointments VALUES (60,60,60,'2024-01-05','09:00:00','Completed',1100,'Yes',100,'Online');
INSERT INTO Appointments VALUES (61,61,61,'2024-02-06','10:09:00','Scheduled',1110,'No',101,'Walk-in');
INSERT INTO Appointments VALUES (62,62,62,'2024-03-07','11:18:00','Cancelled',1120,'Yes',102,'Phone');
INSERT INTO Appointments VALUES (63,63,63,'2024-04-08','12:27:00','Completed',1130,'No',103,'Online');
INSERT INTO Appointments VALUES (64,64,64,'2024-05-09','13:36:00','Scheduled',1140,'Yes',104,'Walk-in');
INSERT INTO Appointments VALUES (65,65,65,'2024-06-10','09:45:00','Cancelled',1150,'No',105,'Phone');
INSERT INTO Appointments VALUES (66,66,66,'2024-07-11','10:54:00','Completed',1160,'Yes',106,'Online');
INSERT INTO Appointments VALUES (67,67,67,'2024-08-12','11:03:00','Scheduled',1170,'No',107,'Walk-in');
INSERT INTO Appointments VALUES (68,68,68,'2024-09-13','12:12:00','Cancelled',1180,'Yes',108,'Phone');
INSERT INTO Appointments VALUES (69,69,69,'2024-10-14','13:21:00','Completed',1190,'No',109,'Online');
INSERT INTO Appointments VALUES (70,70,70,'2024-11-15','09:30:00','Scheduled',1200,'Yes',110,'Walk-in');
INSERT INTO Appointments VALUES (71,71,71,'2024-12-16','10:39:00','Cancelled',1210,'No',111,'Phone');
INSERT INTO Appointments VALUES (72,72,72,'2024-01-17','11:48:00','Completed',1220,'Yes',112,'Online');
INSERT INTO Appointments VALUES (73,73,73,'2024-02-18','12:57:00','Scheduled',1230,'No',113,'Walk-in');
INSERT INTO Appointments VALUES (74,74,74,'2024-03-19','13:06:00','Cancelled',1240,'Yes',114,'Phone');
INSERT INTO Appointments VALUES (75,75,75,'2024-04-20','09:15:00','Completed',1250,'No',115,'Online');
INSERT INTO Appointments VALUES (76,76,76,'2024-05-21','10:24:00','Scheduled',1260,'Yes',116,'Walk-in');
INSERT INTO Appointments VALUES (77,77,77,'2024-06-22','11:33:00','Cancelled',1270,'No',117,'Phone');
INSERT INTO Appointments VALUES (78,78,78,'2024-07-23','12:42:00','Completed',1280,'Yes',118,'Online');
INSERT INTO Appointments VALUES (79,79,79,'2024-08-24','13:51:00','Scheduled',1290,'No',119,'Walk-in');
INSERT INTO Appointments VALUES (80,80,80,'2024-09-25','09:00:00','Cancelled',1300,'Yes',100,'Phone');
INSERT INTO Appointments VALUES (81,81,81,'2024-10-26','10:09:00','Completed',1310,'No',101,'Online');
INSERT INTO Appointments VALUES (82,82,82,'2024-11-27','11:18:00','Scheduled',1320,'Yes',102,'Walk-in');
INSERT INTO Appointments VALUES (83,83,83,'2024-12-28','12:27:00','Cancelled',1330,'No',103,'Phone');
INSERT INTO Appointments VALUES (84,84,84,'2024-01-01','13:36:00','Completed',1340,'Yes',104,'Online');
INSERT INTO Appointments VALUES (85,85,85,'2024-02-02','09:45:00','Scheduled',1350,'No',105,'Walk-in');
INSERT INTO Appointments VALUES (86,86,86,'2024-03-03','10:54:00','Cancelled',1360,'Yes',106,'Phone');
INSERT INTO Appointments VALUES (87,87,87,'2024-04-04','11:03:00','Completed',1370,'No',107,'Online');
INSERT INTO Appointments VALUES (88,88,88,'2024-05-05','12:12:00','Scheduled',1380,'Yes',108,'Walk-in');
INSERT INTO Appointments VALUES (89,89,89,'2024-06-06','13:21:00','Cancelled',1390,'No',109,'Phone');
INSERT INTO Appointments VALUES (90,90,90,'2024-07-07','09:30:00','Completed',1400,'Yes',110,'Online');
INSERT INTO Appointments VALUES (91,91,91,'2024-08-08','10:39:00','Scheduled',1410,'No',111,'Walk-in');
INSERT INTO Appointments VALUES (92,92,92,'2024-09-09','11:48:00','Cancelled',1420,'Yes',112,'Phone');
INSERT INTO Appointments VALUES (93,93,93,'2024-10-10','12:57:00','Completed',1430,'No',113,'Online');
INSERT INTO Appointments VALUES (94,94,94,'2024-11-11','13:06:00','Scheduled',1440,'Yes',114,'Walk-in');
INSERT INTO Appointments VALUES (95,95,95,'2024-12-12','09:15:00','Cancelled',1450,'No',115,'Phone');
INSERT INTO Appointments VALUES (96,96,96,'2024-01-13','10:24:00','Completed',1460,'Yes',116,'Online');
INSERT INTO Appointments VALUES (97,97,97,'2024-02-14','11:33:00','Scheduled',1470,'No',117,'Walk-in');
INSERT INTO Appointments VALUES (98,98,98,'2024-03-15','12:42:00','Cancelled',1480,'Yes',118,'Phone');
INSERT INTO Appointments VALUES (99,99,99,'2024-04-16','13:51:00','Completed',1490,'No',119,'Online');
INSERT INTO Appointments VALUES (100,100,100,'2024-05-17','09:00:00','Scheduled',1500,'Yes',100,'Walk-in');


SELECT * FROM Departments;
SELECT * FROM Doctors;
SELECT * FROM Patients;
SELECT * FROM Appointments;






L



Level 1 (Easy) ⭐

1--.Find patients treated by the doctor with the highest salary.?
select p.patient_name,
    d.doctor_name,
    d.salary
from Patients p 
join Doctors d on p.doctor_id = d.doctor_id
where d.salary=(select max(salary) from Doctors)




--2.Show doctors working in the department with the highest budget.?

select d.doctor_name,b.department_name,b.budget
from Doctors d
join Departments b on d.department_id =b.department_id
where b.budget=(select max(budget) from Departments)




--3.Find patients admitted after the patient with the highest bill.?
select patient_name,admission_date, bill_amount
from Patients 
where admission_date > (select admission_date from patients where  bill_amount=(select max(bill_amount) from patients)) 
order by admission_date 

--4.Show appointments scheduled with the doctor having the highest consultation fee.?

select d.doctor_name ,a. appointment_date,a.consultation_fee
from  Appointments a
join Doctors d on d.doctor_id=a.doctor_id
where d.consultation_fee =(select max(consultation_fee) from Appointments)




--5.Find doctors working in the oldest department (earliest established year).?
select d.doctor_name ,b.department_name,b.established_year
from Doctors d 
join Departments b on d.department_id=b.department_id
where b.established_year =(select min(established_year) from Departments )

--6.Show patients whose bill is greater than the average bill.?
select  patient_name,bill_amount
from Patients 
where bill_amount>(select avg(bill_amount) from Patients)

--7--.Find appointments booked with the highest-rated doctor.?

select a.appointment_date,d.doctor_name,d.rating
from Doctors d
join Appointments a on d.doctor_id=a.doctor_id
where rating=(select max(rating) from Doctors)

--8.Show doctors whose salary is greater than the average salary.?

select doctor_name ,salary
from Doctors 
where salary>(select avg(salary) from Doctors)


--9--.Find patients treated by doctors in the Cardiology department.?

select p.patient_name,d.doctor_name,b.department_name
from Doctors d 
join patients p  on p.doctor_id=d.doctor_id
join Departments b on b.department_id=d.department_id
where department_name ='Cardiology 61'




--10.Show appointments where the consultation fee is greater than the average consultation fee.?
 select  appointment_date ,consultation_fee
 from Appointments 
 where consultation_fee > (select avg(consultation_fee ) from Appointments )



--11.Find the highest-paid doctor in each department.?

select d.doctor_name ,d.salary,b.department_name 
from Doctors d
join Departments b on d.department_id =b.department_id
where d.salary= (select max(salary) from Doctors
where d.department_id = b.department_id
);


--12.Find doctors earning more than the average salary of their department.?
select d.doctor_name ,d.salary,b.department_name
from Doctors d 
join Departments b on b.department_id= d.department_id 
where d.salary>=(select avg(d2.salary) from Doctors d2
where d2.department_id = d.department_id 
);

--13.Show patients whose bill is higher than the average bill of patients treated by the same doctor.?

select p.patient_name,p.bill_amount,d.doctor_name
from patients p
join Doctors d on p.doctor_id= d.doctor_id 
where p.bill_amount>=(select avg(p2.bill_amount) from patients p2
where p.doctor_id = p2.doctor_id 
);

-- 14.Find the youngest patient under each doctor.?



select p.patient_name,p.age,d.doctor_name
from patients p
join Doctors d on p.doctor_id= d.doctor_id 
where p.age>(select min(p2.age) from patients p2
where p.doctor_id = p2.doctor_id 
);


--15.Show doctors whose rating is higher than the average rating of their department.?

select d.doctor_name,d.rating,b.department_name
from Doctors d
join Departments b on d.department_id=b.department_id
where d.rating>(select avg(d2.rating) from doctors d2
where b.department_id=d2.department_id);

--16.Find the patient with the highest bill under each doctors?

select p.patient_name,p.bill_amount,d.doctor_name
from Patients p 
join Doctors d on p.doctor_id =d.doctor_id
where p.bill_amount>=(select max(d2.bill_amount) from Patients d2
where d.doctor_id=d2.doctor_id);


-- 17.Show departments where the average doctor salary is greater than ₹100,000.?

select  b.department_id,
       b.department_name,
       AVG(d.salary) AS average_salary
from Departments b
join Doctors d on d.department_id=b.department_id
GROUP BY b.department_id, b.department_name
having avg(d.salary) >100000


-- 18.Find doctors whose consultation fee is greater than the average consultation fee of their department.?

select d.consultation_fee,b.department_name ,d.doctor_name 
from Doctors d
join Departments b on d.department_id=b.department_id
where d.consultation_fee> (select avg(d2.consultation_fee) from Doctors d2
where d.department_id =d2.department_id)

--19.Show patients admitted before the most experienced doctor joined.?
select p.patient_name,d.doctor_name,d.experience,d.joining_date,p.admission_date 
from Patients p 
join Doctors d on p.doctor_id=d.doctor_id 
WHERE p.admission_date < (
    SELECT joining_date
    FROM Doctors
		where experience=(select max(experience) from Doctors ))

