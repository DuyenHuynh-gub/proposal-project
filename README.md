# BookVerse – Digital Library and Online Bookstore

## 1. Project Overview

BookVerse is a MySQL database project that combines a digital library and an online bookstore. The idea for this project comes from my passion for reading, particularly comics, and my desire to create a platform where readers can enjoy digital books and purchase related products without switching between different websites.

BookVerse offers two ways to access digital books: membership subscriptions and individual book rentals. Customers can also purchase physical books, special editions, and related merchandise. The project focuses on database design, data integrity, and the automation of business operations rather than website development.

## 2. Project Objectives

- Organize customer, book, membership, rental, order, and payment information in a relational database.
- Provide flexible ways for customers to access digital books.
- Reduce manual data entry through stored procedures and automated calculations.
- Manage book access based on payment completion and expiration dates.
- Maintain data integrity through primary keys, foreign keys, and constraints.

## 3. Key Features

### Membership Subscriptions

Customers can choose from three membership plans: Basic, Member, and VIP. Each plan provides access to a specific collection of books. Subscription expiration dates are calculated automatically based on the duration of the selected plan. A subscription becomes active after its payment is completed.

### Book Rentals

Customers can rent individual books without an active membership. Members can also rent books that are not included in their plans. Rental prices and durations are stored in the Books table, and rental expiration dates are calculated automatically. Reading access is granted after payment completion and remains available until the rental expires.

### Personal Library

Customers can maintain a personal library and save their reading progress. Expiration of a subscription or rental restricts reading access rather than requiring the removal of saved progress.

### Online Bookstore

Customers can purchase physical books, special editions, and related merchandise. The database stores product information, orders, order details, and associated payments.

### Payment Management

BookVerse manages payments for subscriptions, rentals, and product orders. The appropriate payment amount is retrieved from existing database records instead of being entered manually. New payments are initially marked as Pending. A scheduled event simulates payment completion, and triggers activate the corresponding subscriptions or rentals.

## 4. Database Design

The database is organized into several related groups of tables:

| Area | Main tables | Purpose |
| --- | --- | --- |
| Customers | `Users` | Stores customer information. |
| Membership | `Membership_plan`, `Subscriptions` | Stores membership options and customer subscriptions. |
| Book catalog and access | `Books`, `Book_access` | Stores book information and defines which books are included in each membership plan. |
| Reading activity | `My_library`, `My_Rentals` | Stores reading progress and individual book rentals. |
| Online bookstore | `Products`, `Orders` and order details | Manages physical products and customer purchases. |
| Payments | `Payments` | Stores transactions associated with subscriptions, rentals, or orders. |

Primary keys uniquely identify records, while foreign keys establish relationships between tables. For example, a customer can have multiple subscriptions, rentals, and payments. The `Book_access` table connects books with membership plans, allowing a book to be included in multiple plans and a plan to include multiple books.

## 5. Business Rules

1. Customers must have a user record before creating subscriptions, rentals, or orders.
2. Each membership subscription is associated with a customer and a membership plan.
3. A subscription is initially inactive and is activated after payment completion, provided it has not expired.
4. A rental does not provide reading access until its payment is completed. In the current two-status design, `Expired` is also used as the initial non-active rental status.
5. Each payment is intended to be associated with one transaction type: subscription, rental, or order.
6. Payment amounts are retrieved from the corresponding membership plan, book, or order.
7. A customer can access a digital book through either a valid subscription that includes the book or a valid active rental for that book.
8. When a subscription or rental expires, access through that record is restricted immediately by the access-checking function. Access may still be available through another valid subscription or rental.
9. Reading progress is retained when access expires.

## 6. Database Objects

### Stored Procedures

Stored procedures simplify data entry and automate calculations.

| Procedure | Description |
| --- | --- |
| `p_add_user` | Inserts a new customer record. |
| `p_add_subscriptions` | Creates a subscription, calculates its expiration date using the selected plan's duration, and initially sets `active` to FALSE. |
| `p_rent_book` | Creates a rental and calculates its due date using the book's rental duration. |
| `p_add_payments` | Retrieves the corresponding price or order total and creates a payment with Pending status. |

### Function

The `f_check_access` function determines whether a customer has permission to read a specific book. It checks both subscription-based access and rental-based access, including the activation status and valid date range.

The function returns `1` (TRUE) if at least one valid access method exists, or `0` (FALSE) otherwise.

```sql
SELECT f_check_access(8, 1116);
```

### Triggers

| Trigger | Description |
| --- | --- |
| `trg_activate_subscription` | Activates the corresponding subscription when its payment changes from Pending to Completed, subject to its expiration date. |
| `trg_update_rental` | Activates the corresponding rental when its payment changes from Pending to Completed. |

These triggers respond to updates in the Payments table and reduce the need to manually activate subscriptions and rentals.

### Events

| Event | Description |
| --- | --- |
| `e_update_payment` | Runs every minute and simulates payment processing by marking pending payments older than one minute as Completed. |
| `e_update_status` | Runs daily to update expired rental statuses and, in the combined expiration design, deactivate expired subscriptions. |

Payment processing is a simulation for this academic project and is not connected to a real payment service. The access function checks expiration dates directly, so reading access does not depend on waiting for the daily event.

### Views

Views provide a convenient way to retrieve related information from multiple tables. A rental-details view, for example, can combine customer names, book titles, rental dates, and rental statuses into a single result instead of displaying only foreign key IDs.

## 7. Database Workflow

The subscription and rental processes follow a similar workflow:

1. A customer selects a membership plan or a book to rent.
2. A stored procedure creates the subscription or rental and calculates its expiration date.
3. The payment procedure retrieves the appropriate amount and creates a pending payment.
4. The payment event simulates successful payment processing.
5. A trigger activates the corresponding subscription or rental.
6. The access function determines whether the customer can read the requested book.
7. The expiration event updates stored statuses when the access period ends.

## 8. Project Files and Execution

| File | Description |
| --- | --- |
| `entities.sql` | Creates the database schema, tables, keys, and constraints. |
| `database_bookverse.sql` | Inserts sample data and includes SELECT queries. |
| `objects.sql` | Creates database objects and contains execution and testing statements. |
| `README.md` | Provides the full project description. |

To recreate the project, execute the schema file first, followed by the sample data file and the database objects file. The execution statements should use IDs that exist in the newly created database.

The MySQL Event Scheduler must be enabled for scheduled events to run automatically. Its status can be checked with:

```sql
SHOW VARIABLES LIKE 'event_scheduler';
SHOW EVENTS;
```

Example verification queries:

```sql
SELECT * FROM Users;
SELECT * FROM Subscriptions;
SELECT * FROM My_Rentals;
SELECT * FROM Payments;
SELECT f_check_access(8, 1116);
```

When testing simulated payments, allow approximately one to two minutes for the scheduled event to process new payments before checking activation and book access again. Existing sample records may require initial status synchronization because triggers do not retroactively process earlier payment updates.

## 9. Conclusion

BookVerse demonstrates how a relational database can support both digital reading and online book sales. By combining database relationships with stored procedures, functions, triggers, views, and scheduled events, the project reduces manual operations and provides a structured approach to managing payments, subscriptions, rentals, and book access.

The project also demonstrates the importance of data integrity, consistent business rules, and testing database operations using sample data.
