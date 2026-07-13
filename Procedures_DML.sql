-- All Procedures execute as transactions to ensure integrity.
-- Procedure to Book an Appointment.

DELIMITER $
CREATE PROCEDURE BookAppointment(
    IN p_PatientID INT,
    IN p_DoctorID INT,
    IN p_Date DATE,
    IN p_Time TIME, 
    IN p_Reason VARCHAR(255),
    IN p_Duration TIME
)
BEGIN
    DECLARE new_enc_id INT;
    
    IF p_Duration IS NULL THEN
        SET p_Duration = '00:30:00';
    END IF;
        
    START TRANSACTION;
        INSERT INTO encounter (PatientID, DoctorID, EncounterDate, EncounterTime, Reason, Created_At, EncounterType)
        VALUES (p_PatientID, p_DoctorID, p_Date, p_Time, p_Reason, NOW(), 'Appointment');
        
        SET new_enc_id = LAST_INSERT_ID();
        
        INSERT INTO appointment(AppointmentID, Duration, EncounterType)
        VALUES (new_enc_id, p_Duration, 'Appointment');
    COMMIT;
END$
DELIMITER ;

-- Procedure to Admit a Patient

DELIMITER $
CREATE PROCEDURE AdmitPatient(
    IN p_PatientID INT,
    IN p_DoctorID INT,
    IN p_Date DATE,
    IN p_Time TIME, 
    IN p_Reason VARCHAR(255),
    IN p_RoomID INT,
    IN p_AdmitType VARCHAR(50)
)
BEGIN
    DECLARE new_enc_id INT;
    
    START TRANSACTION;
        INSERT INTO encounter (PatientID, DoctorID, EncounterDate, EncounterTime, Reason, Created_At, EncounterType)
        VALUES (p_PatientID, p_DoctorID, p_Date, p_Time, p_Reason, NOW(), 'Admission');
        
        SET new_enc_id = LAST_INSERT_ID();
        
        INSERT INTO admission(AdmissionID, RoomID, EncounterType, AdmissionType)
        VALUES (new_enc_id, p_RoomID, 'Admission', p_AdmitType);
    COMMIT;
END$
DELIMITER ;

/*
	Procedure to Discharge patient and generate pending bills
    Working:
		1. Bills on Room Rent based on RoomID and days of stay.
        2. Bills on Doctors Charges (assumed constant)
        3. Bills for uninvoiced precriptions attached to the current stay.
        4. Bills for uninvoiced Labtests attached to the current stay.
        
	presciptions and laborders are updated to reflect that they been invoiced with current timestamp.
*/

DELIMITER $

CREATE PROCEDURE DischargeAndGenerateBill(
    IN p_AdmissionID INT, 
    OUT p_BillID INT
)
BEGIN
    DECLARE v_EncounterDate DATE;
    DECLARE v_DischargeDate DATE;
    DECLARE v_DischargeTime TIME;
    DECLARE v_RoomID INT;
    DECLARE v_BedRate DECIMAL(8,2);
    DECLARE v_DaysStayed INT;
    DECLARE v_RoomTotal DECIMAL(10,2);
    DECLARE v_DoctorFee DECIMAL(10,2);
    DECLARE v_BillID INT;
    DECLARE v_FinalTotal DECIMAL(10,2) DEFAULT 0.00;

    START TRANSACTION;

    SET v_DischargeDate = CURDATE();
    SET v_DischargeTime = CURTIME();

    UPDATE admission 
    SET DischargeDate = v_DischargeDate, 
        DischargeTime = v_DischargeTime
    WHERE AdmissionID = p_AdmissionID;

    SELECT e.EncounterDate, a.RoomID, r.BedRate, d.ConsultationFee
    INTO v_EncounterDate, v_RoomID, v_BedRate, v_DoctorFee
    FROM admission a
    JOIN encounter e ON a.AdmissionID = e.EncounterID
    JOIN room r ON a.RoomID = r.RoomID
    LEFT JOIN doctor d ON e.DoctorID = d.DoctorID
    WHERE a.AdmissionID = p_AdmissionID;


    SET v_DaysStayed = DATEDIFF(v_DischargeDate, v_EncounterDate);
    IF v_DaysStayed <= 0 THEN
        SET v_DaysStayed = 1;
    END IF;
    SET v_RoomTotal = v_DaysStayed * v_BedRate;


    INSERT INTO bill (BillDate, Amount, BillStatus, EncounterID)
    VALUES (v_DischargeDate, 0.00, 'Unpaid', p_AdmissionID);
    
    SET v_BillID = LAST_INSERT_ID();
    SET p_BillID = v_BillID;

    INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice)
    VALUES (v_BillID, CONCAT('Room Charges (', v_DaysStayed, ' Days - Room ', v_RoomID, ')'), 'Room Fee', v_DaysStayed, v_BedRate);

    IF v_DoctorFee IS NOT NULL AND v_DoctorFee > 0 THEN
        INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice)
        VALUES (v_BillID, 'Attending Doctor Consultation Fee', 'Doctor Fee', 1, v_DoctorFee);
    END IF;

    INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice, PrescriptionID)
    SELECT v_BillID, CONCAT('Prescription, Ref ID: ', PrescriptionID), 'Prescription', 1, TotalCost, PrescriptionID
    FROM prescription
    WHERE EncounterID = p_AdmissionID AND InvoicedAt IS NULL AND TotalCost > 0;


    UPDATE prescription 
    SET InvoicedAt = CURRENT_TIMESTAMP 
    WHERE EncounterID = p_AdmissionID AND InvoicedAt IS NULL;


    INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice, LabOrderID)
    SELECT v_BillID, CONCAT('Lab Order, Ref ID: ', OrderID), 'Lab Test', 1, TotalCost, OrderID
    FROM lab_order
    WHERE EncounterID = p_AdmissionID AND InvoicedAt IS NULL AND TotalCost > 0;

    UPDATE lab_order 
    SET InvoicedAt = CURRENT_TIMESTAMP 
    WHERE EncounterID = p_AdmissionID AND InvoicedAt IS NULL;

    SELECT SUM(TotalPrice) INTO v_FinalTotal 
    FROM bill_item 
    WHERE BillID = v_BillID;

    UPDATE bill 
    SET Amount = COALESCE(v_FinalTotal, 0.00)
    WHERE BillID = v_BillID;

    COMMIT;
