-- Import into a dedicated, empty schema using a MySQL or MariaDB client.
SET NAMES utf8mb4 COLLATE utf8mb4_general_ci;
SET SESSION FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `patient` (
  `PatientID` int(5) NOT NULL,
  `First` varchar(50) DEFAULT NULL,
  `Last` varchar(50) DEFAULT NULL,
  `Demographics` varchar(60) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(100) NOT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `State` varchar(2) DEFAULT NULL,
  `ZIP` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`PatientID`),
  UNIQUE KEY `PatientID` (`PatientID`),
  KEY `index_patient_last` (`Last`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `staff` (
  `StaffID` int(5) NOT NULL,
  `FirstName` varchar(50) DEFAULT NULL,
  `LastName` varchar(50) DEFAULT NULL,
  `Roles` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`StaffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `rooms` (
  `RoomID` int(5) NOT NULL,
  `RoomType` varchar(50) DEFAULT NULL,
  `RoomStatus` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`RoomID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `insurance` (
  `PolicyID` int(5) NOT NULL,
  `PatientID` int(5) DEFAULT NULL,
  `Coverage` varchar(100) DEFAULT NULL,
  `PolicyNumber` varchar(50) DEFAULT NULL,
  `StartDate` date DEFAULT NULL,
  `ExpirationDate` date DEFAULT NULL,
  PRIMARY KEY (`PolicyID`),
  KEY `PatientID` (`PatientID`),
  CONSTRAINT `insurance_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `visit` (
  `VisitID` int(4) NOT NULL,
  `PatientID` int(5) DEFAULT NULL,
  `Arrival` datetime DEFAULT NULL,
  `Discharge` datetime DEFAULT NULL,
  `Urgency` varchar(50) DEFAULT NULL,
  `ArrivalMeans` varchar(50) DEFAULT NULL,
  `Departure` varchar(50) DEFAULT NULL,
  `StaffID` int(5) DEFAULT NULL,
  PRIMARY KEY (`VisitID`),
  KEY `PatientID` (`PatientID`),
  KEY `StaffID` (`StaffID`),
  CONSTRAINT `visit_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`),
  CONSTRAINT `visit_ibfk_2` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `patientmedications` (
  `PatientMedsID` int(8) NOT NULL,
  `PatientID` int(5) DEFAULT NULL,
  `Medication` varchar(100) DEFAULT NULL,
  `Dose` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`PatientMedsID`),
  KEY `PatientID` (`PatientID`),
  CONSTRAINT `patientmedications_ibfk_1` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `bill` (
  `BillID` int(4) NOT NULL,
  `InsuranceID` int(5) DEFAULT NULL,
  `Payment` decimal(10,2) DEFAULT NULL,
  `Date` date DEFAULT NULL,
  `VisitID` int(4) DEFAULT NULL,
  PRIMARY KEY (`BillID`),
  KEY `InsuranceID` (`InsuranceID`),
  KEY `VisitID` (`VisitID`),
  CONSTRAINT `bill_ibfk_1` FOREIGN KEY (`InsuranceID`) REFERENCES `insurance` (`PolicyID`),
  CONSTRAINT `bill_ibfk_2` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `diagnosis` (
  `DiagnosisID` int(4) NOT NULL,
  `VisitID` int(4) DEFAULT NULL,
  `DiagnosisDescription` varchar(255) DEFAULT NULL,
  `Testing` varchar(255) DEFAULT NULL,
  `Result` varchar(255) DEFAULT NULL,
  `StaffID` int(5) DEFAULT NULL,
  PRIMARY KEY (`DiagnosisID`),
  KEY `VisitID` (`VisitID`),
  KEY `StaffID` (`StaffID`),
  CONSTRAINT `diagnosis_ibfk_1` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`),
  CONSTRAINT `diagnosis_ibfk_2` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `procedures` (
  `ProcedureID` int(6) NOT NULL,
  `VisitID` int(4) DEFAULT NULL,
  `StaffID` int(5) DEFAULT NULL,
  `ProcedureType` varchar(100) DEFAULT NULL,
  `ProcedureTime` datetime DEFAULT NULL,
  `Results` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ProcedureID`),
  KEY `VisitID` (`VisitID`),
  KEY `StaffID` (`StaffID`),
  CONSTRAINT `procedures_ibfk_1` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`),
  CONSTRAINT `procedures_ibfk_2` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `report` (
  `ReportID` int(5) NOT NULL,
  `VisitID` int(4) DEFAULT NULL,
  `ReportType` varchar(100) DEFAULT NULL,
  `Summary` varchar(500) DEFAULT NULL,
  `StaffID` int(5) DEFAULT NULL,
  PRIMARY KEY (`ReportID`),
  KEY `VisitID` (`VisitID`),
  KEY `StaffID` (`StaffID`),
  CONSTRAINT `report_ibfk_1` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`),
  CONSTRAINT `report_ibfk_2` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `roomassignment` (
  `RoomAssignID` int(4) NOT NULL,
  `VisitID` int(4) DEFAULT NULL,
  `RoomID` int(5) DEFAULT NULL,
  `StartTime` datetime DEFAULT NULL,
  `EndTime` datetime DEFAULT NULL,
  PRIMARY KEY (`RoomAssignID`),
  KEY `VisitID` (`VisitID`),
  KEY `RoomID` (`RoomID`),
  CONSTRAINT `roomassignment_ibfk_1` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`),
  CONSTRAINT `roomassignment_ibfk_2` FOREIGN KEY (`RoomID`) REFERENCES `rooms` (`RoomID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `treatmentmedication` (
  `MedOrderID` int(6) NOT NULL,
  `VisitID` int(4) DEFAULT NULL,
  `Med` varchar(100) DEFAULT NULL,
  `Dose` varchar(50) DEFAULT NULL,
  `StaffID` int(5) DEFAULT NULL,
  `StartDate` date DEFAULT NULL,
  `EndDate` date DEFAULT NULL,
  PRIMARY KEY (`MedOrderID`),
  KEY `VisitID` (`VisitID`),
  KEY `StaffID` (`StaffID`),
  CONSTRAINT `treatmentmedication_ibfk_1` FOREIGN KEY (`VisitID`) REFERENCES `visit` (`VisitID`),
  CONSTRAINT `treatmentmedication_ibfk_2` FOREIGN KEY (`StaffID`) REFERENCES `staff` (`StaffID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `trigger_patient` (
  `PatientID` int(5) NOT NULL,
  `First` varchar(50) DEFAULT NULL,
  `Last` varchar(50) DEFAULT NULL,
  `Demographics` varchar(60) DEFAULT NULL,
  `Phone` varchar(20) DEFAULT NULL,
  `Email` varchar(100) NOT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `City` varchar(50) DEFAULT NULL,
  `State` varchar(2) DEFAULT NULL,
  `ZIP` varchar(10) DEFAULT NULL,
  `action` varchar(225) DEFAULT NULL,
  `changedate` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Preserve the SQL mode captured by the original stored objects.
SET @original_sql_mode = @@SESSION.sql_mode;
SET SESSION sql_mode = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION';

DELIMITER $$

CREATE PROCEDURE `GetPatientVisits`(IN p_PatientID INT)
BEGIN
    SELECT VisitID, Arrival, Discharge, Urgency, ArrivalMeans, Departure
    FROM `visit`
    WHERE PatientID = p_PatientID
    ORDER BY Arrival DESC;
END$$

CREATE TRIGGER before_patient_update
BEFORE UPDATE ON `patient`
FOR EACH ROW
    INSERT INTO trigger_patient
        (PatientID, First, Last, Demographics, Phone, Email, Address, City, State, ZIP,
         action, changedate)
    VALUES
        (OLD.PatientID, OLD.First, OLD.Last, OLD.Demographics, OLD.Phone, OLD.Email,
         OLD.Address, OLD.City, OLD.State, OLD.ZIP,
         'update', NOW())$$

DELIMITER ;

SET SESSION sql_mode = @original_sql_mode;
