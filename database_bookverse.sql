USE bookverse;


/* USERS */

INSERT INTO Users (last_name, first_name, address, email, phone)
VALUES ('Smith', 'Emma', ' 76 Boston Ave, MA', 'emma@example.com', '6175550101'),
('Johnson', 'Liam', ' 99 Cambridge St, MA', 'liam@example.com', '6175550102'),
('Nguyen', 'Linh', ' 100 Malden Center, MA', 'linh@example.com', '6175550103'),
('Thompson', 'Tom', ' 23 Quincy St, MA', 'sophia@example.com', '6175550104'),
('Brown', 'Oliver', ' 12 Beah Somerville, MA', 'oliver@example.com', '6175550105'),
('Duyen', 'Huynh', '123 Orange St, CA', 'duyenhuynh@haha.com', '6171112233'), 
('Forest', 'Bear', '778 White Mountain, CA', 'mrbear112233@forest.com', '1191181176'),
('Miller', 'Ava', '45 Green St,MA', 'ava@example.com', '6175550106'),
('Davis', 'Noah', '88 Blue St, NY', 'noahhandsome@gamil.com', '2134335443'),
('Willson', 'Sophia', '99 Red St, FL', 'sophiadoctor@yahoo.com', '2343254359');

INSERT INTO Membership_plan (name, price, duration_weekly)
VALUES ('Basic', 4.99, 4),
('Member', 9.99, 4),
('VIP', 25.99, 4);

INSERT INTO Subscriptions (user_ID, plan_ID, start_date, end_date, active)
VALUES (1, 3, '2026-11-10', '2026-12-8', TRUE),
(2, 2, '2026-10-23', '2026-11-20', FALSE),
(2, 3, '2026-11-25', '2026-12-23', TRUE),
(3, 1, '2026-11-28', '2026-12-26', TRUE), 
(4, 1, '2026-11-1', '2026-11-29', TRUE), 
(5, 2, '2026-10-30', '2026-11-27', FALSE),
(6, 3, '2026-11-15', '2026-12-13', TRUE), 
(7, 1, '2026-11-10', '2026-12-8', TRUE);

INSERT INTO Authors (author_ID, last_name, first_name)
VALUES ('AU01', 'U.S. Military', ''),
('AU02', 'Mo Xiang', 'Tong Xiu'),
('AU03', 'Rou', 'Bao Bu Chi Rou'),
('AU04', 'Ohba', 'Tsugumi'),
('AU05', 'Obata', 'Takeshi'),
('AU06', 'Kishimoto', 'Masashi'),
('AU07', 'Chugong', ''),
('AU08', 'Saint-Exupery', 'Antoine'),
('AU09', 'Austen', 'Jane'),
('AU10', 'Hanna-Barbera', ''),
('AU11', 'Fitzgerald', 'F.Scott'),
('AU12', 'Oda', 'Eiichiro');