END $

DELIMITER ;

/*
	Procedure to Generate bills for appointment
    Working:
        2. Bills on Doctors Charges (assumed constant)
        3. Bills for precriptions attached to the current appointment.
        4. Bills for Labtests attached to the current appointment.
        
	presciptions and laborders are updated to reflect that they been invoiced with current timestamp.
*/

DELIMITER $

CREATE PROCEDURE CheckoutAppointment(
    IN p_AppointmentID INT, 
    OUT p_BillID INT
)
BEGIN
    DECLARE v_EncounterDate DATE;
    DECLARE v_EncounterTime TIME;
    DECLARE v_CheckoutTime TIME;
    DECLARE v_Duration TIME;
    DECLARE v_DoctorFee DECIMAL(10,2);
    DECLARE v_BillID INT;
    DECLARE v_FinalTotal DECIMAL(10,2) DEFAULT 0.00;

    START TRANSACTION;

    SET v_CheckoutTime = CURTIME();


    SELECT e.EncounterDate, e.EncounterTime, d.ConsultationFee
    INTO v_EncounterDate, v_EncounterTime, v_DoctorFee
    FROM appointment a
    JOIN encounter e ON a.AppointmentID = e.EncounterID
    LEFT JOIN doctor d ON e.DoctorID = d.DoctorID
    WHERE a.AppointmentID = p_AppointmentID;

    SET v_Duration = TIMEDIFF(v_CheckoutTime, v_EncounterTime);
    
    UPDATE appointment 
    SET Duration = v_Duration
    WHERE AppointmentID = p_AppointmentID;

    INSERT INTO bill (BillDate, Amount, BillStatus, EncounterID)
    VALUES (v_EncounterDate, 0.00, 'Unpaid', p_AppointmentID);
    
    SET v_BillID = LAST_INSERT_ID();
    SET p_BillID = v_BillID;

    IF v_DoctorFee IS NOT NULL AND v_DoctorFee > 0 THEN
        INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice)
        VALUES (v_BillID, 'OPD Doctor Consultation Fee', 'Doctor Fee', 1, v_DoctorFee);
    END IF;

    INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice, PrescriptionID)
    SELECT v_BillID, CONCAT('Prescription Charges - ID: ', PrescriptionID), 'Prescription', 1, TotalCost, PrescriptionID
    FROM prescription
    WHERE EncounterID = p_AppointmentID AND InvoicedAt IS NULL AND TotalCost > 0;

    UPDATE prescription 
    SET InvoicedAt = CURRENT_TIMESTAMP 
    WHERE EncounterID = p_AppointmentID AND InvoicedAt IS NULL;

    INSERT INTO bill_item (BillID, ItemDescription, ItemType, Quantity, UnitPrice, LabOrderID)
    SELECT v_BillID, CONCAT('Lab Order Charges - ID: ', OrderID), 'Lab Test', 1, TotalCost, OrderID
    FROM lab_order
    WHERE EncounterID = p_AppointmentID AND InvoicedAt IS NULL AND TotalCost > 0;

    UPDATE lab_order 
    SET InvoicedAt = CURRENT_TIMESTAMP 
    WHERE EncounterID = p_AppointmentID AND InvoicedAt IS NULL;

    SELECT SUM(TotalPrice) INTO v_FinalTotal 
    FROM bill_item 
    WHERE BillID = v_BillID;

    UPDATE bill 
    SET Amount = COALESCE(v_FinalTotal, 0.00) 
    WHERE BillID = v_BillID;

    COMMIT;
END $

DELIMITER ;