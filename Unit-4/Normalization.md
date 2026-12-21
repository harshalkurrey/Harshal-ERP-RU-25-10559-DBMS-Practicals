<div align="center">

<p>
  <a href="../README.md">Repository Home</a> &nbsp;/&nbsp;
  <a href="./Documentation.md">Unit 04 Docs</a> &nbsp;&bull;&nbsp;
  <strong>Normalization</strong> &nbsp;&bull;&nbsp;
  <a href="./Unit-4.sql"><code>SQL</code> Unit-4.sql</a> &nbsp;&bull;&nbsp;
  <a href="./Normalization.txt"><code>TXT</code> Normalization.txt</a>
</p>

<img src="../assets/unit-4.svg" alt="Unit 04 - Step-by-Step Normalization" width="100%" />

</div>

---

## 00 · Given Unnormalized Relation

```
ONLINE_SHOPPING (Order_ID, Customer_ID, Customer_Name, Customer_Address, Product_ID, Product_Name, Quantity, Price)
```

### Sample Unnormalized Data (UNF)

In an unnormalized order sheet, a single order row contains repeating groups of products:

| Order_ID | Customer_ID | Customer_Name | Customer_Address | Product_ID | Product_Name | Quantity | Price |
|---|---|---|---|---|---|---|---|
| 1001 | 1 | Harshal | Sector 4, Raipur | 501, 503 | Wireless Mouse, USB-C Hub | 2, 1 | 799.00, 1299.00 |
| 1002 | 2 | Ananya Verma | Civil Lines, Nagpur | 502 | Mechanical Keyboard | 1 | 2499.00 |

**Problems in UNF:** Multi-valued/repeating attributes in `Product_ID`, `Product_Name`, `Quantity`, and `Price` violate atomicity.

---

## 01 · Identify Functional Dependencies (FDs)

Analyzing the business rules of the Online Shopping System:

1. $\text{Order\_ID} \rightarrow \text{Customer\_ID}, \text{Customer\_Name}, \text{Customer\_Address}$  
   *(Each order belongs to one customer.)*
