USE bookverse;

/* create a procedure to import data into the database */
DROP PROCEDURE IF EXISTS p_add_user;
DELIMITER //
CREATE PROCEDURE p_add_user(
    IN i_last_name VARCHAR(50),
    IN i_first_name VARCHAR(50), 
    IN i_address VARCHAR(200),
    IN i_email VARCHAR(100),
    IN i_phone VARCHAR(20)
)
BEGIN
    INSERT INTO Users (last_name, first_name, address, email, phone)
    VALUES (i_last_name, i_first_name, i_address, i_email, i_phone);
END //
DELIMITER ;

CALL p_add_user ('Dahnie', 'Joeish', '990 Purple st, NY', 'isitdahnie@yahoo.com', '7687684534');
CALL p_add_user ('Kim', 'Stephonie', '1267 Black st, CA', 'kim_stephonie@gmai.com', '1121187614');
CALL p_add_user ('Lieu', 'King', '1267 Oolong st, MA', 'lieu_kingkong@gmai.com', '1121181765');

SELECT * FROM Users;

/* CREATE A PROCEDURE TO INSERT SUBSCRIPTIONS */
DROP PROCEDURE IF EXISTS p_add_subscriptions;
DELIMITER //
CREATE PROCEDURE p_add_subscriptions (
    IN i_user_id INT,
    IN i_plan_id INT
)
BEGIN 
    DECLARE v_start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
    DECLARE v_end_date TIMESTAMP DEFAULT DATE_ADD
        (v_start_date, 
        INTERVAL (
            SELECT duration_weekly 
            FROM Membership_plan 
            WHERE plan_ID = i_plan_id) 
            WEEK);

    INSERT INTO Subscriptions (user_ID, plan_ID, start_date, end_date, active)
    VALUES ( i_user_id, i_plan_id, v_start_date, v_end_date, FALSE);

END //
DELIMITER ;

CALL p_add_subscriptions (15, 2);
CALL p_add_subscriptions (17, 3);

SELECT * FROM Subscriptions;


/* CREATE A PROCEDURE TO INSERT RENTALS */

DROP PROCEDURE IF EXISTS p_add_myrentals;
DELIMITER //
CREATE PROCEDURE p_rent_book (
    IN i_user_id INT,
    IN i_book_id INT

)
BEGIN DECLARE v_rental_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
    DECLARE v_due_date TIMESTAMP DEFAULT DATE_ADD
        (v_rental_date, 
        INTERVAL (
            SELECT rental_duration_days 
            FROM Books 
            WHERE book_ID = i_book_id) 
            DAY);

    INSERT INTO My_Rentals (user_ID, book_ID, start_date, end_date)
    VALUES ( i_user_id, i_book_id, v_rental_date, v_due_date);

END //
DELIMITER ;
CALL p_rent_book (12, 1115);
CALL p_rent_book (8, 1116);
CALL p_rent_book (9, 1111);
 SELECT * FROM My_Rentals;

/* CREATE PROCEDURE TO INSERT PAYMENTS */
DROP PROCEDURE IF EXISTS p_add_payments;
DELIMITER //
CREATE PROCEDURE p_add_payments (
    IN i_user_id INT,
    IN i_subscription_id INT,
    IN i_rental_id INT,
    IN i_order_id INT,
    IN i_payment_method VARCHAR(20)

)
BEGIN
    DECLARE v_payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
    DECLARE v_amount DECIMAL(10, 2);

    IF i_subscription_id IS NOT NULL THEN
        SELECT mem.price INTO v_amount
        FROM Subscriptions sub 
        JOIN Membership_plan mem
        ON sub.plan_ID = mem.plan_ID
        WHERE sub.user_ID=i_user_id
        AND sub.subscription_ID =i_subscription_id;

    ELSEIF i_rental_id IS NOT NULL THEN
        SELECT b.rental_price INTO v_amount
        FROM Books b 
        JOIN My_Rentals mr 
        ON b.book_ID = mr.book_ID
        WHERE mr.user_ID =i_user_id
        AND mr.rental_ID = i_rental_id;

    ELSEIF i_order_id IS NOT NULL THEN
        SELECT total_amount INTO v_amount
        FROM Orders 
        WHERE user_ID =i_user_id
        AND order_ID =i_order_id;
    
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid payment type';
    
    END IF;

    INSERT INTO Payments (user_ID, subscription_ID, rental_ID, order_ID, amount, payment_date, payment_method, status)
    VALUES ( i_user_id, i_subscription_id, i_rental_id, i_order_id, v_amount, v_payment_date, i_payment_method, 'Pending');

