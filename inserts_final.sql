-- inserts_final.sql : όλα τα INSERT (Παραδοτέο 1 διορθωμένα + δεδομένα Παραδοτέου 2)
-- Τρέχει μετά το Dbtables.sql

INSERT INTO Region VALUES (1, 'Χαλάνδρι', 50000);
INSERT INTO Region VALUES (2, 'Γλυφάδα', 80000);
INSERT INTO Region VALUES (3, 'Κολωνάκι', 5000);
INSERT INTO Region VALUES (4, 'Περιστέρι', 95000);

INSERT INTO Category VALUES (1, 'ΚΑΦΕΔΕΣ', 'Ροφήματα από κόκκους καφέ');
INSERT INTO Category VALUES (2, 'ΧΥΜΟΙ', 'Ροφήματα από φρέσκα φρούτα');
INSERT INTO Category VALUES (3, 'ΣΦΟΛΙΑΤΟΕΙΔΗ', 'Χειροποίητες φρέσκιες σφολιάτες');
INSERT INTO Category VALUES (4, 'SANDWICH', 'Χειροποίητα sandwich με φρέσκα υλικά');

INSERT INTO Product VALUES (11, 'Freddo Espresso', 'Freddo Espresso με επιλογή ποσότητας ζάχαρης', 2.20, 200, 1);
INSERT INTO Product VALUES (21, 'Ανάμεικτος Χυμός', 'Ανάμεικτος φρέσκος χυμός με 9 φρούτα', 4, 30, 2);
INSERT INTO Product VALUES (31, 'Τυρόπιτα', 'Χειροποίητη Τυρόπιτα', 2.80, 50, 3);
INSERT INTO Product VALUES (41, 'Sandwich Τυρί Γαλοπούλα', 'Sandwich με τυρί γαλοπούλα και ψωμί ολικής άλεσης', 3.50, 15, 4);

INSERT INTO Customer  VALUES (10, 'Κωνσταντίνος', '28ης Οκτωβρίου', '10', 'Περιστέρι', '12131', '6908746529', '123456789', 4);
INSERT INTO Customer  VALUES (11, 'Άρης', '25ης Μαρτίου', '18', 'Χαλάνδρι', '15234', '6934254653', '987654321', 1);
INSERT INTO Customer  VALUES (12, 'Αγγελική', 'Ελ. Βενιζέλου', '24', 'Γλυφάδα', '16674', '6967676767', '135790123', 2);
INSERT INTO Customer  VALUES (13, 'Ευγενία', 'Κ. Καραμανλή', '54', 'Αθήνα', '10673', '6942531432', '246810123', 3);

INSERT INTO Frequent_Customer VALUES (10, 200.0, 50.0);
INSERT INTO Frequent_Customer VALUES (11, 155.0, 35.0);

INSERT INTO Payment VALUES ('2026-11-19', '18:36:00', 10.00, 11);
INSERT INTO Payment VALUES ('2026-11-18', '8:56:00', 5.00, 10);

INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (1, '094123456', 'Παπαδόπουλος Α.Ε.', 'Λεωφόρος Αλεξάνδρας', '45', 'Αθήνα', '11473', '2101234567', 1);
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (2, '998765432', 'Γεωργίου & Σια Ο.Ε.', 'Εγνατία', '120', 'Θεσσαλονίκη', '54635', '2310987654', 2);
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (3, '801234567', 'Αττική Διανομή Ε.Π.Ε.', 'Πατησίων', '210', 'Αθήνα', '11256', '2108765432', 1);
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (4, '123987456', 'Βορείου Ελλάδος Εμπορική Ι.Κ.Ε.', 'Τσιμισκή', '55', 'Θεσσαλονίκη', '54622', '2310456789', 2);

INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 1);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 2);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (21, 3);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (31, 4);


