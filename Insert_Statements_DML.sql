USE hospital;
SET FOREIGN_KEY_CHECKS = 0;

-- 1. Department (10 Records)
INSERT INTO department (DeptID, DeptName, HOD_DoctorID) VALUES
(1, 'Cardiology', NULL), (2, 'Neurology', NULL), (3, 'Orthopedics', NULL),
(4, 'Pediatrics', NULL), (5, 'Oncology', NULL), (6, 'Gynecology', NULL),
(7, 'Dermatology', NULL), (8, 'Psychiatry', NULL), (9, 'Radiology', NULL),
(10, 'General Surgery', NULL);

-- 2. Specialization (10 Records)
INSERT INTO specialization (SpecID, SpecName) VALUES
(1, 'Cardiovascular Disease'), (2, 'Neurosurgery'), (3, 'Orthopedic Surgery'),
(4, 'Pediatric Care'), (5, 'Medical Oncology'), (6, 'Obstetrics'),
(7, 'Cosmetic Dermatology'), (8, 'Clinical Psychiatry'), (9, 'Diagnostic Radiology'),
(10, 'General Surgery');

-- 3. Medicines (25 Records)
INSERT INTO medicines (MedicineID, MedicineName, Manufacturer, GenericName, Formulation, ScheduleCategory) VALUES
(1, 'Paracetamol 500', 'PharmaCorp', 'Acetaminophen', 'Tablet', 'OTC'),
(2, 'Amoxicillin 250', 'BioHealth', 'Amoxicillin', 'Tablet', 'Schedule H'),
(3, 'CoughSyrup Plus', 'MedLife', 'Dextromethorphan', 'Syrup', 'OTC'),
(4, 'PainRelief Gel', 'HealWell', 'Diclofenac', 'Ointment', 'OTC'),
(5, 'VaxInject', 'ImmunoGen', 'Vaccine', 'Injection', 'Schedule H1'),
(6, 'Ibuprofen 400', 'PharmaCorp', 'Ibuprofen', 'Tablet', 'OTC'),
(7, 'Cetirizine 10', 'AllergyMeds', 'Cetirizine', 'Tablet', 'OTC'),
(8, 'Azithromycin 500', 'BioHealth', 'Azithromycin', 'Tablet', 'Schedule H'),
(9, 'Omeprazole 20', 'GastroCare', 'Omeprazole', 'Tablet', 'OTC'),
(10, 'Metformin 500', 'DiaCare', 'Metformin', 'Tablet', 'Schedule H'),
(11, 'Amlodipine 5', 'CardioMeds', 'Amlodipine', 'Tablet', 'Schedule H'),
(12, 'Pantoprazole 40', 'GastroCare', 'Pantoprazole', 'Tablet', 'Schedule H'),
(13, 'Diazepam 5', 'NeuroPharma', 'Diazepam', 'Tablet', 'Schedule X'),
(14, 'Insulin Glargine', 'DiaCare', 'Insulin', 'Injection', 'Schedule H'),
(15, 'Hydrocortisone', 'DermMeds', 'Hydrocortisone', 'Ointment', 'Schedule H'),
(16, 'Salbutamol Inhaler', 'Respira', 'Salbutamol', 'Syrup', 'Schedule H'),
(17, 'Loratadine 10', 'AllergyMeds', 'Loratadine', 'Tablet', 'OTC'),
(18, 'Ciprofloxacin 500', 'BioHealth', 'Ciprofloxacin', 'Tablet', 'Schedule H'),
(19, 'Levothyroxine 50', 'EndoPharma', 'Levothyroxine', 'Tablet', 'Schedule H'),
(20, 'Atorvastatin 20', 'CardioMeds', 'Atorvastatin', 'Tablet', 'Schedule H'),
(21, 'Clotrimazole Cream', 'DermMeds', 'Clotrimazole', 'Ointment', 'OTC'),
(22, 'Vitamin C 1000', 'NutriLife', 'Ascorbic Acid', 'Tablet', 'OTC'),
(23, 'B-Complex Syrup', 'NutriLife', 'Multivitamin', 'Syrup', 'OTC'),
(24, 'Diclofenac Injection', 'HealWell', 'Diclofenac', 'Injection', 'Schedule H'),
(25, 'Alprazolam 0.5', 'NeuroPharma', 'Alprazolam', 'Tablet', 'Schedule X');

-- 4. Lab_Test (10 Records)
INSERT INTO lab_test (TestID, Name, Cost, ReferenceRange) VALUES
(1, 'Complete Blood Count (CBC)', 500.00, 'Standard'), (2, 'Lipid Panel', 800.00, 'Standard'),
(3, 'Liver Function Test (LFT)', 900.00, 'Standard'), (4, 'Renal Function Test (RFT)', 850.00, 'Standard'),
(5, 'Thyroid Profile', 1000.00, 'Standard'), (6, 'Blood Glucose Fasting', 150.00, '70-100 mg/dL'),
(7, 'HbA1c', 600.00, '< 5.7%'), (8, 'Urine Routine', 200.00, 'Standard'),
(9, 'Vitamin D', 1200.00, '30-100 ng/mL'), (10, 'Vitamin B12', 1100.00, '200-900 pg/mL');

