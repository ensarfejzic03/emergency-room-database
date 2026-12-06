-- Synthetic academic data. Import once after schema.sql.
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET SESSION FOREIGN_KEY_CHECKS = 1;

START TRANSACTION;

INSERT INTO `patient` (`PatientID`, `First`, `Last`, `Demographics`, `Phone`, `Email`, `Address`, `City`, `State`, `ZIP`) VALUES
    (10001,'John','Carter','1989-05-14','202-555-0101','patient01@example.com','1 Example Lane','Example City','IA','00000'),
    (10002,'Emily','Clark','1982-11-22','202-555-0102','patient02@example.com','2 Example Lane','Example City','IA','00000'),
    (10003,'Michael','Turner','1996-04-03','202-555-0103','patient03@example.com','3 Example Lane','Example City','IA','00000'),
    (10004,'Sarah','Mitchell','1973-02-10','202-555-0104','patient04@example.com','4 Example Lane','Example City','IA','00000'),
    (10005,'David','Reed','1961-08-29','202-555-0105','patient05@example.com','5 Example Lane','Example City','IA','00000'),
    (10006,'Olivia','Bennett','2005-07-15','202-555-0106','patient06@example.com','6 Example Lane','Example City','IA','00000'),
    (10007,'Jacob','Wright','1990-03-12','202-555-0107','patient07@example.com','7 Example Lane','Example City','IA','00000'),
    (10008,'Ava','Foster','1998-09-08','202-555-0108','patient08@example.com','8 Example Lane','Example City','IA','00000');

INSERT INTO `staff` (`StaffID`, `FirstName`, `LastName`, `Roles`) VALUES
    (20001,'Laura','Morris','Doctor'),
    (20002,'Brian','Peters','Doctor'),
    (20003,'Kelly','Sanders','Doctor'),
    (20004,'Mark','Hughes','Doctor'),
    (20005,'Diane','Owens','Doctor'),
    (20006,'Craig','Porter','Doctor'),
    (20007,'Natalie','Lopez','Nurse'),
    (20008,'Heather','Collins','Nurse'),
    (20009,'Jason','Brooks','Nurse'),
    (20010,'Megan','Howard','Nurse'),
    (20011,'Aaron','Phillips','Nurse'),
    (20012,'Rachel','Barnes','Nurse');

INSERT INTO `rooms` (`RoomID`, `RoomType`, `RoomStatus`) VALUES
    (1,'Trauma','Available'),
    (2,'Trauma','Occupied'),
    (3,'Standard ER','Occupied'),
    (4,'Standard ER','Available'),
    (5,'ICU','Occupied'),
    (6,'ICU','Available');

INSERT INTO `insurance` (`PolicyID`, `PatientID`, `Coverage`, `PolicyNumber`, `StartDate`, `ExpirationDate`) VALUES
    (40001,10001,'ER, Inpatient','DEMO-POLICY-001','2024-01-01','2026-01-01'),
    (40002,10002,'ER Only','DEMO-POLICY-002','2024-06-01','2025-06-01'),
    (40003,10003,'Full','DEMO-POLICY-003','2023-09-01','2026-09-01'),
    (40004,10004,'ER, Inpatient','DEMO-POLICY-004','2024-03-01','2027-03-01'),
    (40005,10005,'Full','DEMO-POLICY-005','2022-11-01','2025-11-01'),
    (40006,10007,'ER Only','DEMO-POLICY-006','2024-08-01','2025-08-01');

INSERT INTO `visit` (`VisitID`, `PatientID`, `Arrival`, `Discharge`, `Urgency`, `ArrivalMeans`, `Departure`, `StaffID`) VALUES
    (3001,10001,'2025-02-10 08:15:00','2025-02-10 11:00:00','High','Ambulance','Admitted',20001),
    (3002,10002,'2025-02-10 09:30:00','2025-02-10 10:45:00','Medium','Walk-in','Home',20007),
    (3003,10003,'2025-02-10 10:10:00','2025-02-10 13:20:00','High','Ambulance','Admitted',20002),
    (3004,10004,'2025-02-11 07:50:00','2025-02-11 09:15:00','Low','Walk-in','Home',20008),
    (3005,10005,'2025-02-11 12:05:00','2025-02-11 15:30:00','High','Ambulance','Transferred',20003),
    (3006,10006,'2025-02-11 14:40:00','2025-02-11 16:10:00','Medium','Walk-in','Home',20009),
    (3007,10007,'2025-02-12 08:05:00','2025-02-12 12:00:00','High','Ambulance','Admitted',20004),
    (3008,10008,'2025-02-12 09:45:00','2025-02-12 11:15:00','Medium','Walk-in','Home',20010),
    (3009,10001,'2025-02-13 18:20:00','2025-02-13 20:00:00','Low','Walk-in','Home',20011),
    (3010,10003,'2025-02-13 21:10:00','2025-02-13 23:30:00','High','Ambulance','Admitted',20005),
    (3011,10001,'2025-02-14 08:00:00','2025-02-14 10:10:00','Medium','Walk-in','Home',20001);

INSERT INTO `patientmedications` (`PatientMedsID`, `PatientID`, `Medication`, `Dose`) VALUES
    (60001,10001,'Lisinopril','10 mg daily'),
    (60002,10002,'Metformin','500 mg BID'),
    (60003,10003,'Albuterol','2 puffs PRN'),
    (60004,10004,'Atorvastatin','20 mg nightly'),
    (60005,10005,'Warfarin','5 mg daily'),
    (60006,10006,'Sertraline','50 mg daily'),
    (60007,10007,'Insulin','10 units before meals');

