CREATE DATABASE `hospital`;	
USE `hospital`;

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE TABLE `admission` (
  `AdmissionID` int NOT NULL AUTO_INCREMENT,
  `PatientID` int NOT NULL,
  `DoctorID` int NOT NULL,
  `RoomID` int NOT NULL,
  `AdmitDate` date NOT NULL,
  `AdmitTime` time NOT NULL,
  `DischargeDate` date DEFAULT NULL,
  `DischargeTime` time DEFAULT NULL,
  `AdmitReason` varchar(100) NOT NULL,
  `AdmissionType` enum('Emergency','Elective','Routine','Day Care','Transfer') NOT NULL DEFAULT 'Routine',
  `Reason` varchar(100) DEFAULT NULL,
  `AdmitpostAppoint` int DEFAULT NULL,
  `FollowUpAppoint` int DEFAULT NULL,
  PRIMARY KEY (`AdmissionID`),
  UNIQUE KEY `onepatient` (`PatientID`,`AdmitDate`,`AdmitTime`),
  KEY `fk_doctorid_admit` (`DoctorID`),
  KEY `fk_roomid_admit` (`RoomID`),
  KEY `ref_apa_appoint` (`AdmitpostAppoint`),
  KEY `ref_follow_appoint_for_admit` (`FollowUpAppoint`),
  CONSTRAINT `fk_doctorid_admit` FOREIGN KEY (`DoctorID`) REFERENCES `doctor` (`DoctorID`),
  CONSTRAINT `fk_patientid_admit` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`),
  CONSTRAINT `fk_roomid_admit` FOREIGN KEY (`RoomID`) REFERENCES `room` (`RoomID`),
  CONSTRAINT `ref_apa_appoint` FOREIGN KEY (`AdmitpostAppoint`) REFERENCES `appointment` (`AppointmentID`),
  CONSTRAINT `ref_follow_appoint_for_admit` FOREIGN KEY (`FollowUpAppoint`) REFERENCES `appointment` (`AppointmentID`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `appointment` (
  `PatientID` int NOT NULL,
  `DoctorID` int NOT NULL,
  `AppointmentID` int NOT NULL AUTO_INCREMENT,
  `AppointmentDate` date NOT NULL,
  `AppointmentTime` time NOT NULL,
  `Outcome` varchar(100) DEFAULT NULL,
  `FollowUpAppointment` int DEFAULT NULL,
  `Reason` varchar(100) NOT NULL,
  PRIMARY KEY (`AppointmentID`),
  UNIQUE KEY `onepatientappt` (`PatientID`,`AppointmentDate`,`AppointmentTime`),
  UNIQUE KEY `noclashappt` (`DoctorID`,`AppointmentDate`,`AppointmentTime`),
  UNIQUE KEY `FollowUpAppointment` (`FollowUpAppointment`),
  CONSTRAINT `fk_doctorid_appt` FOREIGN KEY (`DoctorID`) REFERENCES `doctor` (`DoctorID`),
  CONSTRAINT `fk_patientid_appt` FOREIGN KEY (`PatientID`) REFERENCES `patient` (`PatientID`),
  CONSTRAINT `fk_self_ref` FOREIGN KEY (`FollowUpAppointment`) REFERENCES `appointment` (`AppointmentID`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `bills` (
  `BillID` int NOT NULL AUTO_INCREMENT,
  `BillDate` date NOT NULL,
  `AdmissionID` int DEFAULT NULL,
  `AppointmentID` int DEFAULT NULL,
  `Amount` decimal(10,2) NOT NULL,
  `BillStatus` enum('Paid','Processing','Unpaid','Disputed') NOT NULL DEFAULT 'Unpaid',
  `PaymentDate` date DEFAULT NULL,
  `PaymentMode` enum('Cash','UPI','Card','NEFT/RTGS','Loan') DEFAULT NULL,
  PRIMARY KEY (`BillID`),
  UNIQUE KEY `AdmissionID` (`AdmissionID`),
  UNIQUE KEY `AppointmentID` (`AppointmentID`),
  CONSTRAINT `fk_ref_addmission_bill` FOREIGN KEY (`AdmissionID`) REFERENCES `admission` (`AdmissionID`),
  CONSTRAINT `fk_ref_appointment_bill` FOREIGN KEY (`AppointmentID`) REFERENCES `appointment` (`AppointmentID`),
  CONSTRAINT `chk_bill_amount_positive` CHECK ((`Amount` > 0)),
  CONSTRAINT `chk_bill_source_xor` CHECK ((((`AdmissionID` is not null) and (`AppointmentID` is null)) or ((`AdmissionID` is null) and (`AppointmentID` is not null))))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `department` (
  `DeptID` int NOT NULL AUTO_INCREMENT,
  `DeptName` varchar(50) NOT NULL,
  `HOD_DoctorID` int DEFAULT NULL,
  PRIMARY KEY (`DeptID`),
  UNIQUE KEY `DeptName` (`DeptName`),
  KEY `fk_hod_ref_doc` (`HOD_DoctorID`),
  CONSTRAINT `fk_hod_ref_doc` FOREIGN KEY (`HOD_DoctorID`) REFERENCES `doctor` (`DoctorID`)
  );
  
  CREATE TABLE `doctor` (
  `DoctorID` int NOT NULL AUTO_INCREMENT,
  `ConsultationFee` decimal(10,2) DEFAULT '500.00',
  `DeptID` int NOT NULL,
  `FirstName` varchar(30) NOT NULL,
  `MiddleName` varchar(30) DEFAULT NULL,
  `LastName` varchar(30) NOT NULL,
  `Gender` enum('Male','Female','Other') NOT NULL,
  `BankingDetails` varchar(50) DEFAULT NULL,
  `Salary` decimal(10,2) NOT NULL DEFAULT '10000.00',
  `Phone` varchar(10) NOT NULL,
  `email` varchar(20) NOT NULL,
  `TimingsBegin` time DEFAULT NULL,
  `TimingsEnd` time DEFAULT NULL,
  `OfficeNumber` int DEFAULT NULL,
  `DOB` date NOT NULL,
  PRIMARY KEY (`DoctorID`),
  UNIQUE KEY `Phone` (`Phone`),
  UNIQUE KEY `Email` (`email`),
  KEY `fk_doctor_dept` (`DeptID`),
  CONSTRAINT `fk_doctor_dept` FOREIGN KEY (`DeptID`) REFERENCES `department` (`DeptID`),
  CONSTRAINT `chk_fee_positive` CHECK ((`ConsultationFee` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `medicines` (
  `MedicineID` int NOT NULL AUTO_INCREMENT,
  `MedicineName` varchar(50) NOT NULL,
  `Manufacturer` varchar(50) NOT NULL,
  `GenericName` varchar(50) NOT NULL,
  `Formulation` enum('Tablet','Syrup','Injection','Ointment') NOT NULL DEFAULT 'Tablet',
  `ScheduleCategory` enum('OTC','Schedule H','Schedule H1','Schedule X','Schedule G') NOT NULL DEFAULT 'OTC',
  PRIMARY KEY (`MedicineID`),
  UNIQUE KEY `MedicineName` (`MedicineName`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `patient` (
  `PatientID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(30) NOT NULL,
  `MiddleName` varchar(30) DEFAULT NULL,
  `LastName` varchar(30) NOT NULL,
  `DOB` date NOT NULL,
  `Gender` enum('Male','Female','Other') NOT NULL,
  `ADHAAR_ID` varchar(12) DEFAULT NULL,
  `PhoneContact` varchar(15) DEFAULT NULL,
  `Email` varchar(40) DEFAULT NULL,
  `Address` varchar(100) DEFAULT NULL,
  `BloodType` enum('A+','A-','B+','B-','AB+','AB-','O+','O-') DEFAULT NULL,
  `EmergencyContact` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`PatientID`),
  UNIQUE KEY `ADHAAR_ID` (`ADHAAR_ID`),
  UNIQUE KEY `Email` (`Email`),
  CONSTRAINT `chk_aadhaar` CHECK (((`ADHAAR_ID` is null) or regexp_like(`ADHAAR_ID`,_utf8mb4'^[0-9]{12}$'))),
  CONSTRAINT `chk_contact` CHECK (((`PhoneContact` is not null) or (`Email` is not null)))
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `prescription` (
  `PrescriptionID` int NOT NULL AUTO_INCREMENT,
  `AppointmentID` int DEFAULT NULL,
  `AdmissionID` int DEFAULT NULL,
  `PrescDate` date NOT NULL,
  `PrecTime` time NOT NULL,
  PRIMARY KEY (`PrescriptionID`),
  KEY `fk_appoint_ref` (`AppointmentID`),
  KEY `fk_admit_ref` (`AdmissionID`),
  CONSTRAINT `fk_admit_ref` FOREIGN KEY (`AdmissionID`) REFERENCES `admission` (`AdmissionID`),
  CONSTRAINT `fk_appoint_ref` FOREIGN KEY (`AppointmentID`) REFERENCES `appointment` (`AppointmentID`),
  CONSTRAINT `chk_appt_xor_admit` CHECK ((((`AppointmentID` is not null) and (`AdmissionID` is null)) or ((`AppointmentID` is null) and (`AdmissionID` is not null))))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `prescription_item` (
  `PrescriptionID` int NOT NULL,
  `ItemNumber` int NOT NULL,
  `MedicineID` int NOT NULL,
  `Quantity` int NOT NULL,
  `UsageInstuct` varchar(30) DEFAULT NULL,
  `Dosage` varchar(20) NOT NULL,
  PRIMARY KEY (`PrescriptionID`,`ItemNumber`),
  KEY `ref_presc_head` (`PrescriptionID`),
  KEY `ref_med` (`MedicineID`),
  CONSTRAINT `ref_med` FOREIGN KEY (`MedicineID`) REFERENCES `medicines` (`MedicineID`),
  CONSTRAINT `ref_presc_head` FOREIGN KEY (`PrescriptionID`) REFERENCES `prescription` (`PrescriptionID`),
  CONSTRAINT `chk_notnull_quant` CHECK ((`Quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `room` (
  `RoomID` int NOT NULL,
  `Occupiedby` int DEFAULT NULL,
  `RoomStatus` enum('Maintainance','In Service') NOT NULL DEFAULT 'In Service',
  `RoomType` enum('Private Ward','General Ward','ICU','NICU','Deluxe Ward') NOT NULL DEFAULT 'Private Ward',
  `RoomCapacity` int NOT NULL,
  `BedRate` decimal(8,2) DEFAULT '2000.00',
  `FloorNumber` int NOT NULL,
  PRIMARY KEY (`RoomID`),
  KEY `fk_Occupy_ref` (`Occupiedby`),
  CONSTRAINT `fk_Occupy_ref` FOREIGN KEY (`Occupiedby`) REFERENCES `patient` (`PatientID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `room_assign` (
  `EmployeeID` int NOT NULL,
  `RoomID` int NOT NULL,
  KEY `EID_REF_ROOM_ASSIGN` (`EmployeeID`),
  KEY `ROOMID_REF_ROOM_ASSIGN` (`RoomID`),
  CONSTRAINT `EID_REF_ROOM_ASSIGN` FOREIGN KEY (`EmployeeID`) REFERENCES `staff` (`EmployeeID`),
  CONSTRAINT `ROOMID_REF_ROOM_ASSIGN` FOREIGN KEY (`RoomID`) REFERENCES `room` (`RoomID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `spec_assign` (
  `DoctorID` int NOT NULL,
  `SpecialtyID` int NOT NULL,
  `LicenseNumber` int DEFAULT NULL,
  PRIMARY KEY (`DoctorID`,`SpecialtyID`),
  CONSTRAINT `spec_assign_ibfk_1` FOREIGN KEY (`DoctorID`) REFERENCES `doctor` (`DoctorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `specialization` (
  `SpecID` int NOT NULL AUTO_INCREMENT,
  `SpecName` varchar(50) NOT NULL,
  PRIMARY KEY (`SpecID`),
  UNIQUE KEY `SpecName` (`SpecName`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE `staff` (
  `EmployeeID` int NOT NULL AUTO_INCREMENT,
  `FirstName` varchar(30) NOT NULL,
  `MiddleName` varchar(30) DEFAULT NULL,
  `LastName` varchar(30) NOT NULL,
  `Gender` enum('Male','Female','Other') NOT NULL,
  `Shift` enum('Morning','Afternoon','Night') NOT NULL DEFAULT 'Morning',
  `Job` enum('Nurse','Janitor','Receptionist','Technician','Security') DEFAULT NULL,
  `BankingDetails` varchar(50) DEFAULT NULL,
  `Salary` decimal(10,2) NOT NULL DEFAULT '5000.00',
  `WardAssigned` int DEFAULT NULL,
  `Phone` varchar(15) NOT NULL,
  `Email` varchar(50) DEFAULT NULL,
  `DOB` date NOT NULL,
  `DeptID` int NOT NULL,
  PRIMARY KEY (`EmployeeID`),
  UNIQUE KEY `Phone` (`Phone`),
  UNIQUE KEY `Email` (`Email`),
  KEY `fk_ward_ref_staff` (`WardAssigned`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
  
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;