DELIMITER //

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE sub_count INT DEFAULT 0;
    DECLARE new_id INT;
    
    SELECT COUNT(*) INTO sub_count FROM Subscribers WHERE SubscriberName = subName;
    
    IF sub_count = 0 THEN
        SELECT COALESCE(MAX(SubscriberID), 0) + 1 INTO new_id FROM Subscribers;
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate) 
        VALUES (new_id, subName, CURDATE());
        SELECT CONCAT('Added subscriber: ', subName) AS 'Result';
    ELSE
        SELECT CONCAT('Subscriber already exists: ', subName) AS 'Result';
    END IF;
END //

DELIMITER ;