INSERT INTO Purchase VALUES (20, '2026-11-19', 1000, 11, 1);
INSERT INTO Purchase VALUES (21,'2026-10-05', 800, 11, 2);
INSERT INTO Purchase VALUES (22, '2026-08-28', 140, 21, 3);
INSERT INTO Purchase VALUES (23,'2026-02-14', 60, 31, 4);

INSERT INTO Orders VALUES (111, '2026-11-18', '2026-11-18', 12);
INSERT INTO Orders VALUES (112, '2026-10-28', '2026-10-28', 13);
INSERT INTO Orders VALUES (113,'2026-08-11', '2026-08-11', 10);
INSERT INTO Orders VALUES (114,'2026-04-04', '2026-04-04', 11);

INSERT INTO Order_Product VALUES (111, 21, 4);
INSERT INTO Order_Product VALUES (112, 31, 1);
INSERT INTO Order_Product VALUES (113, 41, 10);
INSERT INTO Order_Product VALUES (114, 11, 7);


INSERT INTO Payment VALUES ('2026-08-11', '12:36:54', 35.00, 10);
INSERT INTO Payment VALUES ('2026-04-04', '15:29:19', 15.40, 11);

-- =====================================================================
-- inserts_paradoteo2.sql
-- Επιπλέον δεδομένα για το Παραδοτέο 2 (ερωτήματα SQL).
-- Τρέχει ΜΕΤΑ τα Dbtables.sql και inserts.sql, στην ίδια βάση.
-- =====================================================================

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 1: Νέοι προμηθευτές (για να υπάρχουν τουλάχιστον 5 -> Q14)
-- Προμηθευτής 5 στην περιοχή 3 (Κολωνάκι), προμηθευτής 6 στην περιοχή 4 (Περιστέρι)
-- ---------------------------------------------------------------------
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (5, '777123456', 'Κυκλάδες Τρόφιμα Α.Ε.', 'Σκουφά', '12', 'Αθήνα', '10673', '2103334444', 3);
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (6, '666987123', 'Δυτική Αττική Εφόδια Ο.Ε.', 'Θηβών', '300', 'Περιστέρι', '12134', '2105556666', 4);

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 2: Ποιο προϊόν το προμηθεύονται ποιοι προμηθευτές (Q13, Q14)
--  Προϊόν 11 (Freddo): προμηθευτές 1,2,3,5,6  -> 5 προμηθευτές, διαφορετικές περιοχές
--  Προϊόν 21 (Χυμός):  προμηθευτές 1,3        -> όλοι στην περιοχή 1 (ίδια περιοχή)
--  Προϊόν 31 (Τυρόπιτα): προμηθευτές 2,4      -> όλοι στην περιοχή 2 (ίδια περιοχή)
--  Προϊόν 41 (Sandwich): προμηθευτές 4,5      -> περιοχές 2 και 3 (διαφορετικές)
-- (Οι συνδέσεις (11,1), (11,2), (21,3), (31,4) υπάρχουν ήδη στο inserts.sql)
-- ---------------------------------------------------------------------
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 3);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 5);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 6);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (21, 1);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (31, 2);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (41, 4);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (41, 5);

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 3: Δύο ακόμα πελάτες (περισσότεροι πελάτες ανά μήνα -> Q8, Q10)
-- ---------------------------------------------------------------------
INSERT INTO Customer VALUES (14, 'Δημήτρης', 'Ανδρέα Παπανδρέου', '7', 'Χαλάνδρι', '15232', '6945123987', '112233445', 1);
INSERT INTO Customer VALUES (15, 'Σοφία', 'Εθνικής Αντιστάσεως', '33', 'Περιστέρι', '12133', '6977889900', '556677889', 4);

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 4: Πληρωμές συχνών πελατών (10 και 11) το 2022 (Q2, Q5)
-- Στήλες: Payment_date, Payment_hour, Payment_amount, Customer_id
-- ---------------------------------------------------------------------
INSERT INTO Payment VALUES ('2022-01-05', '10:30:00', 30.00, 10);
INSERT INTO Payment VALUES ('2022-01-18', '17:15:00', 20.00, 11);
INSERT INTO Payment VALUES ('2022-02-05', '10:30:00', 35.00, 10);
INSERT INTO Payment VALUES ('2022-02-18', '17:15:00', 15.00, 11);
INSERT INTO Payment VALUES ('2022-03-05', '10:30:00', 20.00, 10);
INSERT INTO Payment VALUES ('2022-03-18', '17:15:00', 35.00, 11);
INSERT INTO Payment VALUES ('2022-04-05', '10:30:00', 20.00, 10);
INSERT INTO Payment VALUES ('2022-04-18', '17:15:00', 25.00, 11);
INSERT INTO Payment VALUES ('2022-05-10', '11:00:00', 15.00, 10);   -- Μάιος: ΕΚΤΟΣ 12/5-22/5
INSERT INTO Payment VALUES ('2022-05-12', '10:15:00', 40.00, 10);   -- Μάιος: ΜΕΣΑ στο 12/5-22/5
INSERT INTO Payment VALUES ('2022-05-15', '12:30:00', 25.00, 11);   -- Μάιος: ΜΕΣΑ στο 12/5-22/5
INSERT INTO Payment VALUES ('2022-05-20', '17:45:00', 30.00, 10);   -- Μάιος: ΜΕΣΑ στο 12/5-22/5
INSERT INTO Payment VALUES ('2022-05-22', '09:00:00', 20.00, 11);   -- Μάιος: ΜΕΣΑ στο 12/5-22/5
INSERT INTO Payment VALUES ('2022-05-25', '13:20:00', 35.00, 11);   -- Μάιος: ΕΚΤΟΣ 12/5-22/5
INSERT INTO Payment VALUES ('2022-06-05', '10:30:00', 40.00, 10);
INSERT INTO Payment VALUES ('2022-06-18', '17:15:00', 15.00, 11);
INSERT INTO Payment VALUES ('2022-07-05', '10:30:00', 40.00, 10);
INSERT INTO Payment VALUES ('2022-07-18', '17:15:00', 20.00, 11);
INSERT INTO Payment VALUES ('2022-08-05', '10:30:00', 20.00, 10);
INSERT INTO Payment VALUES ('2022-08-18', '17:15:00', 15.00, 11);
INSERT INTO Payment VALUES ('2022-09-05', '10:30:00', 35.00, 10);
INSERT INTO Payment VALUES ('2022-09-18', '17:15:00', 30.00, 11);
INSERT INTO Payment VALUES ('2022-10-05', '10:30:00', 20.00, 10);
INSERT INTO Payment VALUES ('2022-10-18', '17:15:00', 20.00, 11);
INSERT INTO Payment VALUES ('2022-11-05', '10:30:00', 20.00, 10);
INSERT INTO Payment VALUES ('2022-11-18', '17:15:00', 35.00, 11);
INSERT INTO Payment VALUES ('2022-12-05', '10:30:00', 35.00, 10);
INSERT INTO Payment VALUES ('2022-12-18', '17:15:00', 15.00, 11);

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 5: Παραγγελίες 2021 (2 τον μήνα) για σύγκριση με το 2022 (Q11)
-- Orders: Orders_id, Orders_date, Orders_shipmentdate, Customer_id
-- Order_Product: Orders_id, Product_id, Order_Product_Quantity
-- ---------------------------------------------------------------------
-- 01/2021
INSERT INTO Orders VALUES (1001, '2021-01-09', '2021-01-12', 14);
INSERT INTO Orders VALUES (1002, '2021-01-22', '2021-01-25', 10);
INSERT INTO Order_Product VALUES (1001, 11, 16);
INSERT INTO Order_Product VALUES (1001, 31, 38);
INSERT INTO Order_Product VALUES (1001, 21, 15);
INSERT INTO Order_Product VALUES (1002, 31, 63);
-- 02/2021
INSERT INTO Orders VALUES (1003, '2021-02-05', '2021-02-07', 11);
INSERT INTO Orders VALUES (1004, '2021-02-20', '2021-02-23', 14);
INSERT INTO Order_Product VALUES (1003, 21, 57);
INSERT INTO Order_Product VALUES (1003, 11, 22);
INSERT INTO Order_Product VALUES (1003, 31, 80);
INSERT INTO Order_Product VALUES (1004, 11, 36);
-- 03/2021
INSERT INTO Orders VALUES (1005, '2021-03-15', '2021-03-17', 13);
INSERT INTO Orders VALUES (1006, '2021-03-26', '2021-03-27', 14);
INSERT INTO Order_Product VALUES (1005, 41, 48);
INSERT INTO Order_Product VALUES (1005, 21, 41);
INSERT INTO Order_Product VALUES (1006, 21, 77);
INSERT INTO Order_Product VALUES (1006, 11, 73);
INSERT INTO Order_Product VALUES (1006, 41, 53);
-- 04/2021
INSERT INTO Orders VALUES (1007, '2021-04-11', '2021-04-12', 15);
INSERT INTO Orders VALUES (1008, '2021-04-21', '2021-04-23', 13);
INSERT INTO Order_Product VALUES (1007, 41, 31);
INSERT INTO Order_Product VALUES (1008, 41, 63);
-- 05/2021
INSERT INTO Orders VALUES (1009, '2021-05-19', '2021-05-22', 10);
INSERT INTO Orders VALUES (1010, '2021-05-26', '2021-05-29', 15);
INSERT INTO Order_Product VALUES (1009, 31, 54);
INSERT INTO Order_Product VALUES (1009, 41, 73);
INSERT INTO Order_Product VALUES (1010, 11, 44);
INSERT INTO Order_Product VALUES (1010, 41, 70);
-- 06/2021
INSERT INTO Orders VALUES (1011, '2021-06-03', '2021-06-06', 15);
INSERT INTO Orders VALUES (1012, '2021-06-25', '2021-06-26', 10);
INSERT INTO Order_Product VALUES (1011, 41, 59);
INSERT INTO Order_Product VALUES (1011, 21, 54);
INSERT INTO Order_Product VALUES (1012, 31, 24);
INSERT INTO Order_Product VALUES (1012, 11, 73);
-- 07/2021
INSERT INTO Orders VALUES (1013, '2021-07-11', '2021-07-12', 10);
INSERT INTO Orders VALUES (1014, '2021-07-26', '2021-07-28', 11);
INSERT INTO Order_Product VALUES (1013, 21, 73);
INSERT INTO Order_Product VALUES (1013, 41, 20);
INSERT INTO Order_Product VALUES (1013, 31, 31);
INSERT INTO Order_Product VALUES (1014, 31, 65);
INSERT INTO Order_Product VALUES (1014, 11, 80);
-- 08/2021
INSERT INTO Orders VALUES (1015, '2021-08-13', '2021-08-15', 12);
INSERT INTO Orders VALUES (1016, '2021-08-23', '2021-08-24', 13);
INSERT INTO Order_Product VALUES (1015, 21, 20);
INSERT INTO Order_Product VALUES (1016, 21, 39);
-- 09/2021
INSERT INTO Orders VALUES (1017, '2021-09-07', '2021-09-09', 10);
INSERT INTO Orders VALUES (1018, '2021-09-20', '2021-09-22', 13);
INSERT INTO Order_Product VALUES (1017, 11, 63);
INSERT INTO Order_Product VALUES (1017, 41, 78);
INSERT INTO Order_Product VALUES (1018, 31, 68);
INSERT INTO Order_Product VALUES (1018, 11, 60);
INSERT INTO Order_Product VALUES (1018, 41, 60);
-- 10/2021
INSERT INTO Orders VALUES (1019, '2021-10-05', '2021-10-08', 13);
INSERT INTO Orders VALUES (1020, '2021-10-17', '2021-10-19', 15);
INSERT INTO Order_Product VALUES (1019, 11, 18);
INSERT INTO Order_Product VALUES (1019, 41, 36);
INSERT INTO Order_Product VALUES (1020, 11, 53);
-- 11/2021
INSERT INTO Orders VALUES (1021, '2021-11-02', '2021-11-05', 14);
INSERT INTO Orders VALUES (1022, '2021-11-05', '2021-11-08', 10);
INSERT INTO Order_Product VALUES (1021, 11, 56);
INSERT INTO Order_Product VALUES (1022, 11, 36);
-- 12/2021
INSERT INTO Orders VALUES (1023, '2021-12-06', '2021-12-08', 14);
INSERT INTO Orders VALUES (1024, '2021-12-22', '2021-12-24', 13);
INSERT INTO Order_Product VALUES (1023, 31, 25);
INSERT INTO Order_Product VALUES (1023, 21, 24);
INSERT INTO Order_Product VALUES (1024, 41, 49);
INSERT INTO Order_Product VALUES (1024, 21, 20);

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 6: Παραγγελίες 2022 (3 τον μήνα, από διαφορετικούς πελάτες)
-- Για τα Q3, Q7, Q8, Q9, Q10, Q11, Q12
-- ---------------------------------------------------------------------
-- 01/2022
INSERT INTO Orders VALUES (2001, '2022-01-10', '2022-01-13', 11);
INSERT INTO Orders VALUES (2002, '2022-01-17', '2022-01-20', 10);
INSERT INTO Orders VALUES (2003, '2022-01-25', '2022-01-28', 12);
INSERT INTO Order_Product VALUES (2001, 11, 36);
INSERT INTO Order_Product VALUES (2002, 21, 79);
INSERT INTO Order_Product VALUES (2002, 31, 13);
INSERT INTO Order_Product VALUES (2003, 11, 43);
INSERT INTO Order_Product VALUES (2003, 31, 76);
-- 02/2022
INSERT INTO Orders VALUES (2004, '2022-02-09', '2022-02-12', 12);
INSERT INTO Orders VALUES (2005, '2022-02-19', '2022-02-21', 11);
INSERT INTO Orders VALUES (2006, '2022-02-26', '2022-02-28', 15);
INSERT INTO Order_Product VALUES (2004, 31, 88);
INSERT INTO Order_Product VALUES (2004, 41, 34);
INSERT INTO Order_Product VALUES (2004, 11, 40);
INSERT INTO Order_Product VALUES (2005, 21, 55);
INSERT INTO Order_Product VALUES (2005, 11, 13);
INSERT INTO Order_Product VALUES (2005, 41, 13);
INSERT INTO Order_Product VALUES (2006, 31, 98);
INSERT INTO Order_Product VALUES (2006, 11, 87);
-- 03/2022
INSERT INTO Orders VALUES (2007, '2022-03-04', '2022-03-05', 12);
INSERT INTO Orders VALUES (2008, '2022-03-09', '2022-03-11', 13);
INSERT INTO Orders VALUES (2009, '2022-03-13', '2022-03-16', 15);
INSERT INTO Order_Product VALUES (2007, 41, 35);
INSERT INTO Order_Product VALUES (2008, 41, 89);
INSERT INTO Order_Product VALUES (2009, 41, 93);
-- 04/2022
INSERT INTO Orders VALUES (2010, '2022-04-14', '2022-04-15', 12);
INSERT INTO Orders VALUES (2011, '2022-04-24', '2022-04-25', 10);
INSERT INTO Orders VALUES (2012, '2022-04-26', '2022-04-27', 14);
INSERT INTO Order_Product VALUES (2010, 21, 91);
INSERT INTO Order_Product VALUES (2010, 41, 52);
INSERT INTO Order_Product VALUES (2011, 41, 20);
INSERT INTO Order_Product VALUES (2011, 21, 30);
INSERT INTO Order_Product VALUES (2011, 31, 31);
INSERT INTO Order_Product VALUES (2012, 21, 85);
-- 05/2022
INSERT INTO Orders VALUES (2013, '2022-05-06', '2022-05-09', 13);
INSERT INTO Orders VALUES (2014, '2022-05-13', '2022-05-16', 11);
INSERT INTO Orders VALUES (2015, '2022-05-23', '2022-05-24', 15);
INSERT INTO Order_Product VALUES (2013, 21, 93);
INSERT INTO Order_Product VALUES (2013, 11, 23);
INSERT INTO Order_Product VALUES (2013, 31, 77);
INSERT INTO Order_Product VALUES (2014, 41, 34);
INSERT INTO Order_Product VALUES (2015, 31, 37);
-- 06/2022
INSERT INTO Orders VALUES (2016, '2022-06-12', '2022-06-14', 12);
INSERT INTO Orders VALUES (2017, '2022-06-20', '2022-06-23', 14);
INSERT INTO Orders VALUES (2018, '2022-06-26', '2022-06-29', 11);
INSERT INTO Order_Product VALUES (2016, 41, 55);
INSERT INTO Order_Product VALUES (2016, 11, 68);
INSERT INTO Order_Product VALUES (2016, 31, 94);
INSERT INTO Order_Product VALUES (2017, 41, 78);
INSERT INTO Order_Product VALUES (2017, 31, 29);
INSERT INTO Order_Product VALUES (2017, 11, 77);
INSERT INTO Order_Product VALUES (2018, 41, 33);
-- 07/2022
INSERT INTO Orders VALUES (2019, '2022-07-06', '2022-07-09', 14);
INSERT INTO Orders VALUES (2020, '2022-07-07', '2022-07-10', 10);
INSERT INTO Orders VALUES (2021, '2022-07-17', '2022-07-18', 11);
INSERT INTO Order_Product VALUES (2019, 11, 51);
INSERT INTO Order_Product VALUES (2019, 31, 97);
INSERT INTO Order_Product VALUES (2019, 41, 76);
INSERT INTO Order_Product VALUES (2020, 41, 41);
INSERT INTO Order_Product VALUES (2020, 11, 34);
INSERT INTO Order_Product VALUES (2020, 31, 45);
INSERT INTO Order_Product VALUES (2021, 41, 81);
-- 08/2022
INSERT INTO Orders VALUES (2022, '2022-08-12', '2022-08-15', 10);
INSERT INTO Orders VALUES (2023, '2022-08-18', '2022-08-20', 15);
INSERT INTO Orders VALUES (2024, '2022-08-21', '2022-08-22', 13);
INSERT INTO Order_Product VALUES (2022, 21, 67);
INSERT INTO Order_Product VALUES (2022, 31, 75);
INSERT INTO Order_Product VALUES (2022, 41, 78);
INSERT INTO Order_Product VALUES (2023, 21, 81);
INSERT INTO Order_Product VALUES (2023, 31, 35);
INSERT INTO Order_Product VALUES (2023, 41, 67);
INSERT INTO Order_Product VALUES (2024, 11, 66);
INSERT INTO Order_Product VALUES (2024, 21, 50);
-- 09/2022
INSERT INTO Orders VALUES (2025, '2022-09-04', '2022-09-06', 10);
INSERT INTO Orders VALUES (2026, '2022-09-08', '2022-09-11', 11);
INSERT INTO Orders VALUES (2027, '2022-09-23', '2022-09-24', 13);
INSERT INTO Order_Product VALUES (2025, 21, 92);
INSERT INTO Order_Product VALUES (2026, 21, 27);
INSERT INTO Order_Product VALUES (2026, 41, 69);
INSERT INTO Order_Product VALUES (2027, 11, 30);
INSERT INTO Order_Product VALUES (2027, 21, 95);
INSERT INTO Order_Product VALUES (2027, 31, 38);
-- 10/2022
INSERT INTO Orders VALUES (2028, '2022-10-08', '2022-10-10', 11);
INSERT INTO Orders VALUES (2029, '2022-10-12', '2022-10-14', 13);
INSERT INTO Orders VALUES (2030, '2022-10-15', '2022-10-18', 14);
INSERT INTO Order_Product VALUES (2028, 11, 56);
INSERT INTO Order_Product VALUES (2028, 31, 12);
INSERT INTO Order_Product VALUES (2029, 41, 59);
INSERT INTO Order_Product VALUES (2029, 21, 52);
INSERT INTO Order_Product VALUES (2029, 11, 76);
INSERT INTO Order_Product VALUES (2030, 11, 39);
INSERT INTO Order_Product VALUES (2030, 41, 23);
-- 11/2022
INSERT INTO Orders VALUES (2031, '2022-11-03', '2022-11-05', 10);
INSERT INTO Orders VALUES (2032, '2022-11-07', '2022-11-09', 12);
INSERT INTO Orders VALUES (2033, '2022-11-26', '2022-11-28', 14);
INSERT INTO Order_Product VALUES (2031, 41, 96);
INSERT INTO Order_Product VALUES (2032, 21, 75);
INSERT INTO Order_Product VALUES (2032, 31, 83);
INSERT INTO Order_Product VALUES (2033, 31, 17);
INSERT INTO Order_Product VALUES (2033, 11, 98);
INSERT INTO Order_Product VALUES (2033, 21, 33);
-- 12/2022
INSERT INTO Orders VALUES (2034, '2022-12-02', '2022-12-04', 13);
INSERT INTO Orders VALUES (2035, '2022-12-04', '2022-12-06', 10);
INSERT INTO Orders VALUES (2036, '2022-12-22', '2022-12-24', 12);
INSERT INTO Order_Product VALUES (2034, 21, 18);
INSERT INTO Order_Product VALUES (2035, 41, 11);
INSERT INTO Order_Product VALUES (2036, 41, 15);
INSERT INTO Order_Product VALUES (2036, 21, 77);
INSERT INTO Order_Product VALUES (2036, 11, 100);

