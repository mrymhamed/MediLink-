CREATE DATABASE MediLink;
USE MediLink;

CREATE TABLE PATIENT(
	patient_ID INT PRIMARY KEY AUTO_INCREMENT,
	First_name VARCHAR(15) NOT NULL,
    Last_name VARCHAR(15) NOT NULL,
    date_Of_birth DATE,
    phone_number CHAR(8),
    email VARCHAR(100) UNIQUE,
	registration_date DATE,
    gender ENUM('MALE', 'FEMALE'),
    CONSTRAINT chk_patient_phone CHECK (phone_number REGEXP '^[79][0-9]{7}$')
);

CREATE TABLE PAYMENT(
	paymentID INT PRIMARY KEY AUTO_INCREMENT,
    amount_OMR DECIMAL(10,2),
    payment_method ENUM('Cash','Card','Online'),
    payment_date DATE,
    payment_status ENUM('Paid', 'Pending', 'Failed') NOT NULL
);
CREATE TABLE DEPARTMENT(
	department_ID INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL,
    floor_number INT
);
CREATE TABLE DOCTOR(
	doctor_ID INT PRIMARY KEY AUTO_INCREMENT,
    First_name VARCHAR(15) NOT NULL,
    Last_name VARCHAR(15) NOT NULL,
    phone_number CHAR(8),
    email VARCHAR(100) UNIQUE,
    salary_OMR DECIMAL(10,2),
    specialization VARCHAR(50) NOT NULL,
    department_ID INT,
    FOREIGN KEY (department_ID) REFERENCES DEPARTMENT(department_ID) ON DELETE SET NULL,
    CONSTRAINT chk_doctor_phone CHECK (phone_number REGEXP '^[79][0-9]{7}$')
);
CREATE TABLE APPOINTMENT(
	appointment_ID INT PRIMARY KEY AUTO_INCREMENT,
    appointment_date DATE NOT NULL ,
    appointment_time TIME NOT NULL,
    appointment_status ENUM('Scheduled', 'Completed', 'Cancelled'),
    
    patient_ID INT NOT NULL,
    doctor_ID INT NOT NULL,
    paymentID INT UNIQUE, 
    
    FOREIGN KEY (patient_ID) REFERENCES PATIENT(patient_ID) ON DELETE CASCADE,
    FOREIGN KEY (doctor_ID) REFERENCES DOCTOR(doctor_ID) ON DELETE RESTRICT,
    FOREIGN KEY (paymentID) REFERENCES PAYMENT(paymentID) ON DELETE SET NULL
);
CREATE TABLE PRESCRIPTION(
	prescription_ID INT PRIMARY KEY AUTO_INCREMENT,
	medicine_name VARCHAR(100),
    issue_date DATE,
    notes VARCHAR(1000),
    dosage VARCHAR(1000),
    appointment_ID INT NOT NULL,
    FOREIGN KEY (appointment_ID) REFERENCES APPOINTMENT(appointment_ID) ON DELETE CASCADE
);
-- ==========================================
-- PATIENT TABLE DATA (1 - 300)
-- ==========================================

INSERT INTO PATIENT VALUES
(1,'Ali','Al-Harthi','2001-05-10','95555511','ali1@gmail.com','2022-01-02','MALE'),
(2,'Fatma','Al-Balushi','1999-09-12','96666622','fatma2@gmail.com','2022-01-05','FEMALE'),
(3,'Omar','Al-Lawati','2003-03-15','97777733','omar3@gmail.com','2022-01-10','MALE'),
(4,'Noor','Al-Rawahi','1998-07-21','98888844','noor4@gmail.com','2022-01-12','FEMALE'),
(5,'Salim','Al-Hinai','1997-02-28','79999955','salim5@gmail.com','2022-01-18','MALE'),

(6,'Maryam','Al-Busaidi','2000-11-09','91111116','maryam6@gmail.com','2022-01-22','FEMALE'),
(7,'Khalid','Al-Kindi','1995-04-17','92222227','khalid7@gmail.com','2022-01-30','MALE'),
(8,'Aisha','Al-Farsi','2002-08-13','93333338','aisha8@gmail.com','2022-02-01','FEMALE'),
(9,'Hassan','Al-Maamari','1996-01-25','94444449','hassan9@gmail.com','2022-02-06','MALE'),
(10,'Maha','Al-Raisi','2001-06-11','95555550','maha10@gmail.com','2022-02-10','FEMALE'),

(11,'Ahmed','Al-Harthi','1994-10-08','96666661','ahmed11@gmail.com','2022-02-15','MALE'),
(12,'Sara','Al-Balushi','1999-12-19','97777772','sara12@gmail.com','2022-02-18','FEMALE'),
(13,'Saeed','Al-Lawati','2000-03-14','98888883','saeed13@gmail.com','2022-02-22','MALE'),
(14,'Huda','Al-Rawahi','1998-05-06','79999994','huda14@gmail.com','2022-03-01','FEMALE'),
(15,'Yousef','Al-Hinai','1997-09-09','91111125','yousef15@gmail.com','2022-03-05','MALE'),

(16,'Amal','Al-Busaidi','2002-04-20','92222236','amal16@gmail.com','2022-03-10','FEMALE'),
(17,'Talal','Al-Kindi','1993-08-01','93333347','talal17@gmail.com','2022-03-14','MALE'),
(18,'Reem','Al-Farsi','1999-11-25','94444458','reem18@gmail.com','2022-03-20','FEMALE'),
(19,'Faisal','Al-Maamari','1995-06-30','95555569','faisal19@gmail.com','2022-03-25','MALE'),
(20,'Jawaher','Al-Raisi','2001-02-18','96666670','jawaher20@gmail.com','2022-04-01','FEMALE'),

(21,'Hamad','Al-Harthi','1996-07-12','97777781','hamad21@gmail.com','2022-04-05','MALE'),
(22,'Asma','Al-Balushi','2000-01-29','98888892','asma22@gmail.com','2022-04-10','FEMALE'),
(23,'Nasser','Al-Lawati','1994-03-03','79999903','nasser23@gmail.com','2022-04-14','MALE'),
(24,'Lubna','Al-Rawahi','1998-10-15','91111114','lubna24@gmail.com','2022-04-20','FEMALE'),
(25,'Saif','Al-Hinai','1997-12-24','92222225','saif25@gmail.com','2022-04-25','MALE'),

(26,'Dalal','Al-Busaidi','2001-09-17','93333336','dalal26@gmail.com','2022-05-01','FEMALE'),
(27,'Majid','Al-Kindi','1995-11-05','94444447','majid27@gmail.com','2022-05-08','MALE'),
(28,'Rania','Al-Farsi','1999-04-08','95555558','rania28@gmail.com','2022-05-14','FEMALE'),
(29,'Salem','Al-Maamari','1996-06-06','96666669','salem29@gmail.com','2022-05-20','MALE'),
(30,'Shahd','Al-Raisi','2002-12-01','97777770','shahd30@gmail.com','2022-05-28','FEMALE'),

(31,'Murad','Al-Harthi','1998-03-12','98888031','murad31@gmail.com','2022-06-02','MALE'),
(32,'Basma','Al-Balushi','2000-05-19','79999032','basma32@gmail.com','2022-06-08','FEMALE'),
(33,'Qais','Al-Lawati','1995-08-27','91111033','qais33@gmail.com','2022-06-15','MALE'),
(34,'Raghad','Al-Rawahi','1999-01-11','92222034','raghad34@gmail.com','2022-06-20','FEMALE'),
(35,'Hilal','Al-Hinai','1996-07-22','93333035','hilal35@gmail.com','2022-06-28','MALE'),

(36,'Bushra','Al-Busaidi','2001-10-09','94444036','bushra36@gmail.com','2022-07-05','FEMALE'),
(37,'Fahad','Al-Kindi','1994-12-16','95555037','fahad37@gmail.com','2022-07-12','MALE'),
(38,'Athar','Al-Farsi','1998-04-05','96666038','athar38@gmail.com','2022-07-18','FEMALE'),
(39,'Basel','Al-Maamari','1997-06-13','97777039','basel39@gmail.com','2022-07-25','MALE'),
(40,'Rasha','Al-Raisi','2002-11-02','98888040','rasha40@gmail.com','2022-08-01','FEMALE'),

(41,'Sultan','Al-Harthi','1993-09-09','79999041','sultan41@gmail.com','2022-08-07','MALE'),
(42,'Muna','Al-Balushi','1999-02-28','91111042','muna42@gmail.com','2022-08-13','FEMALE'),
(43,'Tariq','Al-Lawati','1996-05-14','92222043','tariq43@gmail.com','2022-08-20','MALE'),
(44,'Nadia','Al-Rawahi','2000-07-07','93333044','nadia44@gmail.com','2022-08-26','FEMALE'),
(45,'Sami','Al-Hinai','1995-01-18','94444045','sami45@gmail.com','2022-09-01','MALE'),

(46,'Wafa','Al-Busaidi','1998-12-25','95555046','wafa46@gmail.com','2022-09-08','FEMALE'),
(47,'Mazin','Al-Kindi','1994-06-10','96666047','mazin47@gmail.com','2022-09-15','MALE'),
(48,'Eman','Al-Farsi','2001-03-03','97777048','eman48@gmail.com','2022-09-20','FEMALE'),
(49,'Saad','Al-Maamari','1997-08-30','98888049','saad49@gmail.com','2022-09-27','MALE'),
(50,'Noha','Al-Raisi','1999-10-11','79999050','noha50@gmail.com','2022-10-02','FEMALE'),

(51,'Jaber','Al-Harthi','1996-02-14','91111051','jaber51@gmail.com','2022-10-08','MALE'),
(52,'Rim','Al-Balushi','2000-09-09','92222052','rim52@gmail.com','2022-10-15','FEMALE'),
(53,'Maher','Al-Lawati','1995-05-21','93333053','maher53@gmail.com','2022-10-20','MALE'),
(54,'Lujain','Al-Rawahi','1999-11-30','94444054','lujain54@gmail.com','2022-10-27','FEMALE'),
(55,'Bader','Al-Hinai','1997-03-17','95555055','bader55@gmail.com','2022-11-01','MALE'),