INSERT INTO `bill` (`BillID`, `InsuranceID`, `Payment`, `Date`, `VisitID`) VALUES
    (5001,40001,1250.00,'2025-02-15',3001),
    (5002,40002,600.00,'2025-02-15',3002),
    (5003,40003,2100.00,'2025-02-16',3003),
    (5004,40004,400.00,'2025-02-16',3004),
    (5005,40005,3500.00,'2025-02-17',3005),
    (5006,40006,1800.00,'2025-02-18',3007);

INSERT INTO `diagnosis` (`DiagnosisID`, `VisitID`, `DiagnosisDescription`, `Testing`, `Result`, `StaffID`) VALUES
    (1001,3001,'Head trauma','CT Head','No bleed, concussion suspected',20001),
    (1002,3002,'Forearm laceration','Physical Exam','Simple laceration',20007),
    (1003,3003,'Pneumonia','Chest X-Ray','Infiltrate in right lower lobe',20002),
    (1004,3004,'Migraine','Neuro Exam','No focal deficits',20008),
    (1005,3005,'Myocardial infarct','EKG, Troponin','STEMI confirmed',20003),
    (1006,3006,'Ankle sprain','Ankle X-Ray','No fracture',20009),
    (1007,3007,'Appendicitis','CT Abdomen','Enlarged appendix',20004),
    (1008,3010,'Respiratory failure','ABG, Imaging','Severe hypoxia',20005);

INSERT INTO `procedures` (`ProcedureID`, `VisitID`, `StaffID`, `ProcedureType`, `ProcedureTime`, `Results`) VALUES
    (9001,3001,20001,'CT Head','2025-02-10 09:00:00','No acute hemorrhage'),
    (9002,3002,20007,'Laceration Repair','2025-02-10 09:50:00','Repaired, no complications'),
    (9003,3003,20002,'Chest X-Ray','2025-02-10 11:00:00','Possible pneumonia'),
    (9004,3005,20003,'EKG','2025-02-11 12:30:00','ST elevations'),
    (9005,3006,20009,'Ankle X-Ray','2025-02-11 15:00:00','No fracture'),
    (9006,3007,20004,'CT Abdomen','2025-02-12 09:00:00','Appendicitis'),
    (9007,3008,20010,'Wound Cleaning','2025-02-12 10:00:00','Cleaned and dressed'),
    (9008,3010,20005,'Intubation','2025-02-13 21:30:00','Successful');

INSERT INTO `report` (`ReportID`, `VisitID`, `ReportType`, `Summary`, `StaffID`) VALUES
    (11001,3001,'ED Note','Patient arrived by EMS with head trauma.',20001),
    (11002,3002,'Procedure','Laceration cleaned and sutured; discharge instructions.',20007),
    (11003,3003,'ED Note','Cough and fever for 3 days; pneumonia suspected.',20002),
    (11004,3004,'ED Note','Chronic migraines; improved with medication.',20008),
    (11005,3005,'Cardiology','STEMI; patient transferred to cath lab.',20003),
    (11006,3006,'ED Note','Ankle injury during sports; wrapped and braced.',20009),
    (11007,3007,'Surgery Consult','Appendicitis; admitted for surgery.',20004),
    (11008,3010,'Critical Care','Respiratory failure; intubated and admitted to ICU.',20005);

INSERT INTO `roomassignment` (`RoomAssignID`, `VisitID`, `RoomID`, `StartTime`, `EndTime`) VALUES
    (1201,3001,2,'2025-02-10 08:20:00','2025-02-10 10:50:00'),
    (1202,3002,3,'2025-02-10 09:35:00','2025-02-10 10:40:00'),
    (1203,3003,5,'2025-02-10 10:30:00','2025-02-10 13:10:00'),
    (1204,3005,5,'2025-02-11 12:10:00','2025-02-11 15:20:00'),
    (1205,3006,3,'2025-02-11 14:45:00','2025-02-11 16:00:00'),
    (1206,3007,5,'2025-02-12 08:15:00','2025-02-12 11:50:00'),
    (1207,3008,3,'2025-02-12 09:50:00','2025-02-12 11:05:00'),
    (1208,3010,5,'2025-02-13 21:15:00','2025-02-13 23:20:00');

INSERT INTO `treatmentmedication` (`MedOrderID`, `VisitID`, `Med`, `Dose`, `StaffID`, `StartDate`, `EndDate`) VALUES
    (80001,3001,'Morphine','2 mg IV',20001,'2025-02-10','2025-02-10'),
    (80002,3001,'Ondansetron','4 mg IV',20007,'2025-02-10','2025-02-10'),
    (80003,3003,'Ceftriaxone','1 g IV',20002,'2025-02-10','2025-02-10'),
    (80004,3005,'Aspirin','325 mg PO',20003,'2025-02-11','2025-02-11'),
    (80005,3006,'Ibuprofen','600 mg PO',20009,'2025-02-11','2025-02-11'),
    (80006,3007,'Piperacillin','3.375 g IV',20004,'2025-02-12','2025-02-12'),
    (80007,3008,'Tetanus Shot','0.5 mL IM',20010,'2025-02-12','2025-02-12'),
    (80008,3010,'Propofol','50 mg IV',20005,'2025-02-13','2025-02-13');

COMMIT;
