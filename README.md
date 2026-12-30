# Northwind: SQL and Cypher queries

The same 22 questions on the Northwind sales database, answered twice: in SQL on the relational tables and in Cypher on the graph version.

Exercises from the Database Management course, MSc at the University of Brescia (2024). The questions come from the course, the answers are mine.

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

## Check

The SQL was run on MySQL 5.5 and the Cypher on Kuzu, a graph database that uses Cypher, not on Neo4j. The two give the same results on all the questions, apart from rounding in the amounts.