-- 5. Room (25 Records)
INSERT INTO room (RoomID, RoomStatus, RoomType, RoomCapacity, BedRate, FloorNumber) VALUES
(101, 'In Service', 'ICU', 1, 5000.00, 1), (102, 'In Service', 'ICU', 1, 5000.00, 1),
(103, 'In Service', 'NICU', 2, 4500.00, 1), (104, 'In Service', 'NICU', 2, 4500.00, 1),
(201, 'In Service', 'Deluxe Ward', 1, 4000.00, 2), (202, 'Maintenance', 'Deluxe Ward', 1, 4000.00, 2),
(203, 'In Service', 'Private Ward', 1, 3000.00, 2), (204, 'In Service', 'Private Ward', 1, 3000.00, 2),
(205, 'In Service', 'Private Ward', 1, 3000.00, 2), (206, 'In Service', 'Private Ward', 1, 3000.00, 2),
(301, 'In Service', 'General Ward', 5, 1000.00, 3), (302, 'In Service', 'General Ward', 5, 1000.00, 3),
(303, 'In Service', 'General Ward', 5, 1000.00, 3), (304, 'In Service', 'General Ward', 5, 1000.00, 3),
(305, 'In Service', 'General Ward', 5, 1000.00, 3), (401, 'In Service', 'General Ward', 4, 1500.00, 4),
(402, 'In Service', 'General Ward', 4, 1500.00, 4), (403, 'In Service', 'General Ward', 4, 1500.00, 4),
(404, 'Maintenance', 'General Ward', 4, 1500.00, 4), (405, 'In Service', 'General Ward', 4, 1500.00, 4),
(501, 'In Service', 'Private Ward', 1, 3000.00, 5), (502, 'In Service', 'Private Ward', 1, 3000.00, 5),
(503, 'In Service', 'Private Ward', 1, 3000.00, 5), (504, 'In Service', 'Private Ward', 1, 3000.00, 5),
(505, 'In Service', 'Private Ward', 1, 3000.00, 5);

