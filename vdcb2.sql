CREATE DATABASE IF NOT EXISTS HospitalManagement;
USE HospitalManagement;

DROP TABLE IF EXISTS Beds;
DROP TABLE IF EXISTS Patients;

CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    illness VARCHAR(255)
);

CREATE TABLE Beds (
    bed_id INT AUTO_INCREMENT PRIMARY KEY,
    bed_number VARCHAR(20) NOT NULL,
    department VARCHAR(100) NOT NULL,
    patient_id INT UNIQUE, 
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE SET NULL
);


INSERT INTO Patients (patient_id, patient_name, illness) VALUES
(1, 'Nguyen Van A', 'Sot xuat huyet'),
(2, 'Tran Thi B', 'Viem ruot thua');

INSERT INTO Beds (bed_id, bed_number, department, patient_id) VALUES
(101, 'G-101', 'Khoa Noi', 1),
(102, 'G-102', 'Khoa Ngoai', 2),
(103, 'G-103', 'Khoa Cap Cuu', NULL);


DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER //

CREATE PROCEDURE TransferBed(
    IN p_patient_id INT, 
    IN p_new_bed_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION 
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;

    UPDATE Beds 
    SET patient_id = NULL 
    WHERE patient_id = p_patient_id;

    UPDATE Beds 
    SET patient_id = p_patient_id 
    WHERE bed_id = p_new_bed_id;

    COMMIT;
END //

DELIMITER ;

CALL TransferBed(1, 103);


SELECT * FROM Beds;