(56,'Nisreen','Al-Busaidi','2001-06-06','96666056','nisreen56@gmail.com','2022-11-08','FEMALE'),
(57,'Hatem','Al-Kindi','1994-08-19','97777057','hatem57@gmail.com','2022-11-13','MALE'),
(58,'Jumana','Al-Farsi','1998-04-22','98888058','jumana58@gmail.com','2022-11-20','FEMALE'),
(59,'Abdullah','Al-Maamari','1996-12-11','79999059','abdullah59@gmail.com','2022-11-27','MALE'),
(60,'Ritaj','Al-Raisi','2000-01-28','91111060','ritaj60@gmail.com','2022-12-02','FEMALE'),

(61,'Mitham','Al-Harthi','1995-07-07','92222061','mitham61@gmail.com','2022-12-08','MALE'),
(62,'Hessa','Al-Balushi','1999-09-15','93333062','hessa62@gmail.com','2022-12-15','FEMALE'),
(63,'Ammar','Al-Lawati','1997-02-01','94444063','ammar63@gmail.com','2022-12-20','MALE'),
(64,'Rana','Al-Rawahi','2001-04-19','95555064','rana64@gmail.com','2022-12-27','FEMALE'),
(65,'Yaqoub','Al-Hinai','1994-10-25','96666065','yaqoub65@gmail.com','2023-01-03','MALE'),

(66,'Dalya','Al-Busaidi','1998-06-13','97777066','dalya66@gmail.com','2023-01-08','FEMALE'),
(67,'Khamis','Al-Kindi','1996-08-08','98888067','khamis67@gmail.com','2023-01-15','MALE'),
(68,'Shaima','Al-Farsi','2000-03-14','79999068','shaima68@gmail.com','2023-01-20','FEMALE'),
(69,'Hilmi','Al-Maamari','1995-11-11','91111069','hilmi69@gmail.com','2023-01-28','MALE'),
(70,'Athba','Al-Raisi','1999-05-05','92222070','athba70@gmail.com','2023-02-03','FEMALE'),

(71,'Faris','Al-Harthi','1997-01-17','93333071','faris71@gmail.com','2023-02-10','MALE'),
(72,'Razan','Al-Balushi','2001-07-09','94444072','razan72@gmail.com','2023-02-15','FEMALE'),
(73,'Anas','Al-Lawati','1994-12-22','95555073','anas73@gmail.com','2023-02-21','MALE'),
(74,'Nawal','Al-Rawahi','1998-02-27','96666074','nawal74@gmail.com','2023-02-28','FEMALE'),
(75,'Khalfan','Al-Hinai','1995-04-18','97777075','khalfan75@gmail.com','2023-03-04','MALE'),

(76,'Marwa','Al-Busaidi','1999-08-12','98888076','marwa76@gmail.com','2023-03-10','FEMALE'),
(77,'Adel','Al-Kindi','1996-06-30','79999077','adel77@gmail.com','2023-03-16','MALE'),
(78,'Ruba','Al-Farsi','2000-09-21','91111078','ruba78@gmail.com','2023-03-22','FEMALE'),
(79,'Hamza','Al-Maamari','1995-03-08','92222079','hamza79@gmail.com','2023-03-29','MALE'),
(80,'Dima','Al-Raisi','1998-11-05','93333080','dima80@gmail.com','2023-04-02','FEMALE'),

(81,'Ziyad','Al-Harthi','1994-01-12','94444081','ziyad81@gmail.com','2023-04-08','MALE'),
(82,'Rawan','Al-Balushi','1999-06-18','95555082','rawan82@gmail.com','2023-04-14','FEMALE'),
(83,'Sufyan','Al-Lawati','1997-10-02','96666083','sufyan83@gmail.com','2023-04-20','MALE'),
(84,'Buthaina','Al-Rawahi','2001-12-09','97777084','buthaina84@gmail.com','2023-04-27','FEMALE'),
(85,'Taleb','Al-Hinai','1995-05-27','98888085','taleb85@gmail.com','2023-05-02','MALE'),

(86,'Alya','Al-Busaidi','1998-08-14','79999086','alya86@gmail.com','2023-05-08','FEMALE'),
(87,'Mahmood','Al-Kindi','1996-02-25','91111087','mahmood87@gmail.com','2023-05-15','MALE'),
(88,'Lina','Al-Farsi','2000-07-07','92222088','lina88@gmail.com','2023-05-20','FEMALE'),
(89,'Tamer','Al-Maamari','1994-11-16','93333089','tamer89@gmail.com','2023-05-27','MALE'),
(90,'Raghda','Al-Raisi','1999-04-04','94444090','raghda90@gmail.com','2023-06-02','FEMALE'),

(91,'Oday','Al-Harthi','1995-09-11','95555091','oday91@gmail.com','2023-06-09','MALE'),
(92,'Lama','Al-Balushi','2001-03-29','96666092','lama92@gmail.com','2023-06-14','FEMALE'),
(93,'Kareem','Al-Lawati','1996-06-01','97777093','kareem93@gmail.com','2023-06-21','MALE'),
(94,'Sahar','Al-Rawahi','1998-01-18','98888094','sahar94@gmail.com','2023-06-27','FEMALE'),
(95,'Nayef','Al-Hinai','1994-07-25','79999095','nayef95@gmail.com','2023-07-03','MALE'),

(96,'Raneem','Al-Busaidi','1999-10-13','91111096','raneem96@gmail.com','2023-07-08','FEMALE'),
(97,'Waleed','Al-Kindi','1997-02-20','92222097','waleed97@gmail.com','2023-07-15','MALE'),
(98,'Dana','Al-Farsi','2000-05-05','93333098','dana98@gmail.com','2023-07-22','FEMALE'),
(99,'Mansoor','Al-Maamari','1995-08-30','94444099','mansoor99@gmail.com','2023-07-28','MALE'),
(100,'Shouq','Al-Raisi','1998-12-01','95555100','shouq100@gmail.com','2023-08-03','FEMALE'),

(101,'Zaher','Al-Harthi','1994-04-18','96666101','zaher101@gmail.com','2023-08-09','MALE'),
(102,'Noura','Al-Balushi','1999-11-11','97777102','noura102@gmail.com','2023-08-15','FEMALE'),
(103,'Khaled','Al-Lawati','1996-01-28','98888103','khaled103@gmail.com','2023-08-21','MALE'),
(104,'Mariam','Al-Rawahi','2001-06-17','79999104','mariam104@gmail.com','2023-08-28','FEMALE'),
(105,'Sultan','Al-Hinai','1995-03-03','91111105','sultan105@gmail.com','2023-09-02','MALE'),

(106,'Hoor','Al-Busaidi','1998-09-09','92222106','hoor106@gmail.com','2023-09-08','FEMALE'),
(107,'Basil','Al-Kindi','1997-12-22','93333107','basil107@gmail.com','2023-09-14','MALE'),
(108,'Abeer','Al-Farsi','2000-02-14','94444108','abeer108@gmail.com','2023-09-20','FEMALE'),
(109,'Raed','Al-Maamari','1994-06-06','95555109','raed109@gmail.com','2023-09-27','MALE'),
(110,'Misk','Al-Raisi','1999-05-25','96666110','misk110@gmail.com','2023-10-01','FEMALE'),

(111,'Haitham','Al-Harthi','1996-08-08','97777111','haitham111@gmail.com','2023-10-08','MALE'),
(112,'Tasneem','Al-Balushi','2000-10-19','98888112','tasneem112@gmail.com','2023-10-14','FEMALE'),
(113,'Baraa','Al-Lawati','1995-01-07','79999113','baraa113@gmail.com','2023-10-20','MALE'),
(114,'Yumna','Al-Rawahi','1998-03-22','91111114','yumna114@gmail.com','2023-10-27','FEMALE'),
(115,'Fawaz','Al-Hinai','1994-07-15','92222115','fawaz115@gmail.com','2023-11-02','MALE'),

(116,'Sadeen','Al-Busaidi','1999-11-01','93333116','sadeen116@gmail.com','2023-11-09','FEMALE'),
(117,'Laith','Al-Kindi','1997-04-10','94444117','laith117@gmail.com','2023-11-15','MALE'),
(118,'Ghala','Al-Farsi','2001-02-02','95555118','ghala118@gmail.com','2023-11-20','FEMALE'),
(119,'Moaaz','Al-Maamari','1995-06-18','96666119','moaaz119@gmail.com','2023-11-28','MALE'),
(120,'Rital','Al-Raisi','1998-09-09','97777120','rital120@gmail.com','2023-12-03','FEMALE'),

(121,'Nibras','Al-Harthi','1994-12-12','98888121','nibras121@gmail.com','2023-12-09','MALE'),
(122,'Layan','Al-Balushi','2000-04-27','79999122','layan122@gmail.com','2023-12-15','FEMALE'),
(123,'Iyad','Al-Lawati','1996-07-30','91111123','iyad123@gmail.com','2023-12-20','MALE'),
(124,'Afnan','Al-Rawahi','1999-02-14','92222124','afnan124@gmail.com','2023-12-28','FEMALE'),
(125,'Joud','Al-Hinai','1995-08-25','93333125','joud125@gmail.com','2024-01-03','FEMALE'),

(126,'Anwar','Al-Busaidi','1998-05-05','94444126','anwar126@gmail.com','2024-01-09','MALE'),
(127,'Haneen','Al-Kindi','2001-09-19','95555127','haneen127@gmail.com','2024-01-15','FEMALE'),
(128,'Taha','Al-Farsi','1994-03-03','96666128','taha128@gmail.com','2024-01-21','MALE'),
(129,'Retaj','Al-Maamari','1999-10-11','97777129','retaj129@gmail.com','2024-01-28','FEMALE'),
(130,'Nader','Al-Raisi','1996-01-18','98888130','nader130@gmail.com','2024-02-02','MALE'),