END //
DELIMITER ;
CALL p_add_payments (9,NULL, 13, NULL, 'Card');
CALL p_add_payments (15, 10, NULL, NULL, 'Card');
CALL p_add_payments (17, 11, NULL, NULL, 'Card');

SELECT * FROM Payments;

--------------------------------------
/*  UPDATE RENTALS STATUS*/

/* There are two possible approaches to managing rental status.
1: Using a View
The rental status is calculated dynamically by comparing
the end date with the current timestamp. 

2: Using an Event
A status column is added to the My_Rentals table.
The event automatically checks for expired rentals
and updates their status once a day.
Since the `My_Rentals` table does not yet contain a status column, 
you must first add this column below if you intend to use it. */

CREATE VIEW v_rental_status AS 
SELECT *, 
    CASE WHEN end_date > CURRENT_TIMESTAMP
        THEN 'Active'
        ELSE 'Expired'
    END AS rental_status
FROM My_Rentals;
    
SELECT * FROM v_rental_status;


ALTER TABLE My_Rentals 
ADD COLUMN status ENUM('Active', 'Expired') NOT NULL DEFAULT 'Active';

DELIMITER //
CREATE EVENT e_update_status 
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    UPDATE My_Rentals 
    SET status='Expired'
    WHERE end_date <= CURRENT_TIMESTAMP
    AND status='Active';
END //
DELIMITER ;

SHOW VARIABLES LIKE 'event_scheduler';
------------------
/* CREATE EVENT SO THAT CHECKING PAYMENT STATUS*/
/* This event will be used to update the transaction status. When a transaction is in progress, 
the "Pending" status will take approximately 1 minute for the event to update to the "Completed" status. */

DELIMITER //
CREATE EVENT e_update_payment
ON SCHEDULE EVERY 1 MINUTE
DO 
BEGIN
    UPDATE Payments
    SET status='Completed'
    WHERE payment_date < DATE_SUB (CURRENT_TIMESTAMP, INTERVAL 1 MINUTE)
    AND status='Pending';
END //
DELIMITER ;
------------------

/* CREATE A FUNCTION SO THAT CHECKING BOOK ACCESS */
DROP FUNCTION IF EXISTS f_check_access;
DELIMITER //
CREATE FUNCTION f_check_access (
    i_user_id INT,
    i_book_id INT
    
)
RETURNS BOOLEAN
NOT DETERMINISTIC READS SQL DATA
BEGIN 
    RETURN EXISTS ( 
        SELECT 1 FROM Subscriptions sub
        JOIN Book_access ba 
        ON sub.plan_ID=ba.plan_ID
        WHERE sub.user_ID=i_user_id
        AND ba.book_ID =i_book_id
        AND sub.active=TRUE
        AND sub.start_date <= CURRENT_TIMESTAMP
        AND sub.end_date > CURRENT_TIMESTAMP

    );
END //
DELIMITER ;
SELECT f_check_access (7, 1114);
SELECT f_check_access (12, 1115);
-----------------
/*  CREATE TRIGGERS TO ACTIVATE SUBSCRIPTION WHEN THE PAYMENT IS COMPLETED*/
DROP TRIGGER IF EXISTS trg_activate_subscription;
DELIMITER //

CREATE TRIGGER trg_activate_subscription
AFTER UPDATE ON Payments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Pending'
        AND NEW.status = 'Completed'
        AND NEW.subscription_ID IS NOT NULL THEN
        UPDATE Subscriptions
        SET active=TRUE
        WHERE subscription_ID=NEW.subscription_ID;

    END IF;

END //

DELIMITER ;


SELECT 
    sub.subscription_ID,
    sub.user_ID,
    sub.active,
    p.amount,
    p.status
FROM Subscriptions sub
JOIN Payments p
ON sub.subscription_ID = p.subscription_ID
ORDER BY p.payment_ID DESC;

SELECT * FROM Subscriptions;