-- ---------------------------------------------------------------------
-- ΕΝΟΤΗΤΑ 7: Παραγγελίες Ιανουαρίου 2023 (Q6: σύνολο αγορών πάνω από 2500€)
-- Αξία = ποσότητα x τιμή. Τιμές: 11=2.20, 21=4.00, 31=2.80, 41=3.50
--  Πελάτης 12: 800x2.20 + 300x4.00              = 2960€  -> ΠΑΝΩ από 2500
--  Πελάτης 13: (500x2.20 + 200x2.80) + 300x3.50 = 2710€  -> ΠΑΝΩ (από 2 παραγγελίες)
--  Πελάτης 10: 400x2.80 + 200x4.00              = 1920€  -> ΚΑΤΩ
--  Πελάτης 14: 600x3.50 + 100x2.20              = 2320€  -> ΚΑΤΩ
-- ---------------------------------------------------------------------
INSERT INTO Orders VALUES (3001, '2023-01-09', '2023-01-10', 12);
INSERT INTO Orders VALUES (3002, '2023-01-12', '2023-01-13', 13);
INSERT INTO Orders VALUES (3003, '2023-01-25', '2023-01-26', 13);
INSERT INTO Orders VALUES (3004, '2023-01-16', '2023-01-18', 10);
INSERT INTO Orders VALUES (3005, '2023-01-20', '2023-01-21', 14);
INSERT INTO Order_Product VALUES (3001, 11, 800);
INSERT INTO Order_Product VALUES (3001, 21, 300);
INSERT INTO Order_Product VALUES (3002, 11, 500);
INSERT INTO Order_Product VALUES (3002, 31, 200);
INSERT INTO Order_Product VALUES (3003, 41, 300);
INSERT INTO Order_Product VALUES (3004, 31, 400);
INSERT INTO Order_Product VALUES (3004, 21, 200);
INSERT INTO Order_Product VALUES (3005, 41, 600);
INSERT INTO Order_Product VALUES (3005, 11, 100);