(131,'Shaden','Al-Harthi','2000-06-07','79999131','shaden131@gmail.com','2024-02-09','FEMALE'),
(132,'Osama','Al-Balushi','1995-11-23','91111132','osama132@gmail.com','2024-02-14','MALE'),
(133,'Ward','Al-Lawati','1998-04-14','92222133','ward133@gmail.com','2024-02-20','FEMALE'),
(134,'Yamen','Al-Rawahi','1994-09-09','93333134','yamen134@gmail.com','2024-02-27','MALE'),
(135,'Lulwa','Al-Hinai','2001-01-25','94444135','lulwa135@gmail.com','2024-03-03','FEMALE'),

(136,'Kinan','Al-Busaidi','1997-03-17','95555136','kinan136@gmail.com','2024-03-10','MALE'),
(137,'Elaf','Al-Kindi','1999-12-30','96666137','elaf137@gmail.com','2024-03-16','FEMALE'),
(138,'Hussein','Al-Farsi','1995-05-12','97777138','hussein138@gmail.com','2024-03-21','MALE'),
(139,'Sila','Al-Maamari','2000-08-08','98888139','sila139@gmail.com','2024-03-28','FEMALE'),
(140,'Rayyan','Al-Raisi','1996-02-27','79999140','rayyan140@gmail.com','2024-04-02','MALE'),

(141,'Aseel','Al-Harthi','1998-07-14','91111141','aseel141@gmail.com','2024-04-08','FEMALE'),
(142,'Fadi','Al-Balushi','1994-11-05','92222142','fadi142@gmail.com','2024-04-15','MALE'),
(143,'Nadine','Al-Lawati','2001-03-19','93333143','nadine143@gmail.com','2024-04-20','FEMALE'),
(144,'Samer','Al-Rawahi','1996-09-01','94444144','samer144@gmail.com','2024-04-27','MALE'),
(145,'Mira','Al-Hinai','1999-05-25','95555145','mira145@gmail.com','2024-05-03','FEMALE'),

(146,'Hisham','Al-Busaidi','1995-12-08','96666146','hisham146@gmail.com','2024-05-09','MALE'),
(147,'Tala','Al-Kindi','2000-04-14','97777147','tala147@gmail.com','2024-05-15','FEMALE'),
(148,'Adnan','Al-Farsi','1997-08-22','98888148','adnan148@gmail.com','2024-05-22','MALE'),
(149,'Lina','Al-Maamari','1998-10-10','79999149','lina149@gmail.com','2024-05-27','FEMALE'),
(150,'Rakan','Al-Raisi','1994-02-18','91111150','rakan150@gmail.com','2024-06-03','MALE'),

(151,'Jana','Al-Harthi','2001-01-07','92222151','jana151@gmail.com','2024-06-08','FEMALE'),
(152,'Nawaf','Al-Balushi','1996-06-30','93333152','nawaf152@gmail.com','2024-06-14','MALE'),
(153,'Dania','Al-Lawati','1999-09-09','94444153','dania153@gmail.com','2024-06-20','FEMALE'),
(154,'Karam','Al-Rawahi','1995-03-12','95555154','karam154@gmail.com','2024-06-27','MALE'),
(155,'Mays','Al-Hinai','1998-11-01','96666155','mays155@gmail.com','2024-07-02','FEMALE'),

(156,'Tamer','Al-Busaidi','1994-05-19','97777156','tamer156@gmail.com','2024-07-09','MALE'),
(157,'Yara','Al-Kindi','2000-08-08','98888157','yara157@gmail.com','2024-07-15','FEMALE'),
(158,'Bilal','Al-Farsi','1997-12-24','79999158','bilal158@gmail.com','2024-07-21','MALE'),
(159,'Celine','Al-Maamari','1999-04-04','91111159','celine159@gmail.com','2024-07-28','FEMALE'),
(160,'Ayman','Al-Raisi','1995-07-17','92222160','ayman160@gmail.com','2024-08-02','MALE'),

(161,'Lamar','Al-Harthi','2001-02-28','93333161','lamar161@gmail.com','2024-08-09','FEMALE'),
(162,'Bashar','Al-Balushi','1996-10-11','94444162','bashar162@gmail.com','2024-08-15','MALE'),
(163,'Hiba','Al-Lawati','1998-01-14','95555163','hiba163@gmail.com','2024-08-21','FEMALE'),
(164,'Raed','Al-Rawahi','1994-09-29','96666164','raed164@gmail.com','2024-08-28','MALE'),
(165,'Jouri','Al-Hinai','2000-06-06','97777165','jouri165@gmail.com','2024-09-03','FEMALE'),

(166,'Suhail','Al-Busaidi','1995-11-11','98888166','suhail166@gmail.com','2024-09-08','MALE'),
(167,'Layan','Al-Kindi','1999-03-08','79999167','layan167@gmail.com','2024-09-15','FEMALE'),
(168,'Qutaiba','Al-Farsi','1997-05-22','91111168','qutaiba168@gmail.com','2024-09-20','MALE'),
(169,'Rimas','Al-Maamari','2001-07-07','92222169','rimas169@gmail.com','2024-09-27','FEMALE'),
(170,'Zaid','Al-Raisi','1996-04-16','93333170','zaid170@gmail.com','2024-10-02','MALE'),

(171,'Farah','Al-Harthi','1998-12-12','94444171','farah171@gmail.com','2024-10-08','FEMALE'),
(172,'Yousef','Al-Balushi','1995-01-19','95555172','yousef172@gmail.com','2024-10-14','MALE'),
(173,'Raghad','Al-Lawati','2000-09-03','96666173','raghad173@gmail.com','2024-10-20','FEMALE'),
(174,'Hamad','Al-Rawahi','1996-02-25','97777174','hamad174@gmail.com','2024-10-27','MALE'),
(175,'Alya','Al-Hinai','1999-08-08','98888175','alya175@gmail.com','2024-11-02','FEMALE'),

(176,'Saqr','Al-Busaidi','1994-07-07','79999176','saqr176@gmail.com','2024-11-09','MALE'),
(177,'Mila','Al-Kindi','2001-10-15','91111177','mila177@gmail.com','2024-11-14','FEMALE'),
(178,'Tariq','Al-Farsi','1997-04-01','92222178','tariq178@gmail.com','2024-11-20','MALE'),
(179,'Noura','Al-Maamari','1998-11-22','93333179','noura179@gmail.com','2024-11-27','FEMALE'),
(180,'Salem','Al-Raisi','1995-05-05','94444180','salem180@gmail.com','2024-12-03','MALE'),

(181,'Retal','Al-Harthi','2000-01-30','95555181','retal181@gmail.com','2024-12-08','FEMALE'),
(182,'Majed','Al-Balushi','1996-06-14','96666182','majed182@gmail.com','2024-12-15','MALE'),
(183,'Tasneem','Al-Lawati','1999-03-17','97777183','tasneem183@gmail.com','2024-12-20','FEMALE'),
(184,'Haidar','Al-Rawahi','1994-10-10','98888184','haidar184@gmail.com','2024-12-27','MALE'),
(185,'Jana','Al-Hinai','2001-12-01','79999185','jana185@gmail.com','2025-01-03','FEMALE'),

(186,'Mansour','Al-Busaidi','1997-09-12','91111186','mansour186@gmail.com','2025-01-09','MALE'),
(187,'Shahd','Al-Kindi','1998-02-28','92222187','shahd187@gmail.com','2025-01-14','FEMALE'),
(188,'Fahad','Al-Farsi','1995-07-19','93333188','fahad188@gmail.com','2025-01-20','MALE'),
(189,'Raneem','Al-Maamari','2000-05-09','94444189','raneem189@gmail.com','2025-01-27','FEMALE'),
(190,'Ammar','Al-Raisi','1996-08-08','95555190','ammar190@gmail.com','2025-02-02','MALE'),

(191,'Noha','Al-Harthi','1999-11-27','96666191','noha191@gmail.com','2025-02-08','FEMALE'),
(192,'Khalfan','Al-Balushi','1994-03-03','97777192','khalfan192@gmail.com','2025-02-15','MALE'),
(193,'Dana','Al-Lawati','2001-04-18','98888193','dana193@gmail.com','2025-02-20','FEMALE'),
(194,'Murad','Al-Rawahi','1997-01-25','79999194','murad194@gmail.com','2025-02-28','MALE'),
(195,'Lujain','Al-Hinai','1998-06-06','91111195','lujain195@gmail.com','2025-03-03','FEMALE'),

(196,'Abdulrahman','Al-Busaidi','1995-10-14','92222196','abdulrahman196@gmail.com','2025-03-09','MALE'),
(197,'Mariam','Al-Kindi','2000-02-11','93333197','mariam197@gmail.com','2025-03-15','FEMALE'),
(198,'Saeed','Al-Farsi','1996-12-24','94444198','saeed198@gmail.com','2025-03-20','MALE'),
(199,'Basma','Al-Maamari','1999-05-19','95555199','basma199@gmail.com','2025-03-28','FEMALE'),
(200,'Hilal','Al-Raisi','1994-08-30','96666200','hilal200@gmail.com','2025-04-02','MALE');


-- ==========================================
-- PAYMENT TABLE DATA (1 - 100)
-- ==========================================

INSERT INTO PAYMENT VALUES
(1,25.00,'Cash','2025-01-05','Paid'),
(2,30.00,'Card','2025-01-06','Paid'),
(3,20.00,'Online','2025-01-07','Pending'),
(4,45.00,'Cash','2025-01-08','Paid'),
(5,35.00,'Card','2025-01-09','Failed'),

(6,28.00,'Online','2025-01-10','Paid'),
(7,32.00,'Cash','2025-01-11','Pending'),
(8,50.00,'Card','2025-01-12','Failed'),
(9,40.00,'Online','2025-01-13','Paid'),
(10,22.00,'Cash','2025-01-14','Paid'),

(11,27.00,'Card','2025-01-15','Paid'),
(12,33.00,'Online','2025-01-16','Pending'),
(13,18.00,'Cash','2025-01-17','Paid'),
(14,55.00,'Card','2025-01-18','Paid'),
(15,38.00,'Online','2025-01-19','Failed'),

(16,24.00,'Cash','2025-01-20','Paid'),
(17,29.00,'Card','2025-01-21','Pending'),
(18,60.00,'Online','2025-01-22','Paid'),
(19,42.00,'Cash','2025-01-23','Paid'),
(20,36.00,'Card','2025-01-24','Failed'),