-- 6. Employee (25 Records: 1-10 Doctors, 11-25 Staff)
INSERT INTO employee (EmployeeID, DeptID, FirstName, MiddleName, LastName, Phone, Email, DOB, TimingsBegin, TimingsEnd, Salary, BankingDetails, Gender, EmployeeType) VALUES
(1, 1, 'Arun', 'Kumar', 'Sharma', '9876543210', 'arun.sharma@hospital.com', '1980-05-15', '09:00:00', '17:00:00', 150000.00, 'HDFC12345678', 'Male', 'Doctor'),
(2, 2, 'Priya', NULL, 'Desai', '9876543211', 'priya.desai@hospital.com', '1975-11-22', '09:00:00', '17:00:00', 160000.00, 'SBI12345678', 'Female', 'Doctor'),
(3, 3, 'Rahul', 'Singh', 'Verma', '9876543212', 'rahul.verma@hospital.com', '1982-03-10', '10:00:00', '18:00:00', 145000.00, 'ICICI12345678', 'Male', 'Doctor'),
(4, 4, 'Sneha', NULL, 'Reddy', '9876543213', 'sneha.reddy@hospital.com', '1988-07-19', '08:00:00', '16:00:00', 130000.00, 'AXIS12345678', 'Female', 'Doctor'),
(5, 5, 'Amit', 'Raj', 'Patel', '9876543214', 'amit.patel@hospital.com', '1979-09-05', '09:00:00', '17:00:00', 170000.00, 'HDFC87654321', 'Male', 'Doctor'),
(6, 6, 'Kavita', NULL, 'Joshi', '9876543215', 'kavita.joshi@hospital.com', '1985-12-01', '11:00:00', '19:00:00', 140000.00, 'SBI87654321', 'Female', 'Doctor'),
(7, 7, 'Vikram', 'Rao', 'Chauhan', '9876543216', 'vikram.chauhan@hospital.com', '1983-04-14', '09:00:00', '17:00:00', 155000.00, 'ICICI87654321', 'Male', 'Doctor'),
(8, 8, 'Neha', NULL, 'Gupta', '9876543217', 'neha.gupta@hospital.com', '1990-02-28', '10:00:00', '18:00:00', 125000.00, 'AXIS87654321', 'Female', 'Doctor'),
(9, 9, 'Sanjay', 'Kumar', 'Mishra', '9876543218', 'sanjay.mishra@hospital.com', '1977-08-25', '08:00:00', '16:00:00', 165000.00, 'HDFC11223344', 'Male', 'Doctor'),
(10, 10, 'Pooja', NULL, 'Nair', '9876543219', 'pooja.nair@hospital.com', '1986-06-12', '09:00:00', '17:00:00', 135000.00, 'SBI11223344', 'Female', 'Doctor'),
(11, 1, 'Ramesh', NULL, 'Kumar', '9123456780', 'ramesh.nurse@hospital.com', '1992-01-10', '08:00:00', '16:00:00', 45000.00, 'ICICI11223344', 'Male', 'Staff'),
(12, 2, 'Sita', 'Devi', 'Rao', '9123456781', 'sita.nurse@hospital.com', '1995-05-20', '08:00:00', '16:00:00', 45000.00, 'AXIS11223344', 'Female', 'Staff'),
(13, 4, 'Mohan', NULL, 'Das', '9123456782', 'mohan.janitor@hospital.com', '1985-03-15', '06:00:00', '14:00:00', 25000.00, 'HDFC44332211', 'Male', 'Staff'),
(14, 7, 'Geeta', NULL, 'Singh', '9123456783', 'geeta.janitor@hospital.com', '1988-08-22', '14:00:00', '22:00:00', 25000.00, 'SBI44332211', 'Female', 'Staff'),
(15, 8, 'Rajesh', NULL, 'Khanna', '9123456784', 'rajesh.reception@hospital.com', '1990-11-05', '09:00:00', '17:00:00', 35000.00, 'ICICI44332211', 'Male', 'Staff'),
(16, 1, 'Anita', NULL, 'Mehta', '9123456785', 'anita.reception@hospital.com', '1993-02-14', '09:00:00', '17:00:00', 35000.00, 'AXIS44332211', 'Female', 'Staff'),
(17, 9, 'Suresh', NULL, 'Pillai', '9123456786', 'suresh.tech@hospital.com', '1989-07-30', '09:00:00', '17:00:00', 55000.00, 'HDFC99887766', 'Male', 'Staff'),
(18, 9, 'Sunita', NULL, 'Reddy', '9123456787', 'sunita.tech@hospital.com', '1991-04-18', '09:00:00', '17:00:00', 55000.00, 'SBI99887766', 'Female', 'Staff'),
(19, 1, 'Bhim', NULL, 'Yadav', '9123456788', 'bhim.security@hospital.com', '1982-10-12', '18:00:00', '06:00:00', 30000.00, 'ICICI99887766', 'Male', 'Staff'),
(20, 2, 'Sher', 'Singh', 'Rana', '9123456789', 'sher.security@hospital.com', '1980-12-25', '06:00:00', '18:00:00', 30000.00, 'AXIS99887766', 'Male', 'Staff'),
(21, 3, 'Kiran', NULL, 'Bedi', '9988776650', 'kiran.nurse@hospital.com', '1994-06-08', '16:00:00', '00:00:00', 45000.00, 'HDFC55443322', 'Female', 'Staff'),
(22, 4, 'Lata', NULL, 'Mangeshkar', '9988776651', 'lata.nurse@hospital.com', '1996-09-15', '00:00:00', '08:00:00', 48000.00, 'SBI55443322', 'Female', 'Staff'),
(23, 10, 'Hari', NULL, 'Prasad', '9988776652', 'hari.tech@hospital.com', '1987-01-20', '09:00:00', '17:00:00', 55000.00, 'ICICI55443322', 'Male', 'Staff'),
(24, 3, 'Kamla', NULL, 'Bai', '9988776653', 'kamla.janitor@hospital.com', '1975-05-05', '06:00:00', '14:00:00', 25000.00, 'AXIS55443322', 'Female', 'Staff'),
(25, 8, 'Vijay', NULL, 'Din', '9988776654', 'vijay.reception@hospital.com', '1998-03-22', '17:00:00', '01:00:00', 35000.00, 'HDFC12121212', 'Male', 'Staff');

-- 7. Doctor (10 Records)
INSERT INTO doctor (DoctorID, ConsultationFee, OfficeNumber, EmployeeType) VALUES
(1, 800.00, 101, 'Doctor'), (2, 900.00, 102, 'Doctor'),
(3, 750.00, 103, 'Doctor'), (4, 600.00, 104, 'Doctor'),
(5, 1000.00, 105, 'Doctor'), (6, 850.00, 106, 'Doctor'),
(7, 700.00, 107, 'Doctor'), (8, 950.00, 108, 'Doctor'),
(9, 650.00, 109, 'Doctor'), (10, 800.00, 110, 'Doctor');

-- Update Department HODs safely
UPDATE department SET HOD_DoctorID = DeptID WHERE DeptID > 0;

-- 8. Staff (15 Records)
INSERT INTO staff (StaffID, Job, EmployeeType) VALUES
(11, 'Nurse', 'Staff'), (12, 'Nurse', 'Staff'),
(13, 'Janitor', 'Staff'), (14, 'Janitor', 'Staff'),
(15, 'Receptionist', 'Staff'), (16, 'Receptionist', 'Staff'),
(17, 'Technician', 'Staff'), (18, 'Technician', 'Staff'),
(19, 'Security', 'Staff'), (20, 'Security', 'Staff'),
(21, 'Nurse', 'Staff'), (22, 'Nurse', 'Staff'),
(23, 'Technician', 'Staff'), (24, 'Janitor', 'Staff'),
(25, 'Receptionist', 'Staff');

