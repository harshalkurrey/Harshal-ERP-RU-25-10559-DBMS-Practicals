<div align="center">

<p>
  <a href="../README.md">Repository Home</a> &nbsp;/&nbsp;
  <a href="./Documentation.md">Unit 02 Docs</a> &nbsp;&bull;&nbsp;
  <strong>Relational Algebra</strong> &nbsp;&bull;&nbsp;
  <a href="./Unit-2.sql"><code>SQL</code> Unit-2.sql</a> &nbsp;&bull;&nbsp;
  <a href="./Relational_Algebra.txt"><code>TXT</code> Relational_Algebra.txt</a>
</p>

<img src="../assets/unit-2.svg" alt="Unit 02 - Relational Algebra" width="100%" />

</div>

---

## 01 · Relational Schema

- **STUDENT** (`Student_ID`, `Student_Name`, `Department`)
- **BOOK** (`Book_ID`, `Book_Name`, `Author`, `Price`)
- **ISSUE** (`Issue_ID`, `Student_ID`, `Book_ID`, `Issue_Date`)

---

## 02 · Required Relational Algebra Queries

### 1. Display all students

- **Relational Algebra:**
  $$\text{STUDENT}$$
  *(or explicitly projecting all attributes:)*
  $$\pi_{\text{Student\_ID},\, \text{Student\_Name},\, \text{Department}}(\text{STUDENT})$$

- **ASCII Notation:** `STUDENT` or `PI[Student_ID, Student_Name, Department](STUDENT)`
- **Explanation:** Returns every tuple from the `STUDENT` relation without filtering or removing attributes.

---

### 2. Find students who have issued books

- **Relational Algebra:**
  $$\pi_{\text{STUDENT.Student\_ID},\, \text{Student\_Name},\, \text{Department}}\big(\text{STUDENT} \bowtie_{\text{STUDENT.Student\_ID} = \text{ISSUE.Student\_ID}} \text{ISSUE}\big)$$
  *(Using Natural Join since `Student_ID` is the common attribute:)*
  $$\pi_{\text{Student\_ID},\, \text{Student\_Name},\, \text{Department}}(\text{STUDENT} \bowtie \text{ISSUE})$$

- **ASCII Notation:** `PI[Student_ID, Student_Name, Department](STUDENT |><| ISSUE)`
- **Explanation:** Performs a Natural Join ($\bowtie$) between `STUDENT` and `ISSUE` on `Student_ID`, matching only students whose `Student_ID` appears in `ISSUE`, and then projects (`\pi`) the student attributes (automatically eliminating duplicate tuples because Relational Algebra operates on sets). Students `106 (Priya Nair)` and `107 (Karan Mehta)` do not appear in `ISSUE`, so they are excluded.

---

### 3. Display books costing more than ₹500

- **Relational Algebra:**
  $$\sigma_{\text{Price} > 500}(\text{BOOK})$$

- **ASCII Notation:** `SIGMA[Price > 500](BOOK)`
- **Explanation:** Applies the Selection ($\sigma$) operator with predicate `Price > 500` on the `BOOK` relation. From our sample data, books `201` (₹750), `202` (₹680), `205` (₹620), and `206` (₹540) are returned, while `203` (₹350), `204` (₹420), and `207` (₹480) are filtered out.

---

### 4. Find students who have issued a particular book

Suppose the target book is **`'Database System Concepts'`** (`Book_ID = 201`):

- **By Book Name (Joining all 3 relations):**
  $$\pi_{\text{Student\_ID},\, \text{Student\_Name},\, \text{Department}}\Big(\text{STUDENT} \bowtie \text{ISSUE} \bowtie \sigma_{\text{Book\_Name} = \text{'Database System Concepts'}}(\text{BOOK})\Big)$$

- **By Book ID (Joining STUDENT and ISSUE):**
  $$\pi_{\text{Student\_ID},\, \text{Student\_Name},\, \text{Department}}\Big(\text{STUDENT} \bowtie \sigma_{\text{Book\_ID} = 201}(\text{ISSUE})\Big)$$

- **ASCII Notation:**  
  `PI[Student_ID, Student_Name, Department](STUDENT |><| ISSUE |><| SIGMA[Book_Name='Database System Concepts'](BOOK))`
- **Explanation:** First selects the matching book tuple from `BOOK` (or matching issue tuples for `Book_ID = 201` from `ISSUE`), joins with `ISSUE` on `Book_ID`, joins with `STUDENT` on `Student_ID`, and projects the student details (`101 Harshal`, `102 Ananya Verma`, `104 Sneha Patel`).

---

## 03 · Core Relational Algebra Operations Explained with Examples

### A. Selection ($\sigma$)
- **Purpose:** Unary horizontal filter that selects tuples (rows) satisfying a given Boolean predicate $P$.
- **Syntax:** $\sigma_{P}(R)$
- **Degree & Cardinality:** Output schema (columns) is identical to $R$; output row count is $\le |R|$.
- **Example on Library DB:**  
  $\sigma_{\text{Department} = \text{'Computer Science'}}(\text{STUDENT})$ returns `{ (101, Harshal, Computer Science), (102, Ananya Verma, Computer Science), (106, Priya Nair, Computer Science) }`.

### B. Projection ($\pi$)
- **Purpose:** Unary vertical filter that selects specified attributes (columns) and removes duplicate rows from the resulting set.
- **Syntax:** $\pi_{A_1, A_2, \dots, A_k}(R)$
- **Degree & Cardinality:** Output has $k$ columns; duplicate rows are eliminated automatically (set semantics).
- **Example on Library DB:**  
  $\pi_{\text{Department}}(\text{STUDENT})$ returns `{ ('Computer Science'), ('Information Technology'), ('Electronics'), ('Mechanical') }` — 4 distinct departments instead of 7 rows.

### C. Join ($\bowtie$)
- **Purpose:** Binary operation that combines related tuples from two relations based on a join condition (Theta Join $\bowtie_\theta$, Equijoin, or Natural Join $\bowtie$ on shared attribute names).
- **Syntax:** $R \bowtie_{\text{condition}} S$ or $R \bowtie S$
- **Example on Library DB:**  
  $\text{ISSUE} \bowtie \text{BOOK}$ matches every `ISSUE` row with the corresponding `BOOK` row where `ISSUE.Book_ID = BOOK.Book_ID`, producing combined tuples `(Issue_ID, Student_ID, Book_ID, Issue_Date, Book_Name, Author, Price)` so we can see which book title and price correspond to each issue transaction.

---

<div align="center">
  <a href="./Documentation.md">&larr; Back to Unit 02 Docs</a> &nbsp;&bull;&nbsp; <a href="../README.md">Repository Home</a>
</div>
