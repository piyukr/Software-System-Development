DELIMITER //

CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE sub_id INT;
    DECLARE cur CURSOR FOR SELECT DISTINCT SubscriberID FROM WatchHistory;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;
    
    OPEN cur;
    REPEAT
        FETCH cur INTO sub_id;
        IF NOT done THEN 
            SELECT CONCAT('Report for Subscriber ID: ', sub_id) AS 'Watch Time Report';
            CALL GetWatchHistoryBySubscriber(sub_id);
        END IF;
    UNTIL done END REPEAT;
    CLOSE cur;
END //

DELIMITER ;