-- 9. Spec_Assign (10 Records)
INSERT INTO spec_assign (DoctorID, SpecialtyID, LicenseNumber) VALUES
(1, 1, 'MED-LIC-001'), (2, 2, 'MED-LIC-002'), (3, 3, 'MED-LIC-003'),
(4, 4, 'MED-LIC-004'), (5, 5, 'MED-LIC-005'), (6, 6, 'MED-LIC-006'),
(7, 7, 'MED-LIC-007'), (8, 8, 'MED-LIC-008'), (9, 9, 'MED-LIC-009'),
(10, 10, 'MED-LIC-010');

-- 10. Patient (25 Records)
INSERT INTO patient (PatientID, FirstName, MiddleName, LastName, DOB, Gender, ADHAAR_ID, Email, Address, BloodType, EmergencyContact, Phone) VALUES
(1, 'Ravi', NULL, 'Teja', '1990-05-12', 'Male', '123456789012', 'ravi.teja@email.com', '12 MG Road, Mumbai', 'O+', '9876500001', '9876511101'),
(2, 'Anjali', 'K', 'Menon', '1985-08-20', 'Female', '234567890123', 'anjali.m@email.com', '34 Brigade Road, Bangalore', 'A+', '9876500002', '9876511102'),
(3, 'Karthik', NULL, 'Aryan', '1992-11-05', 'Male', '345678901234', 'karthik.a@email.com', '56 Park Street, Kolkata', 'B+', '9876500003', '9876511103'),
(4, 'Deepika', NULL, 'Padukone', '1988-01-15', 'Female', '456789012345', 'deepika.p@email.com', '78 Link Road, Delhi', 'AB+', '9876500004', '9876511104'),
(5, 'Salman', 'Khan', 'Pathan', '1975-12-27', 'Male', '567890123456', 'salman.p@email.com', '90 Bandra West, Mumbai', 'O-', '9876500005', '9876511105'),
(6, 'Priyanka', NULL, 'Chopra', '1982-07-18', 'Female', '678901234567', 'priyanka.c@email.com', '12 Juhu, Mumbai', 'A-', '9876500006', '9876511106'),
(7, 'Shahrukh', NULL, 'Khan', '1965-11-02', 'Male', '789012345678', 'shahrukh.k@email.com', 'Mannat, Mumbai', 'B-', '9876500007', '9876511107'),
(8, 'Alia', NULL, 'Bhatt', '1993-03-15', 'Female', '890123456789', 'alia.b@email.com', '34 Khar West, Mumbai', 'AB-', '9876500008', '9876511108'),
(9, 'Ranbir', NULL, 'Kapoor', '1982-09-28', 'Male', '901234567890', 'ranbir.k@email.com', '56 Pali Hill, Mumbai', 'O+', '9876500009', '9876511109'),
(10, 'Katrina', NULL, 'Kaif', '1983-07-16', 'Female', '012345678901', 'katrina.k@email.com', '78 Andheri, Mumbai', 'A+', '9876500010', '9876511110'),
(11, 'Varun', NULL, 'Dhawan', '1987-04-24', 'Male', '112233445566', 'varun.d@email.com', '90 Juhu Scheme, Mumbai', 'B+', '9876500011', '9876511111'),
(12, 'Kriti', NULL, 'Sanon', '1990-07-27', 'Female', '223344556677', 'kriti.s@email.com', '12 Malad, Mumbai', 'AB+', '9876500012', '9876511112'),
(13, 'Ayushmann', NULL, 'Khurrana', '1984-09-14', 'Male', '334455667788', 'ayushmann.k@email.com', '34 Goregaon, Mumbai', 'O-', '9876500013', '9876511113'),
(14, 'Shraddha', NULL, 'Kapoor', '1987-03-03', 'Female', '445566778899', 'shraddha.k@email.com', '56 Powai, Mumbai', 'A-', '9876500014', '9876511114'),
(15, 'Tiger', NULL, 'Shroff', '1990-03-02', 'Male', '556677889900', 'tiger.s@email.com', '78 Vashi, Navi Mumbai', 'B-', '9876500015', '9876511115'),
(16, 'Disha', NULL, 'Patani', '1992-06-13', 'Female', '667788990011', 'disha.p@email.com', '90 Belapur, Navi Mumbai', 'AB-', '9876500016', '9876511116'),
(17, 'Vicky', NULL, 'Kaushal', '1988-05-16', 'Male', '778899001122', 'vicky.k@email.com', '12 Thane West', 'O+', '9876500017', '9876511117'),
(18, 'Sara', 'Ali', 'Khan', '1995-08-12', 'Female', '889900112233', 'sara.k@email.com', '34 Kalyan West', 'A+', '9876500018', '9876511118'),
(19, 'Rajkummar', NULL, 'Rao', '1984-08-31', 'Male', '990011223344', 'rajkummar.r@email.com', '56 Dombivli East', 'B+', '9876500019', '9876511119'),
(20, 'Bhumi', NULL, 'Pednekar', '1989-07-18', 'Female', '001122334455', 'bhumi.p@email.com', '78 Borivali West', 'AB+', '9876500020', '9876511120'),
(21, 'Sushant', 'Singh', 'Rajput', '1986-01-21', 'Male', '121212121212', 'sushant.r@email.com', '90 Kandivali East', 'O-', '9876500021', '9876511121'),
(22, 'Kiara', NULL, 'Advani', '1992-07-31', 'Female', '232323232323', 'kiara.a@email.com', '12 Dahisar West', 'A-', '9876500022', '9876511122'),
(23, 'Sidharth', NULL, 'Malhotra', '1985-01-16', 'Male', '343434343434', 'sidharth.m@email.com', '34 Vasai West', 'B-', '9876500023', '9876511123'),
(24, 'Tara', NULL, 'Sutaria', '1995-11-19', 'Female', '454545454545', 'tara.s@email.com', '56 Virar West', 'AB-', '9876500024', '9876511124'),
(25, 'Ishaan', NULL, 'Khatter', '1995-11-01', 'Male', '565656565656', 'ishaan.k@email.com', '78 Mira Road', 'O+', '9876500025', '9876511125');

