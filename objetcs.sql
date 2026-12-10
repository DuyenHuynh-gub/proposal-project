USE bookverse;
 ***
/* create a procedure to import data into the database */
DROP PROCEDURE IF EXISTS p_add_data;
DELIMITER //
CREATE PROCEDURE p_add_data(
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

CALL p_add_data ('Danny', 'Joey', '788 Purple st, NY', 'isitdeanny@yahoo.com', '7687684588');
CALL p_add_data ('Manny', 'Stepnoe', '1235 Black st, CA', 'manny_stepone@gmai.com', '1121131114');

SELECT * FROM Users;

/* CREATE A PROCEDURE TO INSERT SUBSCRIPTIONS */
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
    VALUES ( i_user_id, i_plan_id, v_start_date, v_end_date, TRUE);

END //
DELIMITER ;

CALL p_add_subscriptions (12, 3);
SELECT * FROM Subscriptions;

/* CREATE A PROCEDURE TO INSERT RENTALS */

DROP PROCEDURE IF EXISTS p_add_myrentals;
DELIMITER //
CREATE PROCEDURE p_add_myrentals (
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
CALL p_add_myrentals (12, 1115);

/*  CREATE A PROCEDURE TO INSERT PAYMENTS */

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
SELECT * FROM Payments;

-----------------------------------------------------------------------------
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
you must first add this table below if you intend to use it. */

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


