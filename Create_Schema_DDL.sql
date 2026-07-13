DROP DATABASE IF EXISTS hospital;
CREATE DATABASE IF NOT EXISTS hospital;
USE hospital;

CREATE TABLE patient (
  PatientID int NOT NULL AUTO_INCREMENT,
  FirstName varchar(30) NOT NULL,
  MiddleName varchar(30) DEFAULT NULL,
  LastName varchar(30) NOT NULL,
  DOB date NOT NULL,
  Gender enum('Male','Female','Other') NOT NULL,
  ADHAAR_ID varchar(12) DEFAULT NULL,
  Email varchar(40) DEFAULT NULL,
  Address varchar(100) DEFAULT NULL,
  BloodType enum('A+','A-','B+','B-','AB+','AB-','O+','O-') DEFAULT NULL,
  EmergencyContact varchar(15) DEFAULT NULL,
  Phone varchar(15) DEFAULT NULL,
  PRIMARY KEY (PatientID),
  UNIQUE KEY ADHAAR_ID (ADHAAR_ID),
  UNIQUE KEY Email (Email),
  CONSTRAINT chk_aadhaar CHECK (((ADHAAR_ID is null) or regexp_like(ADHAAR_ID,'^[0-9]{12}$')))
); 

CREATE TABLE department (
  DeptID int NOT NULL AUTO_INCREMENT,
  DeptName varchar(50) NOT NULL,
  HOD_DoctorID int DEFAULT NULL,
  PRIMARY KEY (DeptID),
  UNIQUE KEY DeptName (DeptName)
);

CREATE TABLE employee (
  EmployeeID int NOT NULL AUTO_INCREMENT,
  DeptID int NOT NULL,
  FirstName varchar(30) NOT NULL,
  MiddleName varchar(30) DEFAULT NULL,
  LastName varchar(30) DEFAULT NULL,
  Phone varchar(15) NOT NULL,
  Email varchar(100) DEFAULT NULL,
  DOB date DEFAULT NULL,
  TimingsBegin time DEFAULT NULL,
  TimingsEnd time DEFAULT NULL,
  Salary decimal(10,2) NOT NULL,
  BankingDetails varchar(50) DEFAULT NULL,
  Gender enum('Male','Female','Other') NOT NULL,
  EmployeeType enum('Doctor','Staff') NOT NULL,
  PRIMARY KEY (EmployeeID),
  UNIQUE KEY idx_employee_type (EmployeeID,EmployeeType),
  KEY DeptID (DeptID),
  CONSTRAINT chk_employee_shifts CHECK ((TimingsBegin <= TimingsEnd)),
  CONSTRAINT chk_salary_positive CHECK ((Salary >= 0))
); 

CREATE TABLE doctor (
  DoctorID int NOT NULL AUTO_INCREMENT,
  ConsultationFee decimal(10,2) DEFAULT '500.00',
  OfficeNumber int DEFAULT NULL,
  EmployeeType enum('Doctor','Staff') NOT NULL DEFAULT 'Doctor',
  PRIMARY KEY (DoctorID),
  KEY fk_doctor_employee_type (DoctorID,EmployeeType),
  CONSTRAINT fk_doctor_emp FOREIGN KEY (DoctorID) REFERENCES employee (EmployeeID),
  CONSTRAINT fk_doctor_employee_type FOREIGN KEY (DoctorID, EmployeeType) REFERENCES employee (EmployeeID, EmployeeType) ON DELETE CASCADE,
  CONSTRAINT chk_fee_positive CHECK ((ConsultationFee >= 0)),
  CONSTRAINT chk_is_doctor CHECK ((EmployeeType = 'Doctor'))
);

ALTER TABLE department ADD CONSTRAINT fk_hod_ref_doc FOREIGN KEY (HOD_DoctorID) REFERENCES doctor (DoctorID);

CREATE TABLE staff (
  StaffID int NOT NULL AUTO_INCREMENT,
  Job enum('Nurse','Janitor','Receptionist','Technician','Security') NOT NULL,
  EmployeeType enum('Doctor','Staff') NOT NULL DEFAULT 'Staff',
  PRIMARY KEY (StaffID),
  KEY fk_staff_employee_type (StaffID,EmployeeType),
  CONSTRAINT fk_staff_emp FOREIGN KEY (StaffID) REFERENCES employee (EmployeeID),
  CONSTRAINT fk_staff_employee_type FOREIGN KEY (StaffID, EmployeeType) REFERENCES employee (EmployeeID, EmployeeType) ON DELETE CASCADE,
  CONSTRAINT chk_is_staff CHECK ((EmployeeType = 'Staff'))
);

CREATE TABLE specialization (
  SpecID int NOT NULL AUTO_INCREMENT,
  SpecName varchar(50) NOT NULL,
  PRIMARY KEY (SpecID),
  UNIQUE KEY SpecName (SpecName)
);