-- 11. Encounter (25 Records: 1-15 Appointment, 16-25 Admission)
INSERT INTO encounter (EncounterID, PatientID, DoctorID, Reason, Outcome, EncounterDate, EncounterTime, EncounterType) VALUES
(1, 1, 1, 'Chest Pain', 'Prescribed Meds', '2023-10-01', '10:00:00', 'Appointment'),
(2, 2, 2, 'Headache', 'Referred to Lab', '2023-10-02', '10:30:00', 'Appointment'),
(3, 3, 3, 'Joint Pain', 'Prescribed Meds', '2023-10-03', '11:00:00', 'Appointment'),
(4, 4, 4, 'Fever', 'Prescribed Meds', '2023-10-04', '11:30:00', 'Appointment'),
(5, 5, 5, 'Routine Checkup', 'All Clear', '2023-10-05', '12:00:00', 'Appointment'),
(6, 6, 6, 'Pregnancy Consult', 'Referred to Lab', '2023-10-06', '12:30:00', 'Appointment'),
(7, 7, 7, 'Skin Rash', 'Prescribed Cream', '2023-10-07', '14:00:00', 'Appointment'),
(8, 8, 8, 'Anxiety', 'Therapy Session', '2023-10-08', '14:30:00', 'Appointment'),
(9, 9, 9, 'X-Ray Review', 'Fracture Confirmed', '2023-10-09', '15:00:00', 'Appointment'),
(10, 10, 10, 'Abdominal Pain', 'Prescribed Meds', '2023-10-10', '15:30:00', 'Appointment'),
(11, 11, 1, 'Follow-up', 'Improving', '2023-10-11', '16:00:00', 'Appointment'),
(12, 12, 2, 'Migraine', 'Prescribed Meds', '2023-10-12', '16:30:00', 'Appointment'),
(13, 13, 3, 'Back Pain', 'Physiotherapy', '2023-10-13', '10:00:00', 'Appointment'),
(14, 14, 4, 'Cough and Cold', 'Prescribed Meds', '2023-10-14', '10:30:00', 'Appointment'),
(15, 15, 5, 'Consultation', 'Referred to Surgeon', '2023-10-15', '11:00:00', 'Appointment'),
(16, 16, 10, 'Appendicitis', 'Surgery Successful', '2023-10-16', '08:00:00', 'Admission'),
(17, 17, 1, 'Heart Attack', 'Stable', '2023-10-17', '09:00:00', 'Admission'),
(18, 18, 6, 'Labor Pain', 'Delivered Baby', '2023-10-18', '10:00:00', 'Admission'),
(19, 19, 3, 'Fractured Leg', 'Cast Applied', '2023-10-19', '11:00:00', 'Admission'),
(20, 20, 5, 'Chemotherapy', 'Treatment Given', '2023-10-20', '12:00:00', 'Admission'),
(21, 21, 2, 'Stroke', 'Under Observation', '2023-10-21', '13:00:00', 'Admission'),
(22, 22, 4, 'Severe Asthma', 'Stable', '2023-10-22', '14:00:00', 'Admission'),
(23, 23, 10, 'Hernia Repair', 'Recovering', '2023-10-23', '15:00:00', 'Admission'),
(24, 24, 1, 'Angioplasty', 'Successful', '2023-10-24', '16:00:00', 'Admission'),
(25, 25, 8, 'Severe Depression', 'Under Care', '2023-10-25', '17:00:00', 'Admission');

