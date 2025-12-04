 -- LIMIT
 
 SELECT * FROM employees LIMIT 5;
 SELECT * FROM employees ORDER BY hire_date DESC LIMIT 3;
 
 SELECT product_name FROM products LIMIT 1;
 SELECT * FROM users
 SELECT id FROM users LIMIT 20;
 
 SELECT * FROM departments ORDER BY created_at LIMIT 8;
 SELECT email FROM users LIMIT 15;
 
 SELECT * FROM courses LIMIT 7;
 SELECT * FROM payments LIMIT 50;
 
 SELECT * FROM products ORDER BY price LIMIT 4;
 SELECT * FROM projects LIMIT 2;
 SELECT username FROM users LIMIT 30;
 
 SELECT * FROM suppliers LIMIT 200;
 SELECT * FROM students LIMIT 11;
 
 SELECT * FROM courses
 SELECT course_id FROM courses LIMIT 6;
 
 SELECT * FROM products LIMIT 40;
 
 SELECT * FROM departments
 SELECT location FROM departments LIMIT 9;
 SELECT * FROM library_books LIMIT 25;
 
 SELECT * FROM payments LIMIT 13;
 SELECT first_name FROM employees LIMIT 18;

 SELECT * FROM products
 SELECT * FROM products ORDER BY stock_quantity LIMIT 5;
 SELECT * FROM suppliers LIMIT 16;

 SELECT * FROM students
 SELECT marks FROM students LIMIT 14;
 SELECT * FROM projects LIMIT 54;
 SELECT * FROM library_books ORDER BY author LIMIT 40;

 --- ORDER BY

 SELECT * FROM employees ORDER BY salary;
 SELECT * FROM employees ORDER BY salary DESC;
 SELECT name FROM students ORDER BY name ASC;
 
 SELECT * FROM products ORDER BY price;
 SELECT * FROM products ORDER BY price DESC;

 SELECT * FROM suppliers
 SELECT city FROM suppliers ORDER BY created_at;
 SELECT * FROM users ORDER BY created_at DESC;

 SELECT * FROM payments
 SELECT * FROM payments ORDER BY amount ASC;
 SELECT fee FROM courses ORDER BY fee;
 
 SELECT * FROM departments ORDER BY manager_name DESC;
 SELECT email FROM users ORDER BY email;
 SELECT * FROM students ORDER BY age DESC;
 
 SELECT * FROM library_books ORDER BY published_year ASC;
 SELECT * FROM users ORDER BY username DESC;
 SELECT * FROM employees ORDER BY salary ASC;
 
 SELECT * FROM payments ORDER BY status ASC;
 SELECT * FROM library_books ORDER BY title;
 SELECT * FROM courses ORDER BY course_name;
 SELECT * FROM classes ORDER BY start_time DESC;
 
 SELECT * FROM suppliers ORDER BY city DESC;
 SELECT * FROM students ORDER BY name ASC;
 SELECT * FROM users ORDER BY age DESC;
 
 SELECT * FROM products ORDER BY category, price;
 SELECT * FROM employees ORDER BY department, salary DESC;
 SELECT * FROM payments ORDER BY payment_date DESC;

 --- AS
 
 SELECT employees.* FROM employees
 
 SELECT u.* FROM users AS u
 
 SELECT * FROM suppliers AS s
 
 SELECT emp_id , last_name , salary FROM employees;
 SELECT emp_id , last_name AS "emp last_name", salary FROM employees;
 
 SELECT id , is_active , created_at , age FROM users;
 SELECT id , is_active AS "user is_active" , created_at AS "user created_at" , age FROM users;
 
 SELECT supplier_name AS "item" FROM suppliers;
 SELECT supplier_name , phone , city FROM suppliers;
 
 SELECT courses.* FROM courses
 
 SELECT * FROM payments AS p
 
 SELECT * FROM projects AS p
 
 SELECT * FROM products AS p

 SELECT course_id , category , fee FROM courses;
 SELECT course_id , category , fee AS "course fee" FROM courses;
 
 SELECT payment_id , amount , status FROM payments;
 SELECT payment_id , amount AS "payment_amount" , status AS "payement status" FROM payments;

 SELECT budget , client_name , project_id FROM projects;
 SELECT budget AS "project_budget" , client_name , project_id FROM projects;
 
 SELECT product_id , category , price  FROM products;
 SELECT product_id , category AS "product_category" , price AS "product_price"  FROM products;

 
 SELECT departments.* FROM departments
 
 SELECT department_id , manager_name FROM departments;
 SELECT department_id , manager_name AS "depart_name" FROM departments;

 
 SELECT * FROM students AS s
 SELECT id , dob , name FROM students;
 SELECT id AS "student_id" , dob AS "student_dob" , name AS "student_name" FROM students;
 
 SELECT l_b.* FROM library_books AS l_b
 
 SELECT book_id , title , author FROM library_books;
 SELECT book_id , title AS "books_title" , author AS "books_author" FROM library_books;

 --- BETWEEN
 SELECT * FROM employees

 SELECT * FROM employees WHERE salary BETWEEN 6300 AND 72000;
 SELECT * FROM employees WHERE salary NOT BETWEEN 52000 AND 59000 ;
 
 SELECT * FROM products WHERE price BETWEEN 11 AND 50;
 SELECT * FROM products WHERE price NOT BETWEEN 11 AND 50;
 
 SELECT * FROM products
 
 SELECT * FROM products WHERE stock_quantity BETWEEN 100 AND 300;
 SELECT * FROM products WHERE stock_quantity NOT BETWEEN 100 AND 300;
 
 SELECT * FROM students
 
 SELECT * FROM students WHERE marks BETWEEN 70.0 AND 90;
 SELECT * FROM students WHERE marks NOT BETWEEN 70.0 AND 80;
 
 SELECT * FROM students WHERE age BETWEEN 15 AND 18;
 SELECT * FROM students WHERE age NOT BETWEEN 15 AND 18;
 
 SELECT * FROM payments WHERE amount BETWEEN 100 AND 500;
 SELECT * FROM payments WHERE payment_date BETWEEN '2024-01-01' AND '2024-02-01';
 
 SELECT * FROM users WHERE id BETWEEN 10 AND 50;
 SELECT * FROM courses WHERE duration_weeks BETWEEN 2 AND 5;

 SELECT * FROM library_books WHERE published_year BETWEEN 2000 AND 2010;
 SELECT * FROM library_books WHERE added_at BETWEEN '2024-01-05' AND '2024-01-18';
 
 SELECT * FROM suppliers WHERE supplier_id BETWEEN 1 AND 10;
 SELECT * FROM projects WHERE budget BETWEEN 5000 AND 20000;
 SELECT * FROM projects WHERE budget NOT BETWEEN 13000 AND 22000;

 SELECT * FROM departments WHERE employee_count BETWEEN 5 AND 15;
 SELECT * FROM departments WHERE employee_count NOT BETWEEN 5 AND 15;
 
  SELECT * FROM courses WHERE course_id BETWEEN 10 AND 150;
 SELECT * FROM courses WHERE course_id NOT BETWEEN 10 AND 150;

 --- IN

 SELECT * FROM employees WHERE emp_id IN (1, 2, 3);
 SELECT * FROM employees WHERE department IN ('Marketing', 'Finance');

 SELECT * FROM products WHERE category IN ('Electronics', 'Home');
 SELECT * FROM products WHERE product_id IN (5, 7);

 SELECT * FROM users WHERE is_active IN ('true', 'false');
 SELECT * FROM users WHERE id IN (6,3,8,15,35,50);

 SELECT * FROM students WHERE marks IN ('60.5', '90.0');
 SELECT * FROM students WHERE age IN ('13', '21');

 SELECT * FROM courses WHERE category IN ('computer science', 'Design');
 SELECT * FROM courses WHERE course_id IN (2, 4);

 SELECT * FROM library_books WHERE title IN ('The Road', 'Rich Dad Poor Dad ');
 SELECT * FROM library_books WHERE author IN ('John Doe', 'Mark Twain');

 SELECT * FROM departments WHERE department_name IN ('IT Support', 'Finance');
 SELECT * FROM departments WHERE department_id IN (3, 7, 9);

 SELECT * FROM payments WHERE payment_method IN ('Cash', 'Credit Card');
 SELECT * FROM payments WHERE status IN ('Paid', 'Pending');

 SELECT * FROM suppliers WHERE city IN ('New York', 'Seattle');
 SELECT * FROM suppliers WHERE phone IN ('555-1015', '555-1025');

 SELECT * FROM projects WHERE status IN ('Pending', 'Completed');
 SELECT * FROM projects WHERE start_date IN ('2024-01-15', '2024-01-20');

 SELECT * FROM employees WHERE emp_id IN (1,7,4,12,34,6);
 SELECT * FROM products WHERE product_id IN (10, 20, 30);
 SELECT * FROM users WHERE id IN (5,6,9);
 SELECT * FROM courses WHERE course_name IN ('Database Management', 'Big Data Concepts');
 SELECT * FROM library_books WHERE title IN ('Harry Potter', 'The Hobbit');


 
 


