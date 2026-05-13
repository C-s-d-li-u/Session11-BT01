
-- Phần A phân tích lỗi

-- Gọi thử thủ tục với lịch khám đã hoàn thành
CALL CancelAppointment(105);

-- Kiểm tra dữ liệu sau khi gọi
SELECT * 
FROM Appointments
WHERE appointment_id = 105;

-- Phần b

USE RikkeiClinicDB;

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id
      AND status = 'Pending';

END //

DELIMITER ;

-- Test thủ tục

CALL CancelAppointment(104);

SELECT * FROM Appointments;