-- 12. Appointment (15 Records)
INSERT INTO appointment (AppointmentID, Duration, EncounterType) VALUES
(1, '00:30:00', 'Appointment'), (2, '00:30:00', 'Appointment'),
(3, '00:45:00', 'Appointment'), (4, '00:20:00', 'Appointment'),
(5, '01:00:00', 'Appointment'), (6, '00:30:00', 'Appointment'),
(7, '00:15:00', 'Appointment'), (8, '01:00:00', 'Appointment'),
(9, '00:30:00', 'Appointment'), (10, '00:20:00', 'Appointment'),
(11, '00:30:00', 'Appointment'), (12, '00:45:00', 'Appointment'),
(13, '00:30:00', 'Appointment'), (14, '00:15:00', 'Appointment'),
(15, '00:30:00', 'Appointment');

-- 13. Admission (10 Records)
INSERT INTO admission (AdmissionID, RoomID, DischargeDate, DischargeTime, AdmissionType, EncounterType) VALUES
(16, 101, '2023-10-20', '10:00:00', 'Emergency', 'Admission'),
(17, 102, '2023-10-25', '11:00:00', 'Emergency', 'Admission'),
(18, 201, '2023-10-21', '12:00:00', 'Routine', 'Admission'),
(19, 301, '2023-10-22', '13:00:00', 'Emergency', 'Admission'),
(20, 203, '2023-10-23', '14:00:00', 'Elective', 'Admission'),
(21, 101, NULL, NULL, 'Emergency', 'Admission'),
(22, 103, '2023-10-24', '15:00:00', 'Emergency', 'Admission'),
(23, 302, '2023-10-26', '16:00:00', 'Elective', 'Admission'),
(24, 102, '2023-10-28', '17:00:00', 'Elective', 'Admission'),
(25, 204, NULL, NULL, 'Emergency', 'Admission');

-- 14. Prescription (25 Records)
INSERT INTO prescription (PrescriptionID, PrescDate, PrescTime, EncounterID) VALUES
(1, '2023-10-01', '10:15:00', 1), (2, '2023-10-02', '10:45:00', 2),
(3, '2023-10-03', '11:15:00', 3), (4, '2023-10-04', '11:45:00', 4),
(5, '2023-10-05', '12:15:00', 5), (6, '2023-10-06', '12:45:00', 6),
(7, '2023-10-07', '14:15:00', 7), (8, '2023-10-08', '14:45:00', 8),
(9, '2023-10-09', '15:15:00', 9), (10, '2023-10-10', '15:45:00', 10),
(11, '2023-10-11', '16:15:00', 11), (12, '2023-10-12', '16:45:00', 12),
(13, '2023-10-13', '10:15:00', 13), (14, '2023-10-14', '10:45:00', 14),
(15, '2023-10-15', '11:15:00', 15), (16, '2023-10-16', '09:00:00', 16),
(17, '2023-10-17', '10:00:00', 17), (18, '2023-10-18', '11:00:00', 18),
(19, '2023-10-19', '12:00:00', 19), (20, '2023-10-20', '13:00:00', 20),
(21, '2023-10-21', '14:00:00', 21), (22, '2023-10-22', '15:00:00', 22),
(23, '2023-10-23', '16:00:00', 23), (24, '2023-10-24', '17:00:00', 24),
(25, '2023-10-25', '18:00:00', 25);

-- 15. Prescription_Item (25 Records)
INSERT INTO prescription_item (PrescriptionItemID, PrescriptionID, MedicineID, Quantity, UsageInstuct, Dosage) VALUES
(1, 1, 11, 30, 'After meals', '1-0-1'), (2, 2, 1, 10, 'When needed for pain', '1-0-1'),
(3, 3, 4, 1, 'Apply locally', 'Local'), (4, 4, 1, 15, 'After meals', '1-1-1'),
(5, 5, 22, 30, 'Morning', '1-0-0'), (6, 6, 23, 1, 'Daily', '1-0-0'),
(7, 7, 15, 1, 'Apply to rash', 'Local'), (8, 8, 25, 10, 'Before sleep', '0-0-1'),
(9, 9, 6, 20, 'After meals', '1-0-1'), (10, 10, 9, 14, 'Before meals', '1-0-0'),
(11, 11, 20, 30, 'Night', '0-0-1'), (12, 12, 1, 10, 'When needed', '1-0-0'),
(13, 13, 6, 20, 'After meals', '1-0-1'), (14, 14, 3, 1, 'With warm water', '5ml-0-5ml'),
(15, 15, 1, 10, 'After meals', '1-0-1'), (16, 16, 18, 14, 'Post surgery', '1-0-1'),
(17, 17, 11, 30, 'Daily', '1-0-0'), (18, 18, 2, 15, 'After meals', '1-1-1'),
(19, 19, 24, 5, 'IV', 'Stat'), (20, 20, 1, 20, 'For fever', '1-0-1'),
(21, 21, 13, 10, 'Night', '0-0-1'), (22, 22, 16, 1, 'When breathless', 'SOS'),
(23, 23, 18, 14, 'Post surgery', '1-0-1'), (24, 24, 20, 30, 'Daily', '1-0-0'),
(25, 25, 25, 15, 'Night', '0-0-1');

