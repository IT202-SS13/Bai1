USE RikkeiClinicDB;

UPDATE Appointments
SET appointment_date = '2025-01-10 09:00:00'
WHERE appointment_id = 104;

OLD.appointment_date là giá trị ngày khám cũ đang tồn tại trước khi UPDATE.
NEW.appointment_date là giá trị ngày khám mới sau khi người dùng cập nhật.
Trigger cũ kiểm tra OLD.appointment_date < NOW() nên chỉ so sánh ngày cũ với hiện tại, không kiểm tra ngày mới mà người dùng nhập vào, vì vậy vẫn cho phép dời lịch về quá khứ.

DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //
CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong the doi lich kham ve qua khu';
    END IF;
END //
DELIMITER ;