
DELIMITER //

CREATE FUNCTION CalculateFine(due_date DATE, return_date DATE)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE days_late INT;
    IF return_date <= due_date THEN
        RETURN 0;
    END IF;
    SET days_late = DATEDIFF(return_date, due_date);
    RETURN days_late * 5000;
END //

CREATE TRIGGER BeforeReturnUpdate
BEFORE UPDATE ON Borrowings
FOR EACH ROW
BEGIN
    IF NEW.Status = 'Returned' AND OLD.Status = 'Borrowing' THEN
        SET NEW.Fine = CalculateFine(OLD.DueDate, CURDATE());
    END IF;
END //

DELIMITER ;