-- 16. Lab_Order (25 Records)
INSERT INTO lab_order (OrderID, EncounterID, OrderStatus, OrderDate) VALUES
(1, 1, 'Completed', '2023-10-01 10:20:00'), (2, 2, 'Completed', '2023-10-02 10:50:00'),
(3, 5, 'Completed', '2023-10-05 12:20:00'), (4, 6, 'Completed', '2023-10-06 12:50:00'),
(5, 10, 'Completed', '2023-10-10 15:50:00'), (6, 11, 'Completed', '2023-10-11 16:20:00'),
(7, 15, 'Completed', '2023-10-15 11:20:00'), (8, 16, 'Completed', '2023-10-16 09:10:00'),
(9, 17, 'Completed', '2023-10-17 10:10:00'), (10, 18, 'Completed', '2023-10-18 11:10:00'),
(11, 19, 'Completed', '2023-10-19 12:10:00'), (12, 20, 'Completed', '2023-10-20 13:10:00'),
(13, 21, 'Completed', '2023-10-21 14:10:00'), (14, 22, 'Completed', '2023-10-22 15:10:00'),
(15, 23, 'Completed', '2023-10-23 16:10:00'), (16, 24, 'Completed', '2023-10-24 17:10:00'),
(17, 3, 'Processing', '2023-10-25 10:00:00'), (18, 4, 'Sample Collected', '2023-10-25 10:30:00'),
(19, 7, 'Ordered', '2023-10-25 11:00:00'), (20, 8, 'Completed', '2023-10-08 15:00:00'),
(21, 9, 'Processing', '2023-10-25 12:00:00'), (22, 12, 'Sample Collected', '2023-10-25 13:00:00'),
(23, 13, 'Ordered', '2023-10-25 14:00:00'), (24, 14, 'Completed', '2023-10-14 11:00:00'),
(25, 25, 'Processing', '2023-10-25 18:30:00');

-- 17. Lab_Result (25 Records)
INSERT INTO lab_result (ResultID, OrderID, TestID, ResultValue, ResultDate) VALUES
(1, 1, 2, 'Cholesterol 180 mg/dL', '2023-10-01 14:00:00'),
(2, 2, 1, 'WBC 8000 /ul', '2023-10-02 14:30:00'),
(3, 3, 5, 'TSH 2.5 uIU/mL', '2023-10-05 16:00:00'),
(4, 4, 8, 'Normal', '2023-10-06 15:00:00'),
(5, 5, 3, 'SGPT 40 U/L', '2023-10-10 18:00:00'),
(6, 6, 2, 'Cholesterol 160 mg/dL', '2023-10-11 19:00:00'),
(7, 7, 1, 'WBC 7500 /ul', '2023-10-15 14:00:00'),
(8, 8, 1, 'WBC 12000 /ul (High)', '2023-10-16 11:00:00'),
(9, 9, 2, 'Cholesterol 220 mg/dL', '2023-10-17 12:00:00'),
(10, 10, 8, 'Normal', '2023-10-18 13:00:00'),
(11, 11, 1, 'WBC 9000 /ul', '2023-10-19 14:00:00'),
(12, 12, 1, 'WBC 5000 /ul', '2023-10-20 15:00:00'),
(13, 13, 2, 'Cholesterol 190 mg/dL', '2023-10-21 16:00:00'),
(14, 14, 1, 'WBC 8500 /ul', '2023-10-22 17:00:00'),
(15, 15, 3, 'Normal', '2023-10-23 18:00:00'),
(16, 16, 2, 'Cholesterol 150 mg/dL', '2023-10-24 19:00:00'),
(17, 1, 6, '90 mg/dL', '2023-10-01 14:05:00'),
(18, 2, 7, '5.4%', '2023-10-02 14:35:00'),
(19, 3, 9, '45 ng/mL', '2023-10-05 16:05:00'),
(20, 4, 10, '500 pg/mL', '2023-10-06 15:05:00'),
(21, 5, 4, 'Creatinine 0.9 mg/dL', '2023-10-10 18:05:00'),
(22, 6, 6, '95 mg/dL', '2023-10-11 19:05:00'),
(23, 7, 7, '5.6%', '2023-10-15 14:05:00'),
(24, 20, 5, 'TSH 3.0 uIU/mL', '2023-10-08 17:00:00'),
(25, 24, 1, 'WBC 6000 /ul', '2023-10-14 13:00:00');

