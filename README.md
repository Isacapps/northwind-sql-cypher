# Northwind: SQL and Cypher queries

The same 22 questions on the Northwind sales database, answered twice: in SQL on the relational tables and in Cypher on the graph version.

Exercises from the Database Management course, MSc at the University of Brescia (2024). The questions come from the course, the answers are mine. They were corrected before publishing.

## Files

- `queries.sql`: joins, aggregations, subqueries, self join, anti join
- `queries.cypher`: the same questions as graph patterns

## Data

Northwind is a public sample database created by Microsoft ([original version](https://github.com/microsoft/sql-server-samples/tree/master/samples/databases/northwind-pubs)): 91 customers, 830 orders, 2,155 order lines and 77 products, from July 1996 to May 1998. It is not included here. A PostgreSQL version is available at [pthom/northwind_psql](https://github.com/pthom/northwind_psql); the course used a MySQL adaptation.

## Some answers

| Question | Answer |
|---|---|
| Product with the highest sales | Côte de Blaye, 141,396.74 |
| Employee with the most orders | Margaret Peacock, 156 |
| Customers without orders | 2 of 91 |
| Products never ordered | none |
| Orders with more than 10 different products | 1 (order 11077, 25 products) |

## Corrections

- **Sales amounts (9):** I had used the current list price. With the price and discount of each order the total is 1,265,793 instead of 1,449,062.
- **More than 10 products (20):** I had summed the quantities, which gives 766 orders. Counting different products gives 1. Both versions are in the files.
- **Orders per employee (14):** I had grouped by first name only, which would merge two employees with the same name. Now it groups by employee id.
- **Cypher (13, 18):** 13 used `= NULL`, which is never true, and 18 returned an order that does not exist. Both now use a `NOT` pattern.

## Check

The SQL was run on MySQL 5.5 and the Cypher on Kuzu, a graph database that uses Cypher, not on Neo4j. The two give the same results on all the questions, apart from rounding in the amounts.
