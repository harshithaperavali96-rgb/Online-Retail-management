# Online Retail Management

A MySQL database project for an online store. It tracks customers,
products, stock quantities, orders, and the items in each order.

## How to run

Use MySQL 8.0.16 or later. Open and run these files in order:

1. `schema.sql` creates the database and its four tables.
2. `sample_data.sql` adds example customers, products, and orders.
   Run this once on the newly created tables.
3. `queries.sql` shows order totals, products with fewer than five units
   in stock, and the most-sold products in delivered orders.

## Example results

- Order 1 totals 1,597.00.
- Laptop Stand and Mechanical Keyboard appear in the low-stock report.
- USB-C Cable has the highest quantity sold in delivered orders.
## Query Output

![Order totals from MySQL Workbench](order-totals.png)
