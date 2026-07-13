-- QUERY 1: Fetch the prescription data for a particular prescription ID.
SELECT
PH.PrescriptionID, PH.PrescDate, PH.PrescTime AS PrecTime, PI.PrescriptionItemID AS ItemNumber,
PT.FirstName AS PFName, PT.LastName AS PLName,
DR.FirstName AS DFName, DR.LastName AS DLName,
MD.MedicineName, MD.GenericName, MD.Formulation, MD.ScheduleCategory,
PI.Quantity, PI.Dosage
FROM prescription PH
LEFT JOIN prescription_item PI ON PI.PrescriptionID = PH.PrescriptionID
LEFT JOIN medicines MD ON MD.MedicineID = PI.MedicineID
LEFT JOIN encounter E ON PH.EncounterID = E.EncounterID
LEFT JOIN employee DR ON E.DoctorID = DR.EmployeeID
LEFT JOIN patient PT ON E.PatientID = PT.PatientID
WHERE PH.PrescriptionID=1;

-- QUERY 2: Select patients with no medical records i.e. no admissions or appointments
SELECT FirstName, LastName, Email
FROM patient
WHERE PatientID NOT IN (SELECT PatientID FROM encounter);

-- QUERY 3: Group Doctors by the number of specializations they hold.
SELECT
d.DoctorID,
e.FirstName, e.LastName,
COUNT(sa.SpecialtyID) AS TotalSpecializations
FROM doctor d
JOIN employee e ON d.DoctorID = e.EmployeeID
LEFT JOIN spec_assign sa ON d.DoctorID = sa.DoctorID
GROUP BY d.DoctorID, e.FirstName, e.LastName
ORDER BY TotalSpecializations DESC;

-- QUERY 4: Find the revenue each doctor has generated and return those who have earned more 5000
SELECT
d.DoctorID,
e.FirstName,
e.LastName,
SUM(b.Amount) AS TotalRevenue
FROM doctor d
JOIN employee e ON d.DoctorID = e.EmployeeID
LEFT JOIN encounter enc ON d.DoctorID = enc.DoctorID
LEFT JOIN bill b ON b.EncounterID = enc.EncounterID
GROUP BY d.DoctorID, e.FirstName, e.LastName
HAVING SUM(b.Amount) > 5000
ORDER BY TotalRevenue DESC;

-- QUERY 5: Get the number of Appointments + Admissions per hour
SELECT
HOUR(ActivityTime) AS Hour_Block,
COUNT(*) AS Total_Patients
FROM (
SELECT EncounterTime AS ActivityTime FROM encounter
) AS All_Arrivals
GROUP BY Hour_Block
ORDER BY Hour_Block;

-- QUERY 6: Find the number of people of each job among staff
SELECT Job, COUNT(*) as StaffCount
FROM staff
GROUP BY Job;

-- QUERY 7: Details of Patients with unpaid bills
SELECT
b.BillID,
b.Amount,
b.BillDate,
p.FirstName AS Patient_First,
p.LastName AS Patient_Last,
p.Phone AS Contact,
d.LastName AS ApptDName, d.LastName as AdmissionDName
FROM bill b
JOIN encounter enc ON b.EncounterID = enc.EncounterID
JOIN patient p ON enc.PatientID = p.PatientID
JOIN employee d ON enc.DoctorID = d.EmployeeID
WHERE b.BillStatus = 'Unpaid'
ORDER BY b.Amount DESC;

-- QUERY 8: Find all the patients who were given a certain medicine in the last one month
SELECT DISTINCT
p.FirstName,
p.LastName,
m.MedicineName,
pr.PrescDate,
pi.Dosage
FROM patient p
JOIN encounter enc ON p.PatientID = enc.PatientID
JOIN prescription pr ON pr.EncounterID = enc.EncounterID
JOIN prescription_item pi ON pr.PrescriptionID = pi.PrescriptionID
JOIN medicines m ON pi.MedicineID = m.MedicineID
WHERE pr.PrescDate > DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
ORDER BY MedicineName ASC;

-- QUERY 9: List all ICUs in service
SELECT
RoomID,
RoomType,
RoomStatus
FROM room
WHERE RoomType = 'ICU'
AND RoomStatus = 'In Service';

-- QUERY 10: List all patients currently in a given room
SELECT
p.FirstName,
p.LastName,
enc.EncounterDate AS AdmitDate,
adm.AdmissionType,
d.LastName AS Assigned_Doctor
FROM admission adm
JOIN encounter enc ON adm.AdmissionID = enc.EncounterID
JOIN patient p ON enc.PatientID = p.PatientID
JOIN employee d ON enc.DoctorID = d.EmployeeID
WHERE adm.RoomID = 101
AND adm.DischargeDate IS NULL;