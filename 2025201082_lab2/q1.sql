DELIMITER //

CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE name VARCHAR(100);
    DECLARE cur CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    
    OPEN cur;
    REPEAT
        FETCH cur INTO name;
        IF NOT done THEN SELECT name AS 'Subscriber Name'; END IF;
    UNTIL done END REPEAT;
    CLOSE cur;
END //

DELIMITER ;