INSERT INTO Books (title, author_ID, category, genre, status, rental_price, rental_duration_days, file_format, file_url)
VALUES ('Military field manuals and guides', 'AU01', 'Non-fiction', 'Military & Defense', 'Complete', 0.99, 3, 'epub', 'urn:lcp:ATP 3-20.98 Scout Platoon [2019]:epub:0a60df0c-3a25-4552-9c95-a192cc1a0399'),
('Heaven Official''s Blessing', 'AU02', 'Light Novel', 'Xianxia', 'Complete', 2.99, 7, 'EPUB', 'https://example.com/books/tgcf.epub'),
('Remnants of Filth', 'AU03', 'Light Novel', 'Historical Fantasy', 'Complete', 4.99, 14, 'EPUB', 'https://example.com/books/yuwu.epub'),
('Death Note', 'AU04', 'Manga', 'Psychological Thriller', 'Complete', 2.99, 7, 'PDF', 'https://example.com/books/deathnote.pdf'),
('Doraemon', 'AU05', 'Manga', 'Comedy', 'On-Going', 2.99, 7, 'PDF', 'https://doraemon/manga.pdf'),
('Naruto', 'AU06', 'Manga', 'Action', 'Complete', 2.99, 7, 'PDF', 'https://example.com/books/naruto.pdf'),
('Solo Leveling', 'AU07', 'Manhwa', 'Action Fantasy', 'Complete', 3.99, 10, 'PDF', 'https://example.com/books/sololeveling.pdf'),
('The Little Prince', 'AU08', 'Fiction', 'Fantasy', 'Complete', 0.99, 3, 'EPUB', 'https://example.com/books/littleprince.epub'),
('Pride and Prejudice', 'AU09', 'Fiction', 'Romance', 'Complete', 4.99, 14, 'EPUB', 'https://example.com/books/pride.epub'),
('Tom and Jerry','AU10', 'Cartoon', 'Comdedy', 'Complete', 1.99, 5, 'PDF', 'https://example.com/books/tomandjerry.pdf'),
('The Great Gatsby', 'AU11', 'Fiction', 'Classic', 'Complete', 3.99, 10, 'EPUB', 'https://example.com/books/gatsby.epub'),
('One Piece', 'AU12', 'Manga', 'Adventure', 'On-Going', 2.99, 7, 'PDF', 'https://example.com/books.onepiece.pdf');



INSERT INTO Book_access (book_ID, plan_ID)
VALUES (1111, 1),
(1118, 1),
(1112, 1),
(1111, 2),
(1112, 2),
(1113, 2),
(1114, 2),
(1116, 2),
(1118, 2),
(1120, 2),
(1111, 3),
(1112, 3),
(1113, 3),
(1114, 3),
(1115, 3),
(1116, 3),
(1117, 3),
(1118, 3),
(1119, 3),
(1120, 3);


INSERT INTO My_library (user_ID, book_ID, progress)
VALUES(1, 1115, 65),
(1, 1112, 12),
(1, 1116, 56),
(2, 1111, 78),
(2, 1114, 43),
(3, 1111, 55),
(3, 1112, 89),
(3, 1113, 100),
(4, 1114, 34),
(4, 1119, 0),
(7, 1113, 37), 
(8, 1115, 49);

INSERT INTO My_Rentals (user_ID, book_ID, start_date, end_date)
VALUES (3, 1113, '2026-11-13', '2026-11-27' ),
(3, 1114, '2026-11-12', '2026-11-19' ),
(4, 1114, '2026-11-1', '2026-11-8'),
(4, 1115, '2026-10-30', '2026-11-6'),
(6, 1113, '2026-11-15', '2026-11-19'),
(6, 1119, '2026-11-20', '2026-12-4'),
(7, 1114, '2026-11-10', '2026-11-17'),
(7, 1119, '2026-11-25', '2026-12-9'),
(7, 1116, '2026-11-29', '2026-12-6'),
(8, 1115, '2026-11-10', '2026-11-17');

INSERT INTO Products (book_ID, name, type, edition, retail, sale, stock_quantity, status)
VALUES (1112, 'Heaven Official''s Blessing Vol. 1', 'Book', 'Standard', 19.00, 16.99, 25, 'Available'),
(1112, 'Heaven Official''s Blessing Vol. 8', 'Book', 'Special', 29.00, 25.99, 10, 'Available'),
(1112, 'Hua Cheng Acrylic Stand', 'Merchandise', 'Limited', 18.00, 15.99, 15, 'Available'),
(1113, 'Remnants of Filth Vol. 1', 'Book', 'Standard', 19.99, 17.99, 20, 'Available'),
(1113, 'Remnants of Filth Postcard Set', 'Merchandise', 'Limited', 12.99, 9.99, 30, 'Available'),
(1114, 'Death Note Vol. 1', 'Book', 'Standard', 12.99, 10.00, 35, 'Available'),
(1116, 'Naruto Vol. 1', 'Book', 'Standard', 11.99, 10.99, 40, 'Available'),
(1117, 'Solo Leveling Vol. 1', 'Book', 'Standard', 20.00, 18.99, 15, 'Available'),
(1118, 'The Little Prince', 'Book', 'Hardcover', 18.99, 15.00, 12, 'Available'),
(1119, 'Pride and Prejudice', 'Book', 'Collector''s', 25.00, 22.99, 0, 'Out of Stock'),
(NULL, 'BookVerse Bookmark', 'Merchandise', 'Standard', 4.99, 3.99, 100, 'Available'),
(NULL, 'BookVerse Tote Bag', 'Merchandise', 'Standard', 15.99, 12.99, 50, 'Available');