CREATE TABLE spec_assign (
  DoctorID int NOT NULL,
  SpecialtyID int NOT NULL,
  LicenseNumber varchar(30) NOT NULL,
  PRIMARY KEY (DoctorID,SpecialtyID),
  UNIQUE KEY uq_license_number (LicenseNumber),
  KEY SpecialtyID (SpecialtyID),
  CONSTRAINT spec_assign_ibfk_1 FOREIGN KEY (DoctorID) REFERENCES doctor (DoctorID),
  CONSTRAINT spec_assign_ibfk_2 FOREIGN KEY (SpecialtyID) REFERENCES specialization (SpecID)
);

CREATE TABLE room (
  RoomID int NOT NULL,
  RoomStatus enum('Maintenance','In Service') NOT NULL DEFAULT 'In Service',
  RoomType enum('Private Ward','General Ward','ICU','NICU','Deluxe Ward') NOT NULL DEFAULT 'Private Ward',
  RoomCapacity int NOT NULL,
  BedRate decimal(8,2) DEFAULT '2000.00',
  FloorNumber int NOT NULL,
  PRIMARY KEY (RoomID),
  CONSTRAINT chk_bedrate_positive CHECK ((BedRate >= 0)),
  CONSTRAINT chk_room_capacity CHECK ((RoomCapacity > 0))
);

CREATE TABLE encounter (
  EncounterID int NOT NULL AUTO_INCREMENT,
  PatientID int NOT NULL,
  DoctorID int NOT NULL,
  Reason varchar(50) DEFAULT NULL,
  Outcome varchar(50) DEFAULT NULL,
  RefEncounter int DEFAULT NULL,
  EncounterDate date DEFAULT NULL,
  EncounterTime time DEFAULT NULL,
  Created_At datetime DEFAULT CURRENT_TIMESTAMP,
  EncounterType enum('Appointment','Admission') NOT NULL,
  PRIMARY KEY (EncounterID),
  UNIQUE KEY idx_encounter_type (EncounterID,EncounterType),
  KEY RefEncounter (RefEncounter),
  KEY encounter_ibfk_1 (PatientID),
  KEY encounter_ibfk_2 (DoctorID),
  CONSTRAINT encounter_ibfk_1 FOREIGN KEY (PatientID) REFERENCES patient (PatientID),
  CONSTRAINT encounter_ibfk_2 FOREIGN KEY (DoctorID) REFERENCES doctor (DoctorID),
  CONSTRAINT encounter_ibfk_3 FOREIGN KEY (RefEncounter) REFERENCES encounter (EncounterID)
);

CREATE TABLE admission (
  AdmissionID int NOT NULL,
  RoomID int NOT NULL,
  DischargeDate date DEFAULT NULL,
  DischargeTime time DEFAULT NULL,
  AdmissionType enum('Emergency','Elective','Routine','Day Care','Transfer') NOT NULL DEFAULT 'Routine',
  EncounterType enum('Appointment','Admission') NOT NULL DEFAULT 'Admission',
  PRIMARY KEY (AdmissionID),
  KEY fk_roomid_admit (RoomID),
  KEY fk_admission_encounter_type (AdmissionID,EncounterType),
  CONSTRAINT fk_admission_encounter FOREIGN KEY (AdmissionID) REFERENCES encounter (EncounterID) ON DELETE CASCADE,
  CONSTRAINT fk_admission_encounter_type FOREIGN KEY (AdmissionID, EncounterType) REFERENCES encounter (EncounterID, EncounterType) ON DELETE CASCADE,
  CONSTRAINT fk_roomid_admit FOREIGN KEY (RoomID) REFERENCES room (RoomID),
  CONSTRAINT chk_is_admission CHECK ((EncounterType = 'Admission'))
);

CREATE TABLE appointment (
  AppointmentID int NOT NULL,
  Duration time DEFAULT NULL,
  EncounterType enum('Appointment','Admission') NOT NULL DEFAULT 'Appointment',
  PRIMARY KEY (AppointmentID),
  KEY fk_appointment_encounter_type (AppointmentID,EncounterType),
  CONSTRAINT appointment_ibfk_1 FOREIGN KEY (AppointmentID) REFERENCES encounter (EncounterID),
  CONSTRAINT fk_appointment_encounter_type FOREIGN KEY (AppointmentID, EncounterType) REFERENCES encounter (EncounterID, EncounterType) ON DELETE CASCADE,
  CONSTRAINT chk_is_appointment CHECK ((EncounterType = 'Appointment'))
);

CREATE TABLE medicines (
  MedicineID int NOT NULL AUTO_INCREMENT,
  MedicineName varchar(50) NOT NULL,
  Manufacturer varchar(50) NOT NULL,
  GenericName varchar(50) NOT NULL,
  Formulation enum('Tablet','Syrup','Injection','Ointment') NOT NULL DEFAULT 'Tablet',
  ScheduleCategory enum('OTC','Schedule H','Schedule H1','Schedule X','Schedule G') NOT NULL DEFAULT 'OTC',
  UnitPrice decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (MedicineID),
  UNIQUE KEY MedicineName (MedicineName)
);

