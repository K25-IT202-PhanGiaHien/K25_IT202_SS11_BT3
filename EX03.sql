CREATE DATABASE ss11_03;
USE ss11_03;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    patient_type VARCHAR(20) NOT NULL
);

CREATE TABLE HospitalBills (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    total_cost DECIMAL(10,2),

    FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id)
);

INSERT INTO Patients(patient_name, patient_type)
VALUES
('Nguyen Van A', 'BHYT'),
('Tran Thi B', 'VIP'),
('Le Van C', 'THUONG'),
('Pham Thi D', 'VIP');

INSERT INTO HospitalBills(patient_id, total_cost)
VALUES
(1, 1000000),
(2, 2000000),
(3, 1500000),
(4, 3000000);

DELIMITER //

CREATE PROCEDURE CalculateHospitalFee(
    IN p_total_cost DECIMAL(10,2),
    IN p_patient_type VARCHAR(20),

    OUT p_final_amount DECIMAL(10,2),
    OUT p_message VARCHAR(100)
)

BEGIN

    -- Kiểm tra dữ liệu âm
    IF p_total_cost < 0 THEN

        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    ELSE

        -- BHYT hỗ trợ 80%
        IF p_patient_type = 'BHYT' THEN

            SET p_final_amount = p_total_cost * 0.2;

        -- VIP giảm 10%
        ELSEIF p_patient_type = 'VIP' THEN

            SET p_final_amount = p_total_cost * 0.9;

        -- THUONG đóng 100%
        ELSEIF p_patient_type = 'THUONG' THEN

            SET p_final_amount = p_total_cost;

        -- Nếu nhập sai diện bệnh nhân
        ELSE

            SET p_final_amount = 0;
            SET p_message = 'Lỗi: Diện bệnh nhân không hợp lệ';

        END IF;

        -- Nếu tính toán thành công
        IF p_final_amount > 0 THEN
            SET p_message = 'Đã tính toán xong';
        END IF;

    END IF;

END //

DELIMITER ;

CALL CalculateHospitalFee(
    1000000,
    'BHYT',
    @final_amount,
    @message
);

SELECT @final_amount, @message;

CALL CalculateHospitalFee(
    1000000,
    'VIP',
    @final_amount,
    @message
);

SELECT @final_amount, @message;

CALL CalculateHospitalFee(
    1000000,
    'THUONG',
    @final_amount,
    @message
);

SELECT @final_amount, @message;

CALL CalculateHospitalFee(
    -500000,
    'VIP',
    @final_amount,
    @message
);

SELECT @final_amount, @message;