INSERT INTO Orders(user_ID, order_date, total_amount, status)
VALUES (1, '2026-09-10', 62.98, 'Completed' ),
(3, '2026-11-03', 25.99, 'Completed'),
(6, '2026-11-30', 37.99, 'Pending');

INSERT INTO Order_items (order_ID, product_ID, quantity, unit_price)
VALUES (2000, 1, 1, 16.99),
(2000, 2, 1, 25.99),
(2000, 6, 2, 10.00),
(2001, 3, 1, 15.99),
(2001, 6, 1, 10.00),
(2002, 9, 1, 15.00),
(2002, 12, 1, 12.99), 
(2002, 6, 1, 10.00);

INSERT INTO Payments (user_ID, subscription_ID, rental_ID, order_ID, amount, payment_date, payment_method, status)
VALUES (1, 1, NULL, NULL, 25.99, '2026-11-10', 'Card', 'Completed'),
(2, 2, NULL, NULL, 9.99, '2026-10-23', 'Card', 'Completed'),
(2, 3, NULL, NULL, 25.99, '2026-11-25', 'Card', 'Completed'),
(3, 4, NULL, NULL, 4.99, '2026-11-28', 'Card', 'Completed'),
(4, 5, NULL, NULL, 4.99, '2026-11-01', 'Card', 'Completed'),
(5, 6, NULL, NULL, 9.99, '2026-10-30', 'Card', 'Completed'),
(6, 7, NULL, NULL, 25.99, '2026-11-15', 'Card', 'Completed'),
(7, 8, NULL, NULL, 4.99, '2026-11-10', 'Card', 'Completed'),
(3, NULL, 1, NULL, 4.99, '2026-11-13', 'Card', 'Completed'),
(3, NULL, 2, NULL, 2.99, '2026-11-12', 'Card', 'Completed'),
(4, NULL, 3, NULL, 2.99, '2026-11-01', 'Card', 'Completed'),
(4, NULL, 4, NULL, 2.99, '2026-10-30', 'Card', 'Completed'),
(6, NULL, 5, NULL, 4.99, '2026-11-15', 'Card', 'Completed'),
(6, NULL, 6, NULL, 4.99, '2026-11-20', 'Card', 'Completed'),
(7, NULL, 7, NULL, 2.99, '2026-11-10', 'Card', 'Completed'),
(7, NULL, 8, NULL, 4.99, '2026-11-25', 'Card', 'Completed'),
(7, NULL, 9, NULL, 2.99, '2026-11-29', 'Card', 'Completed'),
(8, NULL, 10, NULL, 2.99, '2026-11-10', 'Card', 'Completed'),
(1, NULL, NULL, 2000, 62.98, '2026-09-10', 'Card', 'Completed'),
(3, NULL, NULL, 2001, 25.99, '2026-11-03', 'Card', 'Completed'),
(6, NULL, NULL, 2002, 37.99, '2026-11-30', 'Card', 'Pending');


SELECT u.last_name, u.first_name, s.plan_ID 
FROM Users u 
JOIN Subscriptions s ON u.user_ID = s.user_ID 
WHERE s.active = TRUE;

SELECT b.title, ba.plan_ID 
FROM Books b 
JOIN Book_access ba ON b.book_ID = ba.book_ID 
WHERE ba.plan_ID = 2;

SELECT * FROM Payments WHERE user_ID=3;