CREATE TABLE prescription (
  PrescriptionID int NOT NULL AUTO_INCREMENT,
  PrescDate date NOT NULL,
  PrescTime time NOT NULL,
  EncounterID int NOT NULL,
  InvoicedAt timestamp NULL DEFAULT NULL,
  TotalCost decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (PrescriptionID),
  KEY EncounterID (EncounterID),
  CONSTRAINT prescription_ibfk_1 FOREIGN KEY (EncounterID) REFERENCES encounter (EncounterID)
);

CREATE TABLE prescription_item (
  PrescriptionID int NOT NULL,
  MedicineID int NOT NULL,
  Quantity int NOT NULL,
  UsageInstuct varchar(30) DEFAULT NULL,
  Dosage varchar(20) NOT NULL,
  PrescriptionItemID int NOT NULL AUTO_INCREMENT,
  LineCost decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (PrescriptionItemID),
  KEY ref_presc_head (PrescriptionID),
  KEY ref_med (MedicineID),
  CONSTRAINT ref_med FOREIGN KEY (MedicineID) REFERENCES medicines (MedicineID),
  CONSTRAINT ref_presc_head FOREIGN KEY (PrescriptionID) REFERENCES prescription (PrescriptionID),
  CONSTRAINT chk_notnull_quant CHECK ((Quantity > 0))
);

CREATE TABLE lab_test (
  TestID int NOT NULL AUTO_INCREMENT,
  Name varchar(100) NOT NULL,
  Cost decimal(10,2) NOT NULL,
  ReferenceRange varchar(50) DEFAULT NULL,
  PRIMARY KEY (TestID),
  CONSTRAINT chk_labtest_cost CHECK ((Cost >= 0))
);

CREATE TABLE lab_order (
  OrderID int NOT NULL AUTO_INCREMENT,
  EncounterID int NOT NULL,
  OrderStatus enum('Ordered','Sample Collected','Processing','Completed','Cancelled') NOT NULL DEFAULT 'Ordered',
  OrderDate datetime DEFAULT CURRENT_TIMESTAMP,
  InvoicedAt timestamp NULL DEFAULT NULL,
  TotalCost decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (OrderID),
  KEY EncounterID (EncounterID),
  CONSTRAINT lab_order_ibfk_1 FOREIGN KEY (EncounterID) REFERENCES encounter (EncounterID) ON DELETE CASCADE
);

CREATE TABLE lab_result (
  ResultID int NOT NULL AUTO_INCREMENT,
  OrderID int NOT NULL,
  TestID int NOT NULL,
  ResultValue varchar(255) DEFAULT NULL,
  ResultDate datetime DEFAULT CURRENT_TIMESTAMP,
  LineCost decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (ResultID),
  KEY OrderID (OrderID),
  KEY TestID (TestID),
  CONSTRAINT lab_result_ibfk_1 FOREIGN KEY (OrderID) REFERENCES lab_order (OrderID) ON DELETE CASCADE,
  CONSTRAINT lab_result_ibfk_2 FOREIGN KEY (TestID) REFERENCES lab_test (TestID)
);

CREATE TABLE bill (
  BillID int NOT NULL AUTO_INCREMENT,
  BillDate date NOT NULL,
  Amount decimal(10,2) NOT NULL,
  BillStatus enum('Paid','Processing','Unpaid','Disputed') NOT NULL DEFAULT 'Unpaid',
  PaymentDate date DEFAULT NULL,
  PaymentMode enum('Cash','UPI','Card','NEFT/RTGS','Loan') DEFAULT NULL,
  EncounterID int NOT NULL,
  PRIMARY KEY (BillID),
  KEY fk_bill_encounter (EncounterID),
  CONSTRAINT fk_bill_encounter FOREIGN KEY (EncounterID) REFERENCES encounter (EncounterID),
  CONSTRAINT chk_bill_amount_positive CHECK ((Amount > 0))
);

CREATE TABLE bill_item (
  BillItemID int NOT NULL AUTO_INCREMENT,
  BillID int NOT NULL,
  ItemDescription varchar(100) NOT NULL,
  ItemType enum('Doctor Fee','Room Fee','Prescription','Lab Test','Other') DEFAULT NULL,
  Quantity int DEFAULT '1',
  UnitPrice decimal(10,2) NOT NULL,
  TotalPrice decimal(10,2) GENERATED ALWAYS AS ((Quantity * UnitPrice)) VIRTUAL,
  PrescriptionID int DEFAULT NULL,
  LabOrderID int DEFAULT NULL,
  PRIMARY KEY (BillItemID),
  KEY BillID (BillID),
  KEY PrescriptionID (PrescriptionID),
  KEY LabOrderID (LabOrderID),
  CONSTRAINT bill_item_ibfk_1 FOREIGN KEY (BillID) REFERENCES bill (BillID) ON DELETE CASCADE,
  CONSTRAINT bill_item_ibfk_2 FOREIGN KEY (PrescriptionID) REFERENCES prescription (PrescriptionID),
  CONSTRAINT bill_item_ibfk_3 FOREIGN KEY (LabOrderID) REFERENCES lab_order (OrderID),
  CONSTRAINT chk_quantity_positive CHECK ((Quantity >= 0)),
  CONSTRAINT chk_unit_price_positive CHECK ((UnitPrice >= 0))
);