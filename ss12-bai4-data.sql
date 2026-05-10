DELIMITER //

CREATE TRIGGER trg_PreventDoubleBooking_Insert
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN
    DECLARE booking_count INT;

    SELECT COUNT(*)
    INTO booking_count
    FROM Appointments
    WHERE doctor_id = NEW.doctor_id
      AND appointment_time = NEW.appointment_time
      AND status <> 'Cancelled';

    IF booking_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';
    END IF;
END //
DELIMITER ;
DELIMITER //

CREATE TRIGGER trg_PreventDoubleBooking_Update
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    DECLARE booking_count INT;

    SELECT COUNT(*)
    INTO booking_count
    FROM Appointments
    WHERE doctor_id = NEW.doctor_id
      AND appointment_time = NEW.appointment_time
      AND status <> 'Cancelled'
      AND appointment_id <> OLD.appointment_id;

    IF booking_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';
    END IF;
END //
DELIMITER ;