-- 18. Bill (25 Records)
INSERT INTO bill (BillID, BillDate, Amount, BillStatus, PaymentDate, PaymentMode, EncounterID) VALUES
(1, '2023-10-01', 800.00, 'Paid', '2023-10-01', 'Card', 1),
(2, '2023-10-02', 1400.00, 'Paid', '2023-10-02', 'UPI', 2),
(3, '2023-10-03', 750.00, 'Paid', '2023-10-03', 'Cash', 3),
(4, '2023-10-04', 600.00, 'Paid', '2023-10-04', 'Card', 4),
(5, '2023-10-05', 2000.00, 'Paid', '2023-10-05', 'Card', 5),
(6, '2023-10-06', 1050.00, 'Unpaid', NULL, NULL, 6),
(7, '2023-10-07', 700.00, 'Paid', '2023-10-07', 'UPI', 7),
(8, '2023-10-08', 950.00, 'Paid', '2023-10-08', 'Cash', 8),
(9, '2023-10-09', 650.00, 'Processing', NULL, NULL, 9),
(10, '2023-10-10', 1700.00, 'Paid', '2023-10-10', 'Card', 10),
(11, '2023-10-11', 800.00, 'Paid', '2023-10-11', 'UPI', 11),
(12, '2023-10-12', 900.00, 'Paid', '2023-10-12', 'Cash', 12),
(13, '2023-10-13', 750.00, 'Unpaid', NULL, NULL, 13),
(14, '2023-10-14', 600.00, 'Paid', '2023-10-14', 'Card', 14),
(15, '2023-10-15', 1000.00, 'Paid', '2023-10-15', 'UPI', 15),
(16, '2023-10-20', 35000.00, 'Paid', '2023-10-20', 'NEFT/RTGS', 16),
(17, '2023-10-25', 45000.00, 'Paid', '2023-10-25', 'Card', 17),
(18, '2023-10-21', 25000.00, 'Paid', '2023-10-21', 'NEFT/RTGS', 18),
(19, '2023-10-22', 15000.00, 'Paid', '2023-10-22', 'Card', 19),
(20, '2023-10-23', 20000.00, 'Paid', '2023-10-23', 'UPI', 20),
(21, '2023-10-25', 50000.00, 'Unpaid', NULL, NULL, 21),
(22, '2023-10-24', 12000.00, 'Paid', '2023-10-24', 'Card', 22),
(23, '2023-10-26', 22000.00, 'Paid', '2023-10-26', 'NEFT/RTGS', 23),
(24, '2023-10-28', 40000.00, 'Processing', NULL, NULL, 24),
(25, '2023-10-25', 18000.00, 'Unpaid', NULL, NULL, 25);

-- 19. Bill_Item (25 Records)
INSERT INTO bill_item (BillItemID, BillID, ItemDescription, ItemType, Quantity, UnitPrice, PrescriptionID) VALUES
(1, 1, 'Doctor Consultation', 'Doctor Fee', 1, 800.00, NULL),
(2, 2, 'Doctor Consultation', 'Doctor Fee', 1, 900.00, NULL),
(3, 2, 'CBC Lab Test', 'Lab Test', 1, 500.00, NULL),
(4, 3, 'Doctor Consultation', 'Doctor Fee', 1, 750.00, NULL),
(5, 4, 'Doctor Consultation', 'Doctor Fee', 1, 600.00, NULL),
(6, 5, 'Doctor Consultation', 'Doctor Fee', 1, 1000.00, NULL),
(7, 5, 'Thyroid Profile Test', 'Lab Test', 1, 1000.00, NULL),
(8, 6, 'Doctor Consultation', 'Doctor Fee', 1, 850.00, NULL),
(9, 6, 'Urine Routine Test', 'Lab Test', 1, 200.00, NULL),
(10, 7, 'Doctor Consultation', 'Doctor Fee', 1, 700.00, NULL),
(11, 8, 'Doctor Consultation', 'Doctor Fee', 1, 950.00, NULL),
(12, 9, 'Doctor Consultation', 'Doctor Fee', 1, 650.00, NULL),
(13, 10, 'Doctor Consultation', 'Doctor Fee', 1, 800.00, NULL),
(14, 10, 'LFT Lab Test', 'Lab Test', 1, 900.00, NULL),
(15, 11, 'Doctor Consultation', 'Doctor Fee', 1, 800.00, NULL),
(16, 12, 'Doctor Consultation', 'Doctor Fee', 1, 900.00, NULL),
(17, 13, 'Doctor Consultation', 'Doctor Fee', 1, 750.00, NULL),
(18, 14, 'Doctor Consultation', 'Doctor Fee', 1, 600.00, NULL),
(19, 15, 'Doctor Consultation', 'Doctor Fee', 1, 1000.00, NULL),
(20, 16, 'Surgery Fee', 'Doctor Fee', 1, 15000.00, NULL),
(21, 16, 'ICU Room Charges (4 Days)', 'Room Fee', 4, 5000.00, NULL),
(22, 17, 'Angioplasty Package', 'Other', 1, 40000.00, NULL),
(23, 17, 'ICU Room Charges (1 Day)', 'Room Fee', 1, 5000.00, NULL),
(24, 18, 'Delivery Charges', 'Doctor Fee', 1, 13000.00, NULL),
(25, 18, 'Deluxe Room Charges (3 Days)', 'Room Fee', 3, 4000.00, NULL);

SET FOREIGN_KEY_CHECKS = 1;