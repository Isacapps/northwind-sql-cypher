-- Northwind: 22 questions in SQL
-- Tested on MySQL 5.5

-- 1. Company names and headquarters (city)
select company_name, city
from customers;

-- 2. Orders placed in 1997
select order_id, order_date
from orders
where order_date between '1997-01-01' and '1997-12-31';

-- 3. States of the USA customers
select distinct region
from customers
where country = 'USA';

-- 4. Products and their suppliers
select p.product_name, s.company_name
from products p
inner join suppliers s on p.supplier_id = s.supplier_id;

-- 5. Orders of the customer Island Trading
select o.order_id, c.company_name
from orders o
inner join customers c on o.customer_id = c.customer_id
where c.company_name = 'Island Trading';

-- 6. Order details of each product: name, quantity and unit price
select p.product_name, od.order_id, od.quantity, od.unit_price
from order_details od
inner join products p on od.product_id = p.product_id;

-- 7. Details of order 10248
select od.order_id, p.product_name, od.quantity
from order_details od
inner join products p on od.product_id = p.product_id
where od.order_id = 10248;

-- 8. Category and supplier of each product
select p.product_name, c.category_name, s.company_name
from products p
inner join categories c on p.category_id = c.category_id
inner join suppliers s on p.supplier_id = s.supplier_id;

-- 9. Total amount of each product in each order
-- order_details keeps the price paid at the time; products has the current price
select od.order_id, p.product_name,
       cast(od.quantity * od.unit_price * (1 - od.discount) as decimal(10,2)) as amount
from order_details od
inner join products p on od.product_id = p.product_id;

-- 9b. Total amount of each product over all orders
select p.product_name,
       cast(sum(od.quantity * od.unit_price * (1 - od.discount)) as decimal(10,2)) as amount
from order_details od
inner join products p on od.product_id = p.product_id
group by p.product_id, p.product_name
order by amount desc;

-- 10. Number of products in each category
select c.category_name, count(p.product_id) as n_products
from categories c
left join products p on c.category_id = p.category_id
group by c.category_id, c.category_name;

-- 11. Employee with the most orders
select e.employee_id, e.first_name, e.last_name, count(*) as n_orders
from employees e
inner join orders o on e.employee_id = o.employee_id
group by e.employee_id, e.first_name, e.last_name
order by n_orders desc
limit 1;

-- 12. Employees who live in the same city as Suyama
select employee_id, first_name, last_name, city
from employees
where city = (select city from employees where last_name = 'Suyama')
  and last_name <> 'Suyama';

-- 13. Products that have never been ordered
select p.product_id, p.product_name
from products p
where not exists (select 1 from order_details od where od.product_id = p.product_id);

-- 14. Number of orders processed by each employee
select e.first_name, e.last_name, count(o.order_id) as n_orders
from employees e
left join orders o on e.employee_id = o.employee_id
group by e.employee_id, e.first_name, e.last_name;

-- 15. Number of orders of each customer, sorted by company name
select c.customer_id, c.company_name, count(o.order_id) as n_orders
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.company_name
order by c.company_name;

-- 16. Quantity ordered of each product, highest first
select p.product_name, sum(od.quantity) as total_ordered
from order_details od
inner join products p on od.product_id = p.product_id
group by p.product_id, p.product_name
order by total_ordered desc;

-- 17. Employees and their manager (self join)
select emp.first_name, emp.last_name,
       man.first_name as manager_first_name, man.last_name as manager_last_name
from employees emp
inner join employees man on emp.reports_to = man.employee_id;

-- 18. Customers without orders
select c.customer_id, c.company_name
from customers c
left join orders o on c.customer_id = o.customer_id
where o.order_id is null;

-- 19. Quantity ordered of each product, sorted by name (never ordered = 0)
select p.product_name, coalesce(sum(od.quantity), 0) as total_ordered
from products p
left join order_details od on p.product_id = od.product_id
group by p.product_id, p.product_name
order by p.product_name;

-- 20. Customers who ordered more than 10 different products in one order
select c.company_name, o.order_id, count(*) as n_products
from customers c
inner join orders o on c.customer_id = o.customer_id
inner join order_details od on o.order_id = od.order_id
group by c.customer_id, c.company_name, o.order_id
having count(*) > 10;

-- 20b. The same, counting pieces instead of products
select c.company_name, o.order_id, sum(od.quantity) as n_pieces
from customers c
inner join orders o on c.customer_id = o.customer_id
inner join order_details od on o.order_id = od.order_id
group by c.customer_id, c.company_name, o.order_id
having sum(od.quantity) > 10;

-- 21. Suppliers with more than 5 products
select s.supplier_id, s.company_name, count(*) as n_products
from suppliers s
inner join products p on s.supplier_id = p.supplier_id
group by s.supplier_id, s.company_name
having count(*) > 5;

-- 22. Products with a unit price above the average
select product_name, unit_price
from products
where unit_price > (select avg(unit_price) from products)
order by unit_price desc;
