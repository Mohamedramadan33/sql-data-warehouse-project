/* Synthetic demo data only - generated for this portfolio project.
   Loads the bronze staging tables so the pipeline runs end to end without external files.
   The same rows are provided as CSV files in datasets/.
   Intentional dirty rows: 1 duplicate customer version, 1 duplicate order line,
   1 orphan customer, 1 orphan product, 1 negative quantity, 1 missing and 1 wrong sales amount.
   Silver is expected to reject/repair them (see tests/quality_checks.sql). */
USE DataWarehouse;
GO

TRUNCATE TABLE bronze.stg_crm_customers;
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('1','Ahmed','Hassan','f','S','Egypt','1986-02-15','2023-01-01');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('2','Sara','Ibrahim','M','Single','EG','1987-03-15','2023-01-02');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('3','Omar','Mahmoud','F','M','egypt','1988-04-15','2023-01-03');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('4','Layla','Ali','F','S','Saudi Arabia','1989-05-15','2023-01-04');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('5','Youssef','Samir','f','S','KSA','1990-06-15','2023-01-05');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('6','Nour','Farouk','m','Married','UAE','1991-07-15','2023-01-06');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('7','Karim','Nasser','M','S','United Arab Emirates','1992-08-15','2023-01-07');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('8','Mona','Aziz','M','M','Egypt','1993-09-15','2023-01-08');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('9','Tarek','Khalil','F','S','Egypt','1994-01-15','2023-01-09');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('10','Hana','Mansour','m','M','Saudi Arabia','1995-02-15','2023-01-10');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('11','Ali','Rady','f','Married','UAE','1996-03-15','2023-01-11');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('12','Dina','Salem','F','Married','Egypt','1997-04-15','2023-01-12');
INSERT INTO bronze.stg_crm_customers (customer_id,first_name,last_name,gender,marital_status,country,birthdate,create_date) VALUES ('3','Omar','Mahmoud','M','S','Egypt','1988-04-15','2022-12-01');
GO

TRUNCATE TABLE bronze.stg_crm_products;
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P001','Laptop Pro 14','1200');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P002','Wireless Mouse','35');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P003','Office Chair','220');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P004','Standing Desk','450');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P005','Monitor 27in','300');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P006','Keyboard','60');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P007','Notebook A5','8');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P008','Desk Lamp','45');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P009','USB-C Hub','55');
INSERT INTO bronze.stg_crm_products (product_key,product_name,unit_price) VALUES ('P010','Whiteboard','90');
GO

TRUNCATE TABLE bronze.stg_erp_product_categories;
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P001','Electronics','Laptops');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P002','Electronics','Accessories');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P003','Furniture','Chairs');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P004','Furniture','Desks');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P005','Electronics','Monitors');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P006','Electronics','Accessories');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P007','Stationery','Paper');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P008','Furniture','Lighting');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P009','Electronics','Accessories');
INSERT INTO bronze.stg_erp_product_categories (product_key,category,subcategory) VALUES ('P010','Stationery','Boards');
GO

TRUNCATE TABLE bronze.stg_crm_sales;
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1001','P010','1','2023-01-11','3','90','270');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1002','P003','5','2023-01-18','4','220','880');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1003','P003','6','2023-02-03','2','220','440');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1004','P002','2','2023-02-11','1','35','35');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1005','P006','5','2023-02-24','3','60','180');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1006','P001','2','2023-03-07','4','1200','4800');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1007','P007','5','2023-03-19','1','8','8');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1008','P010','4','2023-03-30','3','90',NULL);
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1009','P002','4','2023-04-12','1','35','35');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1010','P005','4','2023-04-24','1','300','300');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1011','P002','8','2023-05-02','4','35','140');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1012','P006','6','2023-05-13','2','60','120');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1013','P004','11','2023-05-28','3','450','1350');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1014','P002','3','2023-06-08','5','35','225');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1015','P009','8','2023-06-16','2','55','110');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1016','P007','12','2023-07-01','3','8','24');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1017','P009','6','2023-07-13','2','55','110');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1018','P001','1','2023-07-25','2','1200','2400');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1019','P006','2','2023-08-02','4','60','240');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1020','P004','6','2023-08-16','5','450','2250');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1021','P004','11','2023-08-26','4','450','1800');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1022','P008','3','2023-09-05','2','45','90');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1023','P004','5','2023-09-19','5','450','2250');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1024','P010','7','2023-09-30','4','90','360');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1025','P006','9','2023-10-09','2','60','120');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1026','P008','1','2023-10-25','1','45','45');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1027','P002','3','2023-11-05','2','35','70');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1028','P007','7','2023-11-11','5','8','40');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1029','P007','9','2023-11-26','5','8','40');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1030','P005','1','2023-12-10','5','300','1500');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1031','P002','5','2023-12-22','5','35','175');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1032','P006','7','2023-12-29','1','60','60');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1033','P003','12','2024-01-08','4','220','880');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1034','P005','3','2024-01-25','5','300','1500');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1035','P009','11','2024-02-06','1','55','55');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1036','P005','4','2024-02-15','5','300','1500');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1037','P003','3','2024-02-29','3','220','660');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1038','P009','10','2024-03-05','5','55','275');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1039','P006','2','2024-03-17','4','60','240');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1040','P006','1','2024-03-29','3','60','180');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1041','P004','2','2024-04-09','5','450','2250');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1042','P008','9','2024-04-26','1','45','45');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1043','P003','8','2024-05-07','2','220','440');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1044','P009','9','2024-05-15','2','55','110');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1045','P010','9','2024-05-26','4','90','360');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1046','P004','11','2024-06-08','3','450','1350');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1047','P006','8','2024-06-21','4','60','240');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1048','P002','2','2024-06-29','2','35','70');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1049','P006','9','2024-07-14','1','60','60');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1050','P004','1','2024-07-22','5','450','2250');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1051','P002','2','2024-08-03','1','35','35');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1052','P001','9','2024-08-13','3','1200','3600');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1053','P004','8','2024-08-30','3','450','1350');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1054','P004','12','2024-09-06','5','450','2250');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1055','P010','4','2024-09-20','5','90','450');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1056','P008','2','2024-09-29','4','45','180');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1057','P002','7','2024-10-12','4','35','140');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1058','P007','12','2024-10-27','4','8','32');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1059','P001','7','2024-11-02','1','1200','1200');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1060','P006','4','2024-11-14','1','60','60');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO9991','P001','999','2024-05-01','1','1200','1200');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO9992','P999','1','2024-05-02','1','10','10');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO9993','P002','2','2024-05-03','-1','35','-35');
INSERT INTO bronze.stg_crm_sales (order_number,product_key,customer_id,order_date,quantity,unit_price,sales_amount) VALUES ('SO1001','P010','1','2023-01-11','3','90','270');
GO