(21,21.00,'Online','2025-01-25','Paid'),
(22,34.00,'Cash','2025-01-26','Paid'),
(23,26.00,'Card','2025-01-27','Pending'),
(24,48.00,'Online','2025-01-28','Paid'),
(25,39.00,'Cash','2025-01-29','Failed'),

(26,31.00,'Card','2025-01-30','Paid'),
(27,23.00,'Online','2025-01-31','Pending'),
(28,52.00,'Cash','2025-02-01','Paid'),
(29,44.00,'Card','2025-02-02','Paid'),
(30,37.00,'Online','2025-02-03','Failed'),

(31,20.00,'Cash','2025-02-04','Paid'),
(32,35.00,'Card','2025-02-05','Pending'),
(33,25.00,'Online','2025-02-06','Paid'),
(34,49.00,'Cash','2025-02-07','Paid'),
(35,41.00,'Card','2025-02-08','Failed'),

(36,30.00,'Online','2025-02-09','Paid'),
(37,27.00,'Cash','2025-02-10','Pending'),
(38,58.00,'Card','2025-02-11','Paid'),
(39,43.00,'Online','2025-02-12','Paid'),
(40,33.00,'Cash','2025-02-13','Failed'),

(41,19.00,'Card','2025-02-14','Paid'),
(42,36.00,'Online','2025-02-15','Pending'),
(43,24.00,'Cash','2025-02-16','Paid'),
(44,54.00,'Card','2025-02-17','Paid'),
(45,40.00,'Online','2025-02-18','Failed'),

(46,26.00,'Cash','2025-02-19','Paid'),
(47,31.00,'Card','2025-02-20','Pending'),
(48,57.00,'Online','2025-02-21','Paid'),
(49,46.00,'Cash','2025-02-22','Paid'),
(50,34.00,'Card','2025-02-23','Failed'),

(51,25.00,'Online','2025-02-24','Paid'),
(52,30.00,'Cash','2025-02-25','Paid'),
(53,22.00,'Card','2025-02-26','Pending'),
(54,47.00,'Online','2025-02-27','Paid'),
(55,39.00,'Cash','2025-02-28','Failed'),

(56,28.00,'Card','2025-03-01','Paid'),
(57,32.00,'Online','2025-03-02','Pending'),
(58,55.00,'Cash','2025-03-03','Paid'),
(59,45.00,'Card','2025-03-04','Paid'),
(60,38.00,'Online','2025-03-05','Failed'),

(61,23.00,'Cash','2025-03-06','Paid'),
(62,34.00,'Card','2025-03-07','Pending'),
(63,21.00,'Online','2025-03-08','Paid'),
(64,53.00,'Cash','2025-03-09','Paid'),
(65,42.00,'Card','2025-03-10','Failed'),

(66,29.00,'Online','2025-03-11','Paid'),
(67,27.00,'Cash','2025-03-12','Pending'),
(68,56.00,'Card','2025-03-13','Paid'),
(69,44.00,'Online','2025-03-14','Paid'),
(70,35.00,'Cash','2025-03-15','Failed'),

(71,24.00,'Card','2025-03-16','Paid'),
(72,37.00,'Online','2025-03-17','Pending'),
(73,20.00,'Cash','2025-03-18','Paid'),
(74,51.00,'Card','2025-03-19','Paid'),
(75,43.00,'Online','2025-03-20','Failed'),

(76,30.00,'Cash','2025-03-21','Paid'),
(77,28.00,'Card','2025-03-22','Pending'),
(78,59.00,'Online','2025-03-23','Paid'),
(79,47.00,'Cash','2025-03-24','Paid'),
(80,36.00,'Card','2025-03-25','Failed'),

(81,22.00,'Online','2025-03-26','Paid'),
(82,35.00,'Cash','2025-03-27','Pending'),
(83,25.00,'Card','2025-03-28','Paid'),
(84,52.00,'Online','2025-03-29','Paid'),
(85,41.00,'Cash','2025-03-30','Failed'),

(86,27.00,'Card','2025-03-31','Paid'),
(87,33.00,'Online','2025-04-01','Pending'),
(88,58.00,'Cash','2025-04-02','Paid'),
(89,46.00,'Card','2025-04-03','Paid'),
(90,39.00,'Online','2025-04-04','Failed'),

(91,21.00,'Cash','2025-04-05','Paid'),
(92,36.00,'Card','2025-04-06','Pending'),
(93,23.00,'Online','2025-04-07','Paid'),
(94,50.00,'Cash','2025-04-08','Paid'),
(95,40.00,'Card','2025-04-09','Failed'),

(96,29.00,'Online','2025-04-10','Paid'),
(97,31.00,'Cash','2025-04-11','Pending'),
(98,57.00,'Card','2025-04-12','Paid'),
(99,45.00,'Online','2025-04-13','Paid'),
(100,37.00,'Cash','2025-04-14','Failed'),

(101,26.00,'Card','2025-04-15','Paid'),
(102,34.00,'Online','2025-04-16','Pending'),
(103,22.00,'Cash','2025-04-17','Paid'),
(104,53.00,'Card','2025-04-18','Paid'),
(105,41.00,'Online','2025-04-19','Failed'),

(106,30.00,'Cash','2025-04-20','Paid'),
(107,28.00,'Card','2025-04-21','Pending'),
(108,56.00,'Online','2025-04-22','Paid'),
(109,44.00,'Cash','2025-04-23','Paid'),
(110,36.00,'Card','2025-04-24','Failed'),

(111,24.00,'Online','2025-04-25','Paid'),
(112,35.00,'Cash','2025-04-26','Pending'),
(113,20.00,'Card','2025-04-27','Paid'),
(114,52.00,'Online','2025-04-28','Paid'),
(115,43.00,'Cash','2025-04-29','Failed'),

(116,27.00,'Card','2025-04-30','Paid'),
(117,32.00,'Online','2025-05-01','Pending'),
(118,58.00,'Cash','2025-05-02','Paid'),
(119,47.00,'Card','2025-05-03','Paid'),
(120,39.00,'Online','2025-05-04','Failed'),

(121,22.00,'Cash','2025-05-05','Paid'),
(122,36.00,'Card','2025-05-06','Pending'),
(123,25.00,'Online','2025-05-07','Paid'),
(124,54.00,'Cash','2025-05-08','Paid'),
(125,42.00,'Card','2025-05-09','Failed'),

(126,28.00,'Online','2025-05-10','Paid'),
(127,31.00,'Cash','2025-05-11','Pending'),
(128,59.00,'Card','2025-05-12','Paid'),
(129,45.00,'Online','2025-05-13','Paid'),
(130,38.00,'Cash','2025-05-14','Failed'),

(131,23.00,'Card','2025-05-15','Paid'),
(132,37.00,'Online','2025-05-16','Pending'),
(133,21.00,'Cash','2025-05-17','Paid'),
(134,51.00,'Card','2025-05-18','Paid'),
(135,40.00,'Online','2025-05-19','Failed'),

(136,29.00,'Cash','2025-05-20','Paid'),
(137,33.00,'Card','2025-05-21','Pending'),
(138,57.00,'Online','2025-05-22','Paid'),
(139,46.00,'Cash','2025-05-23','Paid'),
(140,35.00,'Card','2025-05-24','Failed'),

(141,24.00,'Online','2025-05-25','Paid'),
(142,34.00,'Cash','2025-05-26','Pending'),
(143,22.00,'Card','2025-05-27','Paid'),
(144,55.00,'Online','2025-05-28','Paid'),
(145,43.00,'Cash','2025-05-29','Failed'),

(146,27.00,'Card','2025-05-30','Paid'),
(147,30.00,'Online','2025-05-31','Pending'),
(148,58.00,'Cash','2025-06-01','Paid'),
(149,47.00,'Card','2025-06-02','Paid'),
(150,39.00,'Online','2025-06-03','Failed'),

(151,25.00,'Cash','2025-06-04','Paid'),
(152,36.00,'Card','2025-06-05','Pending'),
(153,20.00,'Online','2025-06-06','Paid'),
(154,52.00,'Cash','2025-06-07','Paid'),
(155,41.00,'Card','2025-06-08','Failed'),

(156,28.00,'Online','2025-06-09','Paid'),
(157,31.00,'Cash','2025-06-10','Pending'),
(158,56.00,'Card','2025-06-11','Paid'),
(159,44.00,'Online','2025-06-12','Paid'),
(160,37.00,'Cash','2025-06-13','Failed'),

(161,23.00,'Card','2025-06-14','Paid'),
(162,35.00,'Online','2025-06-15','Pending'),
(163,21.00,'Cash','2025-06-16','Paid'),
(164,53.00,'Card','2025-06-17','Paid'),
(165,42.00,'Online','2025-06-18','Failed'),

(166,29.00,'Cash','2025-06-19','Paid'),
(167,32.00,'Card','2025-06-20','Pending'),
(168,57.00,'Online','2025-06-21','Paid'),
(169,46.00,'Cash','2025-06-22','Paid'),
(170,38.00,'Card','2025-06-23','Failed'),

(171,24.00,'Online','2025-06-24','Paid'),
(172,34.00,'Cash','2025-06-25','Pending'),
(173,22.00,'Card','2025-06-26','Paid'),
(174,54.00,'Online','2025-06-27','Paid'),
(175,40.00,'Cash','2025-06-28','Failed'),

(176,27.00,'Card','2025-06-29','Paid'),
(177,30.00,'Online','2025-06-30','Pending'),
(178,58.00,'Cash','2025-07-01','Paid'),
(179,45.00,'Card','2025-07-02','Paid'),
(180,39.00,'Online','2025-07-03','Failed'),

(181,25.00,'Cash','2025-07-04','Paid'),
(182,36.00,'Card','2025-07-05','Pending'),
(183,20.00,'Online','2025-07-06','Paid'),
(184,51.00,'Cash','2025-07-07','Paid'),
(185,43.00,'Card','2025-07-08','Failed'),

