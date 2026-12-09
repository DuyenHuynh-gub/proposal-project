USE bookverse;
 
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
