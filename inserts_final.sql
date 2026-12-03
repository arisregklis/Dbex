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
-- Επιπλέον δεδομένα για το Παραδοτέο 2 (το ελάχιστο που χρειάζεται)
-- =====================================================================

-- Νέοι προμηθευτές (για να υπάρχει προϊόν με 5 προμηθευτές -> Q14)
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (5, '777123456', 'Κυκλάδες Τρόφιμα Α.Ε.', 'Σκουφά', '12', 'Αθήνα', '10673', '2103334444', 3);
INSERT INTO Supplier (Supplier_id, Supplier_Afm, Supplier_name, Supplier_street, Supplier_number, Supplier_city, Supplier_zip, Supplier_phone, Region_id) VALUES (6, '666987123', 'Δυτική Αττική Εφόδια Ο.Ε.', 'Θηβών', '300', 'Περιστέρι', '12134', '2105556666', 4);

-- Προϊόν-Προμηθευτής (Q13, Q14)
-- 11: προμηθευτές 1,2,3,5,6 (5 προμηθευτές) | 21: 1,3 (ίδια περιοχή) | 31: 2,4 (ίδια περιοχή) | 41: 4,5 (διαφορετικές)
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 3);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 5);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (11, 6);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (21, 1);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (31, 2);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (41, 4);
INSERT INTO Product_Supplier (Product_id, Supplier_id) VALUES (41, 5);

-- Πληρωμές 2022 (Q2: Μάιος, Q5: διάφοροι μήνες)
INSERT INTO Payment VALUES ('2022-02-05', '10:30:00', 25.00, 10);
INSERT INTO Payment VALUES ('2022-02-18', '17:15:00', 20.00, 11);
INSERT INTO Payment VALUES ('2022-05-10', '11:00:00', 15.00, 10);   -- εκτός 12/5-22/5
INSERT INTO Payment VALUES ('2022-05-12', '10:15:00', 40.00, 10);   -- μέσα
INSERT INTO Payment VALUES ('2022-05-15', '12:30:00', 25.00, 11);   -- μέσα
INSERT INTO Payment VALUES ('2022-05-20', '17:45:00', 30.00, 10);   -- μέσα
INSERT INTO Payment VALUES ('2022-05-22', '09:00:00', 20.00, 11);   -- μέσα
INSERT INTO Payment VALUES ('2022-05-25', '13:20:00', 35.00, 11);   -- εκτός 12/5-22/5
INSERT INTO Payment VALUES ('2022-07-05', '10:30:00', 40.00, 10);
INSERT INTO Payment VALUES ('2022-07-18', '17:15:00', 30.00, 11);
INSERT INTO Payment VALUES ('2022-10-05', '10:30:00', 35.00, 10);
INSERT INTO Payment VALUES ('2022-10-18', '17:15:00', 15.00, 11);

-- Παραγγελίες 2021 (Μάρτιος, Ιούνιος, Σεπτέμβριος, Δεκέμβριος -> Q11)
INSERT INTO Orders VALUES (1101, '2021-03-10', '2021-03-11', 10);
INSERT INTO Orders VALUES (1102, '2021-06-14', '2021-06-15', 11);
INSERT INTO Orders VALUES (1103, '2021-09-08', '2021-09-09', 12);
INSERT INTO Orders VALUES (1104, '2021-12-03', '2021-12-04', 13);
INSERT INTO Order_Product VALUES (1101, 11, 40);
INSERT INTO Order_Product VALUES (1101, 31, 20);
INSERT INTO Order_Product VALUES (1102, 21, 30);
INSERT INTO Order_Product VALUES (1103, 41, 25);
INSERT INTO Order_Product VALUES (1103, 11, 30);
INSERT INTO Order_Product VALUES (1104, 31, 50);

-- Παραγγελίες 2022 (ίδιοι μήνες, 2 πελάτες τον μήνα -> Q3, Q7-Q12)
INSERT INTO Orders VALUES (2201, '2022-03-07', '2022-03-08', 10);
INSERT INTO Orders VALUES (2202, '2022-03-21', '2022-03-22', 12);
INSERT INTO Orders VALUES (2203, '2022-06-09', '2022-06-10', 11);
INSERT INTO Orders VALUES (2204, '2022-06-23', '2022-06-24', 13);
INSERT INTO Orders VALUES (2205, '2022-09-05', '2022-09-06', 12);
INSERT INTO Orders VALUES (2206, '2022-09-19', '2022-09-20', 10);
INSERT INTO Orders VALUES (2207, '2022-12-02', '2022-12-03', 13);
INSERT INTO Orders VALUES (2208, '2022-12-15', '2022-12-16', 11);
INSERT INTO Order_Product VALUES (2201, 11, 60);
INSERT INTO Order_Product VALUES (2201, 21, 20);
INSERT INTO Order_Product VALUES (2202, 31, 30);
INSERT INTO Order_Product VALUES (2203, 41, 40);
INSERT INTO Order_Product VALUES (2203, 31, 15);
INSERT INTO Order_Product VALUES (2204, 11, 25);
INSERT INTO Order_Product VALUES (2205, 21, 35);
INSERT INTO Order_Product VALUES (2205, 41, 20);
INSERT INTO Order_Product VALUES (2206, 31, 40);
INSERT INTO Order_Product VALUES (2207, 11, 70);
INSERT INTO Order_Product VALUES (2207, 41, 30);
INSERT INTO Order_Product VALUES (2208, 21, 25);

-- Παραγγελίες Ιανουαρίου 2023 (Q6)
-- Πελάτης 12: 800x2.20 + 300x4.00 = 2960€ -> ΠΑΝΩ από 2500 | Πελάτης 10: 400x2.80 + 200x4.00 = 1920€ -> ΚΑΤΩ
INSERT INTO Orders VALUES (2301, '2023-01-09', '2023-01-10', 12);
INSERT INTO Orders VALUES (2302, '2023-01-16', '2023-01-17', 10);
INSERT INTO Order_Product VALUES (2301, 11, 800);
INSERT INTO Order_Product VALUES (2301, 21, 300);
INSERT INTO Order_Product VALUES (2302, 31, 400);
INSERT INTO Order_Product VALUES (2302, 21, 200);