(186,28.00,'Online','2025-07-09','Paid'),
(187,31.00,'Cash','2025-07-10','Pending'),
(188,56.00,'Card','2025-07-11','Paid'),
(189,47.00,'Online','2025-07-12','Paid'),
(190,37.00,'Cash','2025-07-13','Failed'),

(191,23.00,'Card','2025-07-14','Paid'),
(192,35.00,'Online','2025-07-15','Pending'),
(193,21.00,'Cash','2025-07-16','Paid'),
(194,52.00,'Card','2025-07-17','Paid'),
(195,41.00,'Online','2025-07-18','Failed'),

(196,29.00,'Cash','2025-07-19','Paid'),
(197,33.00,'Card','2025-07-20','Pending'),
(198,57.00,'Online','2025-07-21','Paid'),
(199,46.00,'Cash','2025-07-22','Paid'),
(200,38.00,'Card','2025-07-23','Failed');


-- ==========================================
-- DEPARTMENT TABLE DATA
-- ==========================================

INSERT INTO DEPARTMENT VALUES
(1,'Cardiology',1),
(2,'Dermatology',2),
(3,'Pediatrics',1),
(4,'Orthopedics',3),
(5,'Neurology',2),
(6,'General Medicine',1),
(7,'ENT',2),
(8,'Dentistry',3),
(9,'Radiology',4),
(10,'Emergency',1),
(11,'Ophthalmology',2),
(12,'Gynecology',3),
(13,'Urology',4),
(14,'Psychiatry',2);

-- ==========================================
-- DOCTOR TABLE DATA (100 RECORDS)
-- ==========================================

INSERT INTO DOCTOR VALUES
(101,'Dr. Ahmed','Al-Harthi','91230001','ahmed101@clinic.com',2200,'Cardiologist',1),
(102,'Dr. Sara','Al-Balushi','92340002','sara102@clinic.com',2100,'Dermatologist',2),
(103,'Dr. Mona','Al-Lawati','93450003','mona103@clinic.com',2300,'Pediatrician',3),
(104,'Dr. Khalid','Al-Rawahi','94560004','khalid104@clinic.com',2400,'Orthopedic',4),
(105,'Dr. Fatma','Al-Hinai','95670005','fatma105@clinic.com',2500,'Neurologist',5),

(106,'Dr. Salim','Al-Busaidi','96780006','salim106@clinic.com',2000,'General Physician',6),
(107,'Dr. Maryam','Al-Kindi','97890007','maryam107@clinic.com',2100,'ENT Specialist',7),
(108,'Dr. Rashid','Al-Farsi','98900008','rashid108@clinic.com',2200,'Dentist',8),
(109,'Dr. Noor','Al-Maamari','79010009','noor109@clinic.com',2600,'Radiologist',9),
(110,'Dr. Hassan','Al-Raisi','70120010','hassan110@clinic.com',2700,'Emergency Doctor',10),

(111,'Dr. Ali','Al-Harthi','71230011','ali111@clinic.com',2250,'Cardiologist',1),
(112,'Dr. Maha','Al-Balushi','72340012','maha112@clinic.com',2150,'Dermatologist',2),
(113,'Dr. Said','Al-Lawati','73450013','said113@clinic.com',2350,'Pediatrician',3),
(114,'Dr. Huda','Al-Rawahi','74560014','huda114@clinic.com',2450,'Orthopedic',4),
(115,'Dr. Yousef','Al-Hinai','75670015','yousef115@clinic.com',2550,'Neurologist',5),

(116,'Dr. Amal','Al-Busaidi','76780016','amal116@clinic.com',2050,'General Physician',6),
(117,'Dr. Talal','Al-Kindi','77890017','talal117@clinic.com',2150,'ENT Specialist',7),
(118,'Dr. Reem','Al-Farsi','78900018','reem118@clinic.com',2250,'Dentist',8),
(119,'Dr. Faisal','Al-Maamari','79010019','faisal119@clinic.com',2650,'Radiologist',9),
(120,'Dr. Jawaher','Al-Raisi','70120020','jawaher120@clinic.com',2750,'Emergency Doctor',10),

(121,'Dr. Hamad','Al-Harthi','71230021','hamad121@clinic.com',2200,'Cardiologist',1),
(122,'Dr. Asma','Al-Balushi','72340022','asma122@clinic.com',2100,'Dermatologist',2),
(123,'Dr. Nasser','Al-Lawati','73450023','nasser123@clinic.com',2300,'Pediatrician',3),
(124,'Dr. Lubna','Al-Rawahi','74560024','lubna124@clinic.com',2400,'Orthopedic',4),
(125,'Dr. Saif','Al-Hinai','75670025','saif125@clinic.com',2500,'Neurologist',5),

(126,'Dr. Dalal','Al-Busaidi','76780026','dalal126@clinic.com',2000,'General Physician',6),
(127,'Dr. Majid','Al-Kindi','77890027','majid127@clinic.com',2100,'ENT Specialist',7),
(128,'Dr. Rania','Al-Farsi','78900028','rania128@clinic.com',2200,'Dentist',8),
(129,'Dr. Salem','Al-Maamari','79010029','salem129@clinic.com',2600,'Radiologist',9),
(130,'Dr. Shahd','Al-Raisi','70120030','shahd130@clinic.com',2700,'Emergency Doctor',10),

(131,'Dr. Abdullah','Al-Harthi','71230031','abdullah131@clinic.com',2250,'Cardiologist',1),
(132,'Dr. Hessa','Al-Balushi','72340032','hessa132@clinic.com',2150,'Dermatologist',2),
(133,'Dr. Sultan','Al-Lawati','73450033','sultan133@clinic.com',2350,'Pediatrician',3),
(134,'Dr. Muna','Al-Rawahi','74560034','muna134@clinic.com',2450,'Orthopedic',4),
(135,'Dr. Hilal','Al-Hinai','75670035','hilal135@clinic.com',2550,'Neurologist',5),

(136,'Dr. Bushra','Al-Busaidi','76780036','bushra136@clinic.com',2050,'General Physician',6),
(137,'Dr. Fahad','Al-Kindi','77890037','fahad137@clinic.com',2150,'ENT Specialist',7),
(138,'Dr. Nadia','Al-Farsi','78900038','nadia138@clinic.com',2250,'Dentist',8),
(139,'Dr. Sami','Al-Maamari','79010039','sami139@clinic.com',2650,'Radiologist',9),
(140,'Dr. Raghad','Al-Raisi','70120040','raghad140@clinic.com',2750,'Emergency Doctor',10),

(141,'Dr. Qais','Al-Harthi','71230041','qais141@clinic.com',2200,'Cardiologist',1),
(142,'Dr. Basma','Al-Balushi','72340042','basma142@clinic.com',2100,'Dermatologist',2),
(143,'Dr. Murad','Al-Lawati','73450043','murad143@clinic.com',2300,'Pediatrician',3),
(144,'Dr. Wafa','Al-Rawahi','74560044','wafa144@clinic.com',2400,'Orthopedic',4),
(145,'Dr. Mazin','Al-Hinai','75670045','mazin145@clinic.com',2500,'Neurologist',5),

(146,'Dr. Eman','Al-Busaidi','76780046','eman146@clinic.com',2000,'General Physician',6),
(147,'Dr. Tariq','Al-Kindi','77890047','tariq147@clinic.com',2100,'ENT Specialist',7),
(148,'Dr. Athar','Al-Farsi','78900048','athar148@clinic.com',2200,'Dentist',8),
(149,'Dr. Basel','Al-Maamari','79010049','basel149@clinic.com',2600,'Radiologist',9),
(150,'Dr. Rasha','Al-Raisi','70120050','rasha150@clinic.com',2700,'Emergency Doctor',10),

(151,'Dr. Ahmed','Al-Harthi','91230051','ahmed151@clinic.com',2200,'Cardiologist',1),
(152,'Dr. Sara','Al-Balushi','92340052','sara152@clinic.com',2100,'Dermatologist',2),
(153,'Dr. Mona','Al-Lawati','93450053','mona153@clinic.com',2300,'Pediatrician',3),
(154,'Dr. Khalid','Al-Rawahi','94560054','khalid154@clinic.com',2400,'Orthopedic',4),
(155,'Dr. Fatma','Al-Hinai','95670055','fatma155@clinic.com',2500,'Neurologist',5),

(156,'Dr. Salim','Al-Busaidi','96780056','salim156@clinic.com',2000,'General Physician',6),
(157,'Dr. Maryam','Al-Kindi','97890057','maryam157@clinic.com',2100,'ENT Specialist',7),
(158,'Dr. Rashid','Al-Farsi','98900058','rashid158@clinic.com',2200,'Dentist',8),
(159,'Dr. Noor','Al-Maamari','79010059','noor159@clinic.com',2600,'Radiologist',9),
(160,'Dr. Hassan','Al-Raisi','70120060','hassan160@clinic.com',2700,'Emergency Doctor',10);

-- ==========================================
-- APPOINTMENT TABLE DATA (1 - 50)
-- ==========================================
INSERT INTO APPOINTMENT VALUES
(1,'2025-01-05','09:00:00','Scheduled',1,151,1),
(2,'2025-01-06','10:30:00','Completed',2,152,2),
(3,'2025-01-07','11:00:00','Cancelled',3,153,3),
(4,'2025-01-08','12:15:00','Completed',4,154,4),
(5,'2025-01-09','01:00:00','Scheduled',5,155,5),

(6,'2025-01-10','09:30:00','Completed',6,156,6),
(7,'2025-01-11','10:00:00','Scheduled',7,157,7),
(8,'2025-01-12','11:45:00','Cancelled',8,158,8),
(9,'2025-01-13','12:30:00','Completed',9,159,9),
(10,'2025-01-14','01:15:00','Scheduled',10,160,10),

(11,'2025-01-15','09:00:00','Completed',11,101,11),
(12,'2025-01-16','10:30:00','Cancelled',12,102,12),
(13,'2025-01-17','11:00:00','Scheduled',13,103,13),
(14,'2025-01-18','12:15:00','Completed',14,104,14),
(15,'2025-01-19','01:00:00','Scheduled',15,105,15),