2. $\text{Customer\_ID} \rightarrow \text{Customer\_Name}, \text{Customer\_Address}$  
   *(Each customer ID uniquely identifies the customer's name and address.)*
3. $\text{Product\_ID} \rightarrow \text{Product\_Name}, \text{Price}$  
   *(Each product ID uniquely determines its product name and unit price.)*
4. $\{\text{Order\_ID}, \text{Product\_ID}\} \rightarrow \text{Quantity}$  
   *(The quantity ordered depends on both the order and the specific product in that order.)*

**Candidate Key of flattened relation:** $\{\text{Order\_ID}, \text{Product\_ID}\}$  
*(Since $\{\text{Order\_ID}, \text{Product\_ID}\}^+ = \{\text{Order\_ID}, \text{Product\_ID}, \text{Customer\_ID}, \text{Customer\_Name}, \text{Customer\_Address}, \text{Product\_Name}, \text{Price}, \text{Quantity}\}$.)*

---

## 02 · First Normal Form (1NF)

**Rule:** Eliminate repeating groups so every attribute holds atomic (single) values and define a Primary Key.

### 1NF Relation

**`ORDER_1NF`** (`Order_ID` [PK], `Product_ID` [PK], `Customer_ID`, `Customer_Name`, `Customer_Address`, `Product_Name`, `Quantity`, `Price`)

| Order_ID | Product_ID | Customer_ID | Customer_Name | Customer_Address | Product_Name | Quantity | Price |
|---|---|---|---|---|---|---|---|
| 1001 | 501 | 1 | Harshal | Sector 4, Raipur | Wireless Mouse | 2 | 799.00 |
| 1001 | 503 | 1 | Harshal | Sector 4, Raipur | USB-C Hub 7-in-1 | 1 | 1299.00 |
| 1002 | 502 | 2 | Ananya Verma | Civil Lines, Nagpur | Mechanical Keyboard | 1 | 2499.00 |

**Anomalies still present in 1NF:**
- *Insertion Anomaly:* Cannot store a new product or customer before an order is placed.
- *Update Anomaly:* Changing Harshal's address requires updating multiple rows (`1001-501`, `1001-503`, etc.).
- *Deletion Anomaly:* Deleting Order `1002` removes Ananya Verma's customer details and Product `502`'s details.

---

## 03 · Second Normal Form (2NF)

**Rule:** Relation must be in **1NF** and contain **no partial dependencies** (no non-prime attribute may depend on a proper subset of the composite key `{Order_ID, Product_ID}`).

### Partial Dependencies Detected in `ORDER_1NF`
- `Order_ID -> Customer_ID, Customer_Name, Customer_Address` *(depends only on `Order_ID`)*
- `Product_ID -> Product_Name, Price` *(depends only on `Product_ID`)*

### Full Functional Dependency
- `(Order_ID, Product_ID) -> Quantity`

### Decomposition into 2NF

1. **`ORDERS_2NF`** (`Order_ID` [PK], `Customer_ID`, `Customer_Name`, `Customer_Address`)
2. **`PRODUCTS_2NF`** (`Product_ID` [PK], `Product_Name`, `Price`)
3. **`ORDER_ITEMS_2NF`** (`Order_ID` [PK, FK], `Product_ID` [PK, FK], `Quantity`)

---

## 04 · Third Normal Form (3NF)

**Rule:** Relation must be in **2NF** and contain **no transitive dependencies** of non-prime attributes on any candidate key (i.e., if $X \rightarrow Y$ and $Y \rightarrow Z$ where $Y$ is not a superkey and $Z$ is non-prime, decompose).

### Transitive Dependency Detected in `ORDERS_2NF`
- `Order_ID -> Customer_ID` and `Customer_ID -> Customer_Name, Customer_Address`
- Here `Customer_Name` and `Customer_Address` depend transitively on `Order_ID` through non-prime attribute `Customer_ID`.
- `PRODUCTS_2NF` and `ORDER_ITEMS_2NF` have single-step dependencies from their primary keys and are already in 3NF.

### Decomposition into 3NF (Final Normalized Schema)

1. **`CUSTOMERS`** (<u>`Customer_ID`</u>, `Customer_Name`, `Customer_Address`)
2. **`PRODUCTS`** (<u>`Product_ID`</u>, `Product_Name`, `Price` *(+ `Stock_Quantity` for inventory tracking)*)
3. **`ORDERS`** (<u>`Order_ID`</u>, *`Customer_ID`* [FK] *(+ `Order_Date`)*)
4. **`ORDER_ITEMS`** (<u>`Order_ID`</u> [FK], <u>`Product_ID`</u> [FK], `Quantity`)

---

## 05 · Boyce-Codd Normal Form (BCNF) Analysis

**Definition:** A relation $R$ is in **BCNF** if for every non-trivial functional dependency $X \rightarrow Y$ that holds in $R$, $X$ is a **superkey** of $R$.

Let us test every relation in our 3NF schema:

| Relation | Non-Trivial FDs | Left-Hand Side (Determinant) | Is Determinant a Superkey? | In BCNF? |
|---|---|---|---|---|
| **CUSTOMERS** | `Customer_ID -> Customer_Name, Customer_Address` | `{Customer_ID}` | Yes (Primary Key) | **Yes** |
| **PRODUCTS** | `Product_ID -> Product_Name, Price, Stock_Quantity` | `{Product_ID}` | Yes (Primary Key) | **Yes** |
| **ORDERS** | `Order_ID -> Customer_ID, Order_Date` | `{Order_ID}` | Yes (Primary Key) | **Yes** |
| **ORDER_ITEMS** | `(Order_ID, Product_ID) -> Quantity` | `{Order_ID, Product_ID}` | Yes (Composite PK) | **Yes** |

> [!NOTE]
> **BCNF Conclusion:** Because every determinant in all four 3NF tables is already a candidate key (and therefore a superkey), **the schema is already in BCNF and no further decomposition is required.**
> *(By contrast, BCNF requires further decomposition beyond 3NF only when a relation has multiple overlapping composite candidate keys and a non-key or prime determinant inside one key determines part of another candidate key.)*

---

<div align="center">
  <a href="./Documentation.md">&larr; Back to Unit 04 Docs</a> &nbsp;&bull;&nbsp; <a href="../README.md">Repository Home</a>
</div>
