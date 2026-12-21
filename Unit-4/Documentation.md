<div align="center">

<p>
  <a href="../README.md">Repository Home</a> &nbsp;/&nbsp;
  <a href="../Unit-1/Documentation.md">Unit 01</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-2/Documentation.md">Unit 02</a> &nbsp;&bull;&nbsp;
  <a href="../Unit-3/Documentation.md">Unit 03</a> &nbsp;&bull;&nbsp;
  <strong>Unit 04</strong> &nbsp;&bull;&nbsp;
  <a href="../Unit-5/Documentation.md">Unit 05</a>
</p>

<img src="../assets/unit-4.svg" alt="Unit 04 - Normalization and Transactions" width="100%" />

<p>
  <a href="./Unit-4.sql"><code>SQL</code> Unit-4.sql</a> &nbsp;&bull;&nbsp;
  <a href="./Normalization.md"><code>NRM</code> Normalization.md</a> &nbsp;&bull;&nbsp;
  <strong>Student:</strong> Harshal (<code>RU-25-10559</code>)
</p>

</div>

---

## 01 · Objective

Normalize an unnormalized **Online Shopping System** dataset step-by-step from **UNF → 1NF → 2NF → 3NF → BCNF**, implement the normalized schema in MySQL 8.0, demonstrate transaction management (`START TRANSACTION`, `COMMIT`, `ROLLBACK`, `SAVEPOINT`), implement an order-purchase transaction with inventory stock updates, and explain **ACID** properties in context.

---

## 02 · Normalization Summary (1NF → 2NF → 3NF → BCNF)

Detailed functional dependencies and intermediate tables are provided in [`Normalization.md`](./Normalization.md) (and [`Normalization.txt`](./Normalization.txt)).

- **Unnormalized Attributes:** `Order_ID, Customer_ID, Customer_Name, Customer_Address, Product_ID, Product_Name, Quantity, Price`
- **1NF:** Flattened repeating product groups into atomic columns with composite PK `(Order_ID, Product_ID)`.
- **2NF:** Removed partial dependencies (`Order_ID → Customer_*`, `Product_ID → Product_Name, Price`) into `ORDERS_2NF`, `PRODUCTS_2NF`, and `ORDER_ITEMS_2NF`.
- **3NF:** Removed transitive dependency (`Order_ID → Customer_ID → Customer_Name, Customer_Address`), producing:
  1. `CUSTOMERS (Customer_ID [PK], Customer_Name, Customer_Address)`
  2. `PRODUCTS (Product_ID [PK], Product_Name, Price, Stock_Quantity)`
  3. `ORDERS (Order_ID [PK], Customer_ID [FK], Order_Date)`
  4. `ORDER_ITEMS (Order_ID [PK, FK], Product_ID [PK, FK], Quantity)`
- **BCNF:** Verified every determinant (`Customer_ID`, `Product_ID`, `Order_ID`, `(Order_ID, Product_ID)`) is a superkey; therefore, **no further decomposition is required**.

---

## 03 · SQL Transaction Management (`Unit-4.sql`)

Implemented in [`Unit-4.sql`](./Unit-4.sql) using `InnoDB`:
1. **`START TRANSACTION` + `COMMIT`:** Inserts Customer `5 (Aditya Mishra)` and commits permanently.
2. **`START TRANSACTION` + `ROLLBACK`:** Updates Product `501` price to `99999.00` temporarily, then rolls back to restore `799.00`.
3. **`SAVEPOINT` + `ROLLBACK TO SAVEPOINT`:** Restocks Product `503` (+5 units), sets `SAVEPOINT sp_stock_restocked`, applies an erroneous `1.00` price update, rolls back only to the savepoint, and commits the restock.
4. **Purchase Transaction with Stock Update:**
   - **Committed Purchase (`Order 1003`):** Customer `1 (Harshal)` purchases `3 × Wireless Mouse` and `2 × Mechanical Keyboard`. Inserts into `ORDERS` and `ORDER_ITEMS`, deducts `Stock_Quantity` in `PRODUCTS` (`20 → 17` and `15 → 13`), and executes `COMMIT`.
   - **Aborted Purchase (`Order 1004`):** Inserts `Order 1004` for `4 × Wireless Mouse`, deducts stock (`17 → 13`), then simulates payment failure and executes `ROLLBACK`—automatically removing the order and restoring stock to `17`.

---

## 04 · ACID Properties Explained with the Purchase Transaction

| Property | Meaning | How It Applies to the Online Shopping Purchase (`Order 1003` / `1004`) |
|---|---|---|
| **A – Atomicity** | *"All or nothing"* — either every statement in the transaction succeeds and is committed, or all changes are undone on failure. | When Customer `1` places `Order 1003`, inserting `ORDERS`, inserting `ORDER_ITEMS`, and decrementing `PRODUCTS.Stock_Quantity` execute as one unit. In `Order 1004`, when payment fails before `COMMIT`, `ROLLBACK` undoes both the order insert and the stock deduction so the customer is never charged without an order or stuck with reduced inventory. |
| **C – Consistency** | A transaction moves the database from one valid state to another, preserving all constraints and business invariants. | Foreign keys (`fk_orders_customer`, `fk_items_order`, `fk_items_product`) and `CHECK (Stock_Quantity >= 0)`, `CHECK (Quantity > 0)` guarantee no orphan line items exist and stock never drops below zero. Total inventory sold matches `SUM(ORDER_ITEMS.Quantity)`. |
| **I – Isolation** | Concurrent transactions do not observe uncommitted intermediate states or corrupt one another's updates. | Under MySQL InnoDB's default `REPEATABLE READ` isolation level, if two buyers purchase Product `501` simultaneously, row-level locks on `UPDATE PRODUCTS` prevent lost updates or overselling the same stock unit. |
| **D – Durability** | Once `COMMIT` succeeds, changes survive system crashes or power failures. | After `Order 1003` commits, MySQL writes the transaction to the InnoDB redo log (`ib_logfile`) and tablespace so the order record and updated stock count (`17`) remain intact even if the server restarts immediately. |

---

## 05 · Execution Output Screenshot

<p><img src="../assets/status-pending.svg" alt="Pending" /></p>

> [!IMPORTANT]
> **Pending MySQL 8.0 Execution:** Genuine `Output_Screenshot.png` will be captured and added to this folder once MySQL client authentication is configured.

---

<div align="center">
  <a href="../Unit-3/Documentation.md">&larr; Previous: Unit 03</a> &nbsp;&bull;&nbsp; <a href="../README.md">Repository Home</a> &nbsp;&bull;&nbsp; <a href="../Unit-5/Documentation.md">Next: Unit 05 &rarr;</a>
</div>