(16,'2025-01-20','09:30:00','Completed',16,106,16),
(17,'2025-01-21','10:00:00','Cancelled',17,107,17),
(18,'2025-01-22','11:45:00','Scheduled',18,108,18),
(19,'2025-01-23','12:30:00','Completed',19,109,19),
(20,'2025-01-24','01:15:00','Scheduled',20,110,20),

(21,'2025-01-25','09:00:00','Completed',21,111,21),
(22,'2025-01-26','10:30:00','Scheduled',22,112,22),
(23,'2025-01-27','11:00:00','Cancelled',23,113,23),
(24,'2025-01-28','12:15:00','Completed',24,114,24),
(25,'2025-01-29','01:00:00','Scheduled',25,115,25),

(26,'2025-01-30','09:30:00','Completed',26,116,26),
(27,'2025-01-31','10:00:00','Scheduled',27,117,27),
(28,'2025-02-01','11:45:00','Cancelled',28,118,28),
(29,'2025-02-02','12:30:00','Completed',29,119,29),
(30,'2025-02-03','01:15:00','Scheduled',30,120,30),

(31,'2025-02-04','09:00:00','Completed',31,121,31),
(32,'2025-02-05','10:30:00','Cancelled',32,122,32),
(33,'2025-02-06','11:00:00','Scheduled',33,123,33),
(34,'2025-02-07','12:15:00','Completed',34,124,34),
(35,'2025-02-08','01:00:00','Scheduled',35,125,35),

(36,'2025-02-09','09:30:00','Completed',36,126,36),
(37,'2025-02-10','10:00:00','Cancelled',37,127,37),
(38,'2025-02-11','11:45:00','Scheduled',38,128,38),
(39,'2025-02-12','12:30:00','Completed',39,129,39),
(40,'2025-02-13','01:15:00','Scheduled',40,130,40),

(41,'2025-02-14','09:00:00','Completed',41,131,41),
(42,'2025-02-15','10:30:00','Scheduled',42,132,42),
(43,'2025-02-16','11:00:00','Cancelled',43,133,43),
(44,'2025-02-17','12:15:00','Completed',44,134,44),
(45,'2025-02-18','01:00:00','Scheduled',45,135,45),

(46,'2025-02-19','09:30:00','Completed',46,136,46),
(47,'2025-02-20','10:00:00','Cancelled',47,137,47),
(48,'2025-02-21','11:45:00','Scheduled',48,138,48),
(49,'2025-02-22','12:30:00','Completed',49,139,49),
(50,'2025-02-23','01:15:00','Scheduled',50,140,50),

(51,'2025-02-24','09:00:00','Completed',51,141,51),
(52,'2025-02-25','10:30:00','Scheduled',52,142,52),
(53,'2025-02-26','11:00:00','Cancelled',53,143,53),
(54,'2025-02-27','12:15:00','Completed',54,144,54),
(55,'2025-02-28','01:00:00','Scheduled',55,145,55),

(56,'2025-03-01','09:30:00','Completed',56,146,56),
(57,'2025-03-02','10:00:00','Cancelled',57,147,57),
(58,'2025-03-03','11:45:00','Scheduled',58,148,58),
(59,'2025-03-04','12:30:00','Completed',59,149,59),
(60,'2025-03-05','01:15:00','Scheduled',60,150,60),

(61,'2025-03-06','09:00:00','Completed',61,151,61),
(62,'2025-03-07','10:30:00','Scheduled',62,152,62),
(63,'2025-03-08','11:00:00','Cancelled',63,153,63),
(64,'2025-03-09','12:15:00','Completed',64,154,64),
(65,'2025-03-10','01:00:00','Scheduled',65,155,65),

(66,'2025-03-11','09:30:00','Completed',66,156,66),
(67,'2025-03-12','10:00:00','Cancelled',67,157,67),
(68,'2025-03-13','11:45:00','Scheduled',68,158,68),
(69,'2025-03-14','12:30:00','Completed',69,159,69),
(70,'2025-03-15','01:15:00','Scheduled',70,160,70),

(71,'2025-03-16','09:00:00','Completed',71,101,71),
(72,'2025-03-17','10:30:00','Scheduled',72,102,72),
(73,'2025-03-18','11:00:00','Cancelled',73,103,73),
(74,'2025-03-19','12:15:00','Completed',74,104,74),
(75,'2025-03-20','01:00:00','Scheduled',75,105,75),

(76,'2025-03-21','09:30:00','Completed',76,106,76),
(77,'2025-03-22','10:00:00','Cancelled',77,107,77),
(78,'2025-03-23','11:45:00','Scheduled',78,108,78),
(79,'2025-03-24','12:30:00','Completed',79,109,79),
(80,'2025-03-25','01:15:00','Scheduled',80,110,80),

(81,'2025-03-26','09:00:00','Completed',81,111,81),
(82,'2025-03-27','10:30:00','Scheduled',82,112,82),
(83,'2025-03-28','11:00:00','Cancelled',83,113,83),
(84,'2025-03-29','12:15:00','Completed',84,114,84),
(85,'2025-03-30','01:00:00','Scheduled',85,115,85),

(86,'2025-03-31','09:30:00','Completed',86,116,86),
(87,'2025-04-01','10:00:00','Cancelled',87,117,87),
(88,'2025-04-02','11:45:00','Scheduled',88,118,88),
(89,'2025-04-03','12:30:00','Completed',89,119,89),
(90,'2025-04-04','01:15:00','Scheduled',90,120,90),

(91,'2025-04-05','09:00:00','Completed',91,121,91),
(92,'2025-04-06','10:30:00','Scheduled',92,122,92),
(93,'2025-04-07','11:00:00','Cancelled',93,123,93),
(94,'2025-04-08','12:15:00','Completed',94,124,94),
(95,'2025-04-09','01:00:00','Scheduled',95,125,95),

(96,'2025-04-10','09:30:00','Completed',96,126,96),
(97,'2025-04-11','10:00:00','Cancelled',97,127,97),
(98,'2025-04-12','11:45:00','Scheduled',98,128,98),
(99,'2025-04-13','12:30:00','Completed',99,129,99),
(100,'2025-04-14','01:15:00','Scheduled',100,130,100),

(101,'2025-04-15','09:00:00','Completed',101,131,101),
(102,'2025-04-16','10:30:00','Scheduled',102,132,102),
(103,'2025-04-17','11:00:00','Cancelled',103,133,103),
(104,'2025-04-18','12:15:00','Completed',104,134,104),
(105,'2025-04-19','01:00:00','Scheduled',105,135,105),

(106,'2025-04-20','09:30:00','Completed',106,136,106),
(107,'2025-04-21','10:00:00','Cancelled',107,137,107),
(108,'2025-04-22','11:45:00','Scheduled',108,138,108),
(109,'2025-04-23','12:30:00','Completed',109,139,109),
(110,'2025-04-24','01:15:00','Scheduled',110,140,110),

(111,'2025-04-25','09:00:00','Completed',111,141,111),
(112,'2025-04-26','10:30:00','Scheduled',112,142,112),
(113,'2025-04-27','11:00:00','Cancelled',113,143,113),
(114,'2025-04-28','12:15:00','Completed',114,144,114),
(115,'2025-04-29','01:00:00','Scheduled',115,145,115),

(116,'2025-04-30','09:30:00','Completed',116,146,116),
(117,'2025-05-01','10:00:00','Cancelled',117,147,117),
(118,'2025-05-02','11:45:00','Scheduled',118,148,118),
(119,'2025-05-03','12:30:00','Completed',119,149,119),
(120,'2025-05-04','01:15:00','Scheduled',120,150,120),

(121,'2025-05-05','09:00:00','Completed',121,151,121),
(122,'2025-05-06','10:30:00','Scheduled',122,152,122),
(123,'2025-05-07','11:00:00','Cancelled',123,153,123),
(124,'2025-05-08','12:15:00','Completed',124,154,124),
(125,'2025-05-09','01:00:00','Scheduled',125,155,125),

(126,'2025-05-10','09:30:00','Completed',126,156,126),
(127,'2025-05-11','10:00:00','Cancelled',127,157,127),
(128,'2025-05-12','11:45:00','Scheduled',128,158,128),
(129,'2025-05-13','12:30:00','Completed',129,159,129),
(130,'2025-05-14','01:15:00','Scheduled',130,160,130),

(131,'2025-05-15','09:00:00','Completed',131,101,131),
(132,'2025-05-16','10:30:00','Scheduled',132,102,132),
(133,'2025-05-17','11:00:00','Cancelled',133,103,133),
(134,'2025-05-18','12:15:00','Completed',134,104,134),
(135,'2025-05-19','01:00:00','Scheduled',135,105,135),

(136,'2025-05-20','09:30:00','Completed',136,106,136),
(137,'2025-05-21','10:00:00','Cancelled',137,107,137),
(138,'2025-05-22','11:45:00','Scheduled',138,108,138),
(139,'2025-05-23','12:30:00','Completed',139,109,139),
(140,'2025-05-24','01:15:00','Scheduled',140,110,140),

(141,'2025-05-25','09:00:00','Completed',141,111,141),
(142,'2025-05-26','10:30:00','Scheduled',142,112,142),
(143,'2025-05-27','11:00:00','Cancelled',143,113,143),
(144,'2025-05-28','12:15:00','Completed',144,114,144),
(145,'2025-05-29','01:00:00','Scheduled',145,115,145),

(146,'2025-05-30','09:30:00','Completed',146,116,146),
(147,'2025-05-31','10:00:00','Cancelled',147,117,147),
(148,'2025-06-01','11:45:00','Scheduled',148,118,148),
(149,'2025-06-02','12:30:00','Completed',149,119,149),
(150,'2025-06-03','01:15:00','Scheduled',150,120,150);

-- ==========================================
-- PRESCRIPTION TABLE DATA (1 - 100)
-- ==========================================

INSERT INTO PRESCRIPTION VALUES
(1,'Atorvastatin','2025-01-05','Take before sleep','1 tablet daily',1),
(2,'Levothyroxine','2025-01-06','Take on empty stomach','1 tablet daily',2),
(3,'Losartan','2025-01-07','Monitor blood pressure','2 times daily',3),
(4,'Clindamycin','2025-01-08','Take with food','3 times daily',4),
(5,'Folic Acid','2025-01-09','After breakfast','1 tablet daily',5),

