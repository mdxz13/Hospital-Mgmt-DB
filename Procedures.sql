DELIMITER //

CREATE PROCEDURE sp_BookAppointment(
    IN p_PatientID INT,
    IN p_DoctorID INT,
    IN p_Date DATE,
    IN p_Time TIME,
    IN p_Reason VARCHAR(255)
)
BEGIN
    INSERT INTO appointment (PatientID, DoctorID, AppointmentDate, AppointmentTime, Reason)
    VALUES (p_PatientID, p_DoctorID, p_Date, p_Time, p_Reason);
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE sp_AdmitPatient(
    IN p_PatientID INT,
    IN p_DoctorID INT,
    IN p_RoomID INT,
    IN p_AdmitDate DATE,
    IN p_AdmitTime TIME,
    IN p_AdmitReason VARCHAR(255),
    IN p_AdmitType VARCHAR(50)
)
BEGIN
    INSERT INTO admission (PatientID, DoctorID, RoomID, AdmitDate, AdmitTime, AdmitReason, AdmitType)
    VALUES (p_PatientID, p_DoctorID, p_RoomID, p_AdmitDate, p_AdmitTime, p_AdmitReason, p_AdmitType);
END //

DELIMITER ;

DELIMITER //

CREATE PROCEDURE sp_DischargePatient(
    IN p_AdmissionID INT,
    IN p_DischargeDate DATE,
    IN p_DischargeTime TIME
)
BEGIN
    UPDATE admission 
    SET DischargeDate = p_DischargeDate, 
        DischargeTime = p_DischargeTime 
    WHERE AdmissionID = p_AdmissionID;
END //

DELIMITER ;

CREATE PROCEDURE sp_CreatePrescription(
    IN p_ApptID INT,
    IN p_AdmitID INT,
    IN p_Date DATE,
    IN p_Time TIME
)
BEGIN
    -- This inserts the basic prescription record
    INSERT INTO prescription (AppointmentID, AdmissionID, PrescDate, PrecTime)
    VALUES (p_ApptID, p_AdmitID, p_Date, p_Time);
    
    -- Display the ID of the prescription just created
    SELECT LAST_INSERT_ID() AS NewPrescriptionID;
END //

DELIMITER ;


DELIMITER //

CREATE PROCEDURE sp_GenerateBill(
    IN p_ApptID INT,
    IN p_AdmitID INT,
    IN p_Amount DECIMAL(10,2)
)
BEGIN
    -- Generates a bill with today's date and 'Unpaid' status
    INSERT INTO bills (BillDate, AppointmentID, AdmissionID, Amount, BillStatus)
    VALUES (CURDATE(), p_ApptID, p_AdmitID, p_Amount, 'Unpaid');
END //

DELIMITER ;



