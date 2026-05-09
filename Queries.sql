-- QUERY 1:  Fetch the prescrip on data for a par cular prescrip on ID.
SELECT
PH.PrescriptionID, PH.PrescDate, PH.PrecTime, PI.ItemNumber,
PT.FirstName AS PFName, PT.LastName AS PLName,
DR.FirstName AS DFName, DR.LastName AS DLName,
MD.MedicineName, MD.GenericName, MD.Formulation, MD.ScheduleCategory,
PI.Quantity, PI.Dosage
FROM prescription PH
LEFT JOIN prescription_item PI ON PI.PrescriptionID = PH.PrescriptionID
LEFT JOIN medicines MD ON MD.MedicineID = PI.MedicineID
LEFT JOIN admission AD ON PH.AdmissionID = AD.AdmissionID
LEFT JOIN appointment AP ON PH.AppointmentID = AP.AppointmentID
LEFT JOIN patient PT ON PT.PatientID = AD.PatientID OR PT.PatientID = AP.PatientID
LEFT JOIN doctor DR ON DR.DoctorID = AD.DoctorID OR DR.DoctorID = AP.DoctorID
WHERE PH.PrescriptionID=1;

-- QUERY 2: Select pa ents with no medical records i.e. no admissions or appointments 
SELECT FirstName, LastName, Email
FROM patient
WHERE PatientID NOT IN (SELECT PatientID FROM appointment)
AND PatientID NOT IN (SELECT PatientID FROM admission);

-- QUERY 3: Group Doctors by the number of specializa ons they hold. 
SELECT
d.DoctorID,
d.FirstName, d.LastName,
COUNT(sa.SpecialtyID) AS TotalSpecializations
FROM doctor d
LEFT JOIN spec_assign sa ON d.DoctorID = sa.DoctorID
GROUP BY d.DoctorID
ORDER BY TotalSpecializations DESC;

-- QUERY 4: Find the revenue each doctor has generated and return those who have earned more 5000 
SELECT
d.DoctorID,
d.FirstName,
d.LastName,
SUM(b.Amount) AS TotalRevenue
FROM doctor d
LEFT JOIN appointment app ON d.DoctorID = app.DoctorID
LEFT JOIN admission adm ON d.DoctorID = adm.DoctorID
LEFT JOIN bills b ON (b.AppointmentID = app.AppointmentID OR b.AdmissionID = adm.AdmissionID)
GROUP BY d.DoctorID having sum(b.amount) > 5000
ORDER BY TotalRevenue DESC;

-- QUERY 5: Get the number of Appointments + Admissions per hour 
SELECT
HOUR(ActivityTime) AS Hour_Block,
COUNT(*) AS Total_Patients
FROM (
SELECT AppointmentTime AS ActivityTime FROM appointment
UNION ALL
SELECT AdmitTime AS ActivityTime FROM admission
) AS All_Arrivals
GROUP BY Hour_Block
ORDER BY Hour_Block;

-- QUERY 6: Find the number of people of each job among staff 
SELECT Job, COUNT(*) as StaffCount
FROM staff
GROUP BY Job;

-- QUERY 7: Details of Pa ents with unpaid bills 
SELECT
b.BillID,
b.Amount,
b.BillDate,
p.FirstName AS Patient_First,
p.LastName AS Patient_Last,
p.PhoneContact AS Contact,
d1.LastName AS ApptDName, d2.LastName as AdmissionDName
FROM bills b
LEFT JOIN appointment app ON b.AppointmentID = app.AppointmentID
LEFT JOIN doctor d1 ON app.DoctorID = d1.DoctorID
LEFT JOIN admission adm ON b.AdmissionID = adm.AdmissionID
LEFT JOIN doctor d2 ON adm.DoctorID = d2.DoctorID
JOIN patient p ON (app.PatientID = p.PatientID OR adm.PatientID = p.PatientID)
WHERE b.BillStatus = 'Unpaid'
ORDER BY b.Amount DESC;

-- QUERY 8:  Find all the pa ents who were a certain medicine in the last one month 
SELECT DISTINCT
p.FirstName,
p.LastName,
m.MedicineName,
pr.PrescDate,
pi.Dosage
FROM patient p
LEFT JOIN appointment app ON p.PatientID = app.PatientID
LEFT JOIN admission adm ON p.PatientID = adm.PatientID
JOIN prescription pr ON (pr.AppointmentID = app.AppointmentID OR pr.AdmissionID = adm.AdmissionID)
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
AND RoomStatus = 'In Service'
AND Occupiedby IS NULL;

-- QUERY 10: List all patients currently in a given room 
SELECT
p.FirstName,
p.LastName,
adm.AdmitDate,
adm.AdmissionType,
d.LastName AS Assigned_Doctor
FROM admission adm
JOIN patient p ON adm.PatientID = p.PatientID
JOIN doctor d ON adm.DoctorID = d.DoctorID
WHERE adm.RoomID = '101'
AND adm.DischargeDate IS NULL;