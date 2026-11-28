CREATE DATABASE bookverse;
USE bookverse;

/* USERS & SUBSCRIPTIONS */
CREATE TABLE Users (
    user_ID INT NOT NULL AUTO_INCREMENT,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    address VARCHAR(200) NOT NULL,
    email VARCHAR(50) NOT NULL,
    phone varchar(10) DEFAULT '',
    PRIMARY KEY (user_ID),
    UNIQUE(email)
);

CREATE TABLE Membership_plan (
    plan_ID INT NOT NULL AUTO_INCREMENT,
    name CHAR(20) NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK (price >=0),
    duration_weekly INT NOT NULL CHECK (duration_weekly >0),
    PRIMARY KEY(plan_ID)

);

CREATE TABLE Subscriptions (
    subscription_ID INT AUTO_INCREMENT,
    user_ID INT NOT NULL,
    plan_ID INT NOT NULL,
    start_date TIMESTAMP NOT NULL,
    end_date TIMESTAMP NOT NULL,
    active BOOLEAN NOT NULL,
    PRIMARY KEY (subscription_ID),
    CHECK (end_date > start_date),
    CONSTRAINT fk_sub_user FOREIGN KEY (user_ID) REFERENCES Users(user_ID),
    CONSTRAINT fk_sub_plan FOREIGN KEY (plan_ID) REFERENCES Membership_plan(plan_ID)

);

/* BOOKS*/

CREATE TABLE Books (
    book_ID INT NOT NULL AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    genre VARCHAR(100),
    status ENUM('On-Going', 'Complete') NOT NULL,
    volume_number INT DEFAULT NULL,
    rental_price DECIMAL(10,2) NOT NULL CHECK (rental_price >=0),
    rental_duration_days INT NOT NULL CHECK (rental_duration_days >0),
    file_format VARCHAR(10) NOT NULL,
    file_url VARCHAR(2048) NOT NULL,
    PRIMARY KEY (book_ID)
) AUTO_INCREMENT = 1111;

CREATE TABLE Authors (
    author_ID VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    PRIMARY KEY (author_ID)

);

CREATE TABLE Book_author (
    ID INT NOT NULL AUTO_INCREMENT,
    book_ID INT NOT NULL,
    author_ID VARCHAR(50) NOT NULL,
    PRIMARY KEY (ID),
    UNIQUE (book_ID, author_ID),
    CONSTRAINT fk_ba_book FOREIGN KEY (book_ID) REFERENCES Books(book_ID),
    CONSTRAINT fk_ba_author FOREIGN KEY (author_ID) REFERENCES Authors(author_ID)
);

CREATE TABLE Book_access (
    book_ID INT NOT NULL,
    plan_id INT NOT NULL,
    PRIMARY KEY (book_ID, plan_ID),
    CONSTRAINT fk_access_book FOREIGN KEY (book_ID) REFERENCES Books(book_ID),
    CONSTRAINT fk_access_plan FOREIGN KEY (plan_id) REFERENCES Membership_plan(plan_ID)

);

/* LIFRARY*/
CREATE TABLE My_library (
    list_ID INT NOT NULL AUTO_INCREMENT,
    user_ID INT NOT NULL,
    book_ID INT NOT NULL,
    progress VARCHAR(50),
    PRIMARY KEY (list_ID),
    UNIQUE(user_ID, book_ID),
    CONSTRAINT fk_library_user FOREIGN KEY (user_ID) REFERENCES Users(user_ID),
    CONSTRAINT fk_library_book FOREIGN KEY (book_ID) REFERENCES Books(book_ID)
);

CREATE TABLE Rentals (
    rental_ID INT NOT NULL AUTO_INCREMENT,
    user_ID INT NOT NULL,
    book_ID INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    PRIMARY KEY(rental_ID),
    CHECK (end_date > start_date),
    CONSTRAINT fk_rental_user FOREIGN KEY (user_ID) REFERENCES Users(user_ID),
    CONSTRAINT fk_rental_book FOREIGN KEY (book_ID) REFERENCES Books(book_ID)
);

CREATE TABLE Products (
    product_ID INT NOT NULL AUTO_INCREMENT,
    book_ID INT DEFAULT NULL,
    name VARCHAR(100) DEFAULT '',
    type VARCHAR(100) DEFAULT '',
    edition VARCHAR(100) DEFAULT '',
    retail DECIMAL(10, 2) NOT NULL CHECK (retail >= 0),
    sale DECIMAL(10, 2) NOT NULL CHECK (sale >= 0),
    stock_quantity INT CHECK (stock_quantity >=0),
    status VARCHAR(100),
    PRIMARY KEY (product_ID),
    CONSTRAINT fk_goods_book FOREIGN KEY (book_ID) REFERENCES Books(book_ID)

);

CREATE TABLE Orders (
    order_ID INT NOT NULL AUTO_INCREMENT,
    user_ID INT NOT NULL,
    order_date DATE NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL CHECK (total_amount >=0),
    status ENUM('Pending', 'Processing', 'Delivered','Canceled') NOT NULL DEFAULT 'Pending',
    PRIMARY KEY (order_ID),
    CONSTRAINT fk_order_user FOREIGN KEY (user_ID) REFERENCES Users(user_ID)
) AUTO_INCREMENT=2000;

CREATE TABLE Order_items (
    orderitem_ID INT NOT NULL AUTO_INCREMENT,
    order_ID INT NOT NULL,
    product_ID INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity >0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >=0), 
    PRIMARY KEY (orderitem_ID),
    CONSTRAINT fk_item_order FOREIGN KEY (order_ID) REFERENCES Orders(order_ID),
    CONSTRAINT fk_item_product FOREIGN KEY (product_ID) REFERENCES Products(product_ID)

);

CREATE TABLE Payments (
    payment_ID INT NOT NULL AUTO_INCREMENT,
    user_ID INT NOT NULL,
    subscription_ID INT DEFAULT NULL,
    rental_ID INT DEFAULT NULL,
    order_ID INT DEFAULT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_date DATETIME NOT NULL,
    payment_method ENUM('Cash', 'Card') NOT NULL,
    status ENUM('Pending', 'Completed', 'Canceled') NOT NULL,
    PRIMARY KEY (payment_ID),
    CONSTRAINT fk_pay_user FOREIGN KEY (user_ID) REFERENCES Users(user_ID),
    CONSTRAINT fk_pay_rental FOREIGN KEY (rental_ID) REFERENCES Rentals(rental_ID),
    CONSTRAINT fk_pay_sub FOREIGN KEY (subscription_ID) REFERENCES Subscriptions(subscription_ID),
    CONSTRAINT fk_pay_order FOREIGN KEY (order_ID) REFERENCES Orders(order_ID),
    CONSTRAINT chk_payment_type CHECK (
        (subscription_ID IS NOT NULL) +
        (rental_ID IS NOT NULL) +
        (order_ID IS NOT NULL) = 1
    ),
    CONSTRAINT chk_payment_amount CHECK (amount >= 0)

);

SHOW TABLES;