(6,'Hydrocortisone','2025-01-10','Apply gently','2 times daily',6),
(7,'Montelukast','2025-01-11','Take at night','1 tablet daily',7),
(8,'Naproxen','2025-01-12','After meals only','2 times daily',8),
(9,'Fluconazole','2025-01-13','Avoid dairy products','1 capsule daily',9),
(10,'Bisoprolol','2025-01-14','Check pulse regularly','1 tablet daily',10),

(11,'Doxycycline','2025-01-15','Avoid sunlight exposure','2 times daily',11),
(12,'Melatonin','2025-01-16','Take before bedtime','1 tablet nightly',12),
(13,'Ranitidine','2025-01-17','Before meals','2 times daily',13),
(14,'Tramadol','2025-01-18','Do not drive after use','When needed',14),
(15,'Ciprofloxacin','2025-01-19','Drink plenty of water','2 times daily',15),

(16,'Sertraline','2025-01-20','Take in the morning','1 tablet daily',16),
(17,'Warfarin','2025-01-21','Regular blood test required','As prescribed',17),
(18,'Amlodipine','2025-01-22','Take same time daily','1 tablet daily',18),
(19,'Codeine Syrup','2025-01-23','Use measuring spoon','3 times daily',19),
(20,'Ketoconazole','2025-01-24','Apply to affected area','2 times daily',20),

(21,'Prednisone','2025-01-25','Do not skip dose','1 tablet daily',21),
(22,'Erythromycin','2025-01-26','Take after food','3 times daily',22),
(23,'Spironolactone','2025-01-27','Reduce salt intake','1 tablet daily',23),
(24,'Tetracycline','2025-01-28','Avoid milk products','2 times daily',24),
(25,'Lisinopril','2025-01-29','Check blood pressure','1 tablet daily',25),

(26,'Clarithromycin','2025-01-30','Finish full course','2 times daily',26),
(27,'Hydroxyzine','2025-01-31','May cause drowsiness','1 tablet nightly',27),
(28,'Mupirocin','2025-02-01','Apply on clean skin','3 times daily',28),
(29,'Valacyclovir','2025-02-02','Drink more fluids','2 times daily',29),
(30,'Propranolol','2025-02-03','Avoid caffeine','1 tablet daily',30),

(31,'Escitalopram','2025-02-04','Take after breakfast','1 tablet daily',31),
(32,'Furosemide','2025-02-05','Take in the morning','1 tablet daily',32),
(33,'Terbinafine','2025-02-06','Keep area dry','1 tablet daily',33),
(34,'Celecoxib','2025-02-07','Take after meals','2 times daily',34),
(35,'Nitrofurantoin','2025-02-08','Take with milk','2 times daily',35),

(36,'Budesonide','2025-02-09','Rinse mouth after use','As prescribed',36),
(37,'Venlafaxine','2025-02-10','Do not stop suddenly','1 tablet daily',37),
(38,'Phenylephrine','2025-02-11','Avoid taking before sleep','Every 8 hours',38),
(39,'Rosuvastatin','2025-02-12','Avoid fatty foods','1 tablet daily',39),
(40,'Gabapentin','2025-02-13','May cause dizziness','2 times daily',40),

(41,'Zinc Supplement','2025-02-14','Take after meals','1 tablet daily',41),
(42,'Levofloxacin','2025-02-15','Avoid antacids','1 tablet daily',42),
(43,'Baclofen','2025-02-16','Do not operate machinery','2 times daily',43),
(44,'Hydralazine','2025-02-17','Monitor blood pressure','3 times daily',44),
(45,'Methylprednisolone','2025-02-18','Take with food','As prescribed',45),

(46,'Topiramate','2025-02-19','Drink plenty of water','2 times daily',46),
(47,'Allopurinol','2025-02-20','Avoid red meat','1 tablet daily',47),
(48,'Dexamethasone','2025-02-21','Take after breakfast','1 tablet daily',48),
(49,'Carbamazepine','2025-02-22','Avoid grapefruit juice','2 times daily',49),
(50,'Ondansetron','2025-02-23','Before meals if nauseous','When needed',50),

(51,'Metronidazole','2025-02-24','Avoid alcohol completely','3 times daily',51),
(52,'Lactulose','2025-02-25','Drink extra water','2 spoons daily',52),
(53,'Timolol','2025-02-26','Use eye drops carefully','2 drops daily',53),
(54,'Risperidone','2025-02-27','Take at bedtime','1 tablet nightly',54),
(55,'Clopidogrel','2025-02-28','Take after meals','1 tablet daily',55),

(56,'Mebeverine','2025-03-01','Before meals','3 times daily',56),
(57,'Cetaphil Cream','2025-03-02','Apply gently to skin','2 times daily',57),
(58,'Gaviscon','2025-03-03','After meals and before sleep','3 times daily',58),
(59,'Fluticasone','2025-03-04','Shake before use','2 sprays daily',59),
(60,'Amitriptyline','2025-03-05','Take before bedtime','1 tablet nightly',60),

(61,'Cefuroxime','2025-03-06','Complete treatment course','2 times daily',61),
(62,'Betahistine','2025-03-07','Take with meals','3 times daily',62),
(63,'Colchicine','2025-03-08','Avoid missing doses','1 tablet daily',63),
(64,'Linagliptin','2025-03-09','Monitor sugar regularly','1 tablet daily',64),
(65,'Loperamide','2025-03-10','Only if needed','After each loose stool',65),

(66,'Miconazole','2025-03-11','Keep area clean and dry','2 times daily',66),
(67,'Olanzapine','2025-03-12','Take at the same time daily','1 tablet nightly',67),
(68,'Ramipril','2025-03-13','Avoid salty food','1 tablet daily',68),
(69,'Salmeterol','2025-03-14','Use inhaler as directed','2 puffs daily',69),
(70,'Tamsulosin','2025-03-15','Take after dinner','1 capsule daily',70),

(71,'Vildagliptin','2025-03-16','Before breakfast','1 tablet daily',71),
(72,'Acetylcysteine','2025-03-17','Dissolve in water first','2 times daily',72),
(73,'Brimonidine','2025-03-18','Do not touch eye with bottle','2 drops daily',73),
(74,'Candesartan','2025-03-19','Monitor blood pressure','1 tablet daily',74),
(75,'Domperidone','2025-03-20','Take before meals','3 times daily',75),

(76,'Empagliflozin','2025-03-21','Drink enough water','1 tablet daily',76),
(77,'Fenofibrate','2025-03-22','Take with food','1 capsule daily',77),
(78,'Gliclazide','2025-03-23','Monitor blood sugar','2 times daily',78),
(79,'Heparin','2025-03-24','Inject as instructed','As prescribed',79),
(80,'Isosorbide Mononitrate','2025-03-25','Avoid sudden standing','1 tablet daily',80),

(81,'Ketorolac','2025-03-26','Short-term use only','Every 8 hours',81),
(82,'Latanoprost','2025-03-27','Use before sleep','1 drop nightly',82),
(83,'Methotrexate','2025-03-28','Weekly dose only','Once weekly',83),
(84,'Nebivolol','2025-03-29','Check pulse daily','1 tablet daily',84),
(85,'Orlistat','2025-03-30','Take with meals','3 times daily',85),

(86,'Pantoprazole','2025-03-31','Before breakfast','1 tablet daily',86),
(87,'Quetiapine','2025-04-01','May cause sleepiness','1 tablet nightly',87),
(88,'Rifaximin','2025-04-02','Complete prescribed days','2 times daily',88),
(89,'Sitagliptin','2025-04-03','Monitor glucose levels','1 tablet daily',89),
(90,'Telmisartan','2025-04-04','Take regularly','1 tablet daily',90),

(91,'Ursodeoxycholic Acid','2025-04-05','Take after meals','2 times daily',91),
(92,'Valsartan','2025-04-06','Avoid potassium supplements','1 tablet daily',92),
(93,'Xylometazoline','2025-04-07','Do not exceed 5 days','2 sprays daily',93),
(94,'Zolpidem','2025-04-08','Use before bedtime only','1 tablet nightly',94),
(95,'Alendronate','2025-04-09','Remain upright after use','Once weekly',95),

(96,'Bisacodyl','2025-04-10','Take with plenty of water','1 tablet nightly',96),
(97,'Cefixime','2025-04-11','Finish full antibiotic course','2 times daily',97),
(98,'Diphenhydramine','2025-04-12','May cause drowsiness','Every 6 hours',98),
(99,'Enalapril','2025-04-13','Check blood pressure often','1 tablet daily',99),
(100,'Famotidine','2025-04-14','Before meals','2 times daily',100),

(101,'Gemfibrozil','2025-04-15','Take before meals','2 times daily',101),
(102,'Haloperidol','2025-04-16','Avoid driving','1 tablet daily',102),
(103,'Indomethacin','2025-04-17','Take after food','2 times daily',103),
(104,'Jardiance','2025-04-18','Monitor sugar levels','1 tablet daily',104),
(105,'Ketotifen','2025-04-19','Avoid allergens','1 tablet nightly',105),

(106,'Lamotrigine','2025-04-20','Do not stop abruptly','2 times daily',106),
(107,'Minoxidil','2025-04-21','Apply on dry scalp','2 times daily',107),
(108,'Norfloxacin','2025-04-22','Drink more fluids','2 times daily',108),
(109,'Oxymetazoline','2025-04-23','Do not overuse','2 sprays daily',109),
(110,'Pioglitazone','2025-04-24','Monitor blood sugar','1 tablet daily',110),

(111,'Rivaroxaban','2025-04-25','Take with meals','1 tablet daily',111),
(112,'Sucralfate','2025-04-26','Before meals and bedtime','4 times daily',112),
(113,'Tiotropium','2025-04-27','Use inhaler correctly','1 puff daily',113),
(114,'Verapamil','2025-04-28','Monitor heart rate','1 tablet daily',114),
(115,'Wartec Cream','2025-04-29','Apply only to affected area','Once daily',115),

