// Northwind: the same 22 questions in Cypher
//
// Graph:
// (suppliers)-[:SUPPLIES]->(products)<-[:INCLUDES]-(categories)
// (customers)-[:ORDERED]->(orders)<-[:PROCESSED]-(employees)
// (products)-[:order_details]->(orders)

// 1. Company names and headquarters (city)
MATCH (c:customers)
RETURN c.company_name, c.city;

// 2. Orders placed in 1997
MATCH (o:orders)
WHERE o.order_date >= '1997-01-01' AND o.order_date <= '1997-12-31'
RETURN o.order_id, o.order_date;

// 3. States of the USA customers
MATCH (c:customers {country: 'USA'})
RETURN DISTINCT c.region;

// 4. Products and their suppliers
MATCH (s:suppliers)-[:SUPPLIES]->(p:products)
RETURN p.product_name, s.company_name;

// 5. Orders of the customer Island Trading
MATCH (c:customers {company_name: 'Island Trading'})-[:ORDERED]->(o:orders)
RETURN o.order_id, c.company_name;

// 6. Order details of each product: name, quantity and unit price
MATCH (p:products)-[od:order_details]->(o:orders)
RETURN p.product_name, o.order_id, od.quantity, od.unit_price;

// 7. Details of order 10248
MATCH (p:products)-[od:order_details]->(o:orders {order_id: 10248})
RETURN o.order_id, p.product_name, od.quantity;

// 8. Category and supplier of each product
MATCH (c:categories)-[:INCLUDES]->(p:products)<-[:SUPPLIES]-(s:suppliers)
RETURN p.product_name, c.category_name, s.company_name;

// 9. Total amount of each product in each order
MATCH (p:products)-[od:order_details]->(o:orders)
RETURN o.order_id, p.product_name,
       od.quantity * od.unit_price * (1 - od.discount) AS amount;

// 9b. Total amount of each product over all orders
MATCH (p:products)-[od:order_details]->(:orders)
RETURN p.product_name, sum(od.quantity * od.unit_price * (1 - od.discount)) AS amount
ORDER BY amount DESC;

// 10. Number of products in each category
MATCH (c:categories)
OPTIONAL MATCH (c)-[:INCLUDES]->(p:products)
RETURN c.category_name, count(p) AS n_products;

// 11. Employee with the most orders
MATCH (e:employees)-[:PROCESSED]->(o:orders)
RETURN e.employee_id, e.first_name, e.last_name, count(o) AS n_orders
ORDER BY n_orders DESC
LIMIT 1;

// 12. Employees who live in the same city as Suyama
MATCH (s:employees {last_name: 'Suyama'})
MATCH (e:employees)
WHERE e.city = s.city AND e.last_name <> 'Suyama'
RETURN e.employee_id, e.first_name, e.last_name, e.city;

// 13. Products that have never been ordered
MATCH (p:products)
WHERE NOT (p)-[:order_details]->(:orders)
RETURN p.product_id, p.product_name;

// 14. Number of orders processed by each employee
MATCH (e:employees)
OPTIONAL MATCH (e)-[:PROCESSED]->(o:orders)
RETURN e.first_name, e.last_name, count(o) AS n_orders;

// 15. Number of orders of each customer, sorted by company name
MATCH (c:customers)
OPTIONAL MATCH (c)-[:ORDERED]->(o:orders)
RETURN c.customer_id, c.company_name, count(o) AS n_orders
ORDER BY c.company_name;

// 16. Quantity ordered of each product, highest first
MATCH (p:products)-[od:order_details]->(:orders)
RETURN p.product_name, sum(od.quantity) AS total_ordered
ORDER BY total_ordered DESC;

// 17. Employees and their manager
MATCH (emp:employees), (man:employees)
WHERE emp.reports_to = man.employee_id
RETURN emp.first_name, emp.last_name,
       man.first_name AS manager_first_name, man.last_name AS manager_last_name;

// 18. Customers without orders
MATCH (c:customers)
WHERE NOT (c)-[:ORDERED]->(:orders)
RETURN c.customer_id, c.company_name;

// 19. Quantity ordered of each product, sorted by name (never ordered = 0)
MATCH (p:products)
OPTIONAL MATCH (p)-[od:order_details]->(:orders)
RETURN p.product_name, coalesce(sum(od.quantity), 0) AS total_ordered
ORDER BY p.product_name;

// 20. Customers who ordered more than 10 different products in one order
MATCH (c:customers)-[:ORDERED]->(o:orders)<-[:order_details]-(p:products)
WITH c, o, count(p) AS n_products
WHERE n_products > 10
RETURN c.company_name, o.order_id, n_products;

// 20b. The same, counting pieces instead of products
MATCH (c:customers)-[:ORDERED]->(o:orders)<-[od:order_details]-(:products)
WITH c, o, sum(od.quantity) AS n_pieces
WHERE n_pieces > 10
RETURN c.company_name, o.order_id, n_pieces;

// 21. Suppliers with more than 5 products
MATCH (s:suppliers)-[:SUPPLIES]->(p:products)
WITH s, count(p) AS n_products
WHERE n_products > 5
RETURN s.supplier_id, s.company_name, n_products;

// 22. Products with a unit price above the average
MATCH (p:products)
WITH avg(p.unit_price) AS average_price
MATCH (p:products)
WHERE p.unit_price > average_price
RETURN p.product_name, p.unit_price
ORDER BY p.unit_price DESC;