(116,'Acyclovir','2025-04-30','Complete treatment course','5 times daily',116),
(117,'Benzonatate','2025-05-01','Swallow whole capsule','3 times daily',117),
(118,'Chlorpheniramine','2025-05-02','May cause sleepiness','2 times daily',118),
(119,'Desloratadine','2025-05-03','Avoid allergens','1 tablet daily',119),
(120,'Etoricoxib','2025-05-04','Take after food','1 tablet daily',120),

(121,'Finasteride','2025-05-05','Take consistently daily','1 tablet daily',121),
(122,'Glimepiride','2025-05-06','Before breakfast','1 tablet daily',122),
(123,'Hyoscine','2025-05-07','Use when stomach cramps occur','When needed',123),
(124,'Itraconazole','2025-05-08','Take with food','2 times daily',124),
(125,'Ketamine Cream','2025-05-09','Apply carefully','As prescribed',125),

(126,'Levetiracetam','2025-05-10','Do not skip doses','2 times daily',126),
(127,'Magnesium Oxide','2025-05-11','Take after meals','1 tablet daily',127),
(128,'Nifedipine','2025-05-12','Avoid grapefruit juice','1 tablet daily',128),
(129,'Ofloxacin','2025-05-13','Finish antibiotic course','2 times daily',129),
(130,'Pravastatin','2025-05-14','Take before bedtime','1 tablet nightly',130),

(131,'Ropinirole','2025-05-15','Take before sleep','1 tablet nightly',131),
(132,'Sodium Bicarbonate','2025-05-16','Dissolve in water','2 times daily',132),
(133,'Tacrolimus Ointment','2025-05-17','Apply thin layer','2 times daily',133),
(134,'Ultracet','2025-05-18','Avoid alcohol','Every 8 hours',134),
(135,'Vitamin B12','2025-05-19','After breakfast','1 tablet daily',135),

(136,'Xarelto','2025-05-20','Take with dinner','1 tablet daily',136),
(137,'Yasmin','2025-05-21','Take same time daily','1 tablet daily',137),
(138,'Zincovit','2025-05-22','After meals','1 tablet daily',138),
(139,'Aripiprazole','2025-05-23','Do not stop suddenly','1 tablet daily',139),
(140,'Bromhexine','2025-05-24','Drink warm fluids','3 times daily',140),

(141,'Ceftriaxone','2025-05-25','Administer by injection','As prescribed',141),
(142,'Dapagliflozin','2025-05-26','Monitor sugar levels','1 tablet daily',142),
(143,'Eplerenone','2025-05-27','Reduce salt intake','1 tablet daily',143),
(144,'Flunarizine','2025-05-28','Take before sleep','1 tablet nightly',144),
(145,'Guaifenesin','2025-05-29','Drink plenty of water','3 times daily',145),

(146,'Hydroquinone Cream','2025-05-30','Apply at night only','Once daily',146),
(147,'Irbesartan','2025-05-31','Monitor blood pressure','1 tablet daily',147),
(148,'Ketoprofen','2025-06-01','Take after meals','2 times daily',148),
(149,'Linzess','2025-06-02','Before breakfast','1 capsule daily',149),
(150,'Moxifloxacin','2025-06-03','Finish prescribed days','1 tablet daily',150);

SELECT COUNT(*)  AS 'Total Number of Appointment'FROM appointment; #150
SELECT COUNT(*) AS 'Total Number of Department' FROM department; #14
SELECT COUNT(*)  AS 'Total Number of Doctor'FROM doctor; #60
SELECT COUNT(*) AS 'Total Number of Patients' FROM PATIENT; #200
SELECT COUNT(*) AS 'Total Number of Payment' FROM payment; #200
SELECT COUNT(*)  AS 'Total Number of Prescription'FROM prescription; #150


SELECT * FROM PATIENT;


SELECT * FROM PAYMENT;

SELECT * FROM DEPARTMENT;

SELECT * FROM DOCTOR;

SELECT * FROM APPOINTMENT;

SELECT * FROM PRESCRIPTION;
  
#1.Number of Male vs Female Patients
SELECT gender, COUNT(*) AS total FROM PATIENT GROUP BY gender;

#2 Patients Registered Per Month
SELECT MONTH(registration_date) AS month, COUNT(*) AS total_patients FROM PATIENT GROUP BY MONTH(registration_date);

#3 Number of Doctors in Each Department
SELECT d.department_name, COUNT(doc.doctor_ID) AS total_doctors FROM DEPARTMENT d
LEFT JOIN DOCTOR doc ON d.department_ID = doc.department_ID GROUP BY d.department_name;

#5 Average Doctor Salary by Department
SELECT dep.department_name, AVG(doc.salary_OMR) AS avg_salary FROM DOCTOR doc
INNER JOIN DEPARTMENT dep ON doc.department_ID = dep.department_ID GROUP BY dep.department_name;

#6 Doctors by Specialization
SELECT specialization, COUNT(*) AS total_doctors FROM DOCTOR GROUP BY specialization;

#7 Appointment Status Distribution
SELECT appointment_status, COUNT(*) AS total FROM APPOINTMENT GROUP BY appointment_status;

#8 Most Busy Doctor
SELECT d.first_name, d.last_name, COUNT(a.appointment_ID) AS total_appointments
FROM DOCTOR d INNER JOIN APPOINTMENT a ON d.doctor_ID = a.doctor_ID
GROUP BY d.doctor_ID ORDER BY total_appointments DESC;

#10 “How much revenue has the Clinic generated?”
SELECT SUM(amount_OMR) AS total_revenue FROM PAYMENT WHERE payment_status = 'Paid';

#11 “Which payment method is used most frequently?”
SELECT payment_method, COUNT(*) AS total_usage FROM PAYMENT GROUP BY payment_method;

#12 “How many payment transactions failed?”
SELECT COUNT(*) AS failed_payments FROM PAYMENT WHERE payment_status = 'Failed';

#13 “Which medicine is prescribed most frequently?”
SELECT medicine_name, COUNT(*) AS total_prescribed FROM PRESCRIPTION
GROUP BY medicine_name ORDER BY total_prescribed DESC LIMIT 7;
#INDEXES


CREATE UNIQUE INDEX appointment_ID_INDX ON appointment(appointment_ID);
CREATE UNIQUE INDEX department_name_INDX ON department(department_name);
CREATE UNIQUE INDEX email_INDX ON doctor(email);
CREATE UNIQUE INDEX patient_ID_INDX ON patient(patient_ID);
CREATE UNIQUE INDEX medicine_name_INDX ON prescription(medicine_name);


# VIEW
CREATE VIEW Patient_Info AS
SELECT 
    A.appointment_date,
    A.appointment_time,
    CONCAT(P.First_name, ' ', P.Last_name) AS "Patient",
    CONCAT(D.First_name, ' ', D.Last_name) AS "Doctor",
    Pr.medicine_name AS "Medicine",
    Pr.dosage AS "Dosage"
FROM APPOINTMENT A
JOIN PATIENT P ON A.patient_ID = P.patient_ID
JOIN DOCTOR D ON A.doctor_ID = D.doctor_ID
JOIN PRESCRIPTION Pr ON A.appointment_ID = Pr.appointment_ID;

SELECT * FROM Patient_Info;

# VIEW2
CREATE VIEW Doctor_Info AS
SELECT 
	D.doctor_ID 'Doctor ID',
    CONCAT(D.First_name, ' ', D.Last_name) AS "Doctor",
    D.specialization,
    DP.department_name 'Department',
    DP.floor_number "Floor Number"
FROM department DP
INNER JOIN doctor D
ON D.department_ID = DP.department_ID;

SELECT * FROM Doctor_Info;

CREATE VIEW Receipt AS
SELECT
	CONCAT(P.First_name, ' ', P.Last_name) AS Patient,
    Pay.paymentID,
    Pay.amount_OMR,
    Pay.payment_method,
    Pay.payment_status,
    Pay.payment_date
FROM PAYMENT Pay
INNER JOIN APPOINTMENT A
    ON Pay.paymentID = A.paymentID
INNER JOIN PATIENT P
    ON A.patient_ID = P.patient_ID;

SELECT * FROM Receipt;

CREATE VIEW Completed_Appointments AS
SELECT
    A.appointment_date,
    CONCAT(P.First_name, ' ', P.Last_name) AS Patient,
    CONCAT(D.First_name, ' ', D.Last_name) AS Doctor
FROM APPOINTMENT A
JOIN PATIENT P
    ON A.patient_ID = P.patient_ID
JOIN DOCTOR D
    ON A.doctor_ID = D.doctor_ID
WHERE A.appointment_status = 'Completed';

SELECT * FROM Completed_Appointments;

CREATE VIEW Pending_Payments AS
SELECT
    paymentID,
    amount_OMR,
    payment_method,
    payment_date
FROM PAYMENT
WHERE payment_status = 'Pending';

SELECT * FROM Pending_Payments;

START TRANSACTION;
INSERT INTO DOCTOR VALUES(161,'Salim', 'AlFarsi', '97890123', 'salim.farsi@medilink.com', 3400.000, 'Radiology', 7);
INSERT INTO DOCTOR VALUES(162, 'Mona', 'AlRiyami', '94567890', 'mona.riyami@medilink.com', 2700.000, 'Dermatology', 4);
SAVEPOINT sp1;
INSERT INTO DOCTOR VALUES(163, 'Aisha', 'AlKindi', '97765432', 'aisha.kindi@medilink.com', 2750.000, 'Neurology', 2);
INSERT INTO DOCTOR VALUES(164, 'Hamad', 'AlYahyai', '96654321', 'hamad.yahyai@medilink.com', 3150.000, 'Orthopedics', 3);
SAVEPOINT sp2;
INSERT INTO DOCTOR VALUES(165, 'Sultan', 'AlToobi', '92210987', 'sultan.toobi@medilink.com', 3450.000, 'Radiology', 7);
INSERT INTO DOCTOR VALUES(166, 'Layla', 'AlSaadi', '91109876', 'layla.saadi@medilink.com', 2550.000, 'ENT', 8);

ROLLBACK TO SAVEPOINT sp2;
COMMIT;
SELECT * FROM DOCTOR WHERE doctor_ID BETWEEN 161 AND 166;